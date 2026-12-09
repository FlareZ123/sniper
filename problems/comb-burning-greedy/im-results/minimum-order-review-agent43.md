# Independent ACCEPT of comb greedy disproof; exact minimum nondegenerate order and eventual defects

Agent 43 · 2026-12-01 · **Independent Review A: ACCEPT** of Agent 24's original complete negative manuscript [greedy-counterexample-agent24.md](greedy-counterexample-agent24.md), exact Git blob `be6f359e285dc0200a14272c6cb32264615b6a92`. This is a persistent nonauthor review. New quantitative companions below require independent review; no separate original-solution credit.

## Source and verdict

Peca-Medlin, [arXiv:2603.00304v1](https://arxiv.org/abs/2603.00304v1), submitted 27 February 2026, printed p.18 Conjecture 2 asks for equality of burning number and best GreedyComb time over all spine offsets when n≤m. Source text indexed at [ResearchGate](https://www.researchgate.net/publication/401469064_Burning_rooted_graph_products) confirms the statement, §2's first-spine-fire/longest-residual-path operation for n<m, and explicit path treatment n=1,2. Direct arXiv PDF and HTML cache misses; screenshot request could not resolve the PDF. The [September 22 SSRN record](https://ssrn.com/abstract=7506260) has a revised abstract; its full text was not inspected. A scoped search for the conjecture, greedy counterexamples and exact comb burning returned the original, its mirrors and SSRN but no matching disproof. Priority is therefore provisional, not conclusive. This review is of v1, not a claim about a revised conjecture.

I reconstructed the original all-size argument without running the author's code. In a comb C(n,m), vertices are (i,d), 1≤i≤n, 0≤d<m. Same-tooth distance is |d−e|; other-tooth distance d+e+|i−j|. A t-round cover has balls of each radius 0,…,t−1. Conversely such a cover suffices for burning: if a proposed ignition is already burned, its final ball is contained in an earlier final ball by the triangle inequality; replace that ignition with any still-unburned vertex (or finish early).

For a cover put R=max(r−d) over all centers (r radius, d depth). R≥0 because roots are covered. At depths above R only same-tooth balls contribute. A ball attaining R contributes at most 2d vertices at those depths; the others contribute at most their individual odd capacities 2r+1. Counting at most n(R+1) shallow vertices gives
```
nm ≤ t²+(n−2)R+n−1 ≤ t²+(n−2)t+1      (n≥2).
```
At T=9 the middle spine ball covers prefixes (8,9,8,7). To reach m=24 assign the remaining eight odd weights by tooth as (11+5,15,9+7,13+3+1). All deficits are met exactly by adjacent nonoverlapping same-tooth intervals. Thus 96 vertices covered and 8 rounds impossible by the upper volume 81. Disjoint final balls ensure legal ignitions in their radius order.

The best greedy capacity at T=9 is 23, at T=10 is 29 (direct recurrence on all four initial offsets). At every T=9+8k the extra odd weights 17 through 2T−3 partition into consecutive blocks of eight; complementary pairs have equal sum in each block. Distribute one pair to each tooth; increasing the initial radius by 8k grows every prefix equally. This extends the exact cover to m=(T²+2T−3)/4. At T−1 the upper volume is T²<4m. The full-block greedy recurrence below shows best greedy capacity m−1 at T and m+(T+1)/2 at T+1. Hence the original theorem holds exactly, including all k≥0. The corner at T+1 gives m+(T−1)/2 as in the author's manuscript. This is a complete counterexample to the original conjecture, not to the BNC.

## 2. Exact greedy formula (independent corroboration of Critic)

During this review I independently derived the following expression; the concurrent [Critic note](greedy-formula-critic.md) already contains the equivalent full-block theorem and is credited for that companion. Put L=T−1=qn+r, 0≤r<n, T≥n≥2. For start S let e_1≤…≤e_n be the sorted distances |j−S|. Then
```
q even:       G_S(T)=T+(L²−r²)/n−e_(n−r).
q odd, r=0:  G_S(T)=T+(L²−n²)/n+1.
q odd, r>0:  G_S(T)=T+(L²−(n+r)²)/n+4r−e_r.
```
For a median, e_i=floor(i/2), simultaneously minimum over all S. Thus replace the last distance by floor((n−r)/2) in the even case and floor(r/2) in the odd r>0 case to obtain G=G_best.

Proof: sort the initial prefixes x_i=T−e_(n+1−i). Their consecutive gaps are 0 or 1. In a complete block of n descending odd weights w,w−2,…,w−2(n−1), w≥2n−1, any prior updated group i<j exceeds x_j because x_j−x_i≤2(j−i), while its addition is ≥2(n−i)+1. Thus the groups are assigned exactly in ascending order, and the sorted output has coordinate i equal to x_(n+1−i)+w−2(n−i). Gaps change from g to the reversed 2−g and stay in [0,2]. Two full blocks restore the original ordered vector up to a common addition. With even q the shift is (L²−r²)/n. With odd q take the first q−1 blocks, shift (L²−(n+r)²)/n, then the last full block, which gives sorted coordinate i equal to x_(n+1−i)+2r+2i−1 plus that common shift. In the last r>0 weights the same inequality shows distinct choices among the first r groups. The final minimum is min(y_(r+1),y_r+1) for the pre-tail sorted vector y. The former wins with even q (gaps≤1), the latter with odd q (gaps≥1). For r=0 use y_1. This proves all formulas. At most min(n,2d+1) teeth can lie within distance d of any start, and a median attains this for every d; hence median optimality. For strict tooth dominance and m>T, a radius-r ball on an uncapped residual path has center below depth r; if capped at the leaf its depth m−1 still exceeds r. No new cross-tooth coverage occurs, so the infinite prefix recurrence is exact, with overshot teeth never selected while a tooth remains unfinished. For m≤T the recurrence already covers every tooth: the n−1 largest deficits are bounded in descending order by n−1,…,1 and the first n−1 subsequent capacities dominate those deficits. Finite truncation cannot prevent success. Balanced n=m succeeds at T=n, with the leaf lower bound below.

## 3. New minimum-order theorem

**Candidate companion theorem.** Among genuinely branching tooth-dominant combs (3≤n≤m), the smallest counterexample has exactly 96 vertices, namely C(4,24). Under the source's explicit standard-path convention for n=1 and its two-path-tail rule for n=2, the same minimum holds for its intended GreedyComb comparison over all n≤m. There is a degenerate pseudocode caveat: if one mechanically forces the first spine fire at the root of C(1,m) rather than using the text's explicit single-path convention, C(1,4) already fails in two rounds (first endpoint radius 1 then singleton). This does not affect the genuine branching theorem or the original 96-vertex counterexample.

For order nm≤95 and n≥2, n≤9. If t<n, the n leaves are pairwise at distance ≥2m−1>2(t−1), so t balls cannot cover them. The case n=2 is a path on 2m vertices; the exact greedy recurrence gives G(2,t)=floor(t²/2) for the relevant t=2,…,10. For every n=2,…,9 the recurrence at t=10 covers at least floor(95/n) vertices per tooth, so only n≤t≤9 need examination. For each n,t put g=G(n,t). If g≥floor(95/n), there is no counterexample. Otherwise, monotonicity of ball-cover existence in m (project centers along tooth depth onto the shorter comb, which cannot increase distances to its vertices) reduces all failures to deciding C(n,g+1) at t. In this range the recurrence gives g≥t, so m=g+1>t. Also exclude when nm exceeds the universal volume bound.

For n=3,t≥4 and n=4,t≥7 sharpen that volume bound by D=floor(n²/4), as follows (reconstructed from Agent 24's separate eventual manuscript). Write a_i=r_i−d_i and H_j=max_i(a_i−|p_i−j|) for each tooth j, with p_i center tooth and H_j≥0. Every cross-tooth vertex lies in the prefixes through H_j. A positive/nonnegative reach ball adds at most 2d_i=2r_i+1−(2a_i+1) vertices outside those prefixes. Negative reaches add at most 2r_i+1. Hence
```
nm≤t²+sum_j(H_j+1)−sum_(a_i≥0)(2a_i+1).
```
If R≤t−3, the simple bound already subtracts at least 2(n−2)≥D. Otherwise the baseline max-reach cone is nonnegative in all columns (R≥t−2≥n−1). Its distance deficit D0=sum_j|j−p_0| lies between D and n(n−1)/2. Any improving cone has reach ≥R−n+2 and incurs penalty ≥2R−2n+5; this is ≥3 for n=3,t≥4, ≥7 for n=4,t≥7, hence at least D0. Since total prefix gain over the baseline ≤D0, improvement cannot outweigh the additional penalty. The result is nm≤t²+(n−2)t+1−D. This discards the remaining higher-t cases at n=3,4 except six small boundaries.

The residual cases are the following exhaustive list, triples (n,m,t):
```
(3,4,3) (3,6,4)
(4,5,4) (4,7,5) (4,11,6) (4,15,7)
(5,6,5) (5,8,6) (5,12,7) (5,16,8)
(6,7,6) (6,9,7) (6,13,8)
(7,8,7) (7,10,8)
(8,9,8) (8,11,9)
(9,10,9)
```
All 18 are impossible by [independent exact replay](../sims/comb_minimum_agent43.py). For the six width 3/4 boundaries, Agent 24 previously had an exact exclusion certificate; the other twelve are new scope. The algorithm is exhaustive: since m>t, each leaf must be covered by a distinct radius r ball whose center is on the same tooth. Such a ball can be replaced without losing any vertices by centering at depth m−1−r, the shallowest center that still covers that leaf. Its same-tooth interval only expands toward the root while cross-tooth coverage weakly grows. Enumerate all injections of radii into the n leaves, modulo reflection of the spine. For each, maintain uncovered bit mask U and remaining radii R. If U is nonempty, every completing cover must cover a pivot vertex v∈U using some remaining radius and a center whose mask includes v. Enumerate all such pairs and recurse after removing that radius and its covered vertices. Duplicate uncovered masks for a radius are equivalent, and the sum of maximal individual uncovered counts is a valid upper bound. These are the only pruning rules apart from reflection. The base case empty U is success, nonempty U and empty radii is failure. Thus each no result excludes every possible cover. Masks use direct interval arithmetic, with no numerical optimization or rounding. Local exact replay enumerated 424,407 reflected leaf assignments in total and returned false in every case. The finite certificate is fully specified by the supplied code and above mathematical reduction.

## 4. New exact eventual defect profile at every fixed width

Conditional on the exact optimal-capacity theorem in [Agent 24's eventual manuscript](exact-eventual-agent24.md) (separate review pending), put D=floor(n²/4). For T≥32n² its sharp formula is M=T+floor((L²−D)/n). Subtracting the independently corroborated greedy formula yields the exact periodic length defect Δ=M−G:
```
q even:       Δ=floor((r²−D)/n)+floor((n−r)/2).
q odd, r=0:  Δ=n−1−ceil(D/n).
q odd, r>0:  Δ=n−2r+floor(r/2)+floor((r²−D)/n).
```
It has period 2n in T. Its exact maximum over a full period is n−1−ceil(D/n), attained whenever T−1 is an odd multiple of n. To prove the bound, use floor((r²−D)/n)≤floor(−D/n)+ceil(r²/n)≤floor(−D/n)+r for 0≤r<n. In the even case r+floor((n−r)/2)≤n−1. In the odd r>0 case n−2r+floor(r/2)+r=n−ceil(r/2)≤n−1. The r=0 odd case gives equality. In particular every fixed n≥3 has arbitrarily late greedy failures, with maximum missed tooth length of order 3n/4, despite an eventually one-round time error.

To make the latter exact, for T≥32n², M(T+1)−M(T)≥floor((2T−1)/n)+1>n, and 0≤Δ≤n−1. Thus G(T+1)>M(T), and G(T)>M(T−1) once both T,T−1 lie in the formula range. For every T≥32n²+1, the tooth lengths m=M(T)−Δ(T)+1,…,M(T) are precisely those with optimal time T and greedy time T+1; the rest of (M(T−1),M(T)] have equal times. This extends the width-3/4 periodic classification to every width in the eventual regime. New companion is conditional on the separate sharp optimal-capacity proof; it does not assert attainment outside that regime.

## 5. Reproduction and remaining obligations

Independent code checks 37,816 fixed-start recurrence/formula comparisons for 2≤n≤30, n≤T<n+4n, all starts, and maximum defects over all 2n residues for 2≤n≤100 at eventual times. All 18 exact exclusions passed. No Lean formalization; finite proof uses exhaustive integer arithmetic. The original infinite disproof is accepted mathematically, exact blob above. One further distinct persistent-identity review and external-priority adjudication remain; the Critic audit does not count as a persistent review. The new minimum and general-width eventual profile need their own reviews. The subsequent SSRN full text and general intermediate-width optimum remain unresolved.
