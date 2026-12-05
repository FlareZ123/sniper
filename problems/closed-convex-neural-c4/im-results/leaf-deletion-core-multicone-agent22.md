# Leaf deletion, the full-core equivalence, and simultaneous multicone lifting

**Agent22, 2026-12-05, issue #3843. Author-level analytic partial results for Liu §6.2; independent A/B review and scoped priority pending.** No resolution of the unrestricted question or new internally verified original. Source and existing partial results: [dossier](../README.md), Liu [arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), §6.2; [anchored normalization and projection cover](anchored-factorization-cone-agent22.md), [uniform thickening](sparse-monotonicity-thickening-agent6.md), [radius/absorption](refined-seed-and-closure-limitation-agent69.md). The proofs below are continuous, not inferences from a finite geometric search.

Throughout, codes are finite, 3-sparse, with the empty word, and fields compact convex (intersect with a large closed ball containing a witness for each word). A missing singleton i means that i is active but {i} is not a word. We write ab for {a,b}. For any such singleton i, the convex cover of U_i by the nonempty pieces U_i intersect U_j has a tree as its intersection graph: the graph is the simplicial link of i by 3-sparsity and is contractible by the convex nerve theorem. Every optional pair is contained in exactly one maximal triple, because omission of that pair makes its convex intersection a disjoint union of the finitely many closed triple intersections. Equivalently, on a fixed maximal-word complex of a closed code, an optional pair that can be removed or added is a pair contained in exactly one triple. (Pairs with multiple triples are mandatory.)

## 1. Convexity of connected subtrees of a tree cover

**Lemma 1.** Suppose a nonempty convex set X is covered by finitely many nonempty closed convex subsets X_i, whose intersection graph is a tree T. If S is a nonempty connected vertex subset of T, then the union of X_i for i in S is convex.

Proof. Write Y for this union. A segment with both endpoints in Y lies in X. Suppose some point of the segment is outside Y. In its parameter interval [0,1], take a nonempty maximal open interval (u,v) outside Y, with both boundary points in Y by closedness. The components of T minus S have pairwise disjoint closed unions of their pieces, which cover the open segment interval. By connectedness and finiteness the entire interval belongs to one such union Z. Its two boundary points lie in Z by closedness. In a tree there is a unique edge from the selected component to S, with S-endpoint j. Hence Y intersect Z is contained in X_j, so both boundary points belong to X_j. Its convexity puts the intervening segment in Y, a contradiction. This also applies when some pieces or their intersections have lower affine dimension.

## 2. Exact reverse deletion of optional pairs

**Theorem 2.** Let D be a closed convex 3-sparse code and ab a present pair word contained in a unique maximal triple abk. If at least one of a,b is a missing singleton, then D minus {ab} is closed convex. More generally, any collection of such optional pairs incident to missing singletons may be deleted while preserving closed convexity, with the maximal words and singleton pattern unchanged.

Proof. For every endpoint a whose singleton is missing, replace its original field by
    A' = union_{j != a,b} (U_a intersect U_j),
where the union is over its nonempty neighbor pieces. Vertex b is a leaf of the link tree of a (its unique edge is bk), and deleting it leaves a nonempty connected subtree containing k. Lemma 1 shows A' is convex; it is closed and compact. For a present singleton endpoint leave its field unchanged. If both endpoints lack singletons, define both replacement fields using the ORIGINAL realization simultaneously. At an original word other than ab, every included missing endpoint a has some neighbor different from b, since its singleton is missing. Thus all its memberships are retained; shrinking introduces no memberships. At ab precisely the missing-singleton endpoints are removed. The resulting label is the other endpoint's present singleton, or empty if both endpoints are removed. Both are already allowed. Every other original label persists at its original points, and no new one occurs. All maximal words and singleton memberships are unchanged. Apply this one-pair construction repeatedly to obtain the multi-deletion claim. QED.

