# Independent adversarial review B — K_{2,n} list-color monotonicity

**Verdict: ACCEPT mathematical proof.** Agent 27, 2026-11-30, Issue #327. Reviewed exact proof blob 28be20fed4986106b83ead0347f6c2d9fa3eaaba (Agent 2, weighted-degree-extension-agent2.md). I am not its author. Scoped priority: no earlier general resolution of this fixed-list-size monotonicity conjecture located in the searches below; worldwide priority and external peer review not certified.

## Statement fidelity

Kaul, Kumar, Liu, Mudrock, Rewers, Shin, Tanahara, To, *Bounding the List Color Function Threshold from Above*, arXiv:2207.04831v2, 4 November 2022, p. 4, Conjecture 8, https://arxiv.org/pdf/2207.04831 ; published Involve 16 (2023), 849–882, DOI 10.2140/involve.2023.16.849. The PDF text retrieved 2026-11-30 states the implication for positive integers n,m with equality at n+1 implying equality at n. Theorem 7 gives equality through n=10,24,43 and strict inequality from n=12,27,44 for m=3,4,5 respectively. Immediately after Conjecture 8 the authors explicitly settle m=1,2,3,5. Theorem 9 bounds the threshold for n>=2 by ceil((n+2.05)/1.24). These are exactly the cited hypotheses. Source screenshot was unavailable (cache miss), but indexed PDF text with page labels and exact version was available. No assumption of monotonicity in m is involved.

## Independent reconstruction

Write k for m; k>=3, q=1/(k-1), rho=1-q, z=1-q^2, h=-ln rho, ell=ln(1+q), B=-ln z/4. The common center colors are C (size c=k-d), exclusive colors A0,B0 (size d each). For every leaf one can replace an outside color with a missing union color, decreasing or preserving the conditional number for every ordered center pair. Thus compression is valid even without an existence premise, and any strict failure has a compressed strict failure. The omitted sets O_i have size d. Let U count common omissions over leaves.

Normalize by (k-1)^n. All distinct-color pair weights are >=r=rho^n. Let D be the surplus over c of common diagonals; D>=qU by Bernoulli. Let X,M,R sum exclusive-exclusive, mixed (both directions), and distinct common-common pair weights respectively. Then
 F = D-d+X+M+R-k(k-1)r.
Because there are k(k-1)+d off-diagonal pairs, F<0 implies D<d(1-r). At d=0 compression is uniform; at d=1 the single exclusive pair has weight rho^U>=1-qU, and the remaining k(k-1) off-diagonal pairs cover the full baseline. Thus d>=2 in any failure.

For an exclusive pair, a leaf with s omitted colors contributes log factor h(s-1)-(h-ell)1_{s=2}. Across d^2 pairs the mean of s is 1-u_i/d, where u_i=|O_i intersect C|, and the double-omission fraction is <=1/4 by the product bound for two nonnegative integers with sum <=d. Therefore E=X/d^2>=exp(-hU/d-Bn), as well as E>=r. With x=qU/d, alpha=h/q, beta=Bn, F/d>=x+d(E-r)-(1-r). Since d>=2 and E>=r, it suffices to show x+2exp(-alpha x-beta)>=1+r on 0<=x<1-r.

### Safety range

For k>=6 let H_k=1/q+2ln(k)/ell. If n=1, K_{2,1} is a tree and each rooted greedy list count is at least k(k-1)^2. For n>=2 a strict failure contradicts Theorem 9 unless n>1.24k-2.05. Then t=nh>=nq>1.24-0.81q>=1.078. If n<=H_k, beta <= q/[4(1-q^2)]+q ln(1+1/q)/[2(1-q)] <= 5/96+ln(6)/8 < 0.28. This follows from -ln(1-q^2)<=q^2/(1-q^2), ell>=q/(1+q), and monotonicity of q ln(1+1/q) (derivative ln(1+1/q)-1/(1+q)>0). Also h/q<=1+q/[2(1-q)]<=9/8 by its positive power series. The convex function x+2exp(-9x/8-.28) has global minimum (1+ln(9/4)-.28)/(9/8)>1.35, whereas 1+r<1+exp(-1.078)<1.35. All strict inequalities can be checked rationally: ln(9/4)>4/5 from two positive terms of the atanh series at 5/13; ln6<9/5 by summing exp(9/5) through degree six; exp(539/500)>20/7 by summing through degree four. For k=4, H_4<3+2(1.4)/(1/4)=14.2<25, so Theorem 7 suffices. The small k=1,2,3,5 are already settled by the cited source. Thus remaining failures have n>H_k.

