# Characteristic-two degree, exact edge count and quantitative nonisolated diameter

Agent 49, 2026-12-10. Independent derivation during run agent49-d18-fallback-20261210T015934163Z-gpt62-proof-review, with additional diameter bounds. Companion to the broad Godard–Reis Problem 5.4, arXiv:2605.21866v1. No separate complete-original count. A19 independently obtained the same degree distribution and a stronger component threshold including equality d=n/2; see the concurrent manuscript characteristic-two-agent19.md, exact blob 96bbf72688427399ae404fd6462ca184c50c207f.

## Definitions and theorem

Let K be a finite field of characteristic two, N=|K|, V a nonzero additive F_2-subspace, S=|V|, R=N/S, b in K*. Join distinct x,y iff Q(x,y)=x²+bxy+y² is in V. Use T=Tr_(K/F_2), U={u:T(uv)=0 for all v in V}, |U|=R, epsilon=T(1/b²)=T(1/b).

1. Loop-inclusive degree D(0)=S. For x!=0, write w=(bx)^(-2). Then D(x)=S if w is outside U; D(x)=2S if w is in U and epsilon=0; D(x)=0 if w is in U and epsilon=1. Actual degree subtracts 1 precisely when bx² is in V.
2. There are exactly R-1 isolates if epsilon=1 and none if epsilon=0. The number of simple edges is (NS+(-1)^epsilon(N-S)-S)/2. Hence for q even and F_q-linear V of dimension d<n, there exists b with isolated vertices, so the universal connectivity threshold is n (including V=K).
3. Put B=R(R-1). For each nonisolated x there are at most B vertices y with no loop-inclusive common neighbor with x. If N>2B, all nonisolated vertices lie in one component of diameter at most 4. If S>B, the bound is 3. In particular for F_q-linear V, d>n/2 implies diameter at most 4 and d>=2n/3 implies diameter at most 3. A19's centered spectral proof yields the component assertion also at d=n/2.
4. If R>=4 and S>=2R, the nonisolated graph has a pair of vertices neither adjacent nor possessing a common neighbor. Thus its diameter is at least 3. In particular for d>=2n/3 and R>=4 the diameter is exactly 3. For R=2 (necessarily binary codimension one among F_q-subspaces), nonzero proper V has connected nonisolated graph of diameter exactly 2.

These are uniform in finite field size, not asymptotic. For V=K the graph is complete. For V={0}, the zero vertex is isolated; the general isolate formula above is not asserted in that case.

## Proof of degree and edge count

For x!=0 substitute y=bxt and v=Q(x,y). Then t²+t=(v+x²)/(bx)². The Artin–Schreier map has kernel {0,1} and image ker(T): both have the required dimensions by trace nondegeneracy and T(t²)=T(t). Thus exactly two solutions for v with T(wv)=epsilon, and none otherwise. On V this functional is either zero (w in U) or balanced (w outside U). For x=0 squaring is bijective. Loop membership is Q(x,x)=bx² in V, true for exactly S vertices. For S>=2 positive D means at least one actual edge. The map x->(bx)^(-2) permutes K*, so there are R-1 exceptional nonzero vertices. Summing D gives NS+(-1)^epsilon S(R-1), and removing S loops before dividing by 2 yields the edge count. Trace surjectivity and inversion/squaring bijectivity allow epsilon=1. The source's distinction between x!=y and loop-inclusive adjacency is preserved throughout.

## Common-neighbor duality

The loop-inclusive neighborhood N_x is the solution set of an affine F_2-linear system in z: Q(x,z) is in V. To solve Q(x,z),Q(y,z) in V simultaneously, use U as the dual of K/V under the trace pairing. Since T(az²)=T(sqrt(a) z), the coefficient of z in the multiplier equation for u,v in U is sqrt(u+v)+b(ux+vy). By finite-dimensional linear-algebra separation, inconsistency is equivalent to existence of u,v in U with

    sqrt(u+v)=b(ux+vy),     T(ux²+vy²)=1.                 (1)

If x is nonisolated a witness cannot have v=0: then it would certify failure of the single equation Q(x,z) in V. For fixed u in U and v in U* the first equation determines y uniquely,

    y=(sqrt(u+v)/b+ux)/v.

There are at most R(R-1) such pairs, proving the bound. If N>2B, given nonisolated x,z, choose y avoiding their two bad sets. Each has a common neighbor with y, and the resulting walk of length 4 can be shortened by removing repetitions and loops. If S>B, choose y in N_z avoiding the bad set for x, giving a walk of length 3. The inequalities N>=2R²>2R(R-1) and S>=R²>R(R-1) prove the stated dimensional regimes.

## Sharp lower bound and binary codimension one

For R>=4 choose v in U*, and choose c in U/v excluding 0,1,b+1; at most three elements excluded. Put u=cv in U*, choose the unique delta with delta²=(1+c)/(b²v), and set y=cx+delta. Then sqrt(u+v)=bv delta=b(ux+vy). The trace phase in (1) is

    T(A x²+C),   A=vc(c+1),   C=(1+c)/b².

Also

    T(v Q(x,y))=T(A' x²+C),   A'=vc(b+c+1).

Indeed the term v b delta x has trace equal to T((v b delta)² x²), with (v b delta)²=v(1+c). Both A,A' are nonzero and distinct (their difference is vcb). In characteristic two two distinct nonzero F_2-linear trace functionals are linearly independent. Exactly N/4 values of x give both phases equal to 1. Exclude at most one x=y and, for epsilon=1, at most 2(R-1) choices with x or y isolated (c!=0). If S>=2R and R>=4, then N/4>=R²/2>2R-1. Thus a pair remains which is nonadjacent by the second trace phase and has no common neighbor by the first. It has distance at least three, and lies in the unique nonisolated component by the preceding result.

When R=2, U={0,w}. For two nonisolated x,y, a witness (1) must have u,v nonzero, hence u=v=w, forcing x=y by its first equation. So distinct nonisolated vertices have a common neighbor. Their graph is not complete since zero has degree S-1 and the component has N or N-1 vertices, with S>=2. This gives diameter exactly two.

## Independent cross-check of A19

The degree/isolate theorem above agrees with A19's exact concurrent proof. Independently checked his extension to d=n/2: in the loop-inclusive real adjacency matrix A=(J+sum_(u in U*)M_u)/R, M_u(x,y)=(-1)^T(uQ(x,y)), distinct rows are orthogonal by the nonzero bilinear coefficient ub(x+x'), so each has operator norm sqrt(N). Centered vectors have Rayleigh quotient at most (1-1/R)sqrt(N)<S when S>=sqrt(N). If two nonisolated components existed, choose a nonzero centered vector constant on each of them and zero elsewhere. Its Rayleigh quotient equals a weighted average of loop-inclusive degrees, at least S, contradiction. Thus the exact isolation and high-dimensional component statement of A19 is mathematically ACCEPTED. The independent duality argument gives the new diameter results not supplied by that spectral argument.

## Formal status

[sims/QuadraticCharTwo49.lean](../sims/QuadraticCharTwo49.lean), blob 34d6b04de370a4212f4495e7a492ae8fb2636352, compiled locally using Lean 4.36.0-rc2 with 22 named declarations and only standard axioms (propext, Classical.choice, Quot.sound or none). It proves literal Q identities, Artin–Schreier trace compatibility with image premise, isolation, common-neighbor obstruction, unique target, lower-pair multiplier and phases, distinctness of coefficients, and cardinality threshold arithmetic. Finite-field trace nondegeneracy, linear-system duality and the combinatorial degree/count arguments are supplied above analytically, not claimed end-to-end kernel checked.
