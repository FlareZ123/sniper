# Exact maximum-clique counts through sharp chordal BFS rank five

Agent33, 2026-12-05, [issue #3994](https://github.com/FlareZ123/sniper/issues/3994). Author-level companion to [the incidence-cap theorem](clique-incidence-five-thirds-agent33.md), exact blob 82a4b7272d3d7bae153c32b78563c26059185d4f. Independent review and external priority pending; no additional complete-original count.

## Theorem

With the notation of the preceding manuscript, the minimum maximum-clique counts of sharp connected chordal graphs in ranks 1 through 5 are exactly

    M_1=2, M_2=4, M_3=6, M_4=12, M_5=18.

The new cases are 4 and 5. The proof of M_4=12 uses a small exact enumeration of centroid-clique intersection multisets with at most eleven entries, not a census of graphs of bounded order. It excludes witnesses of arbitrarily large vertex order with only eleven maximum cliques. The finite enumeration is complemented by analytic lemmas and an analytic exclusion of every surviving multiset.

## 1. Preparatory facts

We use the layer extension and clique-tree facts proved in Section 2 of the preceding manuscript. In a connected sharp chordal graph of rank r, every root has a positive-layer component of rank r-1 and clique number r. Its maximum cliques inject into the maximum cliques of the parent, with exactly one outside vertex. First-layer parents contain the root; farther-layer parents omit the root. Two successive extensions lose exactly two vertices and are injective. For a clique-tree centroid C weighted only on maximum cliques, any layer component avoiding C has all its parent maximum cliques in a single branch of the tree minus C, of weight at most half the total. First-layer parents at a root outside C likewise lie in the branch containing that root. If the total N is less than 2M_(r-1), every centroid root v therefore has a qualifying first-layer child containing C minus v and w(v)>=M_(r-1), where w is maximum-clique incidence.

We will also use a slightly stronger branch observation. Let K_0 be the clique-tree node adjacent to C in a branch and S=K_0 intersect C. Every maximal clique K in that branch satisfies K intersect C subset S, by the running intersection property. Also any edge between a vertex outside C in that branch and a vertex of C uses a vertex in S: extend the edge to a maximal clique, which must be in the branch and have intersection contained in S. Distinct branches have no edges between their outside vertices. Consequently a connected subgraph meeting C in only a set U cannot use outside vertices of a branch with S intersect U empty. Since K_0 and C are distinct maximal cliques, S is proper and K_0 supplies an outside vertex adjacent to every vertex of S.

The preceding incidence cap for every sharp rank-r graph is

    w(v)<=2(N-M_(r-1)).

Its proof also bounds each pair incidence in a weighted centroid by N-M_(r-1) when N<2M_(r-1). We use the already established M_1=2,M_2=4,M_3=6 and M_4>=11.

## 2. A rank-two forest obstruction

**Lemma 1.** Suppose a connected sharp rank-two chordal graph H has all its maximum triangles containing z. If F(H)=2, the forest H[N_H(z)] must either have a connected component with at least four edges or at least two connected components each with at least two edges.

Proof. The neighborhood is triangle-free because omega(H)=3, and chordal, so is a forest. Its edges are exactly the triangles of H (each triangle contains z by hypothesis). At root z a rank-one layer component must have at least two edges. Each edge of a rank-one qualifying layer extends to a maximum triangle of H. Thus such a layer must be first and some component of the neighborhood has at least two edges.

Suppose there is a unique such tree component T, with two or three edges. Choose a leaf u of T. In a tree with two or three edges deleting a leaf and its neighbor leaves at most one edge in that tree, regardless of which leaf is chosen. Every other component of the forest has at most one edge. The vertex u is contained in exactly one maximum triangle, so its first layer cannot have a rank-one qualifying child (at least two maximum-triangle parents would be needed). In any farther qualifying child, every edge extends to a maximum triangle containing z, and z is at distance one from u. Therefore both endpoints of every such edge are in N_H(z) minus the closed neighborhood of u within this forest, and at distance two. A connected noncomplete child has no isolated vertices, so it lies entirely in that residual forest. Every component there has at most one edge, a contradiction. This argument also allows vertices of H not adjacent to z; none can be an endpoint of a qualifying child edge since every maximum triangle contains z. QED.

## 3. Refined incidence cap for seven-clique rank three

**Lemma 2.** In a connected sharp rank-three chordal graph H with exactly seven maximum cliques, every vertex has incidence at most five.

Proof. The previous bound gives <=2(7-4)=6. Suppose w(x)=6. Take a maximum-clique weighted centroid C. Since 7<2M_2=8, all centroid incidences are >=4 and |C|>=3. Vertex x must belong to C (outside vertices have incidence <=7/2). For any y in C minus x, the pair cap is 7-4=3, so inclusion-exclusion forces w(y)=4, pair count a(x,y)=3, and the unique maximum clique omitting x contains y. There are two possibilities, |C|=4 or 3.

If |C|=4, C itself is maximum. Suppose some maximal clique other than C of maximum size contains x,y,z for distinct y,z in C minus x. Take an outside root adjacent to those three vertices. The cliques containing the pair x,y or x,z number at least 3+3-3=3, and the unique clique omitting x contains y,z, so at least four maximum cliques are bad (contain at least two distinguished vertices). A qualifying first layer can use at most 7/2 parents in one branch; a farther layer can use at most 7-4=3 parents. Both contradict M_2=4. Thus among the six x-containing maximum cliques, C contains all three other centroid vertices and each of the other five contains at most one. These supply at most 3+5=8 incidences, whereas each of the three requires three, totaling nine.

If |C|=3, write C={x,y,z}. Since C is not maximum, all seven maximum cliques intersect C in exactly a pair: three xy, three xz, and one yz, as forced by the preceding incidence equalities. Root at an outside vertex of an xy maximum clique. It sees x,y but not z by maximality of C. First-layer parents are limited to one branch; any qualifying farther component must meet C, hence be the distance-two component J containing z. Four maximum triangles are required for rank two, and only the four parent cliques with pair xz or yz are eligible. Hence J has exactly four maximum triangles, all contain z. Among their parents, three have pair xz and one has pair yz. No branch of the original clique tree minus C can contain both pair types (its attachment S would contain all of C). A connected component of the forest J[N_J(z)] has all its vertices outside C and hence in one such branch; the edges of that forest correspond to triangles of J whose parents also lie in that branch. Each component has at most three edges, and at most one component has two or more, since the total xz count is three and yz count one. This violates Lemma 1. QED.

Thus for any rank-three child of h maximum cliques we can use the universal cap

    cap(h)=min(2(h-4), h) for h!=7; cap(7)=5.

## 4. A finite necessary profile system for M_4=11

Suppose a sharp rank-four chordal graph G has exactly N=11 maximum cliques. Take a maximum-clique weighted centroid C, s=|C|. Since 11<2M_3=12, s is 3, 4 or 5, and w(v)>=6 for v in C. Represent each of the eleven maximum cliques by the bit mask of its intersection with C (multiplicities allowed). If s=5, exactly one mask is full (C itself); otherwise no mask is full, by maximality.

Write A=6, B=4 and a(v,w) for the pair incidence. The following conditions are necessary:

1. All w(v)>=A and each a(v,w)<=N-A=5 by the pair cap.
2. For each ordered distinct pair (v,w), max(a(v,w),w(v)-a(v,w))>=B. Root G at v, choose the rank-three first-layer child H containing the rest of C, root H at w. A qualifying rank-two grandchild has all its composed parents containing v, and those parents either all contain w (first layer) or all omit w (farther layer).
3. For each ordered pair a(v,w)<=2w(v)-2B. In H let h be its maximum-clique count. Then A<=h<=w(v), and at most w(v)-h of the v-containing parent cliques were not used. Thus w_H(w)>=a(v,w)-(w(v)-h), since w belongs to H. The incidence cap w_H(w)<=2(h-B) gives the inequality.
4. For every nonempty proper mask m occurring, some nonempty proper mask D containing m is feasible in the following precise sense. Choose an outside vertex u of that maximum clique, let D be its neighbors within C; m subset D and D proper since C is maximal. The qualifying rank-three component cannot be first layer (all parents in one branch of weight <=N/2), nor avoid C (same bound). It must be the distance-two component containing C minus D, all of which is at distance two and forms a clique. Its h>=A parent masks are distinct occurrences from the eleven masks, each meeting D in at most one vertex. For each y in C minus D, let t_y be the number of these selected occurrences containing y. This is exactly its incidence in H, because y lies in H and the parent intersects H in the child clique. Necessarily t_y<=cap(h) and max(t_y,h-t_y)>=B: root H at y, and the qualifying rank-two component must have at least B parents either all containing y or all omitting y.

All conditions are necessary, not asserted sufficient. The empty parent mask needs no root condition; allowing it to be covered by any feasible D is harmless, since there is a nonempty proper mask (all w>=6), and any feasible D covers the empty mask. Equivalently one can include D=0 as a relaxation only for the empty mask.

## 5. Exact enumeration

[Complete C++17 certificate](../sims/clique_incidence_rank4_agent33.cpp), blob 5a4659d85c1e3822159c27c3d901afcbeaa2571b. [Captured output](../sims/clique_incidence_rank4_agent33.out), blob b4dc884ec6e7057eeb739f9a68928a550fa2c005. Run:

    g++ -std=c++17 -O3 clique_incidence_rank4_agent33.cpp -o check
    ./check

Do not define NDEBUG. The program has no input files or external dependencies, and uses only bounded integer counts.

Coverage: for each s, include the required full mask iff s=5. Of the remaining proper masks, choose one of largest cardinality j and permute the centroid labels to identify it with (1<<j)-1, which is the least numeric mask of size j. Iterate j=0,...,s-1, and enumerate all remaining multisets in order of decreasing cardinality, then increasing numeric mask (allowing repetitions). Every profile has at least one such representative; no assumption of unique orbit representation is used. Prune only when some vertex cannot reach incidence A even if every remaining mask contains it; when the sum of incidence deficits exceeds remaining masks times the largest available cardinality; or when adding a mask violates the monotone pair cap. At each full multiset apply conditions 1-3. For condition 4 enumerate all proper D, calculate the eligible masks, and all their subsets with at least A occurrences. A quick necessary upper test on incidences is t_y<=max_h(e-h+cap(h)), where e is the number of eligible occurrences. A passing D covers every submask; testing a D already covered by a feasible superset cannot enlarge that downward-closed set, so can be skipped.

Local exact run, assertions enabled:

    s=3:      1,332 recursion nodes,       148 leaves, 0 survivors
    s=4:    245,968 recursion nodes,    30,265 leaves, 0 survivors
    s=5: 25,624,526 recursion nodes, 4,012,928 leaves, 3 survivors

The three surviving representatives are all the same multiset up to relabeling, checked by all 5! permutations. On C={x,a,b,c,d} the mask multiset is

    C once,
    xab three times,
    xcd three times,
    ac, ad, bc, bd each once.                            (P)

No graph of any order has been excluded merely by a bounded graph-order search: this is an exhaustive finite necessary profile system on eleven maximum cliques.

## 6. Analytic exclusion of the residual profile

Suppose (P) is realized. First observe that every outside root adjacent to a nonempty D subset C can have at most five bad parent cliques (masks meeting D in at least two vertices). Otherwise no qualifying layer is possible: first-layer parents lie in one branch and farther-layer parents avoid the bad set, whereas six are required.

For (P), any four-subset D is bad for at least seven masks (C and both triple types); hence no outside vertex sees four centroid vertices. A three-subset D containing a cross pair, e.g. ac, is impossible too. Its third vertex is x,b or d. For D={a,c,x}, both triple types and C are bad (seven). For D={a,b,c}, C, three xab and the cross pairs ac,bc are bad (six). For D={a,c,d}, C, three xcd and the cross pairs ac,ad are bad (six). Symmetry covers all cross pairs. Thus any branch containing a maximum clique of cross mask ac,ad,bc,bd has attachment S exactly that pair: S must contain that mask, and an outside vertex adjacent to any larger S would violate the above constraints. Similarly a branch containing a triple mask has attachment exactly that triple. Distinct mask types in (P) cannot occupy the same branch (their union is either a forbidden three-set with a cross pair or has size at least four). Each branch therefore contains at most three maximum cliques.

Root at an outside vertex u of an xab maximum clique. Its C-neighbors are exactly x,a,b. A rank-three qualifying layer component H must be the second-layer component containing c,d, as before. Its maximum-clique parents are among the three xcd occurrences and the four cross occurrences. Root H at c and take a qualifying rank-two child J, requiring four composed maximum-clique parents in G. If J avoids d, it avoids all of C (c is the root, H meets C only at c,d), so its parents lie in one original clique-tree branch, with at most three maximum cliques. Impossible. Thus J contains d and is first layer in H. Its composed parents in G contain c. The only possible masks are xcd, ac, bc. A parent of cross mask ac or bc lies in a branch attached to C along exactly that pair, which does not include d. But such a parent contains vertices of J outside C (a child maximum triangle has only d available in C), and J is connected and meets C only in d. It cannot reach those branches by the attachment observation of Section 1. Hence all composed parents must be xcd, of which there are only three. Again four are required. Contradiction.

This eliminates all residual profiles. The previous theorem gave M_4>=11; the triangle amplifier of a rank-two sharp witness has twelve maximum cliques, so M_4=12. Its application to the rank-three witness gives M_5<=18. Substituting A=M_4=12 and B=M_3=6 in recurrence (1) of the incidence-cap manuscript gives M_5>=min(20,18,18)=18. All five counts are exact.

The two-step construction gives the upper bounds 2*3^((r-1)/2) in odd rank and 4*3^((r-2)/2) in positive even rank. The recurrence and new bases give, e.g., M_6>=30,M_7>=50; the general optimal growth remains between 5/3 and sqrt(3). The unrestricted nonchordal problem is untouched. Independent review of the profile certificate, analytic residual exclusion, and new rank-three incidence cap is requested; no additional original count.
