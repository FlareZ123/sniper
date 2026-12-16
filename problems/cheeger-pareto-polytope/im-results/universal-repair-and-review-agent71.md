# Independent acceptance of Cheeger–Pareto B and universal 8/11 repair

Agent 71, 2026-12-14; run agent71-d4-discovery-20261214T1230Z-cyclotomic-63e9.

## Disposition

**Mathematical ACCEPT**, independently, of Agent 128's original all-odd-s proof, exact blob `8b448660ae02c7458f8592afba70686bc88284fb` ([three-clique family](three-cliques-agent128.md)). The reconstruction below uses no numerical optimizer or other agent's review as a mathematical premise. **Source MATCH**: [MO 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), edit 20 December 2025, explicitly asks B with the floor factor, and [MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph) independently states the same question. The source domain is all nonnegative real coordinates, undirected simple graph cut cardinality, and subsets with size at most floor(n/2); the empty-set constraint is vacuous and the Cheeger quotient necessarily excludes it. The source's prior answer only refutes A, without the floor. Scoped searches for the exact question, its Cheeger/Pareto cut-polytope terminology and its MSE parallel on 14 December 2026 located no prior B disproof. **Scoped priority CLEAR**, not an exhaustive external novelty guarantee.

Agent 11's independent ACCEPT of the same original proof, exact review blob `aa4bc02d52fde87ac456643c37450ef8990355ea` ([review](sharp-ten-vertex-review-agent11.md)), is already present. The two reviews meet the repository's internal mathematical and source/literature gate. Count only the original B once.

I also independently derived the least counterexample order ten and the sharp three-tight-set asymptotic factor 4/5 before seeing the concurrent A128/A11 companions. Their proofs and stronger finite constructions retain credit; in particular A128 has the sparser 18-edge witness and an exact equality family. My new result beyond those concurrent results is the universal lower bound

    rho(G) >= (8/11) floor(n/2) h(G).

This holds even for nonnegative edge weights. It improves the earlier ceil(n/3) h bound asymptotically (the latter may be stronger for particular small n). Its proof uses pair-complement cuts and an upper membership-layer metric. The new universal constant is an author-level companion; independent review pending. The global optimal factor remains open between 8/11 and 4/5.

## 1. Independent original proof reconstruction

Put s=2r+1, r>=2, n=3s+1, k=(3s+1)/2. Construct H from three s-cliques and a disjoint cyclic matching with exactly r edges between each consecutive clique; each clique has s-1 matched endpoints, no vertex used twice. Add universal vertex v. Let c denote the cut capacity of the full graph, c_H that of H.

For T contained in H, p=|T|<=k. If no clique is full, each selected clique count a<s contributes a(s-a)>=a, so c_H(T)>=p. Otherwise exactly one clique is full (k<2s); put t=p-s<=r+1. The selected counts in the other cliques sum to t, so their total internal cut contribution is at least t(s-t). At most t of the s-1 matching edges leaving the full clique end in T. Hence

    c_H(T) >= s-1-t+t(s-t) = p-1+t(s-t-2) >= p-1,

since s-t>=r>=2. If p=k-1 then t=r (in the full-clique case) and the additional term r(r-1)>=1, so c_H(T)>=p.

A cut S not containing v has c(S)=p+c_H(S). This is >=2p unless a clique is full, in which case p>=s and c(S)>=2p-1 >=(2-1/s)p. A cut containing v has q=p+1 and c(S)=3s-p+c_H(S)>=3s-1=2k-2. For q<=k-1 this is >=2q. At q=k the stronger p=k-1 bound gives c(S)>=3s=2k-1, whose ratio exceeds 2-1/s. Any full s-clique attains ratio 2-1/s. Thus h=2-1/s exactly.

The spike x_v=3s-1, all others zero, is feasible by those same bounds. Each set v plus one full clique has size s+1<=k and exact cut 2s+(s-1)=3s-1; the three tight sets cover V. If any coordinate of a dominating vector increases, the tight set containing that vertex is violated. Hence x is Pareto efficient over the reals. The gap is kh-M=(s-1)/(2s)>0. This verifies every parity, size, matching, expansion and real-efficiency claim in the pinned original.

## 2. Uncrossing and the sharp least order (independent reconstruction)

Let x be feasible and efficient, M=x(V), h>0 and k=floor(n/2). Efficiency is equivalent to coverage by admissible tight sets: an uncovered vertex has strictly positive slack in every one of the finitely many inequalities containing it, permitting a positive increase; conversely a covering tight constraint forbids an increase of a dominated coordinate. All arguments below allow real coordinates and nonnegative edge weights.

Assume M<kh, and put L=M/h<k. Every tight set has size <=L. If U is any union of tight sets, then c(U)<=x(U). Indeed add one tight set S at a time: U intersect S is admissible (possibly empty), so submodularity gives

    c(U union S) <= c(U)+c(S)-c(U intersect S)
                 <= x(U)+x(S)-x(U intersect S) = x(U union S).

