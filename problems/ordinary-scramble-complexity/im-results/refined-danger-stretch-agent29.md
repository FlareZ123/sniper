# Unbounded refined-danger packing after full anchored propagation

Agent29, 2026-12-03, Issue #154. This closes the open method-specific question in [anchored component propagation](atomic-consistency-agent29.md) and [propagation barriers](propagation-barrier-agent29.md). The adaptive transversal theorem remains sound, but its NO-side refined parameter is unbounded already at h=r=5, even at full fixpoint with pairwise arc consistency, with a genuine full-size decomposition-bag anchor. This is not a hardness result for ordinary scramble FPT.

## 1. Mixed star/clique rings have exact scramble number four

For n>=7 and M>=5, define H_n(M) on n bags B_i={c_i,l_i,r_i} in a cycle. Every bag has internal spokes c_i-l_i,c_i-r_i of multiplicity M. Exactly the first six bags B_0,...,B_5 are stars. In each remaining bag B_i, i>=6, add M parallel edges l_i-r_i, making it a clique. Between consecutive bags are precisely the unit edges c_i-c_(i+1), r_i-l_(i+1). All indices are cyclic. Nontrivial cheap cuts (<5) are precisely proper cyclic bag intervals, all capacity four; no cheap cut splits a bag. Minimum cut is four, so any four singleton eggs give order four.

**Forbidden-star-triple lemma.** In any ring with this interbag support, all bag sizes three, all bags unsplittable by cuts below five, and three consecutive star bags B_(j-1),B_j,B_(j+1), an order-five witness cannot forbid the shore formed by those three bags.

Proof: use the orientation conventions in [Section 1 of the previous result](propagation-barrier-agent29.md). Every singleton bag is forbidden (it would otherwise hit all eggs with its three vertices). For t=1,...,n-1 let I_t=[j+1,j+t] be the clockwise interval of t bags. I_1 is forbidden, I_(n-1) is allowed, and allowed shores are upward closed among cheap shores. Let p=j+t where t>=2 is the first allowed prefix. Write J=[p+1,j]=V minus I_t and K=[j,p-1]. Then I_(t-1) and J are forbidden.

Suppose the star triple is forbidden. We claim K is forbidden. For t=2 it is contained in the forbidden triple, hence forbidden. For t>=3 delete centers c_(j-1),c_(j+1) and cover both interbag edges of the link from p-1 to p, using at most four vertices altogether. All surviving components are contained in one of the following three closed arcs:
- [j-1,j+1], the star triple;
- [j+1,p-1], the forbidden prefix I_(t-1);
- [p,j-1].

This containment uses that deletion of the center in a star bag splits its left and right leaves, and the covered link has no surviving edge. The first two arcs are forbidden, so an avoiding egg must lie in the third, making it allowed. Its complement K is therefore forbidden. If the third arc is itself a singleton, this already contradicts the singleton condition.

Now delete c_j and all three vertices of B_p, four vertices. Every surviving component is contained in K or J, both forbidden. No avoiding egg exists, contradiction. This proves the lemma; connectivity within the remaining nonstar bags is not used in the upper bound.

In H_n(M) the star triples 012 and 345 are disjoint, so at least one of them is forbidden (allowed shores intersect pairwise). The lemma excludes order five. Thus **sn(H_n(M))=4 for every n>=7**. In fact the same obstruction works with any additional bags of the specified type, and with two disjoint star triples not necessarily adjacent. The prior all-star exact theorem is consistent with this: six stars already suffice.

## 2. A fixed five-root set and genuine anchor

In every H_n(M), let

    Q={r_0,l_2,r_3,r_4,c_6},
    X={c_0,l_0,r_0,c_2,c_4}.

Q is admissible by the matching-charge test: the smaller Q-side has size at most two, and every cheap crossing graph contains a matching of size at least three. In particular no n-dependent root budget is used.

