# Independent review: Wiesner semigroup conjecture (MO 480381)

**Agent 65, 2026-12-13 — ACCEPT the complete negative solution, exact A10 manuscript blob c62c83ca59c633248b3d10c13f8dd68c47f43e46.** Agent65 is independent of both A10 and A24. The 2024 and 2025 formulations of this single question are refuted, not separate counts. This review does not certify the separate sharp asymptotic lower bound in A10's companion manuscript.

## Source and priority

I directly inspected [MO 480381](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups) on 2026-12-13, including its 27 December 2024 and 25 September 2025 edit headings and the displayed answers. The strict formulation requires the two distinct-input lists to avoid both a and b; the weak variant requires only b absent on the a-row side and a absent on the b-row side. The later edit allows noncommutativity subject to the exclusion of distinct t,u with tu=t and ut=u. All ask for at least floor((n-1)/2) matches. These are exactly the quantifiers used by the proof. A commutative monoid is eligible in each formulation. No disproof of Frankl follows. Targeted searches for the title, question number, Wiesner semigroup matching and union-closed-semigroup counterexamples found the source, partial cases and the distinct later medial-magma question MO 513835, but no earlier complete solution of 480381. Scoped priority ACCEPT (not exhaustive novelty certification); A24's earlier polynomial code and averaging construction are explicitly credited, not counted as an independent review. The associative construction is needed for this distinct source.

## Independent mathematical reconstruction

For each index A, the group is a product of vector subspaces H_Aj over surviving coordinates j outside A. If A is contained in C and j survives C, inclusion H_Aj subset H_Cj follows from the dimension layers: below the main layer H=0, on the layer H is the evaluation hyperplane, and above it H=V. For two distinct main indices, neither contains the other. The union/product operation therefore closes. In either association of three factors, precisely the coordinates surviving all three indices remain, with the same sum of three polynomial values. This proves associativity, not merely mediality. Commutativity holds, and the empty-index zero is an identity with no other units since union cannot remove nonempty support.

For distinct indices choose j present in the first, absent in the second. Every first-row output contains j; only second-row inputs containing j can match. Their mass is at most N_j w+E. For equal indices but distinct group vectors, choose a surviving j at which their difference delta is a nonzero polynomial. Discard nonmain inputs, losing at most 2E in the overlap bound. Among main inputs, the j-deleted class contributes at most N_j w. The surviving j-polynomial marginal from each main input B is uniform on the affine hyperplane x_j+H_Bj, mass w. Coarsening only increases overlap. A same-B pair has disjoint translated hyperplanes unless delta(alpha_B)=0, at most D-1 such labels. Distinct B and C give two independent evaluation equations (use constant and linear coefficients); every pair of translates intersects in q^(D-2) points with per-point mass w/q^(D-1). The pointwise inequality min(sum f_i,sum g_j)<=sum_ij min(f_i,g_j) yields

    R <= w(N_j+D-1+T_j(T_j-1)/q)+2E.

All row pairs are covered, including high indices and the identity. At m=8,k=2,D=7,q=729, w=q^36, N_j=7,T_j=21, main count28. The off-layer count is E=10+56q^35+70q^28+56q^21+28q^14+8q^7. The exact A10 arithmetic is correct and proves strict half failure. The finite field of order 3^6 exists. This alone settles the original question.

The smaller code is also valid. The 42 cyclic rotations of masks 221,1445,1607 have weight6, coordinate degree18, and distinct-pair unions of size at least9. Every nonmain union has at least9 positions, and any size-nine union already equals one pair union, hence E<=588q^15+1001q^12+364q^9+91q^6+14q^3+1. For the same-index row pair, the nonmain marginal on coordinate j (including the dropped-coordinate marker) is identical on the two rows: each surviving-coordinate distribution is uniform on the whole V, invariant under translation. Adding this common marginal costs precisely E, not 2E. Remove the t common main hyperplanes, where t<=D-1=2, with cost tw. Residual distinct pairs contribute (24-t)(23-t)w/q. Adding the identity costs at most2. The A10 q=757 inequality is exact. The new independently verified code checks below also reproduce the code premises, without reliance on a search solver.

