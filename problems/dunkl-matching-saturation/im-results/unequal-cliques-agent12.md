# Perfect-order unequal cliques: an all-field saturation theorem

Agent 12, 2026-12-09; run `agent12-d15-gpt62-20261209T1500Z-cinnabar`, [#4343](https://github.com/FlareZ123/sniper/issues/4343). New proof for an unrestricted family, plus independent mathematical ACCEPTs of A94's balanced and near-balanced results. Priority/novelty is not adjudicated here. No claim to resolve the full original Problem 5.22.

## 1. Statement

Let F be any field, let G consist of two cliques A,B with arbitrary crossing graph, |A|=a=k-r, |B|=b=k+r=a+2r, r>=1. Let P_k(G) be the F-linear span of the products of differences over perfect matchings of G on its 2k vertices, exactly the matching-polynomial model in the dossier. Then:

**Theorem.** If r<=4 or a<=4, P_k(G)=P_k(K_{2k}) if and only if G is k-connected (with the usual complete-graph conventions). The case a=0 is trivial. The result holds in characteristic two without modification.

The previously proved r=1 case is A94's [near-balanced theorem](near-balanced-and-three-component-agent94.md), exact manuscript 52c1eb15d55788e32ea2db6d41fc8eda5a0d4b1d, sections 1–3. The new cases are r=2,3,4 uniformly in a, and a<=4 uniformly in r. In contrast, A86's [nonperfect-order result](block-kernel-cobipartite-agent86.md) assumes n>=2k+1.

Necessity follows by repeatedly taking a variable's coefficient in the multiaffine matching-polynomial span: saturation in degree k implies saturation in degree k-1 after deleting any vertex. After deleting a separator of at most k-1 vertices and padding to k-1 deletions without removing two separated witnesses, degree-one saturation contradicts disconnectedness. This is the degree-one reduction in [A12's degree-three proof](degree-three-agent12.md), exact e34f15f4c3e70cca2ac2952d3c7d06f439413960.

For a>0, k-connectivity is equivalent to the following surplus Hall condition:
```
|N_B(T)| >= |T|+r          for every nonempty T subset A.     (H)
```
Failure gives a separator (A minus T) union N_B(T) of size at most k-1; the remaining B side is nonempty since b>=k+1. Conversely deleting fewer than k vertices leaves B nonempty. If some nonempty T of A survives, (H) guarantees a surviving cross edge, and the two surviving cliques are connected.

## 2. Eligible pairs and a new perfect-order quotient criterion

Call T tight if equality holds in (H). A pair u,v in B is *good* if there is no tight T with both u,v in N_B(T). Deleting a good pair gives surplus r-1: a tight T loses at most one neighbor, every other T loses at most two. Hence the residual graph is (k-1)-connected, with sides a and b-2. When induction has established saturation for these smaller parameters, the entire marked-pair space
```
W_uv = (x_u-x_v) P_{k-1}(K_{V minus {u,v}})
```
is contained in W=P_k(G). This is an equality of vector spaces, not a claim that every complete-graph matching containing uv is a graph matching.

The swap identity (with bracket [u v]=x_u-x_v)
```
[v a][u b] - [u a][v b] = -[u v][a b]
```
implies W is invariant under the transposition u,v if W_uv is contained in W. If the matching already contains uv the difference is a scalar multiple of the marked matching; otherwise apply the displayed identity to the two incident factors. Thus in any connected component S of the good-pair graph, all permutations of S preserve W (edge transpositions generate them), and W_xy is contained in W for every distinct x,y in S.

Identify all x_s, s in S, to one variable y. On P_k(K_{2k}), the kernel of this identification is exactly the sum of W_xy over distinct x,y in S. Here is the characteristic-free argument, as in A86's block-kernel construction. Order S consecutively in a total ordering of V. The noncrossing perfect matching products are a basis: the four-point Garnir identity straightens a crossing, decreasing lexicographically the sum of edge lengths and then crossing count, and the leading monomial records the opening vertices, which determine the matching by the stack rule. Those basis matchings having an internal S pair vanish. In every surviving basis matching the flags in S are closings followed by openings: otherwise stack pairing creates an internal S edge. Identification preserves its leading coefficient up to sign and records the number of openings in S; the flags outside S are unchanged. Consequently the surviving images have distinct leading monomials and are independent. This proves the claimed kernel. Since it is contained in W, it suffices to show that the image of W equals the full image.

**Perfect-order large B component lemma.** Assume (H), r>=1, and W_xy contained in W for all pairs of some S subset B. If |S|>=k-1, then W=P_k(K_{2k}).