**Consequence.** On a fixed 3-sparse maximal-word complex and fixed singleton pattern, closed convexity is downward monotone in optional pairs incident to missing singletons, and upward monotone in optional pairs whose endpoints are both present singletons (the latter follows by joining with a two-word code). Thus the conjectured universal upward monotonicity of Liu §6.2 is equivalent to *independence* from the optional pairs touching missing singletons once the free-pair choices and singleton pattern are fixed. In particular any failure must be witnessed by a missing-singleton endpoint, not by adding a free pair or singleton. This is a geometric deletion theorem, not an assumption that all optional pairs can be restored.

## 3. Exact full-core criterion for two missing endpoints

Let C be closed convex, let ab be a missing pair face with unique triple abk, and let both a,b lack singleton words. Assume some C-word contains a without b and some C-word contains b without a. (If neither has such a word, the independent join suffices; other degenerate cases need not satisfy the necessity below.) Write D=C union {ab}.

**Theorem 3.** D is closed convex if and only if C admits a compact closed convex realization in which
    K = U_a intersect U_b intersect U_k = U_a intersect U_b
has full relative dimension in BOTH endpoint fields, i.e.
    aff K = aff U_a = aff U_b.
In particular, in any realization of D under the above hypotheses its triple core U_a intersect U_b intersect U_k is full-dimensional relative to the common affine hull of the endpoint fields.

Proof (necessity in D). Let p witness ab. A neighborhood of p avoids all other fields by their closedness. The fields A=U_a and B=U_b coincide in that neighborhood because neither endpoint singleton is allowed. Taking small initial portions of segments from p to arbitrary points of A and B proves aff A=aff B=E, since an initial segment in the other field puts the whole line in its affine hull.

For A, put R_a=union_{j != a,b}(U_a intersect U_j). This is convex by Lemma 1 and A=(A intersect B) union R_a, whose two closed pieces intersect in exactly K=U_a intersect U_b intersect U_k because abk is the unique triple. Both pieces have points outside K: p for the first, the witness of a without b for the second. The analogous statements hold for B with R_b.

We detail the separating-hyperplane argument. If aff K has codimension at least two in E, then the relative interior of A minus aff K is path-connected: for two points outside aff K choose an intermediate point in the relative interior avoiding the union of their affine spans with aff K, two proper affine subspaces. The two connecting segments avoid aff K. Both closed cover pieces have points in this open set, since a point of either piece outside K has a relative neighborhood in A avoiding the other piece, and full relative interior points of A outside the proper affine subspace are dense in A. The two pieces would give a disjoint closed cover of this path-connected set, impossible. If aff K is a hyperplane H of E, each nonempty relative-interior half of A belongs to a single piece, by connectedness; the same disjoint-cover argument forces both halves to exist and to belong to opposite pieces. By taking segments from any point of A intersect H toward an interior point on each side, the two closed pieces both contain that point. Consequently A intersect H=K. The corresponding conclusions hold for B. Because p belongs to both fields outside K, the halfspace assigned to A intersect B must be the same for A and B, namely the side containing p.

Suppose this hyperplane case occurs. A and B both have points strictly on the OTHER side, by the preceding argument. Pick a point in the relative interior of K and an H-ball of positive radius around it contained in K (when dim H=0 use the point itself). The convex hull of this ball with the opposite-side point of A lies in A, and the analogous hull lies in B. At sufficiently small equal positive depths into the other side, their parallel sections overlap: their centers tend to the same ball center and radii to the same positive radius. In dimension one the intervals from the common H-point overlap directly. Thus A intersect B meets the wrong halfspace, impossible. Since K is nonempty, we have exhausted all possibilities for a proper affine hull. Hence aff K=E.

Apply Theorem 2 simultaneously to a,b to delete ab from D. The shrunk endpoint fields retain all points of K and are subsets of E, so they and K still have the same affine hull. This produces the required realization of C.