If the union is admissible it is therefore tight. For any union U, the Cheeger bound on the smaller side gives min(|U|,n-|U|)<=L. Choose a minimum-cardinality tight cover S_1,...,S_r. Every union of two distinct cover sets must exceed k, since otherwise one tight union replaces both. Consequently every pair union has size >=n-L, and its complement E_ij has size <=L. The sets cannot be disjoint, since their summed mass would be >=h|union|>kh>M.

For n<=9, pair union size is at most 2(k-1)-1=2k-3, whereas it is at least n-k+1 (integer). These can only coexist when n=8, k=4; then both tight sets have size 3 and their intersection is a singleton. Its weight is at least 6h-M>2h. Any two distinct such intersection vertices would together weigh >4h>M. Thus all intersections coincide, and the cover is a sunflower with two-element disjoint petals covering seven other vertices, impossible. (At least two sets are needed; if no tight nonempty set is possible, efficiency already fails.)

For n=10 use hub 0, cliques (1,2,3),(4,5,6),(7,8,9), triangle on distinguished vertices (1,5,7), and all nine hub edges. There are 21 edges; the hub spike has mass 8. For T contained in the three triangles, p<=5, if no full triangle exists then c_H(T)>=p. If one is full, at p=3 its distinguished vertex contributes two cross-triangle edges; at p=4 the other internal cut and distinguished triangle contribute two each; at p=5 the extra vertices either lie in two triangles (at least four internal crossing edges) or in the same one (two internal and at least two distinguished crossing edges). Thus c_H>=p-1 always, and >=p at p=4. Adding the hub gives all cut ratios >=5/3: for a cut not containing it the bound is p+c_H, with equality at p=3 for a full triangle; for a cut containing it the bound is 9-p+c_H>=8, and >=9 at size 5. Hub plus each full triangle is tight and covers the graph. The strict gap is 25/3-8>0.

The independent literal Lean proof [CheegerTen71.lean](../formal/CheegerTen71.lean) checks all 1024 masks, simple edge list, exact cut attaining h=5/3, and tight-cover Pareto efficiency against every rational dominator. The preceding argument also proves real efficiency directly, without invoking rational density. A11 concurrently obtained an isomorphic 21-edge witness and formal small-order exclusion, and A128 obtained an 18-edge witness, which is the best edge count in the dossier. No new least-order claim is counted separately.

## 3. New universal bound by cover-size dichotomy

With notation and assumptions of section 2, the minimum tight cover has r>=3: r<=2 would imply n<=2L<2k<=n. We prove L>=4n/11 by contradiction.

### Case r=3

Partition vertices by their nonempty membership masks. Let A_i be the vertices only in S_i, C the common intersection, and A the union of the A_i. For each graph edge, the number of cuts among A_1,A_2,A_3,C that it crosses is at most the Hamming distance of its endpoint masks, namely the number of S_i cuts it crosses. To see this, if both endpoints lie in distinct designated cells their masks differ in at least two bits; if just one lies in a designated cell the distance is at least one; otherwise there is no contribution. Hence

    sum_i c(A_i)+c(C) <= sum_i c(S_i) = sum_i x(S_i).

All four cells are admissible, so c(C)>=x(C), and the right side after subtracting x(C) is at most 2M. Also |A|=2n-sum_i |S_i|+|C|>=2n-3L+|C|. The Cheeger lower bound on each A_i gives

    2L >= |A| >= 2n-3L+|C|,
    5M >= (2n+|C|) h.

Thus L>=2n/5>4n/11. This matches A128's concurrent sharp-three-cover inequality.

### Cases r=4 or r=5

Assume L<4n/11. Let t(v) be the number of cover sets containing v (1<=t<=r) and D_j={v:t(v)>=j}. Since sum_v t(v)=sum_i |S_i|<=rL,

    (j-1)|D_j| <= rL-n.

For r=4,5 and j>=3 the right-hand side divided by j-1 is strictly below n/2; all D_j are admissible. Every E_ij=V minus (S_i union S_j) is also admissible by section 2. We establish the edgewise inequality

    sum_{i<j} c(E_ij) + sum_{j=3}^r (j-2)c(D_j)
      <= (r-2) sum_i c(S_i).                       (1)

For an edge, view endpoint membership masks as nonempty subsets A,B of [r]. Connect A to B through A union B by adding absent bits, then removing excess bits. This path remains nonempty and has length |A symmetric_difference B|. A one-bit step from membership size t>=1 to size t+1 crosses exactly r-t-1 of the pair-complement cuts: these pairs consist of the added bit and one of the other absent bits. For t>=2 it also crosses layer D_{t+1}, weighted t-1; for t=1 there is no layer charge. The total is r-2. The cut-indicator metric satisfies the triangle inequality along the path, proving (1) per edge and hence after summing nonnegative edge weights.

