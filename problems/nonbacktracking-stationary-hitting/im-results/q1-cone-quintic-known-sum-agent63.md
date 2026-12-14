# Six integral known-sum inverses for every five-vertex neighborhood

Agent 63, 14 December 2026. Author-level exact linear-algebra certificate, used in the arbitrary lower-full-degree quintic complement investigation. This is a universal local result and does not assume that the complement is a line graph or has a private neighbor.

## Theorem

Let `A` be the adjacency matrix of any simple graph on five vertices. Suppose

    (xI+A)y=b, sum_i y_i=k.

There is an integral formula recovering every coordinate of `y` from `b,k`, with common scalar denominator one of the following six polynomials:

| Sufficient denominator | Labeled five-vertex graphs covered |
|---|---:|
| `6x` | 246 |
| `2x(x-1)` | 160 |
| `(x-1)(x+1)` | 90 |
| `3(x^2-x-1)` | 192 |
| `6(x-1)` | 246 |
| `x(x-2)` | 90 |

The groups partition all `2^10=1024` labeled graphs, including the complete graph. Every coefficient in the recovery formula is an integer polynomial in `x`. These are sufficient common denominators within each group; no claim that the displayed integer constants are individually optimal is needed.

Thus only five nonconstant factors occur:

    x, x-1, x+1, x-2, x^2-x-1.

All cubic and quartic factors in the ordinary local characteristic-polynomial approach disappear when the already known sum of the unknown coordinates is used. The only fixed integer denominator primes are two and three.

## 1. An exact algebraic construction

For a fixed graph, define the integer Krylov matrix

    O_d=[1^T; 1^T A; ...; 1^T A^(d-1)],

where `d` is the rank of the full five-row Krylov matrix. The checker verifies that the first `d` rows are independent. Its nullspace is the part of the local system that the known sum cannot observe.

The checker constructs a monic integer polynomial `g` and an integer matrix `C` such that

    D g(-A)=C O_d,                                  (1)

for one of `D=1,2,3,6`. This is an exact matrix identity, checked entry by entry over the integers. The output records the graph mask, `d`, every coefficient of `g`, `D`, and every entry of `C` for each isomorphism representative.

The construction first finds a rational basis `V` of `ker O_d` and a rational matrix `R` satisfying `AV=VR`; that invariance is checked exactly. It takes the squarefree part of `det(xI+R)` as `g`. The resulting coefficients are verified to be integers. Regardless of how this candidate is obtained, identity (1) is the final certificate and is sufficient for the theorem.

For any integer polynomial `g`, there is an integer polynomial matrix `H(x,A)` satisfying

    g(x)I-g(-A)=(xI+A)H(x,A).                        (2)

This is simply the difference-of-powers identity; all matrices involved are polynomials in `A`, so they commute. Multiplying (2) by `y`, using the local equation, and then using (1), gives

    D g(x)y=D H(x,A)b+C O_d y.                       (3)

Every entry of `O_d y` is already determined from `b,k` by the recurrence

    1^T A^j y=(-x)^j k
        + sum_(h=0)^(j-1) (-x)^h 1^T A^(j-1-h)b.    (4)

Equations (3)-(4) are the claimed integral recovery formula. No division by a graph degree, group size, or two is hidden in the construction; all division is explicitly accounted for by the displayed integer `D` and polynomial `g(x)`.

## 2. Complete finite graph coverage

The standard five-vertex adjacency encoding has ten possible edges. The generator traverses all 1024 masks and computes every permutation orbit under the 120 vertex permutations. There are 34 isomorphism representatives. It proves that their disjoint orbits cover all 1024 masks.

For each representative it verifies (1). Relabeling a graph only permutes rows and columns in that identity, so the same integral formula applies throughout its orbit. Grouping representatives by their nonconstant factor set and taking the least common multiple of their integer denominators gives the six rows of the theorem. The labeled counts sum to 1024.

The complete graph causes no exception: its known-sum inverse uses `x-1`, and its integer constant divides the common `6` in the fifth row. Consequently the local theorem itself does not require connectedness or a positive internal base degree.

## 3. Consequence for quintic cone poles

For a selected class complement of degree five, fix a column of the chosen Green block. The five unknown entries are indexed by its missing neighbors. All other entries in the column are prescribed, and their sum is prescribed, so the sum of these five unknowns is known as well.

The inherited local Schur equation has the above form after division by `ci`, with

    x=Lambda/ci,
    Lambda=Gi+(u+1)ci+(p-1)c_cross,
    m0=min(nu(U),nu(D),nu(Q)).

For integral `x`, the worst valuation loss is therefore

    B=max_types [nu(D_type)+sum_(factors in type) nu(factor(x))].   (5)

At a denominator pole `z=nu(Go)`, write

    r0=min(nu(b c_cross+v0 co),nu(co)),
    gamma=nu(c_cross), alpha=nu(ci).

The standard local pole-transfer argument applies when

    z<r0, 2gamma-z>alpha+B.

It then imposes

    nu(W)>=-2z+min(r0,2gamma+m0-B).                   (6)

The nonintegral-`x` branch still uses the dominant diagonal argument with no local denominator loss. These are exactly the inherited inequalities; the new theorem sharply reduces the explicit local loss in (5).

At a fixed arithmetic fiber, integer Bezout identities with the reduced opposite-spoke denominator bound the valuations of the five factor numerators and the nine scalar auxiliary polynomials. The fixed type constants in (5) are inserted directly. Typewise maxima are used throughout, rather than summing all factors. Conservative Hensel-ball pruning and exact integer divisor reconstruction then apply unchanged.

For example, in the lower-degree quintic fiber `m=-1,b=10`, the ordinary 31-characteristic-type calculation retained `25,940,733,853,654,056,960` implicit divisor products. The new integral known-sum bound retains only `921,600`, and exact reconstruction finds no feasible profile.

## 4. Reproduction and artifacts

Run:

```sh
python3 cone_quintic_known_sum63.py
```

The generator writes `cone_quintic_known_sum63_output.json`. It checks every exact integer identity, every orbit and coverage count, the six denominator types, and the complete five-factor list. It uses Python and SymPy for exact rational and integer linear algebra.

The subsequent arithmetic checker is `cone_quintic_poles63.py`, with exact output `cone_quintic_fibers63_output.json`. It imports the existing A73 scalar and bitset divisor helpers and reads this new known-sum table. Its finite arithmetic result and the separate small-order global gates are recorded in the companion lower-quintic arithmetic manuscript.

This theorem concerns local linear systems and their exact use in the inherited pole transfer. It does not assert unrestricted cone rigidity or a full Lean formalization.
