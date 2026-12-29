# Explicit algorithms for the Jacobi continued fraction of a Mahler transform

**Guo-Niu Han**, December 29, 2026

**Status: draft (December 2026).** The proofs have not yet been fully checked by the
author; this will be done before journal submission. The paper was assembled from
unpublished notes of the author with the help of the AI assistant Claude (see the
section "Use of AI" of the paper).

## Abstract

Let P(x) be a polynomial of degree less than d with constant term 1. Badziahin
[Acta Arith. 188 (2019), 53–81] found, for every d, relations between the partial
quotients of the continued fraction of the Mahler function x^{-1} ∏_{t≥0} P(x^{-d^t}),
and solved them for d = 2 and d = 3. We solve these relations for every d and over
every field, in the more general setting of the *Mahler transform* J(x) = P(x) J̄(x^d)
of a power series J̄(x) whose Jacobi continued fraction is known. The solution is an
explicit algorithm, based on the Euclidean algorithm, which also decides whether the
Jacobi continued fraction of J(x) exists. For Mahler functions, this extends to all d
and all fields Badziahin's criterion for being badly approximable. We also prove a
transfer theorem that gives closed formulas for every d-th shifted convergent of J(x).

## Files

| file | content |
|---|---|
| [`m8algo.pdf`](m8algo.pdf) | the paper (32 pages) |
| [`m8algo.tex`](m8algo.tex) | its LaTeX source (standalone: standard packages, bibliography included) |
| [`n4algoI_small.sage`](n4algoI_small.sage) | Algorithm I (Appendix A of the paper) |
| [`n2algoII_small.sage`](n2algoII_small.sage) | Algorithm II (Appendix B) |
| [`n3algoII_monic.sage`](n3algoII_monic.sage) | Algorithm II in the monic normalization (Appendix C) |
| [`n4algoI_small.out`](n4algoI_small.out), [`n2algoII_small.out`](n2algoII_small.out), [`n3algoII_monic.out`](n3algoII_monic.out) | their outputs |

## The programs

**The proofs of the paper do not use any computation.** The three programs are the
ones printed in Appendices A, B and C, line by line. They take d as input (the line
`d=3` at the top) and print the recurrence formulas of one block for this d. They
were tested with SageMath 10.10; each run takes a few seconds.

```
sage n4algoI_small.sage      # Algorithm I   (edit the line d=3 to change d)
sage n2algoII_small.sage     # Algorithm II
sage n3algoII_monic.sage     # Algorithm II, monic normalization
```

The `.out` files contain the outputs for d = 2, 3, 4 (and d = 5 for Algorithm I), one
after the other. The outputs printed in the appendices are those for d = 2, 3
(Appendix A) and d = 2, 3, 4 (Appendices B and C); in Appendix B, `U` and `V`
abbreviate `u4k` and `v4k`. For Algorithm I, the greedy elimination is not proved to
succeed for every d; the outputs show that it does for d ≤ 5, as stated in Section 4.

## License and citation

The programs are released under the MIT License (see [`LICENSE`](LICENSE)). The paper
(`m8algo.tex`, `m8algo.pdf`) is not covered by this license: © 2026 Guo-Niu Han, all
rights reserved.

If you use the programs, please cite the paper: G.-N. Han, *Explicit algorithms for the
Jacobi continued fraction of a Mahler transform*, preprint, 2026.
