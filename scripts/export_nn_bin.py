#!/usr/bin/env python3
"""Export trained MLP parameters to an SDRAM binary.

Output layout is always interleaved per layer:
    [b1][W1][b2][W2]...[bN][WN]

Defaults match task1/run_nn.c:
    layer sizes: 784,1000,1000,10
    Q format: signed Q16 stored in little-endian int32 words
"""

from __future__ import annotations

import argparse
from pathlib import Path
import re
import sys

import numpy as np

I32_MIN = np.iinfo(np.int32).min
I32_MAX = np.iinfo(np.int32).max


def to_fixed_i32(values: np.ndarray, frac_bits: int) -> np.ndarray:
    scale = 1 << frac_bits
    scaled = np.rint(values.astype(np.float64) * scale)
    clipped = np.clip(scaled, I32_MIN, I32_MAX)
    # Explicit little-endian int32 for portability.
    return clipped.astype("<i4")


def find_key(keys: list[str], patterns: list[str]) -> str:
    for pat in patterns:
        for key in keys:
            if re.search(pat, key):
                return key
    raise KeyError(f"No key matched patterns: {patterns}")


def parse_csv_ints(csv_text: str) -> list[int]:
    parts = [p.strip() for p in csv_text.split(",") if p.strip()]
    if len(parts) < 2:
        raise ValueError("--layer-sizes must contain at least input and one output size")
    return [int(p) for p in parts]


def parse_csv_strings(csv_text: str) -> list[str]:
    return [p.strip() for p in csv_text.split(",") if p.strip()]


def expected_word_count(layer_sizes: list[int]) -> int:
    n_layers = len(layer_sizes) - 1
    total = 0
    for i in range(n_layers):
        n_in = layer_sizes[i]
        n_out = layer_sizes[i + 1]
        total += n_out
        total += n_out * n_in
    return total


def resolve_layer_tags(n_layers: int, layer_tags_csv: str | None) -> list[str]:
    if layer_tags_csv is None:
        return [f"l{i + 1}" for i in range(n_layers)]
    tags = parse_csv_strings(layer_tags_csv)
    if len(tags) != n_layers:
        raise ValueError(f"--layer-tags count {len(tags)} must equal number of layers {n_layers}")
    return tags


def load_layer_params(npz_path: Path, layer_sizes: list[int], layer_tags: list[str]) -> list[tuple[np.ndarray, np.ndarray, str, str]]:
    data = np.load(npz_path)
    keys = list(data.keys())

    params: list[tuple[np.ndarray, np.ndarray, str, str]] = []
    n_layers = len(layer_sizes) - 1

    # Chainer serializers commonly produce keys like "predictor/l1/W" and "predictor/l1/b".
    for i in range(n_layers):
        n_in = layer_sizes[i]
        n_out = layer_sizes[i + 1]
        tag = layer_tags[i]
        one_based = i + 1

        w_key = find_key(keys, [rf"(^|/){re.escape(tag)}/W$", rf"(^|/){one_based}/W$"])
        b_key = find_key(keys, [rf"(^|/){re.escape(tag)}/b$", rf"(^|/){one_based}/b$"])

        w = np.asarray(data[w_key])
        b = np.asarray(data[b_key])

        if w.shape != (n_out, n_in):
            raise ValueError(f"{tag}_w shape {w.shape} != {(n_out, n_in)}")
        if b.shape != (n_out,):
            raise ValueError(f"{tag}_b shape {b.shape} != {(n_out,)}")

        params.append((b, w, b_key, w_key))

    return params


def export_nn_bin(npz_path: Path, out_path: Path, layer_sizes: list[int], layer_tags: list[str], frac_bits: int) -> None:
    params = load_layer_params(npz_path, layer_sizes, layer_tags)

    packed_parts: list[np.ndarray] = []
    for b, w, _, _ in params:
        packed_parts.append(to_fixed_i32(b, frac_bits).ravel())
        packed_parts.append(to_fixed_i32(w, frac_bits).ravel())

    packed = np.concatenate(packed_parts)

    expected_words = expected_word_count(layer_sizes)
    if packed.size != expected_words:
        raise RuntimeError(f"Packed words {packed.size} != expected {expected_words}")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    packed.astype("<i4").tofile(out_path)

    print(f"Wrote {out_path}")
    print(f"Layer sizes: {','.join(str(v) for v in layer_sizes)}")
    print(f"Layer tags: {','.join(layer_tags)}")
    print(f"Q format: Q{frac_bits}")
    print(f"Words: {packed.size}")
    print(f"Bytes: {packed.size * 4}")
    for i, (_, _, b_key, w_key) in enumerate(params, start=1):
        print(f"Layer {i}: b={b_key}, W={w_key}")


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Export Chainer MLP parameters to SDRAM nn.bin")
    parser.add_argument("--npz", required=True, type=Path, help="Input model npz (e.g. cpen311_trained_nn.npz)")
    parser.add_argument("--out", default=Path("data/nn.bin"), type=Path, help="Output nn.bin path")
    parser.add_argument(
        "--layer-sizes",
        default="784,1000,1000,10",
        help="Comma-separated network sizes (input and each layer output), e.g. 784,1000,1000,10",
    )
    parser.add_argument(
        "--layer-tags",
        default=None,
        help="Optional comma-separated parameter tags in npz (default: l1,l2,...), e.g. l1,l2,l3",
    )
    parser.add_argument(
        "--frac-bits",
        default=16,
        type=int,
        help="Number of fractional bits for signed fixed-point export (default: 16)",
    )
    args = parser.parse_args(argv)

    layer_sizes = parse_csv_ints(args.layer_sizes)
    n_layers = len(layer_sizes) - 1
    layer_tags = resolve_layer_tags(n_layers, args.layer_tags)
    if args.frac_bits < 0 or args.frac_bits > 30:
        raise ValueError("--frac-bits must be in [0, 30]")

    export_nn_bin(args.npz, args.out, layer_sizes, layer_tags, args.frac_bits)
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
