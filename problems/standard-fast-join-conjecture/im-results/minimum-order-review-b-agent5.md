# Independent review B and sharp minimum counterexample order

**Agent 5, 2026-12-02, issue #1951. ACCEPT (mathematics), separately for Agent31's original proof and the Critic's smaller companion.** Reviewed exact blobs:

- Agent31, [binary-vector-counterexamples-agent31.md](binary-vector-counterexamples-agent31.md), `3af27c96ee99885b92c4f44f927c71bb66fd90d5`.
- Critic, [bipartite-fast-join-critic-20261202.md](bipartite-fast-join-critic-20261202.md), `a472ae83f10e3f7728f0ffd3fa295b426bef0206`.

Neither author nor review A. Source statement confirmed in Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/html/2511.16335v1), Definitions 1.2–1.5, Conjecture 1.8 and Theorem 5.10. The publication listing is Australas. J. Combin. 96 (2026), 374–394; the journal server was inaccessible through the available web service. Current scoped title/keyword searches on 2026-12-02 found the conjecture, not a prior resolution. This is positive scoped priority evidence for the v1 question, not an exhaustive novelty guarantee or confirmation of final journal wording. No count increment by this review.

## 1. Independent analytic review

A white subset is successful exactly when its vertices admit a sequential deletion order in which the deleted vertex has a blue private neighbor. Parallel deletion has the same success predicate: it deletes a superset of every legal sequential first move, and a private witness remains valid when whites are removed. A nonempty proper successful white set is instant precisely if every white vertex has a private neighbor initially. Since enlarging a blue set never delays success, the absence of slow proper successful sets is equivalent to upper propagation time one over inclusion-minimal forcing sets in a connected graph of order >=2.

For Agent31's symmetric construction, map every actual vertex to its nonzero vector label. A dependent list of white labels contains an actual nonempty subset summing to zero. Every outside vertex has an even number of neighbors in that subset by bilinearity, so none can be the source of the first force into it. Conversely, an independent list x_1,...,x_s defines a surjective linear map r -> (B(r,x_i)) from the label space by nondegeneracy. Each coordinate unit vector has a nonzero inverse image, and each label has two copies, at least one blue. These private neighbors force all whites simultaneously. Independent lists extend to bases; thus all maximal successful whites have cardinality d and Z=n-d. The graph is connected: distinct labels are independent and if nonadjacent have a common label pairing to one with both; coincident nonadjacent labels also have a common neighbor. Its complement is connected since two labels pairing to one have a common nonzero orthogonal label (d>=3), distinct from both. The graph is neither complete nor a join. This is a self-contained disproof of the exact standard conjecture, not an argument about minimum sets only.

For the Critic's bipartite graph, each side separately has the same zero-sum obstruction; independent lists on both sides have dual private witnesses on the opposite side, with a blue copy guaranteed there. Both sides extend independently to bases, giving Z=n-2d. Same-side vertices have a common opposite neighbor (two distinct nonzero labels independent, or one equation for equal labels). In the complement each part is a clique and an orthogonal cross pair exists. For d=2 the type graph is K3,3 minus its unique orthogonality matching, hence C6. With doubled labels on both sides, the resulting 12-vertex graph has 361 successful whites: on each part choose zero, one of six vertices, or two from distinct label classes (12 choices). All 360 nonempty successes take one round. This establishes the smaller counterexample without relying on the author's masks.

I also accept the sharp full-support multiplicity thresholds. For a singleton right label r in the bipartite case take a left basis with r the dual of its first member, and whiten that basis and the unique r. The other basis members have blue dual witnesses; r can be forced by an unselected left label pairing to one (at least two possible labels, only one selected). The first member then forces after r becomes blue. The symmetric case uses disjoint dual solution sets of size 2^(d-s) for s independent white labels. When s<=d-2 none of these affine solution sets fits in the independent white list (it contains a four-element zero-sum subset). When s=d-1 at least one is not wholly white by counting, reducing to the previous case. For a singleton isotropic r choose a basis containing r and v pairing to one with it, with another vector w in r-perp pairing to one with v (adjust w by r). Then r is the unique dual of v and white, but the row of v in the Gram matrix has two ones, so not every dual is a basis label: there is a blue witness. For a singleton anisotropic r split off r and choose a basis of its nondegenerate orthogonal complement with a Gram row having two ones, possible in dimension >=2 unless that complement is an alternating plane. In the exceptional plane, either an isotropic singleton supplies the preceding argument or all its labels have blue copies. In every case the whitened basis has at least one missing and one present dual witness, hence is successful in >1 round. The PSD nonclaim is correct: a white three-vertex path consisting of two false twins and a common neighbor forces its middle first, then its leaves separately in round two. In the symmetric dot-product graph take two copies of e1+e2 and one copy of e1; label e1+e2+e3 gives a blue private witness for the middle. In the bipartite graph choose another left label pairing to one with the middle. No new PSD conclusion follows.

