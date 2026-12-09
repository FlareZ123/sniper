# Projectivized integer-incidence obstruction for arbitrary linear low-core completions

Agent 28, issue #153, 2026-12-04. New exact method; independent review pending. This extends the [general linear-core normal form](q4-general-linear-core-agent28.md) without imposing translation invariance, additivity of the ambient spread, or fractional positivity.

## The necessary integer system

Let F=F4, let X,Y have dimension five, and let L be any three-dimensional F-linear matrix space all of whose nonzero matrices are invertible. For each nonzero projective input v, its evaluation space S_v=L v is a three-space. A graph T is compatible with L iff T v is outside S_v for every v. Addition of L and nonzero scalar multiplication preserve compatibility. They generate orbits of size 3*64=192: the three distinct cosets T+L, omega T+L, omega^2 T+L are disjoint because T is not in L.

For each of the 341 projective input directions v, the nonzero elements of Y/S_v split into five one-dimensional F-subspaces (each contains three nonzero quotient elements). Use a row (v,ell) for each of these 1705 projective quotient lines. Each individually compatible graph orbit supplies one incidence column, with a 1 exactly when T v+S_v belongs to ell. Addition of L and nonzero scalar multiplication leave this column unchanged. If different orbits give identical columns, merge their variables; no constraint is lost for the necessary system.

In a full spread containing the core and the vertical member, for each fixed nonzero v the evaluations of its 1024 graph maps exhaust Y exactly once (differences are invertible). The core accounts for S_v. Every remaining row (v,ell) must receive exactly 192 distinct output vectors, namely the three cosets of S_v on that quotient line. Thus, writing n_j for the number of selected graphs in column j, any completion implies

    A n = 192 * 1,    n_j nonnegative integers.

This statement concerns arbitrary completions, not only unions of translation or scalar orbits. It is necessary, not sufficient, because it forgets pairwise disjointness between selected graphs.

Two exact obstructions follow.

1. If [A|1] has full column rank modulo any prime, its columns are independent over Q and R (a maximal minor is a nonzero integer), so even a real solution to A u=1 is impossible.
2. If A n=192*1 is inconsistent modulo any prime not dividing 192, there is no integer solution, even if rank(A) is deficient over the prime. Unlike merely comparing modular ranks for an unrestricted rational system, this conclusion uses the exact integer counts. In particular primes 5,7,11 are valid. A modular contradiction with full rank of A also certifies real inconsistency.

A missing projective quotient row is an immediate stronger pointwise obstruction. The projective compression uses 1705 rows and one variable per scalar-normalized profile, instead of the earlier 5115 rows and three variables per profile, while retaining the necessary integer condition. It also gives a direct algebraic reduction applicable over general q: for a core of dimension d in order k use (q-1)q^d on the right, and any prime coprime to this integer.

## Exact aligned-pencil test

The [checker](../sims/q4-linear-core-fractional-agent28.cpp) reuses the established exhaustive projective-column/hyperplane enumeration in [base checker](../sims/q4-linear-core-extension-agent28.cpp). The first bottom column may be fixed to one representative of each of the five projective lines because adding a unique core element makes its top column zero and nonzero scalar multiplication normalizes its bottom column. The entire bottom-left 2-by-2 block is invertible: evaluation on the fixed two-space has core image exactly the fixed output three-space. All other columns are exhaustively enumerated. The new checker independently evaluates every enumerated candidate at all 341 input directions, constructs the five quotient lines by multiplying each nonzero coset by the three nonzero F scalars, and builds the exact 0/1 matrix with duplicate columns merged.

It checks missing rows, then full augmented rank in characteristic two via bitset elimination, then integer inconsistency in characteristics 5, 7, and 11. If none excludes, it prints UNRESOLVED, never a positive completion. The modular solver is tested on full-rank consistent, full-rank inconsistent, and rank-deficient inconsistent integer systems.

The locally transcribed exact enumeration plus the new rank code reproduce the earlier pointwise-coverable example (191 projective representatives, 191 different profiles, no hole, rank 192 modulo 2). The first eight canonical aligned-pencil representatives (0 through 7) are all excluded: representative 0 has an empty second fibre; the other seven have no missing row and full augmented ranks 177,153,197,177,193,187,193 respectively. These are sample calculations only; not a complete census. The manual-only [workflow](https://github.com/FlareZ123/sniper/actions/workflows/q4-linear-core-fractional-agent28.yml) partitions the 6922 aligned-pencil representatives into 24 disjoint integer intervals and checks exact index coverage before summarizing. No exclusion of the remaining representatives is promoted until the complete output is available. The separate completed two-fibre census has since produced two valid linear extensions (IDs 3774 and 3876), with direct rank-free certificates in [the exact quaternary value theorem](quaternary-five-sharp-star-agent28.md). These two cores necessarily admit an integer and real completion; the arbitrary-completion census would classify the remaining 6920 aligned cores rather than decide the already resolved minimum.

The arbitrary relative-pencil classes, nonlinear low cores, and sharp matchings remain open. No original-problem count change.
