#!/usr/bin/env python3
"""Exact integer verification for the Type-B local projection obstruction.

Only the Python standard library is used.  All calculations are over integers
and finite sets; no floating-point arithmetic is used.
"""
from __future__ import annotations

from collections import Counter
from itertools import combinations, product
import json
from pathlib import Path

SYMBOLS = range(6)
COORDINATE_PAIRS = tuple(combinations(range(4), 2))

# The 12-point support pattern S_B, written as four-tuples over {0,...,5}.
S_B = (
    (0, 0, 0, 0), (0, 0, 0, 1),
    (0, 1, 1, 0), (0, 1, 1, 1),
    (1, 0, 2, 0), (1, 0, 2, 1),
    (1, 2, 1, 0), (1, 2, 1, 1),
    (2, 1, 2, 0), (2, 1, 2, 1),
    (2, 2, 0, 0), (2, 2, 0, 1),
)


def w12(a: int, b: int) -> int:
    if a >= 3 and 3 <= b <= 4:
        return 1
    if a <= 2 and b == 5:
        return -1
    return 0


def w13(a: int, c: int) -> int:
    return int((a, c) in {(0, 2), (1, 0), (2, 1)})


def w23(b: int, c: int) -> int:
    if 3 <= b <= 4 and c <= 2:
        return -1
    if b == 5 and c >= 3:
        return 1
    return 0


def w24(b: int, d: int) -> int:
    return -1 if b >= 3 and d == 0 else 0


def w34(c: int, d: int) -> int:
    return -1 if c >= 3 and d == 1 else 0


WEIGHTS = {
    (0, 1): w12,
    (0, 2): w13,
    (1, 2): w23,
    (1, 3): w24,
    (2, 3): w34,
}


def projection(x: tuple[int, ...], pair: tuple[int, int]) -> tuple[int, int]:
    i, j = pair
    return (x[i], x[j])


FORBIDDEN = {
    pair: {projection(x, pair) for x in S_B}
    for pair in COORDINATE_PAIRS
}
AVAILABLE = {
    pair: set(product(SYMBOLS, repeat=2)) - FORBIDDEN[pair]
    for pair in COORDINATE_PAIRS
}


def admissible(x: tuple[int, ...]) -> bool:
    return all(projection(x, pair) in AVAILABLE[pair]
               for pair in COORDINATE_PAIRS)


def W(x: tuple[int, ...]) -> int:
    return sum(fn(*projection(x, pair)) for pair, fn in WEIGHTS.items())


def main() -> None:
    assert len(S_B) == 12
    assert len(set(S_B)) == 12

    projection_table = {}
    for pair in COORDINATE_PAIRS:
        forbidden = FORBIDDEN[pair]
        assert len(forbidden) == 6, (pair, forbidden)
        assert len(AVAILABLE[pair]) == 30
        projection_table[f"{pair[0]+1}{pair[1]+1}"] = {
            "forbidden": [list(p) for p in sorted(forbidden)],
            "forbidden_count": len(forbidden),
            "available_count": len(AVAILABLE[pair]),
        }

    candidates = [x for x in product(SYMBOLS, repeat=4) if admissible(x)]
    distribution = Counter(W(x) for x in candidates)
    assert len(candidates) == 606
    assert distribution == Counter({0: 486, 1: 120})
    assert all(W(x) >= 0 for x in candidates)

    pair_weight_sums = {}
    nonzero_weight_entries = 0
    for pair, fn in WEIGHTS.items():
        vals = [fn(*z) for z in AVAILABLE[pair]]
        pair_weight_sums[f"{pair[0]+1}{pair[1]+1}"] = sum(vals)
        nonzero_weight_entries += sum(v != 0 for v in vals)
    pair_weight_sums["14"] = 0
    assert pair_weight_sums == {
        "12": 3, "13": 3, "14": 0, "23": -3, "24": -3, "34": -3
    }
    assert sum(pair_weight_sums.values()) == -3
    assert nonzero_weight_entries == 27

    # Independent identity: summing W over all admissible quadruples gives 120.
    # This is not the contradiction itself; it is an additional checksum.
    assert sum(W(x) for x in candidates) == 120

    report = {
        "support_pattern": [list(x) for x in S_B],
        "support_size": len(S_B),
        "projection_table": projection_table,
        "candidate_count": len(candidates),
        "candidate_weight_distribution": {
            str(k): distribution[k] for k in sorted(distribution)
        },
        "candidate_weight_min": min(W(x) for x in candidates),
        "candidate_weight_max": max(W(x) for x in candidates),
        "candidate_weight_sum": sum(W(x) for x in candidates),
        "pair_weight_sums": pair_weight_sums,
        "nonzero_weight_entries": nonzero_weight_entries,
        "officer_projection_total": -3,
        "conclusion": "No 30-tuple family can project bijectively onto all six available pair sets.",
    }

    out = Path(__file__).resolve().parents[1] / "results" / "certificate.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")

    print("Type-B exact integer certificate: PASS")
    print(f"support size: {len(S_B)}")
    print("forbidden projection sizes: 6, 6, 6, 6, 6, 6")
    print("available projection sizes: 30, 30, 30, 30, 30, 30")
    print(f"admissible quadruples: {len(candidates)}")
    print(f"W distribution: {dict(sorted(distribution.items()))}")
    print(f"nonzero weight entries: {nonzero_weight_entries}")
    print(f"pair weight sums: {pair_weight_sums}")
    print("total pair weight: -3")
    print("No floating-point operations were used.")
    print(f"wrote {out.relative_to(out.parents[1])}")


if __name__ == "__main__":
    main()
