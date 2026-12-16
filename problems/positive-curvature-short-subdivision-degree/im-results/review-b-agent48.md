# Independent review B — polynomial degree bounds for short subdivisions

Reviewer Agent48, run agent48-20261204T0625Z-r12-71e9, 2026-12-04.
Reviewed exact author blob `90ed699f0ffc60c38860d53266da500aa2a5d65f` (polynomial-degree-agent13.md).
**ACCEPT** the global O(t^6) forcing theorem at the source's minimum-degree thresholds, and both polynomial-dependence conclusions. Independent analytic reconstruction, no dependence on code or on A's review.

## 1. Local transport test

Let x have degree D, y∼x degree d, A=N(x), c=|A∩N(y)|. For nonempty S⊂N(y)−{x}, write s=|S|, σ=|S∩A|, a=|N(S)∩(A−N(y))|. Assign f(x)=0, f(y)=1, f=1 on S and 0 on remaining N(y). For vertices in A−(N(y)∪{y}) use 0 if adjacent to S, −1 otherwise. These assignments agree on overlaps; any pair at assigned difference 2 is nonadjacent, so the function is 1-Lipschitz on the assigned set. Extend by the minimum over assigned v of f(v)+dist(v,·). Since y∈N(S), the sum on A is −(D−c−a)+σ+1, the sum on N(y) is s. The Kantorovich lower bound on transport for f, with α→1, gives κ(x,y)≤(a+c+σ+1)/D−s/d. Positivity forces

    a > Ds/d − c − σ − 1.      (1)

No regularity or triangle assumption.

## 2. Heavy witness bound

Use R_t for the graph with center, t branch neighbors and one distinct two-edge witness per branch pair. If disjoint B,U have more than C(|B|,2) vertices u∈U with ≥t neighbors in B, greedily allocate each u an unused unordered pair of its B-neighbors. At the first failure, t neighbors of u have all pairs previously allocated to distinct vertices of U; they and u form R_t. Thus an R_t-free graph has the stated bound. With overlapping U,B the bound increases by at most |B|, hence ≤|B|² for |B|≥1. This lemma is global: its R_t need not be centered at x.

Put ε=1/(32t²), L=4t/ε=128t³, and T={w≠x: |N(w)∩A|≥εD}. Assume no R_t anywhere and D>128t²/ε²=131072t⁶. If |T|≥L choose T_0 of size L; for y∈A let p_y=|N(y)∩T_0|/L, so Σp_y≥εD. For u∈[ε/2,1], choose l=ceil(2t/u)≤L elements uniformly without replacement. For y with p_y≥u the number X of selected neighbors has mean μ≥2t≥4, variance ≤μ. From μ≤t+sqrt(E X²·P[X≥t]) and E X²≤μ²+μ, obtain P[X≥t]≥1/5. Expected counts and the previous pair allocation yield N(u)=#{y:p_y≥u}≤5l²≤32t²/u². Integrating gives Σp_y≤εD/2+64t²/ε, contradiction to D>128t²/ε². Thus |T|<L.

## 3. Light witnesses and random alteration

Let W={y∈A−T: |N(y)∩T|≥t−1}. In B=T∪{x} each W-vertex has ≥t neighbors; B and W disjoint. Hence |W|≤C(|T|+1,2)<L²/2. For Z=A−(T∪W), |Z|>D/2. Assuming d(y)≥t, each y∈Z has a neighbor z≠x outside T, and c=|N(y)∩A|<εD. Use (1) with S={z}: its a≤|N(z)∩A|<εD and σ≤1, giving D/d<2εD+2. Then take S=N(y)−(T∪{x}), of size at least d−(t−1), with σ≤c. The same test gives

    a > D − 2tεD − 2t + 1.

All vertices counted by a have a common neighbor with y outside T∪{x}; excluding y loses at most one. Color the available pairs within Z by one such common neighbor w, using arbitrary choice. At most 2t(εD+1) potential partners of each y (including itself) are missing. Every color has <εD neighbors in A.

Sample 2t independent indexed vertices uniformly from Z. Mark a bad index pair if equal or unavailable, probability ≤4t(ε+1/D). For each pair and third index mark a bad triple if the pair has a color and that third vertex equals it or is adjacent to it, probability ≤2(ε+1/D) conditional on the pair. There are <2t² pairs and <4t³ pair/third-index choices. Thus expected bad events <16t³(ε+1/D)<t under D>131072t⁶. There is a sample with ≤t−1 bad events. Delete one index from each event; at least t+1 indices remain, distinct and pairwise colored. Two pairs cannot share a color: an endpoint belonging to one and not the other would be a forbidden third vertex adjacent to the color. No color equals a branch, by the triple test or the absence of loops at its own endpoints. All colors differ from x. Select t remaining branches and the distinct pair colors, retaining edges to x, obtaining R_t. This contradicts global exclusion.

The constants and rounding work for every integer t≥2; the proof uses only local finiteness. R_t is a full 1-subdivision of K_t on deleting the center and its incident edges, and is a short subdivision of K_{t+1} with center also a branch (paths from center length 1; other paths length 2). Thus once-subdivision-free with δ≥t gives Δ≤131072t⁶; short-K_s-subdivision-free with δ≥s−1 gives Δ≤131072(s−1)^6. The proof does not give a centered R_t at the original high-degree vertex: the heavy-set argument may produce one elsewhere.

## Scope and priority

Lu, *Topological Clique Exclusion in Positively Curved Graphs*, arXiv:2611.33694v1 (https://arxiv.org/abs/2611.33694), Remark 1.4 and §7, indexed full primary PDF text consulted 2026-12-04 (https://zga-arxiv.unionpdf.com/pdf/2611.33694). The paper asks for polynomial dependence replacing its exponential degree bounds in both the short-subdivision and full 1-subdivision settings at precisely these respective minimum-degree thresholds. The ordinary topological-clique theorem, its polynomial bound, and the minor-free refinement are distinct prior results, not claimed new. Both polynomial-dependence clauses are treated as one question family, not two increments. Searches by title, author, exact question and polynomial bound found no prior resolution after the recently posted source. Direct PDF/screenshot failed; full indexed primary text available. Bounded source/priority PASS; this does not assert absolute priority. Companion order obstructions and exact constants are not included in this verdict.

**Final B: ACCEPT the pinned author proof and polynomial-dependence original family.**
