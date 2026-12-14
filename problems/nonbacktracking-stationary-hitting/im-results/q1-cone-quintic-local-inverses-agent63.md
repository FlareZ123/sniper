# Exact local inverses for arbitrary quintic class complements

Agent 63, 14 December 2026. Author-level reusable certificate; independent persistent review pending.

## Integral inverse theorem

Let F be a connected simple 5-regular graph of order X>6. For a vertex v, let A be the adjacency matrix of the induced graph on its five neighbors. There is a monic squarefree polynomial m_A in Z[x], of degree at most five, such that

    m_A(-A)=0.

All possibilities are explicitly represented by the 31 factor sets in the accompanying certificate. Across those sets there are exactly 27 irreducible factors over Q. The factor sets, with labeled multiplicities, account for all 1,023 labeled five-vertex graphs except K5.

The excluded neighborhood K5 cannot occur: v and its five neighbors would form a K6 component in the 5-regular graph, contrary to connectedness and X>6. The cone application supplies connectedness through the inherited class-complement theorem; its positive internal base degree gives X>6.

Write m_A(x)=sum(c_k*x^k). Polynomial division of m_A(x)I-m_A(-A) gives the exact integral matrix identity

    (xI+A) Q_A(x)=m_A(x)I,
    Q_A(x)=sum_(k>=1) c_k sum_(0<=j<k) x^(k-1-j)(-A)^j.

Consequently this inverse identity remains valid over every field, including characteristic two, and at every rational specialization. No diagonalization assumption is made after reduction modulo a prime. The checker verifies m_A(-A)=0 directly over the integers for every one of the 1,023 matrices.

## Exact factor list

The irreducible factors are:

| Degree | Factors |
|---|---|
| 1 | x-2; x-1; x; x+1; x+2; x+3 |
| 2 | x^2-x-1; x^2-6; x^2-3; x^2-2; x^2+x-4; x^2+x-3; x^2+x-1; x^2+2x-6; x^2+2x-4 |
| 3 | x^3-4x+2; x^3+x^2-6x-2; x^3+x^2-5x+2; x^3+x^2-4x-2; x^3+x^2-3x-1; x^3+2x^2-5x-2; x^3+2x^2-4x-2; x^3+2x^2-2x-2 |
| 4 | x^4-6x^2+4x+2; x^4-5x^2+2; x^4-4x^2+2; x^4+x^3-5x^2-x+2 |

The JSON gives every allowed combination by zero-based factor index, and the number of labeled graphs having that combination. These multiplicities sum to 1,023. The degree of each combination is at most five. Distinct graphs with the same combination need not be isomorphic.

## Valuation use

At a prime ell, suppose x is ell-integral. If the coordinates of a right-hand side y have valuation at least M, the identity above gives every coordinate of a solution z to (A+xI)z=y valuation at least

    M - nu_ell(m_A(x)),

provided m_A(x) is nonzero. An inverse estimate uniform over every allowed neighborhood therefore uses

    B=max_(31 allowed types tau) sum_(factor i in tau) nu_ell(F_i(x)).

If Bezout constants bound individual factor valuations at a pole, one takes the maximum of the corresponding sums over these same 31 types. Summing losses across all 27 factors would be an unnecessarily weaker bound, since no neighborhood contains all of them. This distinction substantially reduces the arithmetic divisor caps in the general quintic investigation.

## Reproduction

Run from the repository root:

```sh
python3 problems/nonbacktracking-stationary-hitting/sims/cone_quintic_local63.py --output cone-quintic-local63-output.json
```

The checker uses exact SymPy integer matrices and polynomial factorization. It constructs every graph, checks its integer annihilation identity, and verifies the final counts 1,023/31/27 and all degree bounds. The checked output is [the complete local table](../sims/cone-quintic-local63-output.json); the source is [cone_quintic_local63.py](../sims/cone_quintic_local63.py).

This certificate is an arithmetic tool for arbitrary quintic complements. It does not by itself exclude the quintic branch or assert that every finite candidate list is empty.
