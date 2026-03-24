import random

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer


@cocotb.test()
async def test_avalon_param_source_random_waits_and_backpressure(dut):
    random.seed(7)

    addr_width = 32
    mem_data_width = 16
    out_depth = 4
    bytes_per_beat = mem_data_width // 8

    memory_words = [0x0102, 0xA0B0, 0x55AA, 0xC33C]
    base_addr = 0x100

    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())

    # Reset and defaults
    dut.rst.value = 1
    dut.start.value = 0
    dut.base_addr.value = 0
    dut.master_waitrequest.value = 0
    dut.master_readdata.value = 0
    dut.master_readdatavalid.value = 0
    dut.data_out_ready.value = 0

    for _ in range(4):
        await RisingEdge(dut.clk)
        await Timer(1, unit="ps")

    dut.rst.value = 0
    await RisingEdge(dut.clk)

    # Start a transfer
    dut.base_addr.value = base_addr
    dut.start.value = 1
    await RisingEdge(dut.clk)
    dut.start.value = 0

    read_addr_log = []
    received_words = []

    # Queue entries: (due_cycle, data_word)
    pending_responses = []
    cycle = 0

    while True:
        cycle += 1

        # Random backpressure and waitrequest to stress handshake logic.
        dut.data_out_ready.value = 1 if random.random() < 0.75 else 0
        dut.master_waitrequest.value = 1 if random.random() < 0.30 else 0

        # Drive read response for this cycle before the active clock edge.
        dut.master_readdatavalid.value = 0
        for i, (due, data_word) in enumerate(pending_responses):
            if due <= cycle:
                dut.master_readdata.value = data_word
                dut.master_readdatavalid.value = 1
                pending_responses.pop(i)
                break

        await RisingEdge(dut.clk)

        if str(dut.master_read.value) == "1" and str(dut.master_waitrequest.value) == "0":
            addr = int(dut.master_address.value)
            read_addr_log.append(addr)

            index = (addr - base_addr) // bytes_per_beat
            assert 0 <= index < out_depth, f"Out-of-range read index {index} from addr 0x{addr:X}"

            delay = random.randint(1, 3)
            pending_responses.append((cycle + delay, memory_words[index]))

        if str(dut.data_out_valid.value) == "1" and str(dut.data_out_ready.value) == "1":
            binstr = str(dut.dut.data_buffer.value).lower()
            assert "x" not in binstr and "z" not in binstr, f"Unresolved output: {binstr}"
            received_words.append(int(dut.dut.data_buffer.value))

        if str(dut.done.value) == "1":
            break

        assert cycle < 2000, "Timeout waiting for done"

    expected_addrs = [base_addr + i * bytes_per_beat for i in range(out_depth)]

    assert read_addr_log == expected_addrs, (
        f"Read address mismatch. expected={list(map(hex, expected_addrs))} "
        f"got={list(map(hex, read_addr_log))}"
    )

    assert received_words == memory_words, (
        f"Output data mismatch. expected={[hex(x) for x in memory_words]} "
        f"got={[hex(x) for x in received_words]}"
    )

    # Reader should drop busy after completion.
    await RisingEdge(dut.clk)
    assert str(dut.busy.value) == "0", "busy should be low after done"