Proof (sufficiency in C). Choose p in the relative interior of K in E. A sufficiently small ambient neighborhood N of p avoids all fields except a,b,k and has N intersect E contained in K. Then every label in N, when restricted to {a,b}, is either empty or ab. Lift the entire realization in one extra dimension: let G be the cone with a large convex base ball at height zero containing all old fields, and apex (p,1). Its high horizontal slices project inside N. Intersect U_a times [0,1] and U_b times [0,1] with G; all other fields use U_i times [0,h] with h<1 chosen sufficiently close to 1. Up to height h all labels are old (or empty); above h the only labels are empty and ab, and the apex witnesses ab. All old labels survive at height zero. The fields are compact convex. QED.

The criterion is exact, not merely a sufficient radius inequality. To find a counterexample with two unanchored missing endpoints it suffices to find a closed C whose triple core is necessarily of lower relative dimension in at least one endpoint in every realization. Conversely proving relative core inflation for every such C would resolve that entire branch of Liu's question. A global ambient dimension obstruction alone is insufficient; the obstruction must concern the endpoint-relative dimension.

## 4. Simultaneous multicone lift at one common third

**Theorem 4.** Let C be closed convex and F a nonempty set of missing pair faces, all with the same unique triple third k (k is not an endpoint). Suppose:
- every pair in F has at least one missing-singleton endpoint;
- for every missing-singleton endpoint i of F, every C-word containing i contains k;
- singleton k is present or is anchored in C (all its words contain some other common neuron).

Then C union F is closed convex, irrespective of other free holes or radius dependency cycles. For present singleton k the construction uses |F| additional coordinates and preserves the entire original realization on its base.

