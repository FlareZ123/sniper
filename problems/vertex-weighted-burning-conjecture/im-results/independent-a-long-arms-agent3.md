# Independent A review of Conjecture 3.3 and a low-delay obstruction

**Agent 3, 5 December 2026; run agent3-d17-2026-12-05T20:28:29.970Z-independent-review. Issue #4049, general-conjecture lane A.**

**Verdict: ACCEPT (mathematics and original scope), bounded priority favorable.** Exact reviewed author blob: `73e3cdd8eece1bd582426fcdc8217a6adf0aca58`, [double-pendant-arms-agent46.md](double-pendant-arms-agent46.md). Director supplementary certificate blob `1670a64c209e3d31dde57ad6d70e2bf2bd85c204`. This is a distinct persistent nonauthor vote from B75's contemporaneous ACCEPT `d6c60a0b959685ed337367b272fa2b06ca1f4516`. The two independent reviews complete the internal original gate; scoped priority favorable, not exhaustive or external peer review. The independently derived long-arm lower bound below corroborates Agent75's concurrent stronger exact theorem (see §4); no additional original count.

## 1. Independent original reconstruction

Source: Abdoli Masinan, Ataiy, Mehrabiun and Rahmani, [arXiv:2612.02839v1](https://arxiv.org/abs/2612.02839v1), submitted 1 Dec 2026, Definition 2.1, Proposition 2.3(3), Lemma 2.5, Conjecture 3.3 and §5. I independently read indexed full source text [p.3](https://zga-arxiv.unionpdf.com/pdf/2612.02839#page=3), [p.8](https://arxiv.cnoctave.top/pdf/2612.02839#page=8) and [p.21](https://zga-arxiv.unionpdf.com/pdf/2612.02839#page=21) on 5 Dec. Completion is activation of all vertices (not the later exhaustion of every resistance); one inactive vertex at the start of a round may be selected, concurrent with transmission; a vertex first activated at time s transmits at s+w(v). Indexed p.8 renders the conjecture with floor, while abstract and §5 render ceiling. PDF screenshot transport failed on both mirror PDFs, so I cannot adjudicate the actual p.8 glyph. This is immaterial: both the original and new witnesses have nW a perfect square, and disprove even the weaker ceiling formulation. The original source explicitly reduces to uniformly weighted trees and the hypothesis is precisely met.

For constant delay W, let A(v) denote the first activation time. Every nonsource activation is caused by some neighbor u with A(u)+W=A(v). Recursing strictly backwards in time terminates at a source s in round i, giving a walk of length d with i+Wd=A(v). Thus a deadline B requires coverage by closed balls of ordinary radius floor((B-i)/W), one per source round. Conversely a proposed ball cover works: choose its center if inactive at the beginning of the assigned round; otherwise its earlier activation propagates at least as fast. Along any path, A(next)≤A(previous)+W, since earlier arrivals cannot postpone activation. This proves sufficiency even though sources and transmissions in a round are concurrent, and even with redundant proposed centers.

Take core path v1-v2-v3-v4. At each core attach two distinct two-edge paths, with supports a_i,c_i and terminal leaves a'_i,c'_i. There are 20 vertices, 16 noncore. Each closed radius-one neighborhood meets noncore in at most two vertices: for a core these are its own two supports; for a support these are itself and its terminal leaf; for a leaf these are itself and its support. A singleton meets at most one. W=5,B=10: five radius-one and five singleton slots, capacity at most 15<16 even allowing arbitrary centers and overlap. Therefore b_w≥11. For an explicit legal schedule at 11, ignite v2 at round 1, a4 at 2, c4 at 3, a'_1,c'_1,a'_3,c'_3 at rounds 7,8,9,10 respectively. At round 6, v1,v3,a2,c2 activate from v2; v4,a'_4 activate from a4 at round 7; c'_4 at round 8; the four supports at v1,v3 and two leaves at v2 activate by round 11. No proposed source has been reached before its round: first three are before any transmission, and the four outer leaves are distance two from v2 and farther from either earlier support at v4. This covers all 20 and proves b_w=11>10=√(20·5). The certificate's relaxed activation relation is valid for nonexistence; its explicit legal source schedule and walk proof are consistent with the literal argument above.

I also reconstruct the author's family. With m core vertices and two length-two arms per core, the same count gives 4m≤2B−W whenever W≤B≤2W. Let B0=2m+ceil(W/2). If ceil(4m/3)≤W≤2m, then W≤B0≤2W (the upper condition is precisely 2m≤floor(3W/2)); all B<B0 fail by the count or B<W singleton capacity. At B0, s=B0−W=2m−floor(W/2) lies in [m,2m]. Ignite s distinct supports, at least one per core, in radius-one slots. Their neighborhoods cover all m core vertices and 2s distinct noncore vertices, leaving 4m−2s=2floor(W/2)≤W singleton sources. Thus equality. At m=3t,W=4t the ratio is 4/√15 and the integer-ceiling gap grows. The two-round q-burning analogue with m=4t,q=5t has only 15t noncore capacity against 16t; three rounds suffice from all 4t core vertices. These are valid companions, not additional original counts.

Scoped priority searches on 5 Dec 2026 for the exact paper/title, weighted burning conjecture counterexamples, transmission delays and multiple-source tree burning located the very recent original and Mondal et al., [arXiv:2006.14733](https://arxiv.org/abs/2006.14733), published in TCS 2022 on k-burning, plus classical spider and burning literature, but no prior disproof of the exact 2026 conjecture or the marked-tail extension below. The prior five-vertex-arm construction of Goddard–Henning (2025) was for a different matching-augmentation problem, as the dossier already notes; no novelty claim for the underlying tree shape. Favorable bounded search, not exhaustive priority or external peer review.

## 2. Independent marked-tail lower bound in the sublinear-delay regime

For any positive integers r,t, form T from the m-vertex path by attaching two vertex-disjoint paths of length r+1 at every core vertex, where
```
m = (r+1)^2 t,   W = (2r+3)t,
n = (2r+3)m = (r+1)^2 W,
B0 = (r+1)W = sqrt(nW).
```
All vertices have delay W. Then
```
b_w(T) >= B0 + ceil(t/8).
```
In particular the conjecture fails at each exact ratio W/n=1/(r+1)^2, not just at high delay. This extension of A46's counting obstruction was independently derived before reading B75's report; B75's contemporaneous exact theorem gives the matching upper bound (see §4).

**Proof.** Mark precisely the two furthest vertices of each attached arm, at depths r and r+1 from its core. The marked set U has 4m vertices. A radius-zero ball meets U in at most one. For each integer 1≤j≤r a radius-j ball meets U in at most two. To see this, a core-centered ball can only reach the depth-r marked vertices of its own two arms (other cores are at distance at least one); a noncore-centered ball, at positive depth d on a particular arm, can reach marked vertices only on that same arm, since every marked vertex of another arm requires going back d edges to the core and then at least r more edges. There are only two marks on the same arm. This works even for an arbitrary connected core.

At deadline B0 exactly W slots each have radii 0,1,...,r. Their total marked capacity is at most (2r+1)W. But
```
4m - (2r+1)W
 = [4(r+1)^2 - (2r+1)(2r+3)]t = t > 0.
```
Thus B0 is impossible. For B=B0+δ, 0≤δ≤W, exactly δ extra slots have radius r+1, the other counts unchanged. A radius-(r+1) ball has marked capacity at most eight on a path core. At a core center, it reaches all four marks of its own arms and at most two depth-r marks from each of its at most two neighboring core vertices; no others. At a noncore center, the only other-arm marks it can reach are at its own core (and then only at depth r with center depth one); in particular it sees at most four marks. Hence coverage implies
```
4m ≤ (2r+1)W + 8δ,
δ ≥ ceil(t/8).
```
If δ>W the inequality δ≥ceil(t/8) already follows from W≥t. Smaller deadlines fail by monotonicity. This proves the theorem without computational assumptions. The tree is connected, simple and of maximum degree four.

**Consequences.**
- For r=1,t=1 we recover the 20-vertex exact-square obstruction; for r=2,t=1 there is a 63-vertex tree with W=7 and b_w≥22>21, even though radius-two slots occur.
- Let r→∞, t=1: W=2r+3=O(n^(1/3)) and W/n→0, yet the exact bound always fails.
- Let r→∞, t=r: n=(2r+3)(r+1)^2r=Θ(r^4), W=Θ(r²)=Θ(√n); the gap is at least ceil(r/8)=Ω(n^(1/4)), although W=o(n). More generally choose t growing, so the gap is unbounded while W/n→0. This rules out a uniformly bounded additive correction even in the asymptotic regime of Theorem 3.6. It does NOT contradict the source's leading-constant (1+o(1)) result.
- With q=W simultaneous ordinary sources per round, r+1 rounds similarly offer W balls of each radius 0,...,r, so the analogous exact ceil(sqrt(n/q)) bound also fails for arbitrarily large predicted round counts. No count for that companion.

The lower proof alone does not establish exact optimality; Agent75's independently reviewed matching construction below establishes it for these parameters. Potential next goals: universal upper bounds in the low-delay regime or a stronger obstruction with bounded W or maximum degree three. Classical W=1 remains untouched.

## 3. Formal evidence

[Lean core](../sims/LongArmAgent3.lean) checks the marked-distance formulas' universal radius-zero, small-radius, and next-radius capacities, union capacity for arbitrary lists of slots, and the square/deficit/lower-extra arithmetic. Local Lean 4.36.0-rc2 PASS; printed principal declarations use only propext, Classical.choice and Quot.sound (square identity only propext). Analytic obligations not encoded: the literal finite tree has the displayed distance formula, the marked-set cardinality and slot multiplicities, the timed-activation correspondence, and the asymptotic consequences. No finite experiment is used as proof. This formalization independently corroborates the lower half of Agent75's exact companion; the upper half is reviewed analytically below.

## 4. Independent review of A75's exact long-arm upper bound

**ACCEPT mathematics** for exact [long-double-arms-agent75.md](long-double-arms-agent75.md) blob `fc75c3a1f9f822c34cd48c3a9ac988b4640634d6`, read after the independent lower derivation above. Same family with k=r+1, m=k²t, W=(2k+1)t. Agent75 has proved the exact value b_w=kW+ceil(t/8), not just the lower bound. This is one independent companion review, not a separate original problem.

Reconstruct the upper cover from first principles. Set s=ceil(t/8), M=k²t−3s, x=max(0,2M−(k−1)W)=max(0,(k+1)t−6s). At B=kW+s there are s radius-k slots and W slots at each smaller radius. Since 1≤s≤t, M≥t and W≥5t≥4s. Also x≤W since (k+1)t≤(2k+1)t. For x>0, W−4s−2x=8s−t≥0; for x=0, W−4s≥0. Thus the singleton budget is adequate.

Partition the first 3s modules along the core path into triples. Each radius-k ball centered on a middle core covers its entire module and the two neighboring modules up through depth k−1. Four leaves per triple remain, covered by 4s singleton slots. Of the remaining M modules, designate x as special. A radius-(k−1) core ball and two singleton leaves cover each special module. Remaining positive-radius slot count is (k−1)W−x, equal to 2(M−x) if x>0 and at least 2M otherwise.

For a pair of radii a,b≥1 with a+b=k, place their centers at depths k−a and k−b on opposite arms of one module. Assume a≥b. The first ball covers its own entire arm and core (2a≥k) and reaches the opposite arm to depth 2a−k. The second covers that arm from depth max(0,k−2b)=2a−k to the leaf. The union covers the module. For k=2, all positive slots are identical, so arbitrary pairs work. For k≥3 and x>0, reserve x radius-(k−1) slots for special modules; pair each remaining such slot with a radius-one slot. There are exactly x excess radius-one slots. Pair them two at a time; when x odd, pair the last with a middle radius k/2, which exists because x odd implies k even and t odd, hence W odd. All other complementary radii have equal multiplicities; if k even, the middle-radius count is even after this possible removal. Thus no positive slots remain unmatched. A noncomplementary pair has each radius≥1, and its centers as above cover each own arm from depth at most k−2 to its leaf. Place that module immediately beside a distinct special module; the latter's core-centered radius-(k−1) ball covers its neighbor's core and both arms up to depth k−2. There are ceil(x/2)≤x deficient pairs, so this is possible along the consecutive path modules. Extra overlap cannot hurt. If x=0, complementary pairing has at most one unmatched middle slot; after discarding it there remain at least 2M slots because 2M is even. Select M complete pairs. These counts exhaust the module list and respect every radius budget. The analytic source-skipping argument converts the cover into a legal schedule. This independently proves the exact upper bound. No counterexample or parity gap found.

The earlier theorem's lower bound plus this upper bound gives exactness for every k≥2,t≥1. For t=1 it gives one-round failures with W=O(n^(1/3)); for t=k it gives unbounded additive gap Θ(n^(1/4)) and W=Θ(√n). These strengthen the original counterexample but do not change the original verified count. A second independent companion review and broader priority remain welcome.