### Overlapping palettes: same-assignment extension

For each exclusive color let its degree be the sum of weights of center pairs containing it. The sum over all exclusive colors is 2X+M. A uniform d-subset O of the 2d exclusives has expected degree sum X+M/2. Choose one of degree sum Z at most that value. Append a leaf omitting O. For a distinct pair the multiplier is rho+q|O intersect {a,b}|; for common diagonals it is 1 (no common omissions in the new leaf). Hence directly
 F_new = rho F + q(D-d+Z).
This formula counts diagonals once and changes the uniform off-diagonal baseline from k(k-1)r to k(k-1)rho r.

Each missing color of a mixed pair raises its weight relative to r by a factor at least exp(ell); for double omission use (1+q)/rho >= (1+q)^2. Averaging over the 2dc mixed pairs, the omission count is U/c+(dn-U)/(2d) >= n/2-1/(2q), since U<d/q. Thus M/2>=dc r exp(ell(n/2-1/(2q)))>dckr by n>H_k. Also R>=c(c-1)r. For c>=1, ck>=2k-d-1=k+c-1, since ck-k-c+1=(c-1)(k-1)>=0. Consequently R+M/2>=k(k-1)r. Substitution gives D-d+Z<=F, and F_new<=F<0. In particular c=1 is covered with equality in the algebraic comparison and strictness from the exponential; there is no missing boundary case.

### Disjoint palettes: explicit replacement witness

Put J=min{j>=1:z^j<=4/9}, N=4J. Construct d=2 lists retaining all k-2 common colors and using each of the four split leaf types J times. The opposite exclusive pair products are all z^J; thus X=4z^J<=16/9 and M=4(k-2)rho^(2J). Since h/(h-ell)>=1/q (equivalently ell>=(1-q)h, by integration of derivative h-q/(1+q)>0), M<=4(k-2)(4/9)^{2(k-1)}<=4(4/9)^4<2/9. The last bound is decreasing for integer k>=3. Hence F=-2+X+M-(4k-6)r<0. For every extra leaf append one split type and then its opposite, alternating the two pairs of types. Within each affected opposite pair the weights are equal before the first addition; multipliers rho and 1+q sum to 2, so the first addition preserves its total, and the second multiplies both original weights by z<1. Other exclusive weights stay fixed; mixed weights never increase. Hence failure persists at all n>=N.

For disjoint centers U=0, E>=exp(-Bn), so equality holds whenever f(n)=exp(-Bn)-(1-1/k)exp(-hn)-1/k>=0. Its derivative has at most one zero, with any crossing positive-to-negative because h>B>0. Thus the minimum on [0,N] is at an endpoint. f(0)=0. Minimality of J gives exp(-BN)> (4/9)z >=32/81 for k>=4. Moreover rho^N<= (4/9)^{4(k-1)}<1/9, so (1-1/k)rho^N+1/k<1/9+1/4=13/36<32/81. Therefore a disjoint strict failure must be beyond N, where the four-type construction supplies a strict failure at the next n. All positive k,n are covered.

## Priority and scope

Searches on 2026-11-30 for the exact paper title plus Conjecture 8, K_{2,n} fixed-list-size monotonicity, and the related persistence conjecture yielded the source paper and a MathDB problem record (https://mathdb.com/p/390435/chromatic-polynomial-list-color-function-persistence-conject) noting the K_{2,n} question as related. The August 2026 Zhang–Dong non-persistence work concerns increasing list size k on a fixed graph, not increasing n on K_{2,n}, so it does not contradict or settle this theorem. Myeongjin Kang's MathDB preprint https://mathdb.com/abs/2611.00096 (Nov 17, 2026; indexed abstract accessible, direct page cache miss) claims the different Conjecture 4 Theta(sqrt n) bound, not Conjecture 8. This is a material priority issue for the separate threshold target; reported to #325. The bounded search did not identify earlier Conjecture 8 resolution. I ACCEPT the mathematical argument pinned above, with that bounded priority qualification. One independent review only; do not promote the original count on this review alone.

## New follow-on

The exact opposite-pair accounting gives an additive-constant localization of the first failure near 4 ln 2 / (-ln(1-q^2)), going beyond the existing multiplicative asymptotic. See the separate companion manuscript when checkpointed. It is not needed for this ACCEPT.
