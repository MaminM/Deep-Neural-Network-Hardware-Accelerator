# External-Weight MLP Built From `fixed_linear` Blocks

This document describes the architecture you asked for: an MLP built up from emitter-style `fixed_linear` layers, with weights and biases fetched from external memory (DDR/SDRAM/AXI).

## 1) Short Answer

Yes: `task3/dnn.sv` is a scalar accelerator that computes one output at a time (`dot + bias + optional activation`) per start event.

For your new target, the right direction is:

- compose the MLP from `fixed_linear` instances,
- feed each layer with streamed activation tiles,
- fetch streamed weight/bias tiles from external memory,
- schedule layers with ping-pong activation buffers.

Current scaffold status in `task3` now follows this structure:

- `mlp_external_fixed_top.sv`: 3-layer chain analogous to `fixed_mlp.sv`
- `external_fixed_linear_layer.sv`: `fixed_linear` + optional `fixed_relu`
- `mlp_external_regs_pkg.sv`: optional register map package for descriptor-driven control

## 2) Why `fixed_linear` Is the Correct Primitive

`fixed_linear` already implements a full block linear operator with ready/valid streaming:

- math intent in header comments: `Y = X @ W^T + b`
- streamed interfaces for activations, weights, and bias
- internal matmul buffering/reuse and bias synchronization

See:

- `src/mase_components/linear_layers/fixed_linear_layer/rtl/fixed_linear.sv`
- `src/mase_components/linear_layers/matmul/rtl/matmul.sv`
- `src/mase_components/memory/rtl/input_buffer.sv`
- `src/mase_components/common/rtl/join2.sv`

## 3) Top-Level Architecture (What To Build)

## 3.1 Blocks

Use these modules in a new top (for example `mlp_external_fixed_top.sv`):

1. `mlp_controller`
2. `param_reader` (AXI read front-end)
3. `param_unpacker`
4. `activation_buffer_pingpong`
5. `fixed_linear` layer engine (reused across layers, or 3 instances)
6. optional activation module (`ReLU`) between layers

The current top already implements (6) and layer chaining; (1)-(4) are the next integration steps for your external-memory path.

`param_reader` should wrap:

- `src/mase_components/interface/axi/rtl/axi_read_master.sv`

## 3.2 Dataflow Per Layer

For layer `k` with dimensions `Nin[k] -> Nout[k]`:

1. Stream activation tiles from activation BRAM (`a_data`, `a_valid`, `a_ready`).
2. Stream weight tiles from external memory through unpacker (`b_data`, `b_valid`, `b_ready`).
3. Stream bias vector once per output tile group.
4. Collect `data_out` tiles into next activation BRAM.
5. Apply ReLU for hidden layers.

This is a layer-level pipeline, not one-neuron command mode.

## 4) External Memory Layout (Parameterizable)

Use a descriptor table in registers or a small on-chip ROM:

- `layer_desc[k].w_base`
- `layer_desc[k].b_base`
- `layer_desc[k].nin`
- `layer_desc[k].nout`
- `layer_desc[k].relu_en`

Weight layout should match what `fixed_linear` consumes for your selected parallelism and transpose mode.

Practical choice:

- set `WEIGHTS_PRE_TRANSPOSED=1`
- store weights already in emitted tile order
- avoid runtime transpose costs in hardware

## 5) Scheduler Contract

`mlp_controller` responsibilities:

1. Configure active layer descriptor.
2. Issue AXI fetches for weights/biases (double buffered).
3. Start layer stream when both activation source and parameter FIFOs are primed.
4. Track completion via tile counters and ready/valid drain.
5. Swap activation ping-pong buffers and advance layer index.

Done condition:

- after final layer output tiles are written and stream fully drained.

## 6) Parameterization Knobs

Keep these as parameters in the new top:

- `N_LAYERS`
- `MAX_IN_FEATURES`, `MAX_OUT_FEATURES`
- data precision (`DATA_IN_*`, `WEIGHT_*`, `BIAS_*`)
- tile/parallelism (`*_PARALLELISM_DIM_*`)
- AXI width (`AXI_DATA_WIDTH`, `AXI_ADDR_WIDTH`)
- `WEIGHTS_PRE_TRANSPOSED`

Runtime-programmable fields per layer should be register-driven (addresses and dimensions), not compile-time fixed.

## 7) Migration From `task3/dnn.sv`

What to remove from the old style:

- one-dot-product FSM (`REQWEIGHT/REQINPUT/CALC` per element)
- CPU loop issuing one start per output neuron

What to replace with:

- stream-based layer execution where one command runs an entire layer (or full MLP).

## 8) Minimum Viable Implementation Plan

1. Implement one layer top: `external_fixed_linear_layer.sv`
   - activation input stream from BRAM
   - weight/bias stream from AXI reader + unpacker
   - `fixed_linear` instance
2. Validate one layer numerics against software golden model.
3. Add ping-pong activation BRAM and 3-layer scheduler.
4. Add register map for layer descriptors and global start/done.
5. Integrate with your exporter so binary layout matches unpacker order.

## 9) What This Gives You

- Emitter-consistent hardware structure
- Natural scaling through parallelism/tile parameters
- External parameter storage with reusable memory pipeline
- A path to burst-efficient AXI bandwidth instead of scalar random accesses
