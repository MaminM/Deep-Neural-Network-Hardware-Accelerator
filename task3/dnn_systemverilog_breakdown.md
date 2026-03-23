# DNN Accelerator SystemVerilog Breakdown

This note explains how `task3/dnn.sv` computes one output neuron at a time, and how full layers are formed by software using repeated accelerator calls.

If you want an emitter-style architecture composed from `fixed_linear` blocks with external parameter streaming, see:

- `task3/mlp_external_fixed_linear_architecture.md`

## 1) What One `dnn` Invocation Computes

`dnn` computes exactly one dot product plus bias (and optional ReLU):

- math: `out = activation( bias + sum_i(weight[i] * in[i] >> 16) )`
- fixed point: signed Q16 (`>>> 16` in `CALC`)
- output writeback: one 32-bit word to `outactivation_addr`

In other words, one `start` (write to slave word offset 0) computes one output activation value.

## 2) Control Registers (Slave Interface)

From `task3/dnn.sv`, software sets these before `start`:

- word `0`: start/reset internal `count` and `sum`
- word `1`: `bias_addr`
- word `2`: `weight_addr`
- word `3`: `inactivation_addr`
- word `4`: `outactivation_addr`
- word `5`: `length` (input vector length)
- word `6`: reserved (unused in baseline)
- word `7`: `relu` (bit 0 selects ReLU)

While running, `slave_waitrequest=1` stalls CPU access until the operation finishes.

## 3) State Machine Dataflow

State sequence in `task3/dnn.sv`:

1. `SETUP`
2. `REQBIAS` -> `RCVBIAS`
3. Loop for each input index `count`:
   - `REQWEIGHT` -> `RCVWEIGHT`
   - `REQINPUT` -> `RCVINPUT`
   - `CALC` (accumulate into `sum`, increment `count`)
4. `RELU` (or identity)
5. `WRITEOUPUT` (write one result word)
6. back to `SETUP`

Handshake behavior:

- reads are issued only when `master_waitrequest==0`
- data is captured only when `master_readdatavalid==1`
- writeback repeats until `master_waitrequest==0`

## 4) How Weights/Biases Are Accessed

For one output neuron:

- bias read: address `bias_addr` (single read)
- weight reads: address `weight_addr + (count << 2)`
- input reads: address `inactivation_addr + (count << 2)`
- output write: address `outactivation_addr`

`count` runs from `0` to `length-1`, so weight and input arrays are consumed as contiguous 32-bit words.

## 5) How Full Layers Are Formed

The hardware computes one output at a time. Full layer execution is done by software in `task1/run_nn.c` (`apply_layer_acc`):

- set shared per-layer parameters once:
  - `ifmap` (`dnn_acc + 3`)
  - `n_in` (`dnn_acc + 5`)
  - `use_relu` (`dnn_acc + 7`)
- loop output index `o=0..n_out-1`:
  - `b + o` -> register 1
  - `w + wo` (where `wo += n_in`) -> register 2
  - `ofmap + o` -> register 4
  - write register 0 to start

This maps to matrix-vector multiply row-by-row:

- each loop iteration uses one row of `W` and one bias entry
- writes one output activation
- repeating for all `o` builds the full output layer

## 6) SDRAM Layout Expected by Software

`task1/run_nn.c` builds pointers from a flat `nn` base at `0x0a000000`:

- `l1_b`
- `l1_w`
- `l2_b`
- `l2_w`
- `l3_b`
- `l3_w`

So `nn.bin` must be packed in exactly that order as little-endian signed 32-bit Q16 words.

## 7) Practical Parameterization Notes

To keep this design scalable, the layer shape is already software-driven through:

- `length` register (input length per output dot product)
- software loop bound `n_out`
- software-chosen base pointers for `b`, `w`, `ifmap`, `ofmap`

No RTL change is required to switch between layers with different `n_in`/`n_out`, as long as software programs the proper addresses and lengths.
