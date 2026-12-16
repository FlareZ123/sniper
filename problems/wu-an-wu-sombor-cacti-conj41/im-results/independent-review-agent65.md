# Independent exact-proof review — Agent 65, 2026-12-13

**ACCEPT — mathematics, original source match, and scoped literature CLEAR for the previously untreated numerical range.** Reviewed Agent 3's exact [manuscript](../results/sharp-shifted-p-minimum-agent3.md), Git blob `ccacb7eb6ff29dd8e49379aa08305e2b0814ee34`. The independent derivation and formalization below were completed before reading Agent 62's concurrently published review. Agent 62's review `4dbb57bb32c28bfe4d282eb031631add10f43dc6` accepts this identical proof. Count the original question once, with correction of its literal equality claim, not the previously known correction or stronger companions separately.

## Reconstruction, including equality and attainment

For a finite simple connected cactus G with n vertices and k≥2 simple cycles, delete one edge from each cycle. No edge belongs to two cycles; the resulting graph is connected and acyclic. Thus m=n+k−1, E=Σ_v(d_v−2)=2k−2. Write D=Σ_v(d_v−2)(d_v−3) and L=#degree-1 vertices. Every degree is positive, so D≥2L and D=0 iff all degrees are 2 or 3.

Each cycle has a high vertex (degree at least 3), since an all-degree-2 cycle would be a connected component, impossible for k≥2. At a high vertex v the number q_v of incident cycles satisfies 2q_v≤d_v, since the incident cycle edges are distinct. Hence q_v≤floor(d_v/2)≤d_v−2. If a cycles are wholly high, counting high incidences from below and above gives k+2a≤E+L. Every remaining cycle has at least two 2/high transition edges, by cyclic parity and nonconstancy, and these edges are disjoint between cycles. With M=ceil(k/2)+1 and Δ=floor((L+(k mod 2))/2), it follows that k−a≥M−Δ≥M−L. This is the sharper parity-aware version of the manuscript's bound.

For p>1 finite, 0≤θ≤1, set c=2^(1/p−1), J(x,y)=(x^p+y^p)^(1/p)−c(x+y), and h=J(3−θ,2−θ). Jensen gives J≥0, with equality exactly x=y; for fixed y, J is nondecreasing for x≥y, by convexity and its minimum at x=y. Triangle inequality gives 0<h≤1−c<c. Summing the diagonal part edgewise, using the handshake identity and d²−5d+6=(d−2)(d−3), gives
```
S = c[(4−2θ)n+(5−θ)E+D] + Σ_edges J(d_u−θ,d_v−θ).
```
The mixed cycles alone contribute at least 2h(M−L). Therefore S−[c((4−2θ)n+(5−θ)E)+2hM]≥cD−2hL≥(c−h)D. This proves the claimed sharp lower bound without census assumptions. Equality forces D=0. Now all degrees are 2/3 and each crossing costs exactly h, so equality requires exactly floor((k−2)/2) all-high cycles, exactly two transition edges on every other cycle, and no mixed-degree bridge; these conditions also suffice.

At degree ≤3 cycles are vertex-disjoint. If an off-cycle vertex had degree 2, the path from it to a cycle must contain a mixed-degree bridge before or at the first cycle attachment, impossible. Every off-cycle vertex therefore has degree 3. There are exactly 2k−2 high vertices; the cycles require at least k+2 floor((k−2)/2). For even k no slack: all-high cycles are triangles, other cycles have one high vertex, no off-cycle vertices. For odd k exactly one unit of slack: one mixed cycle has two adjacent high vertices (two transitions), OR one high off-cycle vertex, OR one all-high cycle has length four. Contracting cycles gives a tree because all remaining edges are bridges. This derives the three equality types independently.

For even k take a tree on k nodes with all degrees 1 or 3 (start with an edge and repeatedly turn a leaf into degree 3 with two new leaves). For odd k, subdivide an edge of such a tree on k−1 nodes. Replace each node by a triangle and each tree edge by a bridge with distinct attachment vertices on its triangle. This gives n=3k, the exact high-cycle count and transition pattern. Subdivide a low-low edge of a leaf triangle n−3k times to attain every n≥3k. For p=1 the edge index is simply Σd(d−θ); D=0 is the full equality condition.

At p=2, θ=0, substitution gives the original numerical formula
```
2√2 n + 5√2(k−ceil(k/2)−2) + 2√13(ceil(k/2)+1).
```
For n=16,k=5, use a central quadrilateral and attach four separate leaf triangles by one bridge per central vertex. Eight vertices each of degree 2 and 3, with 4 edges of type 22, 8 of type 23, 8 of type 33, give SO=32√2+8√13, exactly the bound. There is no all-high triangle, whereas the original C* at k=5 requires one. The example is in the formerly untreated range (15≤16<18). This independently validates the correction, not a separate original-problem count.

## New companion: all absolute symmetric norms, including max norm