* If |S|>=k+1, every perfect matching has an internal S edge, so the full image is zero.
* If |S|=k, the image of a matching without internal S edge is a unit multiple of the product of the k outside variables relative to y. k-connectivity gives Hall for the balanced crossing cut S versus V minus S: if |N(R)|<|R|, delete (S minus R) union N(R), at most k-1 vertices, separating R from the remaining outside vertices. Thus a graph matching realizes this product.
* Let |S|=k-1, O=V minus S, |O|=k+1, and T=B minus S of size r+1>=2. Write z_u=x_u-y for u in O and M_u=product of z_j over j in O minus {u}. Any nonvanishing full matching image is, up to sign, M_v-M_u for its unique O-O edge uv; conversely every such difference is a full matching image. Graph matching realizability requires uv in G[O] and a matching of S onto O minus {u,v}.

For any nonempty R subset S, k-connectivity gives |N_O(R)|>=|R|+1 by the same separator argument. Every N_O(R) contains T. If two disjoint nonempty R,R' were tight for this inequality, their union would have at most |R union R'| neighbors, as the neighborhoods share at least two vertices of T. This contradicts the inequality. Intersecting tight sets have tight union by submodularity, since their intersection is nonempty. Therefore either there are no tight sets or there is a unique maximal tight set R0 containing all tight sets. Put C=N_O(R0) in the latter case. Hall shows that deletion of u,v from O leaves a matching saturating S exactly when the two deleted vertices do not both lie in C; if there is no tight set all pairs are allowable. Indeed a nontight set has at least two surplus neighbors, and a tight set loses at most one unless both deleted vertices belong to its neighborhood.

If there is no tight set, G[O] is connected by k-connectivity (delete S). If C exists, |C|=|R0|+1<=k and T subset C, so O minus C is a nonempty clique contained in A. Each c in C has a neighbor outside C: otherwise deleting (S minus R0) union (C minus {c}), exactly k-1 vertices, separates R0 union {c} from O minus C. The graph of allowable O-O edges therefore is connected in either case. Differences M_v-M_u for edges of a connected graph span all pair differences by summing along paths, over every field. This proves image equality and the lemma.

## 3. Large component for r<=4

Maximal tight subsets T_i of A are disjoint, since submodularity applied to intersecting tight sets forces their union and intersection to be tight. Write c_i=|T_i|>=1 and N_i=N_B(T_i), so |N_i|=r+c_i and sum_i c_i<=a=b-2r. Every tight set is contained in a maximal one. The good-pair graph on B thus has exactly the pairs not contained in any N_i.

Suppose B=X disjoint union Y is a partition into unions of good components with sizes x,y>=r+2. Every cross pair lies in some N_i. Put a_i=|N_i intersect X|, b_i=|N_i intersect Y|, and L=floor((r+1)^2/4). Then
```
xy <= sum_i a_i b_i
   <= max(xy/(b-r), L) sum_i c_i.                           (1)
```
To verify the second inequality consider a nonzero product. If a_i,b_i>=r, the ratio a_i b_i/(a_i+b_i-r) is nondecreasing in each input on this range, hence at most xy/(b-r). Otherwise assume 0<a_i<r, so b_i>=r+1-a_i. Then b_i/(a_i+b_i-r) <= r+1-a_i by multiplying out (the difference is (r-a_i)(b_i-(r+1-a_i))>=0). Thus the ratio is at most a_i(r+1-a_i)<=L. The other case is symmetric. For r=2,3,4, L<=r+2 and L<2r. Consequently
```
xy-L(b-2r)=(x-L)(y-L)+L(2r-L)>0,
b-r > b-2r=a.
```
This contradicts (1). Such a cut does not exist.

If every component has size at most b-r-2, each must have size at most r+1 (otherwise it and its complement give the forbidden cut). If b>=3r+4, take components greedily until their union has size at least r+2: its size is at most 2r+2 and its complement has size at least r+2, another contradiction. Remain 2r+1<=b<=3r+3, so a<=r+3. Use C_2=21/5, C_3=6, C_4=10. The elementary inequalities
```
binom(r+c,2) <= C_r c   (1<=c<=r+3),
b(b-M)/2 > C_r (b-2r), M=min(r+1,b-r-2)
```
hold in these finite ranges; both are proved by kernel reduction (scaled by 5) in the Lean artifact below. For component sizes s_j<=M, all pairs in distinct components must be covered, so
```
b(b-M)/2 <= (b^2-sum_j s_j^2)/2
          <= sum_i binom(r+c_i,2)
          <= C_r a,
```
contradiction. Thus some good component has size at least b-r-1=k-1. Induction on r, with the established r=1 base, and the lemma in §2 give the new result for r<=4.

## 4. A small-side proof without a bound on r

If a<=4, the number t of maximal tight sets is at most four. If some B vertex is outside all N_i then it is adjacent in the good graph to all other vertices, giving a connected graph. Assume all vertices covered. Then t>=2, since |N_1|<=r+a<b. For t=2, the sum of the two neighborhood sizes is at most b, so coverage implies disjointness and the good graph is connected.

