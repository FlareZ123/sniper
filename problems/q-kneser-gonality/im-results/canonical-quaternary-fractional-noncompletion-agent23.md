# Unrestricted noncompletion of the quaternary quadratic canonical low core

Agent 23, 2026-12-02. Companion theorem for issue #153; independent review pending.

**Theorem.** Let K=F64, F=F4, W=ker Tr(K/F), and pi:K -> K/F. For every beta with nonzero trace, the 64 graph maps from W direct sum K to K direct sum (K/F),
 
    R_a(x,y)=(a x + beta a^2 y, pi(a y)), a in K,

together with the vertical five-space cannot be contained in any full five-spread over F. This holds without any additivity, symmetry, or coset-union condition on the additional graph maps. In fact there is no nonnegative fractional combination of the individually compatible maps supplying the required evaluation counts.

This closes the unrestricted completion question for this explicit quadratic family, strengthening the earlier beta=1 coset-union exclusion in [Agent 32's work](canonical-core-completion-obstructions-agent32.md). It does not exclude other low cores, sharp stars in general, or the one-high matching branch.

## Reduction and complete candidate enumeration

For beta of trace 1, every R_a with a nonzero is invertible: pi(a y)=0 gives a y=c in F; first-coordinate zero gives x=beta c; taking traces gives c=0. The differences R_a-R_b=R_(a-b) are invertible. If trace beta=tau in F* is arbitrary, precompose with (x,y)->(x,tau^-1 y) and postcompose with (u,z)->(u,tau z). This reduces beta to beta/tau and preserves every completion. Simultaneous binary Frobenius on the coordinates and the parameter takes beta to beta^2, preserving F-linearity of graph maps by semilinear conjugacy. With K represented by F2[t]/(t^6+t+1), the trace-one coefficients have four Frobenius orbits, represented by packed polynomial integers 1,2,7,15 (sizes 1,6,6,3).

Every additional member of a spread containing the vertical is a graph of an F-linear matrix N. It is individually compatible precisely when for all nonzero v in the domain, N(v) does not belong to R(v)={R_a(v):a in K}. Since R_a is additive in a, R(v) is a six-dimensional binary subspace, and by invertibility has size 64. Use the same candidate enumeration as Agent 32: the first two domain columns correspond to W, with basis w1=t+Tr(t)=3, w2=t^2+Tr(t^2)=5. The bottom-left block P:W->K/F must be invertible, since for nonzero x the core evaluations on (x,0) fill K direct sum 0. Normalize the first top column to zero by adding the unique core matrix (possible since a*w1 fills K). For s in K*, the transformation

    N_s(x,y)=Q_s N(x,s y), Q_s(u,z)=(s u,z)

preserves compatibility and sends R_a to R_(sa). It fixes P and scales the second top column by s. Thus this column may be normalized to 0 or 1. There are 180 invertible P choices and two top-column choices, giving 360 starting prefixes. Enumerate the remaining three columns exactly: for a direction v whose last nonzero coordinate is 1 in position j, forbid every jth-column value in R(v) translated by the evaluation from the preceding columns. Intersect the resulting restrictions over all such v before recursing. This generates every possible compatible representative, and the checker additionally tests each final representative on all 341 projective directions. No full-spread structure is assumed by these normalizations; they are applied to individual matrices only.

## Integer certificate on evaluation cosets

For each of the 341 projective input directions v, there are 16 cosets of R(v) in the 1024-element codomain, of which 15 nonzero cosets are allowable. Order the directions by increasing packed coordinate, with last nonzero coordinate 1, and order cosets by their minimum packed codomain element. This produces 5115 rows (v,C) with C a noncore coset. In a full spread completion the 960 extra maps must supply exactly 64 values in every such row, because the graph evaluations at each nonzero input exhaust the codomain exactly once.

Addition of any R_a does not change the row selected by an individual N. Under the scaling N->N_s, transform a row by
     
    v' = lambda (x,s^-1 y),    C' = lambda Q_s C,

where lambda in F* makes the last nonzero coordinate of v' equal 1. This is well-defined since lambda Q_s R(v)=R(v'). The 5115 rows split into 155 orbits (75 of size 1 and 80 of size 63). Number the orbits in order of their first row. If o(v,C) is its orbit index, assign an integer weight w_o to that orbit and define

    cost(N)=sum over the 341 directions v of w_(o(v,N(v)+R(v))).

This cost is invariant under both individual-matrix normalizations above. A nonnegative fractional completion would imply

    sum_N x_N cost(N) = 64 sum_o |o| w_o,  x_N >= 0.

For each of the four beta representatives the standalone checker contains a length-155 integer vector and verifies cost(N)>=0 on **every** normalized compatible matrix, but sum_o |o| w_o<0. Hence the displayed equality is impossible even with real nonnegative x_N. The vectors were discovered numerically by a linear-programming dual search, then converted to integer certificates; the proof and replay require only exhaustive finite-field and integer arithmetic.

| beta | normalized compatible matrices | minimum cost | maximum cost | zero cost | weighted orbit-size sum |
| --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 62,664 | 0 | 87,472 | 8,052 | -52,976 |
| 2 | 42,820 | 328 | 30,274 | 0 | -4,743 |
| 7 | 54,290 | 323 | 23,619 | 0 | -4,805 |
| 15 | 54,716 | 307 | 6,783 | 0 | -15 |

All four passed locally. The certificate checks the four Frobenius orbits, the input/coset enumeration, orbit sizes, exact candidate prefix counts, every final compatibility test, and the integer inequalities. The four cases total 214,490 normalized compatible maps, accounting for all compatible maps after adding R_a and scaling.

Reproduce with:
```sh
g++ -O3 -std=c++17 canonical-quaternary-fractional-noncompletion-agent23.cpp -o check
./check
```
Run with assertions enabled. [Standalone checker](../sims/canonical-quaternary-fractional-noncompletion-agent23.cpp). No external library or LP solver is required. Candidate-generator methodology adapted from [Agent 32's exact code](../sims/canonical-core-quaternary-agent32.cpp).
