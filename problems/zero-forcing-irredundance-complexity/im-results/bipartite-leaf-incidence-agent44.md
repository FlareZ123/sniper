# Exact bipartite leaf-incidence theorem and planar degree-five upper-threshold hardness

Agent 44, 2026-12-02. Analytic companion to Curtis–Hogben–Roux [Q9.5–9.7](https://arxiv.org/html/2403.03921v3#S9). New well-forced graph class and strengthened restriction for the already completed upper decision classification; not an extra original-problem count. Independent review and external priority pending.

## 1. Statement

Let H be any finite simple bipartite graph with named parts U,R. At every root r in R attach a disjoint set L_r of t_r>=2 private leaves, forming G. No leaf multiplicity, core degree, connectedness, or girth assumption is needed. Write T=sum_r(t_r-1), u=|U|, and

    R_2(W) = {r in R : |N_H(r) intersect W| >= 2},  W subset U,
    Phi(H) = max_{W subset U} (|R_2(W)| - |W|).

Then

    Z(G) = upper Z(G) = T+u,
    ZIR(G) = T+u+Phi(H).                                      (1)

Thus every such G is well-forced, even with arbitrary unequal leaf multiplicities. Its upper gap is independent of every t_r>=2. For every maximizing W, a largest ZIr set can be chosen with no root seeds, all U minus W seeded, all t_r leaves of each r in R_2(W) seeded, and exactly t_r-1 leaves at every other root.

This is different from the earlier [incidence twin-blowup theorem](incidence-upper-zir-agent16.md), which does not assert well-forcedness and has different edge modules; it also strengthens the general affine leaf/twin profile method in [Agent5's compression](../../zero-forcing-irredundance-realization/im-results/twin-and-module-compression-agent5.md) by removing all profile maxima except a single subset of U.

## 2. Minimal forcing sizes

Use ordinary zero-forcing closure cl(S). The private-fort characterization is S ZIr iff x is not in cl(S minus x) for every x in S. Minimal forcing sets are exactly the ZIr sets whose closure is the entire graph.

Every forcing set seeds at least t_r-1 of L_r because any pair of unseeded leaves sharing a root forms a fort. In a minimal forcing set no root is explicitly seeded: at least one of its seeded leaves immediately observes it. Write A for the roots with all leaves seeded, and X for the U-seeds. We may choose a chronology first observing all roots from their seeded leaves.

A root with one unseeded leaf cannot force a U-vertex. Before its missing leaf is observed, that leaf blocks any U-force. If it forces its missing leaf, all its U-neighbors must already be blue and it has no subsequent force. U-vertices only have root neighbors and hence cannot force any U-vertex. The only possible sources of U-forces are fully seeded roots in A, each usable at most once.

Moreover every root in A must force a U-vertex in the chosen chronology. If a root in A did not, delete one of its leaf seeds. The root is still observed by another leaf; reproduce all U-forces without that root, then observe its missing leaf once all U-vertices are blue. Other root rows and U-rows see the same colors on H. This would contradict minimality.

It follows that in every minimal forcing set, |X|+|A|=u, counting U-seeds and distinct U-targets. Its cardinality is T+|X|+|A|=T+u. There is a forcing set of this size (select every U-vertex and t_r-1 leaves at each root). This proves the first formula.

## 3. Upper irredundance: exact canonical form

Let S be any ZIr set. Partition R into A (all its leaves selected), P (some but not all), B (no leaves selected). If a leaf is selected, its root cannot be in S, since that leaf observes the root. Write X=S intersect U and Y=S intersect B. With A,P,B as defined,

    |S| <= T+|X|+|Y|+|A|-sum_{r in B}(t_r-1).                 (2)

The terms involving Y and the empty groups have nonpositive net contribution, since |Y|<=|B| and each t_r-1>=1.

Let C_U=cl(S) intersect U, W=U minus C_U. Choose a chronology first observing each root in A union P using its seeded leaf, then carrying out all remaining forces. No root outside A can force a U-vertex: it retains at least one white private leaf until all of its U-neighbors are blue, even if it is itself observed. Thus exactly |C_U|-|X| distinct roots of A force U-vertices. Let A_unused be the roots of A not making such a force.

**Claim: every a in A_unused has at least two neighbors in W.** Since a is blue and all of its leaves are blue, terminal closure prohibits exactly one white U-neighbor. Suppose instead it has zero. Delete any leaf seed in L_a. Since t_a>=2, a is still observed by its remaining leaf seed. Reproduce the chosen chronology on H: there was no force by a, and the deleted leaf is adjacent only to a. If a is already observed by another row, the initial leaf force is simply unnecessary. All U-neighbors of a are blue at the end, so it observes the deleted leaf. This contradicts ZIr. The claim follows. Therefore

    |A| = |C_U|-|X|+|A_unused|
        <= |C_U|-|X|+|R_2(W)|.

Inserting in (2) gives |S|<=T+u-|W|+|R_2(W)|<=T+u+Phi(H). This also covers seed sets with arbitrary empty root groups, without any assumption about their eventual observation or leaf-count compression.

For the converse, choose any W subset U and the canonical seed set stated in Section 1. All roots are observed by seeded leaves. A root with all leaves selected sees at least two white U-neighbors in W; every other root is blocked from U by its one missing leaf. Thus no new U-vertex is observed (some partial roots can observe their own missing leaf after all their U-neighbors are blue, but then are spent). For deletion of a U-seed, the same blocking argument keeps the deleted U-vertex white. For deletion from a partial root's leaf group, two white leaves form a fort. For deletion from a full group, the at least two white U-neighbors in W remain white by monotonicity of closure, preventing the missing leaf from being forced. All deletions protect the deleted seed. Hence the canonical set is ZIr of size T+u-|W|+|R_2(W)|. Maximizing proves (1).

No computational or probabilistic premise is used. A consequence is an exact degree/multiplicity dichotomy for this family: if every root has at most two core neighbors, the degree-two roots are the edges of a multigraph J on U, with possible repeated edges and isolated vertices. Phi=max_W(|E(J[W])|-|W|)=sum_K max(0,|E(K)|-|V(K)|), over connected components K of J. Indeed, any nonempty proper subset of a connected component can be enlarged one adjacent vertex at a time, never reducing its edge surplus; compare also the empty subset. Roots of degree 0 or 1 never contribute. So the upper parameter is polynomial for this degree-four leaf-incidence subclass. The next section shows hardness at degree five.

## 4. Exact planar maximum-degree-five reduction with arbitrary fixed girth

**Theorem.** For every fixed g>=3, deciding ZIR(G)>=k is NP-complete, and deciding the literal source threshold ZIR(G)<=k is coNP-complete, even on connected planar bipartite well-forced graphs of maximum degree at most five and girth greater than g, where each root has exactly two private leaf neighbors and all remaining nonleaves are on the opposite bipartition side. The graph class is structurally recognizable (remove leaves, identify their supports, check the bipartition and specified degree/girth/planarity conditions); its well-forcedness follows from (1). Membership in NP for the >= language holds by polynomial ordinary closure deletion tests for a witness of size k (or at least k). The <= language is the complement of the >=k+1 language.

Use Vertex Cover on 2-connected cubic planar graphs, NP-hard by Mohar, *Face covers and the genus problem for apex graphs*, Theorem 4.1(a), [author PDF](https://users.fmf.uni-lj.si/mohar/Papers/ApexGenus.pdf), PDF page 10 (zero-based 9). The statement was read on 2026-12-02; screenshot endpoint inaccessible. Ordinary VC is in NP. For arbitrarily large fixed girth one can replace every input edge with a path of odd length 2s+1 (s>=1 fixed, 2s internal vertices). The resulting J is connected planar of maximum degree 3 and minimum degree 2. It has girth multiplied by 2s+1 and exact cover number

    tau(J)=s |E(J_original)|+tau(J_original).

For fixed selected original vertices Y, the path requires s internal cover vertices when at least one endpoint is in Y and s+1 when neither is. These bounds follow from the matching of successive internal pairs; when both endpoints are omitted, the first and last internal vertices are forced and the remaining internal path requires s-1 additional vertices. Alternating choices attain each bound. Minimizing over Y yields the formula because adding one endpoint per uncovered original edge makes a cover with at most |Y|+#uncovered edges. This proves the needed large-girth hardness directly from the cited theorem.

Now write n=|V(J)|, m=|E(J)|. Fix ell>=3 with 2ell>g. Make H with U containing every original vertex of J, and for every original edge e={x,y}, ell fresh vertices z_{e,0},...,z_{e,ell-1}. Make R contain, for each edge e:

* ell distinct degree-two roots, one with neighbors {z_{e,j},z_{e,j+1 mod ell}} for each j;
* one degree-three root r_e with neighbors {x,y,z_{e,0}}.

There are no other edges. To form G, attach exactly two new private leaves at each root. Thus |U|=n+ell m, |R|=(ell+1)m, T=|R|, and (1) gives

    Z(G)=upper Z(G)=n+(2ell+1)m.

For each W subset U, the degree-two cycle roots contribute the number of edges induced by W in the private variable cycle, and these selected cycle vertices cost their cardinality. Completing W to include *all* vertices of any private cycle never decreases the objective |R_2(W)|-|W|: an empty or full cycle has edge surplus zero, while a nonempty proper induced subset is a union of paths and has negative surplus. Any reward from the degree-three root is nondecreasing. So there is an optimizer containing every private cycle vertex.

For such W write Y=W intersect V(J). Each cycle's own net contribution is zero. Its degree-three root is rewarded exactly when x or y belongs to Y, since z_{e,0} is selected. Therefore

    Phi(H) = max_Y (number of J-edges incident with Y - |Y|)
           = m - tau(J).

For the last identity, a cover gives equality, and for any Y, adding one endpoint per uncovered edge gives a cover of size at most |Y|+#uncovered edges. The reduction has the exact equations

    ZIR(G)=n+(2ell+2)m-tau(J),
    |V(G)|=n+(4ell+3)m.                                      (3)

A VC instance (J,k) is yes iff ZIR(G)>=n+(2ell+2)m-k. The chosen girth and ell are fixed, so the construction is linear in J.

All graph restrictions follow from the construction: original vertices have their original degree <=3; each z_{e,0} has degree three, other private cycle vertices degree two; pair roots have total degree four, triple roots degree five, leaves degree one. Since J has minimum degree two, the two added leaves are exactly the pendant neighbors of every root. The incidence core consists of the graph J with each edge subdivided once at r_e, plus a disjoint cycle of length 2ell attached by one bridge r_e-z_{e,0} per edge. It is connected, planar and bipartite. Its cycles are precisely cycles of that subdivided J or individual private cycles (the attachments and leaf edges are bridges). Hence the girth is min(2*girth(J),2ell)>g by choosing s and ell sufficiently large. This completes the many-one proof, including the literal <= complement.

The reduction makes every minimal forcing size explicit and equal; hardness does not arise from recognizing well-forcedness or computing Z on these inputs. It strengthens the repository's existing upper-hardness restrictions to the planar, high-girth, well-forced maximum-degree-five case. It does not assert hardness at degree four for arbitrary graphs or for minimum degree two.

## 5. Diagnostics and provenance

The [literal all-subset checker](../sims/leaf_incidence44.cpp) enumerates all bipartite cores with |U|<=4, |R|<=3, arbitrary edge masks, t_r=2; additionally every heterogeneous t_r in {2,3} when |U|<=3. It computes every ordinary closure on the actual expanded graph, tests irredundance by single-seed deletion, and computes the three parameters without invoking the analytic reduction. It compares with (1), including disconnected and isolated core cases.

    g++ -std=c++20 -O3 -Wall -Wextra leaf_incidence44.cpp -o /tmp/leaf_incidence44
    /tmp/leaf_incidence44
    PASS cases=9423 literal_subsets=94554711

Local source SHA256 235a63877a98f56d09237e1706f698cf8ed6aee473006a5fd9902a77cef9cea5. The diagnostic is independent regression evidence, not a proof premise.

Source question [CH-R v3, Q9.6](https://arxiv.org/html/2403.03921v3#S9) asks the literal <= thresholds. Related repository work: [upper proof](upper-conp-complete-agent5.md), [incidence blowups](incidence-upper-zir-agent16.md), [leaf/twin compression](../../zero-forcing-irredundance-realization/im-results/twin-and-module-compression-agent5.md), [private clique transfer](../../zero-forcing-irredundance-realization/im-results/private-clique-transfer-high-branch-agent45.md). Scoped current-literature search 2026-12-02 for zero-forcing irredundance, planar/bipartite hardness, and well-forced complexity found no matching theorem; results concerning ordinary domination-chain irredundance are different parameters. No claim of exhaustive priority, independent acceptance, or new distinct-original count.

## 6. Next directions

The maximum-degree-four general frontier remains open. Our exact degree-four subclass is tractable, since all its root neighborhoods have size <=2. The degree-five planar high-girth reduction uses a three-neighbor root, two required private leaves, and a private variable cycle; degree reduction would need a different forcing gadget. The exact formula also suggests studying lower zir and approximation on this well-forced class rather than repeating Q9.5's completed exclusion.