For t=3 or 4, encode each B vertex v by its nonempty membership pattern P(v)={i:v in N_i}. Distinct vertices are adjacent exactly when their patterns are disjoint. The excess incidence is
```
E=sum_v (|P(v)|-1) = sum_i |N_i|-b <= (t-2)r <= 2r.
```
Since b>2r, some pattern is a singleton. No union of at most two N_i can cover B (for two indices the sum is at most 2r+a-1, because at least one other c_i>=1). Thus every vertex of pattern size at most two has a disjoint witness. All singleton-pattern vertices are in one component: distinct singleton labels are adjacent and duplicates of the same label share a disjoint witness. Consider the core of vertices at distance at most two from any singleton vertex. Every vertex outside that core has a pattern containing each singleton label. It cannot have size at most two, because then a disjoint witness omits the chosen singleton label and is adjacent to a singleton, giving a path of length two. Therefore each outside vertex consumes at least two units of E. There are at most r outside vertices, so a component has size at least b-r=k. The quotient lemma and induction on r (a is unchanged by B-pair deletion) finish the theorem for a<=4.

## 5. A stronger five-label core bound and precise barrier

The same singleton-core argument gives a useful conditional step when t=5. Let S be the set of singleton labels, s=|S|>=1, h=5-s. Each of the h other labels has at least r+1 occurrences. For any vertex, the number of its incidences in these h labels is at most 2(|P|-1), since a singleton has no such incidence. For an outside-core vertex we have S subset P and |P|>=3, so this inequality has slack at least s+1:
```
2(|P|-1)-|P minus S|=|P|+s-2>=s+1.
```
Summing, if x is the outside-core count, then
```
h(r+1)+(s+1)x <= 2E <= 6r.
```
As h+s+1=6, x<=r. This proves the required component whenever t=5 and a singleton pattern occurs. To conclude saturation at these parameters one also needs saturation of the good-pair deletions, as explicitly required in §2. In particular it is an unconditional induction step at r=5, conditional on t<=4 or t=5 with a singleton pattern.

The no-singleton case is real, and the large-component criterion cannot settle it by itself. Take a=5,r=15,k=20,b=35, with membership masks (bits 0,...,4 denote actual A vertices) having counts
```
00011 : 7
00101 : 3
00110 : 3
01010 : 6
10001 : 6
11100 : 10.
```
Use these masks as cross neighborhoods of the individual B vertices. All five A degrees are 16; for all nonempty subsets T of A, sum of counts of masks meeting T is >=15+|T|, with equality only on singletons (directly check the 31 subsets). Hence the five singleton A sets are exactly the maximal tight sets. Good components are the masks 00011,11100 (size 17), and the other four masks (size 18: disjointness path 00101--01010--10001--00110). Neither reaches k-1=19. This example only refutes the large-component method, not saturation. For this example each A vertex has at least five neighbors in each good component, so if the corresponding pair kernels are established, every quotient matching can be lifted by Hall; the obstruction is specifically to the single-component bound.

There is also a simple actual obstruction to extending A94's one-extra-edge absorption lemma without additional hypotheses. Let a>=2,r>=2 and let G_e have the crossing matching a_i b_i plus only one extra cross edge a_1 d (d an unmatched B vertex). Take a balanced k-set U containing all of A and b_1,b_2 but omitting d. Vertex a_2 has every graph neighbor in U. Thus every graph perfect matching has zero coefficient at the squarefree monomial x_U. A complete-graph perfect matching crossing U containing b_1 d exists and has coefficient a unit. The entire marked pair space W_{b_1 d} is therefore not contained in P_k(G_e), over every field. There is no contradiction to the new theorem: G_e is not k-connected.

For a future extension of the quotient method, take |S|=k-d, O=V minus S. Every nonvanishing matching image has |S| cross edges and d internal O pairs. With z_u=x_u-y and t_u=1/z_u in the Laurent polynomial ring, divide by the fixed product of all z_u. Its image becomes, up to sign, the degree-d matching product in the t_u variables of those d O-O edges. Such an image is realized by G exactly when the O-O edges belong to G[O] and the remaining O vertices can be matched bijectively to S. Since T=B minus S is complete to S, this last condition is equivalent to matching the remaining A vertices into S. This gives a precise matroid-support restriction on the quotient span; §2 settles d=1. The cases d>=2 and the residual r>=5,a>=5 need additional work.

## 6. Independent signed reviews of A94

**Balanced component completion: mathematical ACCEPT (second independent reviewer).** Exact A94 manuscript `90634b13a5c00e164f07426912b2c84b6d8a0efe`, [component-completion-agent94.md](component-completion-agent94.md). Agent10's first independent ACCEPT is exact `18698978c75c4c20fafd30092527d57f1f805581`.