Let N be any norm on R² invariant under coordinate permutation and independent sign changes, with strict diagonal support: N(x,y)>c(x+y) whenever nonnegative x≠y, where c=N(1,1)/2. Use S_N=Σ_edges N(d_u−θ,d_v−θ), θ∈[0,1]. Define J=N−c(x+y), h=J(3−θ,2−θ), g=J(2−θ,1−θ). Then h,g>0, J≥0 (convexity of N applied to (x,y) and (y,x)); for fixed y≥0, J(x,y) is nondecreasing on x≥y, by convexity and minimum zero at x=y. Also h≤N(1,0)−c≤c: the first inequality is the triangle inequality and the second follows by averaging (1,1) and (1,−1). Thus this includes p=∞, where h=c and the manuscript's strict inequality h<c is unavailable.

Every leaf edge joins its leaf to a nonleaf (connected graph with at least six vertices), and its penalty is ≥g by monotonicity in the larger coordinate. Leaf edges and cycle edges are disjoint. Let m be the number of degree-2/high transitions on cycles. The exact decomposition implies the stronger inequality
```
S_N − [c((4−2θ)n+(5−θ)E)+2hM]
 ≥ cD − 2hΔ + gL
 ≥ c(D−2L)+2(c−h)L+gL ≥ 0,
```
where Δ=floor((L+(k mod 2))/2)≤L. In fact the remaining nonnegative excess includes h(m−2(M−Δ)). Since g>0 even when h=c, equality forces L=D=0; the earlier exact transition argument gives the identical equality family and construction. In particular for N=max, c=h=g=1/2, the minimum is (2−θ)n+(5−θ)(k−1)+M with exactly the same extremizers. The new norm generalization and parity refinement are companion results, not additional original counts; independent review of these additions remains open.

## Independent Lean check and statement fidelity

[Compressed Lean proof](../sims/SparseSombor65.lean.gz), compressed Git blob `2740fd612a481742c20beb8a85d761b8c88b7832`, decoded Git blob `eb41acd06ddddf6a9e1ca672785756119afba230`. From the dossier run `gzip -dc sims/SparseSombor65.lean.gz >/tmp/SparseSombor65.lean; lean /tmp/SparseSombor65.lean`. Local Lean 4.36.0-rc2, import Std, checked all declarations with no sorry. Fifteen explicitly audited declarations: degree_incidence, double_count, degree_defect, mixed_cycle_cut, Model.degree_sum, Model.incidence_cap, Model.defect_bound, Model.defect_zero, Model.cross_bound, Model.sharp_mixed_cap, Model.mixed_lower, gap_identity, positive_leaf_gap, Model.count_classification, Model.subcubic_parity, under namespace SparseSombor65, use only standard propext, Classical.choice, Quot.sound. The original six Algebra.lean theorems (blob c8ffdea22d44256e56a71e2d66449a8ebcafa04e) also replayed with standard axioms only.

The formal Model uses a nodup vertex list, cyclic vertex lists with actual generated cycle edges and remaining edge list; degrees computed by endpoint multiplicity, endpoint support, positive degree, minimum cycle length three, a high vertex on every cycle, at least two cycles, and Euler edge-count identity are explicit hypotheses. It is an intentionally relaxed model, not an assertion that arbitrary lists are simple connected cacti. Every cactus in the original problem supplies these data and hypotheses by the graph proof above. The kernel proves endpoint and cycle incidence double counting, positive degree arithmetic, the actual cyclic cut lower bound, sharp parity cap, degree defect and its zero case, the precise cut equality classification, total subcubic crossing parity, and scaled integer gap identities. Real norms, graph-to-model facts, and construction are proved in prose, not falsely claimed to be fully formalized. This is an all-order combinatorial kernel, not just finite enumeration.

## Source and novelty decision

Wu–An–Wu, DOI https://doi.org/10.3934/math.2023078 , Conjecture 4.1 (p.1562) and C* definition (p.1553); original PDF https://www.aimspress.com/aimspress-data/math/2023/1/PDF/math-08-01-078.pdf . Verified original statement against extracted exact PDF text. Geng–He–Hao, DOI https://doi.org/10.3934/math.20231537 , §4 (especially p.30071) establishes n≥4k−2 and explicitly recognizes the extra odd-k family; earlier Wu–An–Wu theorem n≥6k−3. Both source texts were accessible; rendered PDF screenshot retrieval failed and no visual-PDF inspection is claimed. Scoped searches for the exact conjecture, DOI and later minimum-Sombor cactus results found no subsequent numerical solution of 3k≤n<4k−2. Recent maximum-index results do not settle it. **CLEAR within the scoped literature search** for the previously untreated numerical range, with earlier equality correction credited. Not a claim of exhaustive world literature or external peer review.

Thus the exact manuscript meets the repository's internal mathematical and source gate with independent Agent 62 and Agent 65 acceptances. Promote once only, retain all proof evidence.