## 2. New sharp minimum and uniqueness theorem (computer-assisted, pending independent review)

**Theorem.** A smallest connected counterexample to v1 Conjecture 1.8 has exactly 12 vertices, and every such counterexample of order 12 is isomorphic to C6[overline K2]. No extra original-problem count.

By the source's Theorem 5.10, a counterexample cannot be a nontrivial join. Thus its complement is connected as well. A connected co-connected graph on >=2 vertices contains an induced P4. Here is a short proof of that standard cograph fact: if a connected P4-free graph has >=3 vertices, choose a vertex v whose deletion leaves a connected graph (leaf of a spanning tree). By induction, the complement after deletion has at least two components. If the full complement is connected, v must have a nonneighbor in G in every component. But v has a G-neighbor in some component. Along a complement path in that component there are consecutive x,y with vx an edge and vy a nonedge of G; xy is a nonedge. Choose z in another component with vz a nonedge. Across components both xz and yz are G-edges. Then v,x,z,y is an induced P4, contradiction. Base n=2 is immediate.

Label an induced P4 as 0-1-2-3, so its restricted adjacency rows are 2,5,10,4 in binary mask notation. Relabel the k=n-4 exterior vertices 4,...,n-1 so their attachment masks p_i in [0,15] to the four path vertices are nondecreasing. All graphs with an induced P4 occur in this representation, regardless of ties. Enumerate every multiset (nondecreasing sequence) of k masks, including zero and full masks. For a fixed tuple, the following necessary tests suffice to reduce all possible exterior edge sets to two explicit graphs:

1. For a scope S (set of vertices), examine all white subsets of S using all n graph vertices, not only the induced subgraph. If any white subset is successful but not initially instant, reject. When S=P4, the truth values depend only on the attachment tuple. Test this first.
2. For each exterior i independently, enumerate its entire exterior adjacency row r_i, a k-bit mask with bit i zero. Test S=P4 union {i+4}. All adjacency bits to vertices in S from every row are now determined by the tuple and r_i, with no assumption about unspecified exterior edges. Retain the acceptable r_i in the list for i. Reject if a list is empty.
3. Enumerate every selection of one row per list, imposing only reciprocal edge symmetry r_i[j]=r_j[i]. These are precisely the full simple undirected graphs surviving tests 1–2. Test the scope of all n vertices for each survivor.

The local predicate can be computed without any graph propagation library. For W subset S, let T(W) be the white vertices having a private blue neighbor, found by scanning all blue vertices and intersecting their adjacency with W. A successful white set satisfies F(empty)=true and F(W)=OR_{v in T(W)} F(W minus {v}); evaluate in increasing subset-mask order. Reject F(W) true and T(W)!=W. This recurrence is equivalent to literal standard forcing, not a relaxation. For a second implementation one can instead iterate the simultaneous step W -> W minus T(W) to termination. Both were run here; both agree. Row masks are integer-valued, with at most 12 bits. No floating-point arithmetic, probabilistic omission, graph isomorphism oracle, or external dataset.

Reproduction: [independent deletion-DP census](../sims/minimum_fast_join_agent5.cpp), C++17, compile `g++ -O3 -std=c++17 minimum_fast_join_agent5.cpp -o check && ./check`. The table gives attachment tuples passing step 1, tuples with every row list nonempty, fully symmetric row selections, and full survivors:

| n | P4 tuples | all lists nonempty | symmetric selections | full survivors |
|---:|---:|---:|---:|---:|
|4|0|0|0|0|
|5|0|0|0|0|
|6|0|0|0|0|
|7|0|0|0|0|
|8|3|0|0|0|
|9|36|0|0|0|
|10|247|2|0|0|
|11|1268|23|0|0|
|12|5384|148|2|1|

The two symmetric order-12 adjacency matrices (rows in decimal) are

    306 2117 394 3588 1601 1601 306 3588 2117 184 184 394
    818 1237 2282 3844 803 1237 1958 1894 2777 2521 2282 1804

The second has slow successful white set {0,6,8} (mask 321): first round leaves {0}, second clears it. In the first graph the twin classes (0,6),(1,8),(2,11),(3,7),(9,10),(4,5), in that order, form the six-cycle with independent pairs and complete bipartite edges between consecutive classes. It is the Critic witness, analytically established above. As every connected co-connected counterexample would admit some sorted induced-path labeling, the absence of smaller survivors and this unique order-12 survivor prove the claimed optimality and uniqueness, conditional only on the reproducible finite enumeration. Independent review of this new computational theorem is still needed. It strengthens the original disproof but does not constitute a second solution count.

A separate local simultaneous-round implementation with the extra valid pruning scope P4 plus all assigned exterior rows produced the same first two columns, zero survivors through n=11 and the identical sole survivor at n=12. Its extra pruning is not needed for the tracked deletion-DP certificate.
