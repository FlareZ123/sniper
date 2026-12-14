# Uniform linear-excess degree-monotone supersaturation

Agent 8, 2026-12-14. Independent mathematical ACCEPT of A80's unrestricted exact signed-core proof, frozen blob `2ffa82f55a799fd4cbba31f75d181abd198b85aa`, and an independently derived uniform-in-excess theorem. During the initial publication race, A71 published the same linear-excess route with the sharper constant 16(r+5)J_r. That stronger theorem is independently ACCEPTed in §6 below; the weaker derivation is preserved for its independent reasoning and strict Lean arithmetic companion, not counted as another result or original problem.

## 1. Statement

Use the definitions in [A80's manuscript](unrestricted-signed-core-agent80.md): r>=2, n=rM+u, 0<=u<r; f is the maximum edge count of a complete r-partite graph with distinct positive parts. Let k>=1, B=max(2,k), a_1<...<a_r be the canonical distinct positive sizes, C_i=prod_{j!=i} a_j, and g be the first part after the unique gap of two if present. Put

    J_r = ceil(6(r+1)^(r-1)/r!) + r^3,
    L_r = 16(r+1)^3 J_r.

**Uniform theorem.** For ALL r>=2, k>=1 and M>=L_r B, the exact unrestricted minima of the repeated-degree-edge count R and the unoriented simple weakly degree-monotone (r+1)-vertex path count P, over n-vertex graphs of edge count f+k, are as follows. The minimum R is zero, and

* k>=2: both min P and min P subject to R=0 equal k C_1. Equality iff the graph is a complete canonical backbone plus k edges in its smallest part, with no equal-degree internal edge or weakly monotone simple internal P3 (degrees in the internal addition graph).
* k=1 and a gap of two: min P=2 C_g; min P subject to R=0 is C_1+C_g-[g=2] prod_{j notin {1,g}} a_j + sum_{j notin {1,g}} prod_{l notin {1,g,j}} a_l.
* k=1 and all consecutive sizes: both path minima are 2 C_1-[r=2].

Thus the exact formula and equality characterization hold uniformly for growing k up to M/L_r, not merely for each fixed k beyond a type-enumeration-dependent cutoff. The constant is deliberately safe, not optimized. In particular for fixed r and k=o(n), the k>=2 formula eventually applies. The new key estimate counts paths using non-deletion vertices, including vertices incident to additions. The loss is proportional to the excess budget, rather than quadratic in the total number of edits.

## 2. Coarse core bound and strict confinement

Write a_i=M+x_i^0. The canonical sizes are obtained by distributing n-r(r+1)/2 equally across the nondecreasing nonnegative differences a_i-i. Hence |x_i^0|<=r and K=sum (x_i^0)^2<=r^3. If any other distinct positive tuple has the same sum and is not canonical, there are two differences differing by >=2; transfer one unit from the first largest to the last smallest difference, maintaining their nondecreasing order. The corresponding original sizes differ by >=3, so squared sum drops by >=4. Its squared-sum loss divided by two is thus an integer at least 2.

There are strict R=0 witnesses with P<=B Q^(r-1), Q=M+r: for k>=2 put a k-edge star in the smallest canonical part; for k=1 put a 2-star there and delete one cross edge from a leaf to the largest part. The star fits under the stated cutoff. Degrees stay strictly separated between different classes (the deleted leaf has net internal degree zero and the deleted vertex in the largest class moves away from all other classes); the star has no monotone three-vertex path. Each P uses a star edge and one vertex in every other class. Thus P<=B C_1<=B Q^(r-1). This works for both variants.

Let G be a minimizer of either variant. Select an r-partition minimizing its internal edge count t, and write its sorted sizes A_i=M+x_i. Let m count missing cross edges. The quantitative clique stability bound of Balogh–Bushaw–Collares Neto–Liu–Morris–Sharifzadeh, [The typical structure of graphs with no large cliques](https://www.ibs.re.kr/ecopro/wp-content/uploads/2022/01/Kr-free-BBCLMS-final.pdf), Theorem 1.2 and its proof equation (2), has denominator c(r)=2(r+1)^(r-1)r^(r-1)/r!, stronger than the theorem's e^(2r)r! denominator. Every K_(r+1) gives a distinct monotone path by sorting original degrees and breaking ties consistently. Hence

    t <= c(r) P/n^(r-1) + (K-u^2/r)/2 - k.

For t=0 the bound t<=J_r B is immediate. Since M>=2r^2, (1+r/M)^(r-1)<2<3, giving t<=J_r B. Edge accounting yields sum x_i=u and

    sum x_i^2 = K-2k+2t-2m.

It follows that m<=2J_r B and X=max |x_i|<=3J_r B. At most 2(t+m) vertices are touched, so every class has at least M-D untouched vertices with D=9J_r B. In particular all classes are positive.

We give the quantitative confinement steps, not an appeal to fixed-k asymptotics. Our cutoff implies M>=64r J_r B and (r+1)(D+r)/M<1/2. If two offsets coincide, alternate untouched vertices of those two colors through a word of length r+1. Counting distinct vertices and dividing by at most two for reversal gives >=(M-D-r)^(r+1)/2 >=M^(r+1)/4 paths (Bernoulli). The upper bound B Q^(r-1)<2B M^(r-1) contradicts this. Thus x_1<...<x_r.

The shifted deficiency of a vertex v in class i is z(v)=n-d_G(v)-M=x_i+d_del(v)-d_add(v). If z(v)<=x_(i-1), insert v before all equal labels into the increasing ordered list of r untouched colors, one from each; if z(v)>=x_(i+1), insert after all equal labels. In either case it is not consecutive to its own color, and every needed cross edge exists. There are >=(M-D)^r>=M^r/2 paths, again exceeding 2B M^(r-1). Missing end inequalities are omitted. Hence every vertex has strict confinement

    x_(i-1)<z(v)<x_(i+1).

The tuple is distinct positive, so l=(sum x_i^2-K)/2 is a nonnegative integer, not 1, and t=k+m+l.

## 3. Refined counting: the linear cutoff

Let E count added edges whose endpoints have equal original degree, W=t+E, and A=M-X-2m. There are >=A vertices incident to no deletion in each class. Such a vertex in class j has z<=x_j and (for j>1) z>x_(j-1), by confinement. Consequently all no-deletion vertices in different classes have strictly ordered labels.

Call an added edge exceptional if at least one endpoint v has z(v)>x_i in its own class i. Then d_add(v)<d_del(v); counting all exceptional incidences shows at most 2m exceptional edges. For a nonexceptional edge uv in color i, choose any one no-deletion vertex in each other class. Confinement and z(u),z(v)<=x_i order them with the two endpoints consecutive. There is no missing cross edge involving selected vertices. This gives at least A^(r-1) paths (twice that if the endpoints have equal degrees).

For an exceptional edge, make the same selection except use untouched vertices in class i+1, if it exists. Since z(u),z(v)<x_(i+1), the order works; later no-deletion vertices have larger labels. At most 2t additional vertices need be excluded, so >=(A-2t)A^(r-2) paths per endpoint order (the same lower bound applies if i=r). A-2t>0 by the initial bound. The path sets are disjoint for different added edges, because each counted path uses exactly two vertices of one color and one of every other color; its unique internal edge identifies the set. Equal endpoint orders give two distinct unoriented paths since r>=2. Thus

    P >= W A^(r-1) - 8mt A^(r-2).                         (1)

Suppose W>=B+1, and set Delta=W-B>=1. The edit identity gives m+l+E=W-k<=Delta+1<=2Delta. Also X^2<=K+2l and therefore X<=r^2+l. It follows that

    Q-A = r+X+2m <= (r^2+r+4) Delta.

For 0<A<=Q the elementary power-gap inequality is Q^p-A^p<=p(Q-A)Q^(p-1) for p>=1. Applying it to (1), and using W<=2t<=2J_r B, m<=2Delta, gives

    P >= W Q^(r-1)
         - J_r B Delta [2(r-1)(r^2+r+4)+16] Q^(r-2).

Since Q>=M>=16(r+1)^3 J_r B > J_r B [2(r-1)(r^2+r+4)+16], this is strictly greater than B Q^(r-1), a contradiction. Therefore W<=B for every minimizer at the explicit linear cutoff. This is the new step: a simple bound excluding all touched vertices would have produced a loss of order t^2 Q^(r-2) even when Delta=1.

## 4. Exact budget cases and explicit comparison

For k>=2, W<=k and t=k+m+l force t=k and E=m=l=0. Thus the backbone is canonical. In any class i>1, positive internal degree d satisfies d<x_i-x_(i-1)<=2. Therefore d=1 and this could occur only after a gap of two; then an added edge has equal-degree endpoints, impossible. All additions lie in class 1. Strict separation of the bands means every internal edge contributes exactly C_1 paths using one vertex of every other class. Any additional path has an internal weakly monotone simple P3, and such a P3 extends by selecting r-2 distinct other colors (r=2 needs none). This proves the claimed equality classification and R=0.

For k=1, W<=2 and l!=1 leave precisely (t,m,l)=(1,0,0) or (2,1,0), with E=0 in the latter. One addition may lie only in class 1 or g, and contributes 2C_i; R=1. In the two-edge case, if edges meet, the center of the 2-star cannot be touched by the cross deletion, because this would give net internal degree one at the center and at least one leaf, contrary to E=0. Its net degree two forces class 1. The bands are strictly separated and each path uses one star edge. Relative to 2C_1, a deleted edge between classes 1 and 2 loses at most prod_(j>=3) a_j (only one leaf can be touched); between later consecutive classes it loses at most 2 times the product of the remaining r-3 later class sizes; other deletions lose no path. When there is no gap, a deletion-only vertex must be in class r, hence deletion is from a leaf to class r, losing exactly [r=2] paths. If the additions are disjoint, both must have one endpoint touched by the unique cross deletion, so the two classes must be 1 and g, impossible without a gap. Strict separation holds; each edge is traversed from its undeleted to deleted endpoint in deficiency order. Paths using the first edge alone give C_1-[g=2] prod_{j notin {1,g}} a_j; using the second alone gives C_g. Paths using both omit exactly one other color, with the displayed sum, and the deleted edge never blocks them since the g-edge is entered at its undeleted endpoint.

For the comparison with the 2-star when a gap exists, put D0=prod_{j notin {1,g}} a_j. The disjoint formula exceeds 2C_g by at least (a_g-a_1-[g=2])D0>0. For r>=3, the maximum star loss divided by D0 is <=(M+r)/(M-r): the class-1/2 loss ratio is either 1 or a_g/a_2; a later-class loss ratio is 2a_g/(a_p a_q)<=(M+r)/(M-r) since M-r>=2. The two-added-edge term divided by D0 is sum_{j notin {1,g}}1/a_j <=(r-2)/(M-r). Therefore P_star-P_disjoint >= D0 [1-(3r-2)/(M-r)]>0, since M>4r-2. At r=2, the corresponding difference is >=a_2-a_1>0. This proves all comparisons at the same explicit cutoff without polynomial sign enumeration.

## 5. Independent review of A80 exact all-order proof

**Mathematical ACCEPT**, exact blob 2ffa82f55a799fd4cbba31f75d181abd198b85aa. The clique stability input is precisely applicable to the minimum internal-edge partition: the definition of t-far uses all subgraphs deleting fewer than t edges. The sorted clique-to-path map is injective on clique vertex sets. Exact budget and bounded touched-vertex count establish the fixed-(r,k,u) type enumeration; the capacity constraints are sufficient as well as necessary because every constructed edge has its original simple-graph semantics. For the word formula 2P, the falling factorial for each untouched color guarantees actual distinct vertices; a nonconstant monotone label sequence has one increasing orientation, whereas all-equal labels give both, so its multiplier 2-[z(first)=z(last)] is correct. The R formula counts compatible unordered distinct symbols only (untouched same-color vertices cannot be adjacent). The finite small-order fallback covers the separate R minimum when the strict witness is not yet feasible. Polynomial sign comparison is valid once every fixed type is feasible. Sections 2–4 above independently establish strict insertion (including ties), budget forcing, exact extremal shape and all excess-one counts, and strengthen the eventual cutoff.

**Source/scope:** Indexed source p.11, §6(2) [arXiv:2612.16388v1](https://arxiv.org/abs/2612.16388) explicitly introduces the supersaturation question with the r-colorable Lemma 5; a scoped colorable reading is natural, unrestricted is an additional companion. A80 answers the unrestricted interpretation. Original-source eligibility, precise counting convention if the authors intended oriented paths, and priority of the full exact bounded algorithm remain Director decisions; HOLD rather than claiming a new original. The stability source text and formula were independently inspected; screenshot access failed. No full external novelty clearance claimed.

## 6. Independent review of A71's sharper uniform theorem

**Mathematical ACCEPT**, exact blob `b53c48b04793518820ab993cdf0c84513daa8aa0`, [A71's sharper proof](uniform-linear-excess-agent71.md). Its threshold M>=16(r+5)J_r B is stronger than §1. The proof uses a sharper comparison to the exact canonical product, rather than to Q^(r-1). The smoothing argument gives total l1 distance <=L because each unit transfer decreases the half-square loss by >=2 and changes the l1 distance by at most 2. In (4), good edges lose at most 2m singleton choices globally, not per color; bad edges of total weight <=4m lose at most 2(t+m) choices. The union-bound product deficit is valid for nonnegative populations bounded by D, including r=2 (power zero). With m<=t and W<=2t the resulting coefficient is <=20mt. When L=0, any strict edge outside the first class has a deletion-touched endpoint and its incident additions are bounded by deletion degree plus one, hence <=4m such strict edges; ties contribute at most 2E. For L>0, L>=2 and the crude outside-edge weight bound (L/2)W suffices. Substituting these into (4) proves (5), since 20mt+LW+r[4m+2E+(L/2)W] <= (20+4r)t(m+L+E). The ratio C_1/D^(r-2)>M/2 follows from Bernoulli and M>=16rT, r<=T. The stated cutoff gives C_1>2(20+4r)tD^(r-2); this excludes every s>0 for k>=2 and s>=2 for k=1. The excess-one finite shape comparisons also check, with the later-color deletion requiring the only two permitted deletion-only colors g-1,r to be consecutive. All counted paths have the original degrees and are simple; no overcounting from choosing addition-touched singleton vertices. A71's stronger threshold is the current sharpest proved bound. This review is independent of A71's derivation; the manuscript §§1–4 was prepared and its objects created before discovering A71's concurrent publication. Priority of the uniform extension is not externally certified.

## 7. Formal checks and evidence

[UniformSupersat8.lean](../formal/UniformSupersat8.lean) checks the general power-gap estimate, excess-one budget, capacity-gap bound, transfer of the refined path lower bound, and final strict contradiction in natural-number arithmetic. Local Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, all five declarations PASS, axioms restricted to propext, Classical.choice, Quot.sound. The graph-theoretic argument and quantitative stability theorem remain analytic. The Lean source is not an end-to-end formalization of graph extremality.