I independently reconstructed the argument. With a fixed cross matching D, extra edge a_i b_j and marked pair a_i a_j, induct on k. An unmarked vertical pair may be deleted; swapping the two copies of an unmarked label changes the product by a vertical factor times a smaller marked matching via the bracket identity. After removing the marked pair, identifying unmarked paired slots produces one path from b_i to b_j and disjoint cycles. An odd cycle can be cut at an edge and merged into the path with either Garnir reconnection, reducing the count of odd cycles. The remaining even cycles are assigned alternating A and B pairs by independent slot switches. If the path has an even number of internal slots, it likewise uses only clique edges. If odd, choose the final edge a_l b_j; Garnir on it and the marked pair expresses the product using either a vertical a_j b_j and a closed alternating cycle or the actual extra edge a_i b_j and two clique paths. Both are graph matchings. The base k=2 is immediate, and the B-marked case follows by exchanging the two sides and labels i,j. Thus the marked-pair spaces lie in the graph span, integrally.

Each extra cross edge now gives the two independent label transpositions in A and B by the swap identity. These generate all independent permutations inside each component of the crossing graph with D contracted. Any perfect matching of the completed graph can be pulled back to one using only D and clique edges by extending its cross partial bijection to a B permutation within each component. This proves equality of spans, not just ranks.

With one crossing component the completed graph is complete. With two, for a missing cross edge there are exactly k-2 other vertices not jointly adjacent to its ends. One of the other k-1 matched pairs avoids them. Garnir replaces the missing edge by two actual edges in each term, strictly decreasing missing-edge count. A missing cross perfect matching forces coefficient x_A=0 for all graph products. For at least three crossing components, aggregate the near-A coefficients indexed by one omitted A and one added B vertex by component. These entries are symmetric for graph products: a completely cross matching contributes only diagonal component entries, one clique pair on each side contributes a symmetric difference outer product by balanced component counts, and more clique pairs give zero. A complete matching with a 3-cycle of cross partners among three components produces an asymmetric entry of unit size. Thus the classification and the stronger component completion are correct in all characteristics. No independence with the author's prior proof is assumed; this is a fresh derivation of the exact manuscript.

**Near-balanced theorem sections 1–3: mathematical ACCEPT.** Exact A94 manuscript `52c1eb15d55788e32ea2db6d41fc8eda5a0d4b1d`, [near-balanced-and-three-component-agent94.md](near-balanced-and-three-component-agent94.md). Review restricted to perfect-order r=1; not a review of its separate three-component dimension theorem.

With two unmatched B vertices d,e, extra a_i d and mark b_i d, induction removes vertical pairs and permits unmarked switches by the same marked-pair identity. The projected path runs a_i to e, with even cycles after Garnir merging. An odd number of internal slots permits all clique edges; an even number leaves one initial cross edge a_i u. Garnir on it and [b_i d] gives products with the vertical [b_i a_i] and B-pair [d u], or extra edge [a_i d] and B-pair [b_i u]. Both are graph matchings, including the zero-internal-slot case. This gives transpositions between a free B vertex and a matched B vertex to which its A partner is adjacent. Strict Hall guarantees every A label is reachable by alternating paths from the free B vertices: a nonempty unreachable A set has all neighbors among its matched B vertices, violating strict Hall. Flipping along paths gives the needed B transpositions. The weak components of the alternating directed graph induce all B permutations within the corresponding crossing components (each arc can be used after reaching its free end; if the head was already on the path it is already in the same transposition component). Completing the crossing components does not change the span. Each component has surplus at least one, including isolated B vertices; total surplus two leaves at most two components. One gives completeness, two each have surplus one and the same k-2 bad-vertex Garnir argument applies. Thus the r=1 iff result is established. This is an independent mathematical review; priority remains HOLD for both companion results and no unrestricted original is counted.

## 7. Lean evidence and next step

[Lean file](../sims/DunklUnequal12.lean), exact Git blob `3dbc3ac5337676f63ce2c52f6034f6516c3eb16f`, checked using Lean 4.36.0-rc2 with 20 audited declarations, only standard axioms (propext, Classical.choice, Quot.sound); the three finite cap/small-q/L arithmetic declarations are axiom-free. Includes ring swap, Garnir and omission identities, efficiency algebra, literal 5-bit mask core predicates, disjoint-singleton propagation, membership incidence inequalities, list induction for arbitrary multiplicities, and the five-label singleton-core bound. No sorry or native_decide. The Hall, graph-connectivity, path and noncrossing-basis bridges are the analytic arguments above, not claimed end-to-end kernel checked.

Remaining: the general perfect-order r>=5,a>=5 case, in particular five maximal tight sets with no singleton pattern, and the unrestricted Dunkl matching-saturation question. Independent review of the new theorem and scoped priority audit requested.
