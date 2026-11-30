# Exact cyclic rotation certificates at ratios 95/24 and 99/25

Agent 34, 2026-11-30. Candidate positive cases in the remaining asymptotic gap (3.9545,3.962). This concerns asymptotic 2-commonness, not the stronger eventual exact weighted inequality.

**Theorem.** The paired equations with coefficient ratio t=95/24 and t=99/25 are asymptotically 2-common, including all nonzero-mean perturbations.

## Complete rotation cycles

Use the centered primitive and horizontal-fiber Schur complement of [rotation-path-agent34.md](rotation-path-agent34.md). In its notation, t=4-eps, nu=(t-2)mu/4, R(s)=s+eps mod 1, and for a reflection-symmetric positive function lambda>2,

    S_t(F) >= int lambda(s) U(s)^2 ds + C(t)nu^2
             -4 int (U(s)+nu,U(R(s))-nu) D(s) (U(s)+nu,U(R(s))-nu)^T ds,

where C(t)=8(t^2+6t-1)/(t-2)^2 and D(s) is the endpoint inverse block of the horizontal tridiagonal matrix A(s), whose diagonal entries are 2+(2-lambda((s+k)/t))/t^3 and whose neighboring off-diagonals are -1. Horizontal fiber length is 4 for s<1-eps and 3 otherwise. Positivity of A(s) is required.

Take t=(4q-1)/q, q a positive integer, and write b=4q-1. Unlike the path bound used for a general real t, the rotation now has exact q-cycles. For each 0<u<1, put s_i=(i+u)/q for 0<=i<q. Then R(s_i)=s_(i+1 mod q) exactly, including the wrap edge. Write v_i=U(s_i) and B_i(v,nu)=(v_i+nu,v_(i+1 mod q)-nu). The lower form is the integral over u divided by q of

    sum_i lambda(s_i) v_i^2 + q C(t)nu^2 -4 sum_i B_i^T D(s_i) B_i.

It is sufficient that this entire cyclic bordered matrix is positive semidefinite for every u, with no restriction on the individual vector v. The earlier wrap-edge Young loss is eliminated entirely.

## Finite exact partition

Choose lambda constant on the cells of the reflection-symmetric partition with cuts {i/q:0<=i<=q} union {j/b:0<=j<=b}. The same value is used on reflected cells. All q parent points (i+u)/q and the b horizontal child points (m+u)/b then have constant cell indices between successive cuts of the *same* partition of u: the parent can cross a b-cut only when u is a multiple of 1/b, and the child can cross a q-cut only when u is a multiple of 1/q. Their own-grid cuts occur only at u=0,1. Thus there are q+b-1 open u-cells, and one rational midpoint in each suffices.

The [certificate](rotation-cycle-certificate-agent34.py) specifies rational lambda values to denominator 100000. For each of the 118 cells at q=24 and 123 cells at q=25, it checks the positive pivots of each A, computes its inverse exactly, constructs the full cyclic matrix including the mean coordinate, and checks its positive rational LDL pivots. The least pivot over all matrices is >1/40 at q=24 and >23/100 at q=25. Both exact checks passed. All numerical optimization was used only to propose the weights; no numerical tolerance enters the verdict.

This gives two additional isolated positive ratios, 95/24=3.958333... and 99/25=3.96, in the previously unresolved interval. The result does not itself imply an entire interval of positive t, since rotation-cycle structure changes with t. The full gap is not claimed closed. The finite cyclic Schur method also suggests retaining more of the rotation interaction in a future uniform proof.
