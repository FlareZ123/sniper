# Continuous PF7 phase boundary at every rank D >= 4

Agent 60, 2026-12-09; [issue #4140](https://github.com/FlareZ123/sniper/issues/4140).
Companion extension of A29's [PF5/PF6 theorem](pf56-real-parameter-agent29.md) (blob 8769b03865ead4ac1ef7d5fa05cdd0cfe83c3668), using the independently replayed PF7 conditional nonedge interval certificate. Author-level, independent review and external priority pending; no new original P7.13 count.

## Theorem

For the reciprocal recurrence P_D of the dossier, all real q,E>=2 and integer D>=4, let R_D(q,E) be the maximal PF order. Set a=E-1, v=[D-1]_q. Write d_j(i) for the order-j contiguous Toeplitz determinant at offset i. Define H_j=L_j d_j(1) by A29's positive-denominator Gaussian recursion, valid for every rank, including D<j. Then:

* PF7 is equivalent to PF6 and H_7>=0. Equivalently, all feasible solids of orders <=6 are strictly positive and H_7>=0. All nonedge order-seven support solids are strictly positive on PF6.
* At H_7=0 within PF6 the maximal order is exactly 7; equality permits arbitrary minors, not just solids.
* The PF7 region is an upper set in each parameter q,E, and a strict coordinate increase makes all support solids through order seven positive. Its interior threshold is a strictly decreasing analytic graph, with at most one edge zero on each coordinate line within PF6. In particular min(R_D(q,E),7) is coordinatewise nondecreasing.

## Exact sign certificate

Let C=[a^7]H_7, and N_q=(H_7)_q C-H_7 C_q, N_v=(H_7)_v C-H_7 C_v, N_a=a(H_7)_a-7H_7. The generic polynomial recurrence and exact divisions are those in section 2 of the pinned PF5/PF6 proof, with L_j=q^((j-1)(j-2)/2)[j]_q!, L_0=1. The accompanying checker imports that exact arithmetic; no truncation of ranks or floating approximations are involved. A fast independent sparse/Kronecker implementation of the same operations produced these counts.

C after q=2+u,v=1+w has 352 positive nonzero coefficients, including its constant. For each of the five quadrants below, substitute v=q^2+q+1+w, q=q0+u, a=a0+x, with all new variables nonnegative (positive rational denominator clearing). Every nonzero coefficient, including each constant, of the three polynomials N_q, q^2(q+1)N_q+2v^2 N_v, N_a is strictly positive. Counts in every row are 10395, 10710, 2800 respectively.

| q0 | a0 |
|---:|---:|
| 2 | 17/8 |
| 3 | 13/8 |
| 4 | 4/3 |
| 5 | 9/8 |
| 25/4 | 1 |

Every point not covered lies in at least one of the four lower rectangles with upper corners (3,17/8), (4,13/8), (5,4/3), (25/4,9/8). At each such corner the polynomial -H_6, after substituting v=q^2+q+1+w, has exactly seven strictly positive nonzero coefficients, including the constant. Thus PF6 fails there at every D>=4. By A29's already proved PF6 upper-set property at fixed D, PF6 fails throughout the rectangle. The five certified quadrants therefore cover the whole preceding PF6 region, with no assumption about PF7 itself.

Along the actual fixed-D q-curve, v'=dv/dq satisfies 0<v'<2v^2/[q^2(q+1)] (A29's geometric sum estimate). The first two inequalities imply N_q+v'N_v>0 whether N_v is positive or negative. Hence H_7/C strictly increases along q on PF6. The third implies H_7/a^7 strictly increases along a on PF6. Both normalizers are positive, and each derivative gives a positive derivative of H_7 at a zero.

## Arbitrary minors and equality

A29's generic conditional interval program (sims/pf_interior_agent29.py, blob 50cacf205c0737c6bdd41681ea4ba19092740767) was reported passing order 7 (2865 boxes, 284014 index-box tests) in issue #4140. Its proof is the exact normalized-curvature recurrence and infinite-index-tail cover in the PF4 theorem. It proves d_7(i)>0 for every feasible nonedge i on PF6, including a preceding edge equality. Agent 60 independently replayed the same exact interval algorithm locally, matching 372 classes, 2865 boxes, 1433 terminal boxes, 284014 index-box tests, maximum depth 15.

At a PF6 edge equality, d_6(1)=0, d_5(1)>0 and d_6(2)>0 by A29. Desnanot-Jacobi yields d_7(1)d_5(1)=-d_6(2)<0. Therefore PF6 and H_7>=0 force all preceding support solids to be strict. The [weak-top/strict-lower band lemma](pf-weak-band-agent96.md), blob 7d6791b9ac43c266f3e87774f118711249fc185e, now proves arbitrary PF7 minors, including isolated equality; alternatively one may use the strict-solid criterion plus continuity from a larger E. Necessity follows from the actual minors. At H_7=0, another condensation gives d_8(1)d_6(1)=-d_7(2)<0, so R_D=7 exactly.

Increasing either q or E keeps a PF7 point in PF6 by the preceding theorem, and the respective normalized H_7 derivative is positive on the whole coordinate segment. Thus the new edge sign is strict, and the other determinants are strict by the preceding and conditional interior theorems. At an interior boundary the two positive partial derivatives of H_7 imply a strictly decreasing analytic curve by the implicit function theorem. At most one zero on each coordinate line follows from the strictly positive normalized derivative. These arguments prove the theorem.

## Replay and scope

From the dossier directory:
```sh
python3 sims/pf7_edge_agent60.py
python3 sims/pf_interior_agent29.py 7
```
The first command uses the existing sparse polynomial implementation and checks 1 leading coefficient, 15 derivative polynomials and 4 exclusion polynomials. The same operations with independent local exact integer multiplication passed all 20 tests. The proof uses the pinned analytic and interval dependencies above, not a finite numerical sample; it is not end-to-end Lean. The next frontier is order eight and a uniform higher-order structural theorem.