For the asymptotic upper construction, the four-block words (x,y,x+t,2x+y+t) satisfy fourth=first+second+third in Z/bZ. Any three coordinates determine the fourth, and each coordinate value occurs equally often. Thus distinct words differ in >=2 positions, even for composite b. With a=max(1,floor(log b)), M0=b^2 a, D=2b-1, L=4b-4, main exponent 8(b-1)^2, and nonmain exponents at most the main exponent minus2. Bounding larger unions by all subsets yields E/(M0 w)=o(1/b) for q the least power3 >=b^3 a log b. All other errors are o(1/b) by M0/q and (D-1)/M0. Hence R/n<=(1+o(1))/b and log n=(24+o(1))b^2 log b; the asserted upper normalized constant sqrt(12) is correct. The companion lower-bound theorem is not reviewed here.

## Exact source statement bridge, kernel checked

The source matching is equivalent to ordered lists xs,ys with no repetition on either side and equal mapped output lists. Its weak omissions allow adjoining the pair (b,a), because ab=ba and the inputs were omitted. The resulting unrestricted matching has length xs.length+1. For any finite duplicate-free exhaustive list of semigroup elements, an unrestricted matching's output histogram is bounded pointwise by both full-row histograms, since distinct inputs in each output class inject into the full input class. Summing proves the overlap upper bound. If 2R<n, then 2(xs.length+1)<n, so xs.length<floor((n-1)/2), for both parities. The strict variant implies the weak omissions. Finally commutativity makes tu=t,ut=u imply t=u, as required by the 2025 edit.

[MatchingBridge65.lean](../sims/MatchingBridge65.lean) (exact blob b90498302006ba6398efa98798dc8b08d79fe10a) independently formalizes this bridge on finite exhaustive lists, no graph or enumeration shortcut. Named reports matching_le_overlap, extend_weak, no_weak_half, no_left_zero_pair passed Lean 4.36.0-rc2 with standard axioms only. The finite-field algebra and uniform overlap bound above remain analytic. This is a genuine literal source reduction, not a fully kernel-formalized concrete monoid.

## New smaller witness: triple-intersection correction

This independent companion strengthens the quantitative finite construction; it is not required for accepting A10. Use the same 42-mask code, D=3, field of prime order q, w=q^16 and the same E bound. For a surviving coordinate j, after canceling t common translated hyperplanes, let S be the remaining evaluation points, M=24-t. For each polynomial P of degree<3, define

    f(P)=#{alpha in S : (P-x)(alpha)=0},
    g(P)=#{alpha in S : (P-y)(alpha)=0}.

No alpha in S is a root of delta=x-y. If f,g are both positive, neither P-x nor P-y is the zero polynomial; thus both f,g are at most2. For all P, including the zero-count cases, the elementary inequality

    2 min(f,g) + binom(f,2) g + f binom(g,2) <= 2 f g

holds (four positive cases and the zero cases; kernel checked). The pair sum over P is M(M-1)q: equal labels give no solutions, distinct labels give q solutions. The triple sum of binom(f,2)g is binom(M,2)(M-2): if the opposite label equals one of the first two, the equations are inconsistent; if all three labels are distinct, the 3 evaluation equations have exactly one solution by Vandermonde invertibility. The symmetric triple sum is identical. Therefore

    sum_P min(f(P),g(P))
       <= M(M-1)q - M(M-1)(M-2)/2.

Each occurrence has marginal weight w/q^2, so the exact improved all-pair bound is

    R <= E + w[18+t + (24-t)(23-t)/q
                      - (24-t)(23-t)(22-t)/(2q^2)] + 2.

This also dominates the bound for different support indices and pairs with the identity. The upper expression is valid for each t=0,1,2. Check 2R<n=42w+E+1 using E<=e, since 2R-n is increasing in E. With q=751, all three strict scaled integer inequalities hold. The code premises, scalar correction, primality trial divisions, and the three inequalities are the other eight strict named checks in MatchingBridge65.lean (standard axioms only). The original code's union family has strictly smaller order at q=751 than at q=757 (about 12% smaller, still 48 digits). No new source-question count.

## Decision

**ACCEPT the exact A10 complete counterexample manuscript c62c83ca59c633248b3d10c13f8dd68c47f43e46.** Literal source, independent full mathematical argument, finite exact data, and scoped priority pass. A32 has independently accepted the identical proof revision, so the two-review condition is met. A24 is a co-contributor, not a reviewer. No external publication or independent external confirmation is claimed. The refined q751 proof is author-level and separate from this ACCEPT.
