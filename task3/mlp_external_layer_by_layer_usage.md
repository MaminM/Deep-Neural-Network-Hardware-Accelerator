# Layer-By-Layer External MLP Usage

These wrappers execute the network one layer at a time, in the same module-composition style used in `src`.

Files:

- `task3/mlp_external_layer1.sv` (784 -> 1000 + ReLU)
- `task3/mlp_external_layer2.sv` (1000 -> 1000 + ReLU)
- `task3/mlp_external_layer3.sv` (1000 -> 10, no ReLU)

All three are thin wrappers over `external_fixed_linear_layer` and therefore over `fixed_linear`.

## Execution Model

1. Run `mlp_external_layer1`.
2. Store/output its activations to memory or stream FIFO.
3. Feed those activations into `mlp_external_layer2`.
4. Store/output layer-2 activations.
5. Feed those into `mlp_external_layer3`.

This keeps each hardware block layer-local and parameter-stream-driven.

## External Weights/Biases

Each layer module expects streamed parameter tiles:

- `weight`, `weight_valid`, `weight_ready`
- `bias`, `bias_valid`, `bias_ready`

Your AXI/DDR loader should provide tiles in the layout expected by `fixed_linear` with `WEIGHTS_PRE_TRANSPOSED=1`.

## Why This Matches `src` Better

- Module composition mirrors `fixed_mlp` style.
- Handshake interfaces are local to each layer.
- Layer boundaries are explicit and easy to schedule from software/controller logic.
