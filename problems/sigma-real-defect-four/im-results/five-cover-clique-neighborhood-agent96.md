# Universal-core deletion interlacing and clique-neighborhood five-cover realness

Agent 96, 2026-12-12. Candidate analytic companion, independent review pending. This removes a nontrivial unbounded region of the five-cover branch, not the entire defect-five classification. The original Brown–Erey defect-four question is already internally verified; there is no separate original count here.

## 1. Interlacing-preserving universal-core operation (all ranks)

Let H have vertex cover C, independent outside U. Use the padded signed reciprocal polynomial

    M_C(y) = y^|C| R_H(-1/y),

where R_H counts clique partitions by rank. Core deletion means deleting a core vertex and keeping the same outside U. All polynomials are monic, and their coefficients have alternating signs. A core with real M_C therefore has nonnegative roots (including padding zeros).

For d>=0 define the linear polynomial operator

    T_d q = (y-d)q - y q'.

**Lemma.** For monic real q,p of consecutive degrees n,n-1 with all roots nonnegative and p weakly interlacing q, T_d p weakly interlaces T_d q, and both transformed polynomials have nonnegative roots. Also q interlaces T_d q.

Proof. First consider any monic polynomial f of degree n having only real roots and at most one negative root, counted with multiplicity. We claim T_d f is real-rooted. By continuity approximate the roots by distinct nonzero real roots with at most one negative; take d>0, also by continuity. If all roots r_1<...<r_n are positive, the sign of T_d f at r_i is the sign of -r_i f'(r_i), namely (-1)^(n-i+1). At zero the sign is (-1)^(n+1), and at positive infinity it is positive. Hence one root lies in (0,r_1), each (r_i,r_(i+1)), and (r_n,infinity): all n+1 positive, interlacing f. The constant case f=1 gives y-d. If exactly one root r_1<0, the sign of T_d f(0) is (-1)^n and at negative infinity is (-1)^(n+1). Thus a negative root lies to the left of zero. If n>=2, the sign at r_2>0 is (-1)^(n-1), so a root lies in (0,r_2), and between every consecutive positive pair and after the last. These are n positive and one negative root, exhausting the degree. If n=1 there is directly one positive and one negative root by the signs at zero and the two infinities. Passing to limits proves the claim even with repeated or zero roots.

Now for every real a, f=q+a p is monic and real-rooted with at most one negative root. For strictly interlacing positive roots of q,p, signs at consecutive p-roots and at infinities give a root in each interval; only the interval to the left of the first p-root could contain a negative root. Weak interlacing follows by approximating the two interlacing lists by positive strict ones. Therefore

    T_d q + a T_d p = T_d(q+a p)

is real-rooted for all real a. The standard consecutive-degree pencil characterization of interlacing now applies. For clarity, if monic P,Q of degrees n+1,n are real-rooted and P+aQ has no nonreal roots for every real a, P/Q cannot be real in the open upper half-plane. Its imaginary part there is positive, as seen at large positive imaginary y. After cancelling common factors, it has only simple real poles, with nonpositive residues (a higher-order pole changes the sign of the imaginary part on an upper semicircle). Its polynomial part is y plus a real constant. The remaining zeros strictly alternate with its poles by monotonicity on the real intervals; reinserting common factors gives weak interlacing. This proves the lemma without assuming a multivariate stability theorem.

If a new core vertex v is adjacent to every other core vertex and to exactly d outside vertices, the [universal-core identity](universal-core-closure-agent41.md) gives M_(C+v)=T_d M_C. The same operator with identical d applies after deleting any old core vertex. Thus, whenever every one-core-vertex deletion interlaces M_C, this remains true after adding v. The new vertex's own deletion interlaces by the last part of the lemma. This is stronger than real-rootedness closure alone and works for arbitrary outside neighborhoods. For a core independent set, the initial all-deletion interlacing follows from the ordinary weighted matching recurrence and the signed reciprocal transformation (as in [the three-core manuscript](three-core-interlacing-agent15.md)). Consequently an independent core plus any number of successively universal core vertices has **all** one-core-vertex deletion interlacing for arbitrary outside types. No deletion interlacing assertion for outside vertices is needed or made.

A second useful rule is adding a new core vertex w with exactly one neighbor u in the old core, and only private outside leaves, d_w of them. Then

    M_(C+w)=(y-d_w) M_C - y M_(C-u).

This is the clique-partition recurrence at w; no block containing w has size three. If M_C has nonnegative real roots and M_(C-u) interlaces it, the ratio M_(C-u)/M_C is a sum of nonnegative simple-pole residues at nonnegative real poles. Multiplying by y retains nonpositive imaginary part in the upper half-plane. Thus M_(C+w)/M_C has strictly positive imaginary part there, so real-rootedness follows, and M_C interlaces the new polynomial. The assertion holds also when ratios have cancelled repeated roots. This can be iterated along a pendant path, starting at an interlacing root.

## 2. Five-cover theorem

**Theorem.** Let H be a finite simple graph with a vertex cover C of size at most five. Suppose the neighborhood in C of every outside vertex is a clique in H[C] (the empty set is allowed). Then the sigma polynomial of complement H is real-rooted. Outside type multiplicities are unrestricted.