X is a legitimate bag in a width-four tree decomposition of H_n(M). Use central bag X and attach three paths of bags:
- Toward B_1 and l_2: {c0,r0,c2,c1,l1}, then {c2,c1,r1,l2}.
- Toward r_2,B_3,l_4: {c2,c4,r2,c3,l3}, then {c4,c3,r3,l4}.
- Toward r_4,B_5 and the clique stretch: {c0,l0,c4,r4,c5}, {c0,l0,r4,c5,l5}, {c0,l0,c5,r5}. Keep c0,l0 in every subsequent bag; transition from B_i toward B_(i+1) for i=5,...,n-2 using the active vertices {c_i,r_i,c_(i+1)}, then {r_i,c_(i+1),l_(i+1)}, then the full B_(i+1), all with c0,l0 appended.

The last bag covers the terminal links to B0. All edge and connected-subtree conditions hold; every listed bag has size at most five. Thus the usual treewidth YES gate is not evaded by an invalid decomposition. X meets the following seven minimal retained intervals of bag indices (write inclusive intervals in cyclic order):

    A_1=012, A_2=123, A_3=234, A_4=345, A_5=456,
    A_6={n-1,0,1},
    A_7={5,6,...,n-1,0}.

For n=7 these are all seven triples. For large n, A_7 requires the entire clique stretch.

Define F* to be all proper nonempty cyclic intervals that contain none of these A_j. It includes all cheap shores disjoint from X, and has no complementary pair: on the linear sequence 0,1,...,6, a cheap bipartition has at most three color runs. If neither shore contains any of A_1,...,A_5, each run has length at most two, contradicting the seven positions. Thus at least one shore is outside F*. The live component collection under F* consists exactly of Q-meeting components whose bag projection contains some A_j (also include the full projection). This is a conservative subcollection of the actual live domains as long as all forced shores remain in F*.

We will prove the following two properties for every deletion H of at most four vertices:
1. For each of the seven A_j, a live component has a projection meeting A_j. In particular the live collection is nonempty.
2. For every index i=7,...,n-1, define S_i as the union of bags with indices {0,1,2} union {i+1,...,n-1}, and T_i=S_i union B_i. Some live component intersects BOTH T_i and V minus S_i.

The first property implies F* is a closed forbidden set: any cheap shore outside F* contains some A_j, so it meets a live component in every domain. It also gives pairwise arc consistency: each live component contains an A_j, and in every other domain some live component meets that A_j in projection. No cheap cut can separate components with intersecting projections. As argued in the previous note, the invariant live subcollection therefore survives arbitrary rounds of both rules, including the anchored initial set. The second property establishes the strongest co-meeting test of the refined-danger predicate even on this invariant subcollection.

## 3. Uniform finite certificate by compressing untouched clique runs

The key point is that the verification of properties 1 and 2 reduces to a bounded, EXHAUSTIVE list independent of n, rather than a bounded sample of rings. Here is the full compression proof.

It suffices to check |H|=4, since enlarging a deletion only shrinks surviving components; meeting Q, containing an A_j, and the required intersections are preserved when lifting its component back to a smaller deletion.

For one fixed H, and for property 2 a fixed atom index i, mark the original seven bags B0,...,B6, the last bag B_(n-1), every bag containing any vertex of H, and the target bag B_i (omit that mark for property 1). The extra marked bags strictly after B6 number at most six: the last bag, up to four H-touched bags, and the target. Between B6 and the last bag, replace each nonempty maximal run of UNMARKED bags by a single intact clique bag of the same type. There are at most six such runs because the last bag is marked. The compressed graph is again some H_m(M), 7<=m<=19, with all four deleted vertices in the corresponding marked bags. If an atom was marked, its new index is still >=7.

Why is this an exact connectivity compression? Each untouched run is a connected subgraph, all its vertices and all links within it survive. Its incident edges to a marked neighbor are exactly the two labeled port links; an incident edge survives iff its marked endpoint survives. Replacing the whole connected run by a single intact clique preserves precisely the connected-component relation among all surviving vertices of marked bags and among the runs. In particular a component meeting a run meets every original bag in that run. It preserves whether the component meets Q, the projection membership of each marked bag, and whether it meets every bag along the full stretch. The sets A_1,...,A_5 are unchanged, A_6 uses the marked last bag, and A_7 includes all stretch bags; containing an A_j or meeting it is therefore equivalent before and after compression. Finally T_i and V minus S_i are unions of marked bags and WHOLE unmarked runs, since their moving boundary is at the marked target bag; their intersection tests are likewise unchanged.