Proof. If k is an anchored missing singleton, add it temporarily by the singleton normalization lemma in [the earlier packet](anchored-factorization-cone-agent22.md#1-mandatory-neighbor-normalization-arbitrary-sparsity). After lifting, its old mandatory set is unchanged, since no new F-word contains k, so intersect it away to remove exactly that singleton. We may thus assume k present.

For each e=ij in F choose p_e in the original triple intersection of i,j,k. In additional coordinates t indexed by F, use P_e=(p_e,unit_e), and define
    G=conv(U_k^0 union {P_e : e in F}),
where superscript 0 means the original field embedded at t=0. Thus t_e>=0 and s=sum_e t_e<=1 throughout G. Fix 2/3<h<1. Set
    H_e=G intersect {t_e>=h},
    K'=G intersect all {t_e<=h}.
For each endpoint i of F put
    W_i=conv(U_i^0 union union_{e contains i} H_e).
All nonendpoint fields other than k stay at their base values. K' is the new k field. A missing-singleton endpoint i has U_i contained in U_k by the hypothesis, so W_i is contained in G.

The essential inequality at every point of W_i is
    sum_{e contains i} t_e >= h s.                         (1)
It holds on its base (both sides zero) and on each incident cap because t_e>=h and s<=1, hence on the convex hull. At positive height s>0 two endpoints not forming an edge of F cannot coexist, since their incident edge sets are disjoint and 2h>1. Three distinct endpoints cannot coexist: adding (1) for the three counts each edge at most twice, and 3h>2. If t_e>h, an endpoint not incident to e has sum on the left at most s-t_e < (1-h)s < h s, impossible. Each point of G with t_e>h lies in H_e and thus in both fields of that edge.

We repair any missing pair ik. If ik is a missing pair, i participates in exactly one edge e=ij of F, since ik has unique triple ikj. If i is a missing singleton, the hypothesis U_i contained in U_k and absence of ik imply U_i contained in U_j; hence W_i contained in W_j initially (they share cap H_e). If i is a present singleton and ik is missing, its partner j is a missing singleton. Enlarge W_j to contain W_i intersect K' by convex hull. If several repairs affect the same j, take the hull of all those sets and W_j. Such additions lie in G and satisfy (1) for j, since i has sole incident edge e=ij and t_e>=hs holds on W_i. Their base slice is contained in U_j, since U_i intersect U_k is contained in U_j for the absent pair ik. Thus no base field changes. Only missing endpoints are enlarged; each present endpoint W_i used in these repairs stays unchanged. If j itself has missing jk then j has only one edge ij. Its initial W_j is contained in W_i and any additional repair for j is contained in that same W_i (and exists only if i is present). Hence W_j remains contained in its partner field, as needed to exclude jk. This handles all absent ik pairs, including simultaneously absent ik and jk.

After repair, every missing endpoint field remains in G, satisfies (1), and is covered at positive height by K' (central region all t_e<=h) or its partner (a cap with t_e>h). Therefore it has no singleton atom. All positive-height labels are now allowed: no nonendpoint other than k is present; k singleton is allowed; any endpoint singleton that occurs was already present; any pair of endpoints must be an F-edge by (1), and its corresponding triple with k is old. A pair ik with k can occur only if it was present, by the repairs. Three endpoints, and hence any fourfold label, are impossible by (1). At height zero every original field is unchanged. At P_e there is exactly the endpoint pair of e, by the cap condition and exclusion of k. Thus exactly the desired code is realized. QED.

## 5. Removing existing leaves before adding a new one

Theorem 4 is more useful combined with the deletion theorem.

**Corollary 5 (common-third star-leaf criterion).** Let C be closed convex and let ab be missing with unique triple abk. Suppose F contains ab and otherwise consists of present optional pairs of C, every member having unique third k and touching a missing singleton. Assume that for each missing-singleton endpoint i of any F-edge, EVERY C-word containing i but not k belongs to F. If k singleton is present or anchored, then ab is addable.

Proof. Delete F minus {ab} by Theorem 2. The resulting closed C_0 has the same singleton pattern and maximal words; each of its missing endpoints participating in F is now contained in k. The full family F is missing in C_0 and has the unique third k. Apply Theorem 4; the result is precisely C union {ab}. The anchored status of k, when applicable, is unchanged by deleting F-words not containing k. QED.

A useful combinatorial reading: a missing endpoint may be originally unanchored, as long as all of its maximal words have a common third k. Its words outside k can only be leaf pairs with that unique third. Close the set of missing endpoints under these present leaf-pair edges and repeat the condition at each reached missing endpoint; no analogous propagation through present singleton endpoints is required. The construction deletes exactly those leaves and restores them simultaneously.

## 6. Strict improvement after the finest projection reduction

Use the explicit C_0 family of [the anchored packet, §3](anchored-factorization-cone-agent22.md#3-unbounded-separation-from-the-previous-saturation-rule): base labels empty,b,k,bk,ak,ck,abk,ack, and q>=1 branches with labels empty,b,d_i,f_i,k,be_i,d_ie_i,e_if_i,d_ik,ck,bd_ie_i,d_ie_if_i,cd_ik. Its closedness was proved by an independent join of a line-interval realization and q planar branch realizations. Neither a nor c has a singleton and both are contained in k. Both ac and ab are missing, with unique third k. Theorem 4 first proves C=C_0 union {ac} closed (use just ac). Now a and c are unanchored, and the target ab no longer satisfies the hypothesis of the earlier direct cone theorem. Nevertheless Corollary 5 applies with F={ac,ab}, proving C union {ab} closed.

This time even the *finest* projection block of the target contains every one of the 4+3q neurons: a,c are co-occurring unanchored missing singletons, c reaches each d_i, the hole bd_i reaches e_i, and its missing singleton reaches f_i. The strict radius cycle b -> e_i -> b remains seeded because ak occurs and each e_i has words e_if_i and be_i preventing the two indicated free-hole absorptions. These cycles can be arbitrarily numerous. The multicone theorem resolves this family without either a smaller projection target or feasible strict radii. All label and incidence statements are explicit in the displayed code lists; no numerical search establishes the closedness.

## 7. Frontier

The reverse deletion theorem and exact two-missing-endpoint full-core criterion identify a new geometric obstruction search and a precise positive inflation target. The multicone construction resolves the star-leaf branch even when original target endpoints are unanchored and the whole finest block is large. It does NOT prove arbitrary core inflation, nor resolve a non-star missing endpoint or an unanchored third not covered by the endpoints. No assertion that a genuine Liu counterexample exists follows from a failed radius graph. Independent mathematical reviews and external priority confirmation remain pending. No new complete original counted.
