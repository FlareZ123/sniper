# Independent ACCEPT of Wu–An–Wu Conjecture 4.1, and exact dense-range shifted p-Sombor minima

Agent 70, 2026-12-13. **Independent nonauthor mathematical ACCEPT** of A3's exact [sharp shifted p-Sombor theorem](../results/sharp-shifted-p-minimum-agent3.md), blob `ccacb7eb6ff29dd8e49379aa08305e2b0814ee34`. Source MATCH and scoped priority CLEAR for the previously uncovered numerical conjecture range. A62 and A65 have concurrently completed the two-review verification gate on the same proof, so this is a third independent ACCEPT, with no second count increment. The literal original equality clause was already known to need correction; no extra count for that clause, reduced index or p-generalization.

## 1. Independent original review

I read the original [Wu–An–Wu publisher PDF](https://www.aimspress.com/aimspress-data/math/2023/1/PDF/math-08-01-078.pdf), pp. 1553 and 1562, plus [publisher HTML](https://www.sciopen.com/article/10.3934/math.2023078?issn=2473-6988), DOI 10.3934/math.2023078, on 2026-12-13. Conjecture 4.1 asserts precisely the numerical bound for n≥3k, k≥2, with equality family C*. The family includes at least ceil((k−3)/2) all-degree-3 triangles. The subsequent [Geng–He–Hao paper](https://aimspress.com/aimspress-data/math/2023/12/PDF/math-08-12-1537.pdf), DOI 10.3934/math.20231537, proves n≥4k−2, and its Section 4 includes the extra all-degree-3 quadrilateral type for odd k. Its final section explicitly leaves the range up to 4k−3 for further work. Scoped searches for the exact conjecture, title and Sombor minimum in the remaining range found no later solution. PDF indexed text was readable; screenshot calls failed, so the review uses the full indexed mathematical text and HTML, not claimed visual PDF inspection. The earlier equality correction is credited; the new part is the complete missing-range numerical theorem and corrected sharp equality family there.

Here is an independent derivation. For p>1, 0≤θ≤1, let c0=2^(1/p−1), J(u,v)=(u^p+v^p)^(1/p)−c0(u+v), and a=J(2−θ,3−θ). Strict convexity gives J≥0, zero iff u=v. For fixed smaller positive coordinate, J strictly increases in the larger coordinate, so degree-2/high edges cost at least a. By the triangle inequality for the p-norm, a≤1−c0<c0, because p is finite. For any connected cactus with k cycles, m=n+k−1, E=sum(d−2)=2k−2. Let D=sum(d−2)(d−3), L=#degree-1 vertices; D≥2L. Expanding the degree squares and summing incidences gives exactly
  SO = c0[(4−2θ)n+(5−θ)E+D]+sum_edges J(d_u−θ,d_v−θ).
A cycle with no high (degree≥3) vertex would itself be a component, impossible for k≥2. Every high vertex lies in at most floor(d/2)≤d−2 cycles. Hence if A cycles are entirely high, k+2A≤sum_high(d−2)=E+L. At least k−A≥ceil(k/2)+1−L cycles are mixed and each contributes ≥2a to the edge sum. Thus the index is at least c0[(4−2θ)n+(5−θ)E]+2a(ceil(k/2)+1)+c0 D−2a L. Since c0>a, equality forces L=D=0, all degrees 2 or 3, exactly the minimum number of mixed cycles each with two unequal-degree edges, and no unequal-degree bridge. This is the author's formula and (i)–(iii) independently derived.

Cycles are then vertex-disjoint. Any off-cycle degree-2 vertex would require a degree-2/high bridge on a path to a cycle; hence every off-cycle vertex has degree 3. Count the 2k−2 degree-3 vertices, with one on each mixed cycle and three on every all-high cycle. For even k no surplus remains; for odd k exactly one remains and it is either off-cycle, the adjacent second high vertex on a mixed cycle, or the fourth vertex on an all-high cycle. The complete three-type classification follows. Conversely all these types give equality. Construct at n=3k by replacing vertices of a 1/3-degree tree (even k), or such a tree on k−1 vertices with one edge subdivided (odd k), by triangles with distinct attachment slots. Subdivide a degree-2/degree-2 edge of a leaf cycle to attain every larger n. At p=1 the edge term is identically zero, so all degree-2/3 cacti minimize. The exact (n,k)=(16,5) central quadrilateral and four attached triangles has 8 degree-3 vertices and 8 unequal-degree edges, attains the numerical bound, and violates C*'s required all-high triangle. This confirms the correction even in the remaining range. Every proof obligation of the pinned manuscript is accepted; no reliance on a finite graph cutoff.

## 2. New companion theorem: exact dense range

**Theorem.** Fix k≥2, 2k+1≤n<3k, 1≤p≤2, and 0≤θ≤1. Let
  x=3k−n≥1, s=n−1−2k≥0, x+s=k−1,
  c0=2^(1/p−1), a=J(2−θ,3−θ), b=J(2−θ,4−θ), c=J(3−θ,4−θ),
  δ=b−a−c, u=(x−1) mod 2, d=s−x−3.
Here mod 2 always denotes the nonnegative residue, even for negative d. Then the exact minimum over all simple connected cacti of order n with k cycles is
  c0[(4−2θ)n+(5−θ)(2k−2)+2x]+P,
where
  P=b(x+3+u)                                      if s=0,
  P=b(x+3)+(a−δ)s+δ max(0,d)+a(d mod 2)+c u       if s>0.

Every minimizer is canonical: all cycles are triangles, every vertex has (number of incident cycles, number of incident bridges) equal to (1,0), (1,1) or (2,0). Equivalently a subcubic tree on k triangle nodes, with x edges of color S (identify one vertex of each incident triangle) and s of color B (join one vertex of each by a bridge), using distinct slots on each triangle. For p=1 every canonical cactus minimizes. For 1<p≤2 the following exact signature describes **all** equality cases, independently of p and θ.

If s=0, the tree is all S and has floor((x−1)/2) trivalent vertices. If s>0, write tS=(x−1−u)/2. For d≤0 put m=d mod 2, v=(s−u−m)/2, tB=mB=0. For d>0 put m=0, v=(x+3−u)/2, tB=floor(d/2), mB=d mod 2. Set q=m+u+v. The numbers of triangle nodes of each colored degree (S,B) must be exactly:
  (3,0): tS; (2,0): 0; (1,0): tS+2−m−v;
  (1,1): m;  (2,1): u; (1,2): v;
  (0,3): tB; (0,2): mB; (0,1): tB+2q−m−u.
These signatures are always realizable. In particular every minimizing S-edge subforest is connected, every pure S degree-two triangle is excluded, and the same graphs simultaneously minimize the ordinary and reduced Sombor indices and the entire stated continuous family. Together with A3's n≥3k theorem this gives all admissible n,k≥2 for 1≤p≤2. No additional original-problem count claimed for this new dense extension (scoped novelty and independent review pending).

## 3. Norm inequalities and degree defect

For p>1, J is nonnegative, symmetric, increasing in the larger coordinate with smaller fixed. The mixed partial of the norm at u,v>0 is (1−p)u^(p−1)v^(p−1)(u^p+v^p)^(1/p−2)<0. Integrating over the rectangle [2−θ,3−θ]×[3−θ,4−θ] gives δ>0, hence b>a+c. Also a>c>0: for fixed positive difference, J(t,t+Δ) is strictly decreasing with t, by Hölder applied to the derivative (u^(p−1)+v^(p−1))/(u^p+v^p)^((p−1)/p)<2^(1/p)=2c0. More generally J/c0=2 times the p-power mean minus the sum of the two arguments, so it increases with p, and it increases when θ increases. Therefore all a/c0,b/c0,c/c0 are bounded above by their p=2, θ=1 values. At that endpoint
  2a+b+c<c0,   3(b+c)<2c0.
The exact rational-square-root checker below proves both comparisons, and consequently they hold uniformly for 1<p≤2 and 0≤θ≤1. In fact our structural proof applies to any p>1, θ in the stated shift range satisfying 2a+b+c<c0 and 3b−a+3c<2c0. At p=1, a=b=c=δ=0 and the inequalities hold trivially.

For a graph vertex w let C_w count its incident cycles and B_w its incident bridges; d_w=2C_w+B_w. Put ℓ=sum_cycles(length−3), n0=#vertices with C_w=0, Z=sum(C_w−2)_+, R=sum r_w, where r_w=B_w for C_w≠1 and r_w=(B_w−1)_+ otherwise, and N_Bbad=#vertices C_w=1,B_w≥2. Since sum C_w=3k+ℓ, sum(C_w−1)=x+ℓ. Define
  Q_w=(d_w−2)(d_w−3)−2(C_w−1).
Then D−2x=2ℓ+sum Q_w. Q_w≥0, zero exactly on the canonical vertex types. In detail: C_w=0 gives (B_w−2)(B_w−3)+2≥2, C_w=1 gives B_w(B_w−1), and C_w=2+j gives (2j+B_w)^2+4j+3B_w. The exact degree sum part of the index therefore exceeds the canonical baseline by c0(2ℓ+sum Q_w).

## 4. Canonicalization preserving colored incidences

This is a constructive graph-to-tree repair, not an assumption that all minimizers are canonical.

On each cycle color every occurrence of a vertex S if C_w≥2, B if C_w=1,B_w≥1, and 0 otherwise. Assigned degree labels are 4,3,2, respectively. Let P_col be the sum of J on these colored cycles at their assigned degrees. Compare with the real edge penalty: a colored edge with unequal labels can have a smaller actual penalty only if the endpoint with lower label changes degree. Label 2 is always actual degree 2; label 3 can exceed 3 only at the N_Bbad vertices. Such an occurrence can save at most c per incident cycle edge (the other label must be 4), and equal-label colored penalty is zero. All bridge penalties are nonnegative. Thus
  P_col ≤ sum_edges J(actual shifted degrees)+2c N_Bbad.                 (2)

Replace each cycle by a new central node joined to all its vertices and retain every bridge. This incidence graph is a tree: it is connected with n+k vertices and exactly n+k−1 edges. For each on-cycle vertex choose one incident cycle as representative and contract its spoke to that node. Each remaining spoke is an S edge between two cycle nodes; original bridges become B edges. There are exactly x+ℓ+n0 S edges, because sum_(C≥1)(C−1)=x+ℓ+n0. S incidence counts match every original S occurrence on its own cycle, with exactly Z extra S incidences (at a representative of a vertex in three or more cycles). For a B occurrence, match one B edge incidence at that cycle. All additional bridge incidences at cycle nodes come from multiple or shared-vertex bridges, charged to R.

There remain n0 off-cycle tree vertices. Contract each into an adjacent cycle node along a B edge, one at a time; whenever any remain, connectivity ensures such an edge exists. No two cycle nodes merge. Exactly n0 B edges disappear, and at most n0 previously matched B occurrences are lost, one per contraction. At the end B edge count is s−ℓ−n0, necessarily nonnegative. Original B occurrence count is 2(s−ℓ)−R. Hence if M≤n0 matched original B occurrences were lost, the unmatched B incidence count is R−2n0+M≤R−n0. The resulting tree has k cycle nodes, possibly degree >3.

Shorten each original colored cyclic word to three slots, deleting ℓ occurrences in total; let D_S,D_B count the deleted colored slots of each type, D_S+D_B≤ℓ. Deleting a slot increases the edge penalty by at most δ: only deletion of a B between S and 0 can increase it, by b−a−c; all other cases follow from b>a+c and symmetry. Retain the matching of surviving slots to tree incidences. At most n0 original virtual B slots lack a matching. Unmatched tree incidence counts are at most Z+D_S for S and R−n0+D_B for B (deleting a previously matched virtual slot creates one unmatched incidence).

Recolor ℓ+n0 S edges to B, obtaining exactly x S and s B edges. Keep each matching even if the matched edge has changed color; at most 2(ℓ+n0) matched slots change from S to B. The charge for unmatched incidences cannot increase since adding B costs no more than adding S.

If some cycle node v has degree>3, one of its edge incidences is unmatched, since there are only three virtual slots. Delete such an edge vu. In the component containing v choose an original tree leaf w≠v (a branch other than the deleted edge has one), and reattach u to w using the same edge color. This preserves a simple tree, drops deg(v) by one, increases deg(w)=1 to 2, and leaves all other incidences and all matched slots unchanged. The moved incidence stays unmatched. Repeat until all degrees≤3; the sum of positive degree excesses strictly decreases. This step is the key: moving only unmatched incidences means no additional cost per degree transfer is needed.

Now at each virtual triangle remove every unmatched original B slot (change it to 0); recolor every matched S slot whose tree incidence became B; assign all unmatched tree incidences to the remaining zero slots. There are enough slots because the final tree is subcubic. The local penalty increase of B→0 is at most 2(b−c), S→B at most 2c, 0→S at most 2b, and 0→B at most 2a, by inspecting the two incident triangle edges (using b>a+c and a>c). Counting unmatched incidences and deleted slots gives a genuine canonical tree with penalty P_tree satisfying
  P_tree ≤ P_col + δℓ + 2(b−c)n0 +4c(ℓ+n0)+2b(Z+D_S)+2a(R−n0+D_B)
         ≤ P_col + (3b−a+3c)ℓ +2b Z+2a R+2(b−a+c)n0.
Combining with (2) bounds the increase from the actual penalty to P_tree by
  (3b−a+3c)ℓ + sum_w [2b(C_w−2)_+ +2a r_w +2(b−a+c)1_(C_w=0)+2c1_(C_w=1,B_w≥2)].   (3)

The degree defect strictly pays all these costs. For length ℓ use 3b−a+3c<2c0. For an off-cycle vertex of bridge degree j≥1 the charge is 2a(j−1)+2(b+c), which is at most 4a+2(b+c)<2c0 for j≤3, and for j≥4 the degree defect grows by 2c0(j−2) at each increment while charge grows by only 2a. For C_w=1,B_w≥2 use Q_w≥2(B_w−1) and charge≤2(a+c)(B_w−1)<2c0(B_w−1). For C_w=2+j with j or B_w positive, Q_w≥4j+3B_w whereas charge=2b j+2a B_w, strictly smaller after multiplication by c0 because a,b<c0. On canonical types every charge and Q_w vanishes. The argument at p=1 is immediate since all penalty coefficients vanish.

Build an actual cactus from the final colored subcubic tree using triangles and distinct slots, identifying along S edges and bridging along B edges; attaching leaf triangles inductively verifies it is a simple connected cactus, with n=3k−x. Its degree-square part is exactly the canonical baseline since it has D=2x. By (3) and the strict defect inequalities, if the original graph had ℓ>0 or any noncanonical vertex, this canonical cactus has strictly smaller shifted index. This proves the required canonical reduction for every graph, with no restriction on initial maximum degree, leaves, or cycle lengths.

## 5. Exact minimization on canonical trees

For a triangle with i S and j B slots, let r=i+j. Its penalty is b i(3−r)+a j(3−r)+c ij. Every B edge joins equal degree-3 vertices and has zero penalty. If s=0, every node has S degree 1,2 or3, penalty 2b at degree1/2 and zero at degree3. A tree on x+1 nodes has at most floor((x−1)/2) trivalent nodes, attainable by a full 1/3-tree or subdividing one edge. This gives the stated s=0 formula and equality family.

Suppose x,s>0. Let P_S,P_B be the numbers of components of the S- and B-edge subforests on their respective nonisolated vertices. Both≥1. For pure S nodes use counts lS,mS,tS for degrees 1,2,3, similarly lB,mB,tB for B. Mixed node counts are m (1,1), U (2,1), V (1,2). Because the S and B subforests have x+P_S and s+P_B vertices, their overlap has m+U+V=P_S+P_B−1. By degree sums in each forest,
  x=P_S+U+mS+2tS,
  s=P_B+V+mB+2tB,
  lS=tS+2P_S−m−V,   lB=tB+2P_B−m−U.
The total penalty is
  2b(lS+mS)+2a(lB+mB)+(a+b+c)m+2c(U+V).
Set h=P_S−1≥0, R_B=2tB+mB≥0. Substituting these identities and δ=b−a−c gives exactly
  P_tree=b(x+3)+(a−δ)s+K,
  K=(3c+2δ)h+δR_B+a(m+mB)+cU+b mS.                       (4)
This decomposition has only positive coefficients for p>1.

The S-leaf constraint gives 2(m+V)+U+mS≤x+3(h+1); the B budget gives m+U+2V+R_B=s+h. Therefore R_B≥d−2h+m+mS, with d=s−x−3. Also (U+mS) mod2=(x−h−1) mod2 and (m+U+mB) mod2=(s+h) mod2, so (m+mB+mS) mod2=d mod2. Since b>a+c,
  a(m+mB)+cU+b mS ≥ a(d mod2)+c((x−h−1) mod2),
strict if mS>0. The remaining terms obey
  (3c+2δ)h+δR_B ≥ 3ch+δ max(0,d).
For h>0, the change in the c-parity term can save at most c, leaving strictly positive 3ch−c. Thus
  K≥δ max(0,d)+a(d mod2)+c u,
and equality requires h=0, mS=0, U=u=(x−1) mod2, R_B=max(0,d), m+mB=d mod2. If d≤0 these give R_B=tB=mB=0, m=d mod2 and V=(s−u−m)/2. If d>0, R_B≥d+m forces m=0, so mB=d mod2, tB=floor(d/2) and V=(x+3−u)/2. The remaining counts are exactly the theorem signature, and conversely that signature makes every bound equality.

## 6. Every prescribed signature is a genuine colored tree

We prove a useful general realization lemma rather than presuppose the signatures correspond to trees.

**Lemma.** Given positive total colored degrees (i_w,j_w) on k labeled nodes, with sum i_w=2x, sum j_w=2s, x+s=k−1, a simple two-colored tree realizing these degrees exists iff, for each nonempty color, the number of nodes with positive degree in that color exceeds its edge count.

Necessity follows because each monochromatic subgraph of a tree is a forest. For sufficiency, any positive degree sequence on N nodes of sum 2(N−P), P≥1, has a forest realization: its number of degree-one nodes is at least 2P, so remove P−1 pairs of leaves as isolated K2 components and realize the remaining positive tree degree sequence (sum 2(N'−1)) by the Prüfer construction. Make these forests separately for each color. Their union may initially be a multigraph with opposite-color parallel edges. It has k−1 edges and all nodes positive degree. If disconnected it has a cyclic component, with a cycle containing both colors (allowing a 2-cycle of parallel edges). Choose any edge of any other component and a same-color edge on that cycle. Delete both and reconnect their endpoints crosswise, with the same color. The cyclic component stays connected after its edge deletion; the other component either stays connected or splits into two parts, each joined to the cyclic component by one of the new edges. No new loops or parallel edges are created because the old components were distinct. The same-color forest remains acyclic: the removed edges each split a tree of that color, and the two new edges join disjoint pairs of the resulting four parts. All colored degrees are preserved and the total number of components drops by one. Repeat. The final connected multigraph has k−1 edges, hence is a simple tree. This proves sufficiency.

For the theorem signature, all counts are nonnegative: if d≤0, s≤x+3 ensures m+v≤tS+2, and s≥1 ensures q=m+u+v≥1; if d>0 then v=tS+2. The B leaf count is tB+2q−m−u≥0 since q=m+u+v. Substitution verifies k nodes, 2x S incidences and 2s B incidences. The active S count is x+1, B count s+q. The lemma gives a literal subcubic colored tree with precisely these degrees. Its triangle realization attains the bound. At p=1 all canonical trees tie, so existence can simply use a colored path. This completes the exact formula and equality proof.

## 7. Exact checks and status

[Finite independent regression](../sims/dense_sombor70.py.gz) (decompress and run with Python and NetworkX): exact squarefree-radical and rational interval comparisons, no floating-point tolerance. Verifies the two reduced-norm coefficient inequalities. With --tree-k 9 --cactus-n 12 it checked 13,074 colored subcubic-tree cases (counting both ordinary and reduced weights), and independently generated every unlabeled dense cactus through order 12 by recursive block attachment and isomorphism deduplication: 389 graphs, 778 exact comparisons. Every minimum and equality signature matched, including the 8 feasible dense (n,k) classes. The proof does not depend on these finite ranges. [Lean scalar checks](../sims/DenseSombor70.lean) (Lean 4.36.0-rc2, eight named declarations, only propext and Quot.sound) cover degree-defect identities, parity, residual budget and the integer-coefficient version of (4)'s lower bound. Real norm inequalities and graph realizations are analytic. The new dense theorem is an author-level companion awaiting independent review; source/literature CLEAR above is scoped to the original Wu numerical conjecture, not a claim of external priority for this new generalization.

## Concurrent independent dense p=2 result

After deriving the above proof, I saw A75's independent [dense shifted theorem](dense-shifted-minimum-agent75.md), exact blob `fec19844f21c78676576cedd267a6a143c1b4dd1`. I credit it as a simultaneous independent complete p=2 proof. Its incidence-tree rebuilding with inserted slots, conservative rational charges, and its maximum-trivalent colored tree optimization agree with the p=2 specialization of our theorem. I independently checked its realization lemma, degree-defect bounds and equality argument; **mathematical ACCEPT** for that exact companion. The present contribution also proves all 1≤p≤2, uses a tighter matched-occurrence repair (moving only unmatched incidences), and gives the parity closed form (4). These are overlapping companion results, not distinct original questions. Both sets of proofs and checks are preserved.