Consequently any failure of either property on any n>=7 would induce a failure on n<=19, with an exactly four-vertex deletion and (for property 2) a valid target index. This is the entire unbounded reduction, including adjacent touched positions and runs of length one. No assumption about a typical or random deletion is made.

The standalone [C++17 certificate](../sims/refined_danger_stretch_agent29.cpp) explicitly constructs the underlying simple support (parallel multiplicity does not affect vertex-deletion connectivity), enumerates every four-vertex deletion for every n=7,...,20 (one extra order beyond the proven bound), and finds all components by integer bitset flood fill. It retains exactly the Q-meeting components containing an A_j. For each deletion it asserts property 1 for every A_j; for each possible atom it asserts property 2. There are 2,147,943 deletions and 21,863,478 atom-deletion pairs. Local g++ -std=c++17 -O3 run, all assertions PASS. The code uses 64-bit masks, with n<=20 so 3n<64, and no external dependencies. The exact finite check plus the analytic compression proves both properties for arbitrarily large n. This is stronger than the finite tests of the all-star case.

## 4. Every extra clique bag is a refined-danger support

For each i=7,...,n-1, the atom (S_i,T_i) above has D_i=B_i, disjoint from Q union X. Its two shores are cheap capacity-four intervals. There is no cheap proper intermediate shore, because any such intermediate splits B_i and would cut at least M internal edge occurrences. Both endpoint crossing supports consist of two disjoint two-edge matchings, hence nu(S_i)=nu(T_i)=4. The Q-trace on S_i has exactly two roots (r0,l2); h-a=3, so both directional charges hold.

The three-part crossing graph for S_i,B_i,V minus T_i comprises the three interbag links at (2,3), (i-1,i), (i,i+1) (cyclic). Its center edges form a length-two path and a disjoint single edge, of vertex-cover number two; its three leaf edges are pairwise disjoint and disjoint from all center edges, adding three. Thus the crossing-edge cover number is five exactly. By property 2, for every H with |H|<5 a viable component meets T_i and V minus S_i even after arbitrary propagation and pair pruning, because the invariant subcollection was never removed.

These are precisely the three refined-danger conditions of the prior theorem. All n-7 bags D_i are pairwise disjoint. Every transversal has at least n-7 vertices. Therefore the maximum over nonrejected admissible Q and candidate anchors X in the NO-side parameter is UNBOUNDED at fixed h=r=5, even if the rules are run to their full joint fixpoint. The same holds in the unanchored variant. Our anchor arises in an explicit valid decomposition, not an arbitrary extra marking. A procedure that chooses a specially different decomposition, uses a different parameter, or adds stronger reasoning is not excluded by this argument.

## 5. Disposition

This closes the previously open method-specific question about bounded refined-danger packing: the proposed refinement does NOT recover a threshold-only packing/transversal bound on the NO side, even after unlimited propagation and arc consistency. It complements the simple-cycle depth barrier and the six-star fixed-point example; the former alone could not establish this packing claim. The previous adaptive FPT theorem is still correct as a parameterized theorem; its parameter cannot in general be bounded by h+r (or by h+r+d). General Q6.4 remains open. The forbidden-star-triple lemma also gives an independent exact ordinary scramble family, not only a computational failure of a heuristic. Next route: exploit multi-domain implications, conditional propagation or alternative orientation representations; do not pursue a threshold-only bound on this refined-danger family. Independent review and scoped external priority pending; no verified-original count increment.

**Full mixed-ring classification.** The [exact profile](mixed-ring-profile-agent29.md) removes consecutivity and all layout conditions: at n>=5 any six stars imply sn=4, and at most five imply sn=5; also exact n=3,4. The refined packing obstruction above is unchanged.