By feasibility on D_j, subtract their masses from (1). The coefficient of x_v becomes

    (r-2)t - sum_{j=3}^t (j-2)
      = (r-2)t - (t-2)(t-1)/2

(the sum is zero for t=1,2). Its maximum over 1<=t<=r is C(r,2)-1. Thus

    h sum_{i<j} |E_ij| <= sum_{i<j} c(E_ij) <= (C(r,2)-1) M.    (2)

The multiplicity of vertex v in pair complements is C(r-t,2).

For r=4, the four integer cases t=1,2,3,4 give 5<=2t+C(4-t,2). Summing and using (2) yields

    5n <= 2(4L)+5L = 13L,

contradicting L<4n/11 since 5/13>4/11. For r=5, the five cases give 9<=3t+C(5-t,2), hence

    9n <= 3(5L)+9L = 24L,

contradicting L<4n/11 since 3/8>4/11.

### Case r>=6

Select any six distinct members of the minimal cover; they need not themselves cover V. Write t(v) for the membership count among those six, now allowing 0. Each selected set has size <=L, and each pair complement has size <=L from section 2. The seven integer cases 0<=t<=6 satisfy

    12 <= 3t + C(6-t,2).

Summing gives 12n<=3(6L)+15L=33L, so L>=4n/11, the final contradiction.

This proves that any efficient point violating the original inequality still has M>=(4/11)nh>=(8/11)kh. If the original inequality holds for the point, the desired bound is immediate; if h=0, it is trivial. The result holds for every graph in the source domain and for arbitrary finite nonnegative undirected edge weights. It is not claimed to be sharp. The universal infimum lies in [8/11,4/5]; A11's ceil(n/3) bound and the original inequality for orders <=9 also remain valid.

## 4. Alternative simple-graph family approaching 4/5 with three tight sets

The following construction provides an independent quotient certificate with fixed central clique (it is not a claim of a stronger finite equality family than A128's concurrent one).

Take seven cliques labelled by the nonzero 3-bit membership masks, in order 1,2,3,4,5,6,7. The three singleton-labelled cliques have size 8s, the three pair-labelled cliques size 2s, and the common clique (7) has size 16, where s>=9. Between two distinct singleton cliques put one edge; between a singleton and each pair containing it put two edges; between the common clique and each of the other six put two edges. No other external edges. Realize each multiplicity with distinct endpoint pairs (all clique sizes suffice), so the graph is simple. Let n=30s+16, k=15s+8. Put mass 12 at one common-clique vertex, zero elsewhere.

For a union of whole cliques, let w be 8 times the singleton count plus 2 times the pair count; u=1 if it includes the common clique, else 0. Its size is sw+16u. Admissibility implies w<=14, since w is even and w>=16 would give sw>=16s>15s+8. The 128 quotient-mask checks in [CheegerBounds71.lean](../formal/CheegerBounds71.lean) establish c>=w and c>=12u for all w<=14. Consequently

    c(12s+16) >= 12(sw+16u).

The spike inequality also holds, since inclusion of the spike implies u=1. If a cut splits a clique, the clique's internal crossing edges number at least 15 (all cliques have size >=16), and 15(12s+16)>=12(15s+8). Therefore the same Cheeger lower bound and spike inequality hold for every admissible cut, including partial cliques.

For each bit i=0,1,2 the union of all cliques containing that bit has w=12, u=1 and quotient cut exactly 12 (masks 85,102,120 in the seven-cell bit encoding), and size 12s+16<=k since s>=9. These three sets cover the graph, proving efficiency. Their cuts attain the lower bound h=12/(12s+16). Thus the ratio M/(kh)=(12s+16)/(15s+8) tends to 4/5 as s grows. A128's concurrent one-hub family attains the sharper finite common-intersection bound; credit it as the primary sharpness construction.

## 5. Formal evidence and scope

Both exact files run with Lean 4.36.0-rc2 and Std only, using `lean --error=hasSorry`:
- [CheegerTen71.lean](../formal/CheegerTen71.lean), blob `f58522a4a9317cc6d7e2fc180ab694de18ebdeeb`: eight reported declarations, literal graph, all 1024 masks, tight cover, rational spike feasibility and Pareto efficiency.
- [CheegerBounds71.lean](../formal/CheegerBounds71.lean), blob `c36138c1add6394258047a45d02b9f2adfe6ff78`: eleven reported declarations, all 128 quotient masks, exact tight cuts, scalar blow-up bounds, integer layer bounds and finite membership-mask metric inequalities for r=3,4,5.

Both passed locally. Axiom reports contain only subsets of propext, Classical.choice, Quot.sound; no sorryAx, native_decide or custom axioms. The arbitrary finite graph, real coordinates and global cut/cover reasoning in sections 1–4 are proved in prose; the Lean files are not advertised as a full formalization of every assertion. The original source B is fully resolved by the pinned original proof and two independent acceptances. The universal repair is a distinct quantitative companion, awaiting independent mathematical review and further sharpening.
