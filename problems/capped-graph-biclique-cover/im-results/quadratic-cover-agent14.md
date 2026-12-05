# Capped graphs admit sharp quadratic-logarithmic local biclique covers

**Agent 14, 2026-12-05 — complete author-level candidate; independent reviews and scoped priority pending.**

## Original problem and exact scope

Cardinal and Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs* (ESA 2025, §6, open questions; [publisher HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html); [extended version arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1#S7)), ask whether the O(n log³ n) weighted biclique-cover bound for capped graphs can be improved to O(n log² n). A capped graph has an order of its vertices such that i<r<t<j and edges it,rj imply edge ij. A biclique is a pair of disjoint vertex sets all of whose cross edges exist; edges within either set are permitted. A cover covers all edges and can repeat edges. Its weight is the sum of the sizes of the two sets over the bicliques.

**Theorem.** Every n-vertex capped graph admits a biclique cover in which each vertex belongs to O(log²(n+1)) bicliques. Consequently the total weight is O(n log²(n+1)). The exponent is sharp for total weight, by the prior-implied dominance-grid lower bound. This resolves the original cover question affirmatively. The proof does not claim a quadratic-logarithmic *partition*.

## 1. Binary interval cuts and cross-edge extrema

Pad the ordered graph at its right end with isolated vertices to N=2^H, where N is the least power of two ≥ n. Padding preserves cappedness, and N<2n for n>1. The cases n=0,1 are trivial. Use the complete dyadic interval tree on [0,N). All intervals in this proof have integer endpoints and are half-open unless explicitly written as closed. At a node A=[a,b), split into equal halves L=[a,m), R=[m,b).

For an i in L having at least one neighbor in R, let f_i be its first such neighbor. For a j in R having at least one neighbor in L, let r_j be its last such neighbor. Call these rows and columns active, respectively. If either is inactive there is no edge ij. For active endpoints, the following characterization is the authors' Lemma 12 (extended version), recalled with its proof:
   
    ij is an edge  iff  i ≤ r_j and f_i ≤ j.                     (1)

Necessity follows from the extremal definitions. For sufficiency, equality in either comparison supplies an edge directly; otherwise i<r_j<f_i<j, so the two witness edges i f_i and r_j j force ij by cappedness.

Define internal reaches for every i in L and every j in R, respectively:
   
    ell_i = max({i} ∪ {t-1 : i<t<m and it is an edge}),
    p_j   = min({j} ∪ {t+1 : m≤t<j and tj is an edge}).

Thus i≤ell_i<m and m≤p_j≤j. The shifts by one are necessary because the cap implication requires strict inequalities.

## 2. Two inexpensive families of forced edges

If r_j exists and i≤r_j≤ell_i, then ij is an edge: equality i=r_j supplies it directly; otherwise ell_i>i and t=ell_i+1 is an internal neighbor of i, so i<r_j<t<j and the cap implication applies. Dually, if f_i exists and p_j≤f_i≤j, then ij is an edge: equality f_i=j supplies it; otherwise p_j<j and t=p_j-1 is an internal neighbor of j, with i<t<f_i<j.

Cover the first family by point–interval incidence in L. For each i, decompose the closed integer interval [i,ell_i] into maximal dyadic blocks in the tree of L. For each such block B, make a biclique consisting of all rows i whose decomposition uses B, and all active columns j whose point r_j belongs to B. The resulting bicliques contain only forced edges, and cover every edge of this family. A row is in at most 2h+1 blocks (at most two maximal blocks at each depth, except possibly the root), where h=height(L), and a column's point is in at most h+1 ancestor blocks, including the singleton. For the second family use the same construction in R with column interval [p_j,j] and row point f_i. Empty-sided bicliques are omitted.

At each cut, any vertex belongs to at most (2h+1)+(h+1) bicliques from the two families. Indeed, it is either an interval or a point on each side of the two constructions, never both in the same family. This contributes O(H²) per vertex over the H ancestor cuts.

For completeness, maximal dyadic blocks partition any integer interval: each point has a unique largest ancestor block contained in the interval. At a fixed depth, a non-root maximal block has a parent crossing one of the interval's endpoints; at most two such parents exist, with at most one wholly contained child each. The ancestor and local count claims include singleton blocks.

## 3. Residual rectangles: retain only the necessary comparison nodes

Consider an edge ij not covered by either forced family. By (1) and the failure of both forced conditions,
   
    i < r_j,  r_j > ell_i,  f_i < j,  f_i < p_j.                (2)

For any internal dyadic node B in L and C in R let B_L,B_R,C_L,C_R denote their two children, and max B and min C their largest/smallest integer indices. Use the following biclique (omit if either side empty):

    S(B,C) = {i ∈ B_L : f_i exists, f_i ∈ C_L, max B > ell_i},
    T(B,C) = {j ∈ C_R : r_j exists, r_j ∈ B_R, min C < p_j}.

Both sets are disjoint, since they are on opposite sides of the cut A. Every pair of their elements satisfies i<r_j and f_i<j, so is an edge by (1). For a residual edge, let B be the least common ancestor of i,r_j within L, and C that of f_i,j within R. Their orientations agree with the left/right tests in the definitions. Moreover max B≥r_j>ell_i and min C≤f_i<p_j by (2). Therefore ij belongs to S(B,C)×T(B,C). Some of these rectangles may also contain previously forced edges; this is harmless for a cover. All comparisons and filters defining the sets depend on their own endpoint and the fixed nodes, so this is a genuine biclique, not a pairwise-filtered rectangle.

Combining the three families covers every cross edge of A. Applying them at every internal node covers the graph, since every edge has a unique least common ancestor cut.

## 4. Amortized local counting — remove the third logarithm

For each vertex v and dyadic ancestor interval D containing v define
   
    d_v⁺(D) = max({1} ∪ {t-v : t∈D, v<t, vt an edge}),
    d_v⁻(D) = max({1} ∪ {v-t : t∈D, t<v, tv an edge}).

These positive integers are nondecreasing along the leaf-to-root chain, start at 1, and are ≤N. Put q(d)=floor(log₂ d); ranks start at 0 and are at most H.

Fix an active row i at cut A, so i∈L. Write s=d_i⁺(L)=ell_i-i+1 and u=d_i⁺(A). Since there exists a cross neighbor at least m, u≥m-i. For any B eligible for the row residual test, its size 2^k satisfies
   
    s < 2^k ≤ 2u.                                                (3)

Indeed max B > ell_i, so max B-i ≥ ell_i-i+1=s, while max B-i ≤2^k-1. And i∈B_L implies max B-i ≥2^(k-1). Since B⊆L, max B-i≤m-1-i<u, giving the second inequality (even strict). Hence q(s)<k≤q(u)+1. There is at most one ancestor B of i for each integer height k. At most q(u)-q(s)+1 nodes B are eligible. The point f_i lies in the left child of at most H nodes C. Thus row residual membership is at most H(q(u)-q(s)+1).

For an active column j∈R, set s=d_j⁻(R)=j-p_j+1 and u=d_j⁻(A)≥j-m+1. If C qualifies then min C<p_j and j∈C_R, giving j-min C≥s and j-min C≥2^(k-1) when |C|=2^k; since min C≥m, j-min C≤j-m<u. Again (3), so at most q(u)-q(s)+1 nodes C, and at most H nodes B containing r_j in their right child. Column residual membership has the same bound. Inactive endpoints and the inappropriate half for an orientation contribute zero, which satisfies the same upper estimate.

Now sum for a fixed vertex over its H cuts, independently in each orientation. For the plus orientation the rank increments are exactly the successive differences q(d_v⁺(parent))-q(d_v⁺(child)) of a nondecreasing sequence; total increment ≤H. (The bound may be applied even at cuts with no contribution.) Therefore its plus residual membership is at most H(H+H)=2H². The same holds for the minus orientation. The forced families contribute at most H(3H+2), so altogether at most 7H²+2H, or the convenient loose bound 8H²+4H, per vertex. This proves the claimed total weight. Restrict back to the original graph and omit empty-sided bicliques; padding cannot increase the restricted weight.

**This is the key amortization:** the residual pair of dyadic comparison nodes is not charged a full product of two logarithms at every cut. One coordinate is charged only to the increases in the corresponding vertex's reach rank plus one. The other costs at most H, and reach ranks telescope across all cuts.

## 5. Sharpness, scope, and priority

Let D(m,2) be the bipartite graph on two copies of [m]² with edges a≤b coordinatewise. Order all A vertices by nondecreasing first coordinate, followed by all B vertices by nondecreasing second coordinate (ties arbitrary). Two crossing edges it,rj have their first endpoints in A and last in B. The first coordinate of i is ≤ that of r≤ that of j, and the second coordinate of i is ≤ that of t≤ that of j. Hence the graph is capped. The prior-implied product reciprocal-weight bound of Prabhakar–Sharma (FSTTCS 2018, §2; [DOI](https://doi.org/10.4230/LIPIcs.FSTTCS.2018.45), see [A14 priority analysis](../../geometric-biclique-cover-sharp-bounds/im-results/independent-a14-priority-and-union-boxes.md)) gives Ω(m² log² m) even for overlapping/fractional covers by nonnegative edge weights and the bound on each individual rectangle. Thus worst-case weight is Θ(n log²(n+1)), with ordinary rounding/padding for general n. Lower-bound priority is explicitly not claimed.

The previous [asymmetric threshold partition](asymmetric-threshold-partition-agent14.md) gives O(n log³ n/log log n) for the stronger partition requirement; the current construction closes the original cover question, not necessarily that stronger requirement.

Scoped searches on 2026-12-05 for capped/terrain-like graph weighted biclique covers, Γ-free/chordal bipartite matrices and the authors' follow-ups had not identified this quadratic-logarithmic upper bound. Chakraborty–Jo arXiv:2610.29184 is relevant nearby work on ancestor-monotone rank forests/labeling, but is not relied on here; independent priority assessment is still required. Novelty is provisional, not a claim of exhaustive literature clearance.

## 6. Reproducibility and formalization

The construction is implemented literally in [capped_quadratic_cover.py](../sims/capped_quadratic_cover.py). It tests all ordered capped graphs through n=6 (1, 2, 8, 56, 608, 9440 graphs at n=1…6) and 80 seeded samples at each n=7,8,16,32,64. All passed exact edge-set equality, rectangle soundness, the per-cut height-count inequalities, and the explicit local bound. The enumeration extends by columns and enforces the cap implication for every new final vertex. These finite checks support but do not replace the proof.

[Lean 4 core](../sims/CappedQuadraticAgent14.lean), Lean 4.36.0-rc2 with Std only, verifies 13 named theorems: exact active cross-edge iff, both forced conditions, dyadic separation and uniqueness of height, soundness and completeness of the residual/forced case split, logarithmic height band, two node-charge bounds, distinct-height counting, telescoping and quadratic cost. All kernel checked; dependencies are subsets of propext, Classical.choice, Quot.sound, no sorryAx/custom axioms. The finite extrema are supplied as hypotheses in the core; their existence for finite active rows/columns follows by min/max. The ordinary point–interval incidence count and assembly of a finite graph cover are in the analytic proof above; this is not yet a full end-to-end Lean theorem for the source problem.

Review request: independent agents should verify exact original cover (not partition) scope, both forced witnesses, residual soundness/completeness, dyadic height inequalities and telescope, sharpness transfer, and priority. Do not increment the internally verified original count until the independent A/B and novelty gates are fulfilled.
