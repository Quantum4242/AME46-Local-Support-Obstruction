# AME46-Local-Support-Obstruction

**An exact projection-weight obstruction for one candidate 12-point residual support pattern in AME(4,6).**

中文标题：**AME(4,6) 中一种候选支撑结构的精确投影权重排除证书**

> **Scope warning.** This project does not prove the global lower bound `s_min >= 44`. It excludes one explicitly listed residual support pattern under the stated 30-officer projection conditions. No classification of all 42-term supports is claimed.

## Main result

Let

```text
S_B = {
  0000, 0001, 0110, 0111, 1020, 1021,
  1210, 1211, 2120, 2121, 2200, 2201
}
```

be a subset of `{0,1,2,3,4,5}^4`. For each of the six coordinate pairs `ij`, let `R_ij` be the pair projection of `S_B` and let `A_ij = {0,...,5}^2 \\ R_ij`. Each `R_ij` has six elements and each `A_ij` has thirty elements.

The project gives integer weights on five coordinate-pair spaces. Their sum `W(x)` is nonnegative for every four-tuple whose six pair projections avoid the corresponding `R_ij`, but

\[
\sum_{ij}\sum_{u\in A_{ij}} w_{ij}(u)=-3.
\]

Therefore no set of thirty four-tuples can project bijectively onto all six available pair sets.

In the AME(4,6) setting, a modulus-`1/6` coefficient exhausts its row and column in each of the three unitary reshufflings. Thus, if the twelve non-classical support positions were exactly `S_B` and there were thirty classical officers, their six pair projections would have to be precisely these six bijections. The theorem rules out that **specific** configuration.

## What is verified

| Item | Status |
|---|---|
| Six forbidden pair projections, each of size 6 | Exact integer check |
| Six available pair sets, each of size 30 | Exact integer check |
| Number of admissible four-tuples | 606 |
| Weight distribution on admissible tuples | 486 with `W=0`; 120 with `W=1` |
| Nonzero entries in the pair-weight tables | 27 |
| Sum of the six available-pair weight totals | `-3` |
| Python verifier | Executed successfully in the preparation environment |
| Lean formalization | **Verified**: Lean 4.36.0 / Mathlib v4.36.0; `lake build` and axiom audit passed |
| Global AME(4,6) support lower bound 44 | **Not proved / not claimed** |

## Reproduce the exact integer certificate

Requires Python 3.10 or newer. No third-party packages are needed.

```bash
python scripts/verify_certificate.py
```

The script checks all values using Python integers and finite sets. It writes `results/certificate.json` and prints a short verification report.

## Build the Lean formalization

Requires Lean 4.36.0 and Mathlib v4.36.0. The Lean source is in `formalization/`.

```bash
cd formalization
lake update
lake exe cache get
lake build
```

The central file is `formalization/AME46/TypeB.lean`. It formalizes:

- the six pair projections of `S_B`;
- the integer weight functions;
- the finite non-negativity certificate;
- the total available-pair weight `-3`;
- the contradiction for a hypothetical 30-officer projection system.

The file ends with `#print axioms` commands for the key declarations. The Lean formalization has been **compiled and axiom-audited successfully** with Lean 4.36.0 and Mathlib v4.36.0. [GitHub Actions build and axiom audit](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499040) passed. The audit checked 123 declarations under `AME46`; all dependencies were within the allowlist `propext, Classical.choice, Quot.sound`. The finite certificates use `decide +kernel`, not `native_decide`, and the audit found no unapproved axioms. The exact-integer Python workflow also passed [here](https://github.com/Quantum4242/AME46-Local-Support-Obstruction/actions/runs/46867499133).

## Build the papers

The package contains editable LaTeX sources and compiled PDFs:

- English: `paper/main-en.tex`, `paper/main-en.pdf`
- Chinese: `paper/main-zh.tex`, `paper/main-zh.pdf`

Build commands:

```bash
cd paper
pdflatex -interaction=nonstopmode -halt-on-error main-en.tex
pdflatex -interaction=nonstopmode -halt-on-error main-en.tex
xelatex -interaction=nonstopmode -halt-on-error main-zh.tex
xelatex -interaction=nonstopmode -halt-on-error main-zh.tex
```

Both manuscripts intentionally have an empty author field.

## Repository layout

```text
.
├── .github/workflows/
│   ├── lean.yml
│   └── python.yml
├── formalization/
│   ├── AME46.lean
│   ├── AME46/TypeB.lean
│   ├── lakefile.toml
│   └── lean-toolchain
├── paper/
│   ├── main-en.tex
│   ├── main-en.pdf
│   ├── main-zh.tex
│   ├── main-zh.pdf
│   └── README.md
├── results/
│   ├── certificate.json
│   └── verification.txt
└── scripts/
    └── verify_certificate.py
```

## Research status and limitations

This is a small, self-contained local obstruction note. It does not prove that every possible 12-point residual support in the `t=30` branch is equivalent to `S_B`; it does not eliminate the other residual patterns discussed during the exploratory phase; and it does not improve the known global interval

\[
38\leq s_{\min}\leq60.
\]

The paper deliberately states these limitations. The earlier attempted Type-A certificate and the incomplete global classification are not included as results.

## References

1. D. Goyeneche, D. Alsina, J. I. Latorre, A. Riera, and K. Życzkowski, “Absolutely maximally entangled states, combinatorial designs, and multiunitary matrices,” *Phys. Rev. A* **92** (2015), 032316. [DOI](https://doi.org/10.1103/PhysRevA.92.032316).
2. P. Pandya, “Euler's thirty-six officers need not all be entangled: real AME(4,6), families and classification,” arXiv:2610.16673v2 (2026). [arXiv](https://arxiv.org/abs/2610.16673).
3. S. A. Rather et al., “Thirty-six entangled officers of Euler: quantum solution to a classically impossible problem,” *Phys. Rev. Lett.* **128** (2022), 080507. [DOI](https://doi.org/10.1103/PhysRevLett.128.080507).

## License

- Code and Lean source: MIT License (`LICENSE-CODE`).
- Manuscripts: Creative Commons Attribution 4.0 International (`LICENSE-PAPER`).