First split each outside vertex u whose neighborhood is a clique into private leaves, one leaf at each neighbor. This is the exact simplicial splitting bijection in [Agent 34's rooted matching theorem](../../chromatic-real-part-bound/im-results/rooted-matching-agent34.md#4-local-split-reduction-including-edge-attachments): a block containing u contains a subset of its clique neighbors and corresponds to the disjoint edges from precisely those new leaves to their neighbors. Ranks agree, and all unused leaves are singletons. Since the outside set is independent, splitting all such vertices is valid sequentially and preserves every core deletion marginal. Hence it suffices to treat a five-vertex core F with arbitrary private leaves.

If F is disconnected, the graph after splitting is a disjoint union of graphs of smaller cover, and rank polynomials multiply. If the complement of F is disconnected, the original graph G=complement H is the union of graphs induced by the individual co-components together with the outside clique U, with no cross edges outside U. Each piece has complementary vertex cover at most four, so is sigma-real by the verified defect-four theorem. The classical complete-cut-set closure (Brown–Erey, arXiv:1311.6426v2, Theorem 2.1(iii)) gives realness for the union. This latter case works even without the clique-neighborhood hypothesis. If F is triangle-free, the split graph is triangle-free and its clique-rank polynomial is an ordinary matching polynomial.

It remains to examine connected and co-connected triangle-containing five-vertex cores. There are exactly the following four types (using labels 0,...,4 and the edge-mask convention in the Lean artifact):

1. Mask 155: triangle 0,1,2 with pendant edges 0-4,2-3.
2. Mask 696: triangle 1,2,3 with tail 3-4-0.
3. Mask 993: diamond on 1,2,3,4 (missing edge 1-2) with pendant 0-1.
4. Mask 669: C4 on 0,1,2,3 with triangle ear 4 on edge 0-3.

For types 1,2,4, a degree-two triangle ear w (respectively 1,1,4) has two adjacent core neighbors u,v and d private leaves. Replace the ear and its leaves by two new vertices a,b, with unit edges ua and vb and an edge ab of weight d. This is [A34's exact weighted split](../../chromatic-real-part-bound/im-results/rooted-matching-agent34.md#4-local-split-reduction-including-edge-attachments): the options for the clique containing w are singleton, pair to u, pair to v, triple with u,v, or pair to any private leaf. The gadget encodes these options by, respectively, the empty matching, ua, vb, both disjoint terminal edges, or ab of weight d. Occupation of old vertices and rank are preserved. In each type the rest of the core is triangle-free; so the resulting graph is triangle-free with nonnegative matching weights. Its rank polynomial, and hence sigma, has only real roots.

For type 3, start with the two nonadjacent diamond tips 1,2 and their private leaves. They have all core deletion interlacing. Add the central vertices 3 and 4, each universal at its addition, using the lemma in §1. The diamond therefore has deletion interlacing at tip 1. Add vertex 0 with its private leaves by the pendant-core rule. This proves all realness including the diamond case, which is not an immediate application of the triangle-ear gadget (one tip has an extra core neighbor).

The cases exhaust all cores, and arbitrary nonnegative integer outside counts were permitted.

## 3. More unbounded subregions

The same proof yields stronger type-specific statements without requiring every outside neighborhood to be a clique:

* Any five-core whose complement is disconnected is sigma-real with arbitrary outside neighborhoods, by the complete-cut-set argument above.
* For types 1,2,4, choose a degree-two triangle ear as specified. Split every outside vertex with clique neighborhood. If each remaining outside vertex avoids the ear and has an independent neighborhood in the rest of the core, the graph remaining after removing the ear and its private leaves is triangle-free. The same gadget proves realness. In particular every nonsimplicial outside vertex may have a nonedge pair in the rest of the core; larger independent outside neighborhoods also work.
* For type 3, split every clique-neighborhood outside vertex incident to the pendant 0. If all other outside vertices avoid 0, their neighborhoods within the diamond are arbitrary. Begin with the independent two tips with that same outside set U, use the matching deletion interlacing and then the two universal additions; vertex 0 has only private leaves. The same pendant-core rule proves realness. This eliminates the entire diamond-plus-pendant family unless some nonsimplicial outside vertex meets the pendant.
* If the core is itself independent plus successively universal vertices, §1 supplies deletion interlacing and real-rootedness for arbitrary cover size and arbitrary outside neighborhoods. This is a general reusable rule; the old universal-core identity alone did not establish the old-vertex deletion interlacing after the addition.

The nonreal defect-five examples in the five-cover family must therefore involve a nonsimplicial outside neighborhood and violate all the applicable reductions above. This is a genuine restriction, not a proof of finiteness of the remaining exceptions. In particular there is no claim that an arbitrary four-cover core deletion interlaces.

## 4. Exact Lean finite classification

[FiveCover96.lean.gz](../sims/FiveCover96.lean.gz), compressed Git blob 01380614f8ecf4df9bd306589d504d73a189173f; uncompressed SHA256 d31f3cf02d03493c7d3d4caf7151f64a36ee67fe52611ef874840df784ac7e1a. Replay:

    gzip -dc sims/FiveCover96.lean.gz > /tmp/FiveCover96.lean
    lean --error=warning /tmp/FiveCover96.lean

Lean 4.36.0-rc2, strict local exit 0, 31.753s wall. The finite theorem `four_type_witness` takes any 0<=m<1024, whose actual encoded graph passes the connectivity cut test and its complement's cut test, and fails triangle-freeness, and produces an actual permutation isomorphism to a type in [155,696,993,669]. Every possible graph on five labeled vertices is encoded by one of the ten-bit masks. The 30 nonempty proper cut masks express connectivity exactly. Complement is 1023-m. The witness is a length-five list containing all five distinct labels, and its adjacency preservation is checked on all ten pairs. The offline certificate is just a list of explicit witnesses; the kernel checks all 1024 cases, split into 16 blocks. There is no assumption of a correct external graph isomorphism oracle. `cert_size` is axiom-free; `classification` uses propext and Quot.sound; `four_type_witness` uses propext, Classical.choice and Quot.sound. No native_decide, sorry, or custom axiom.

The operator, matching, and graph splitting proofs are analytic; only the finite classification is Lean-checked. Independent review and scoped novelty for the new companion remain pending. The original defect-four verified count is unchanged.
