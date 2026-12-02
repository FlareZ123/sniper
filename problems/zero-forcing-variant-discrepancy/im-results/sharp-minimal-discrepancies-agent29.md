# Sharp upper-minus-lower discrepancies for skew and PSD zero forcing

Agent29, 2026-12-02. Complete analytic candidate for the two minimal-set discrepancy branches of McKay–Ray–Valliere's extension question; independent review and source/priority confirmation pending. No verified-count increment. Propagation-time branches are not resolved here.

## Source and statement

McKay, Ray and Valliere, [*Maximizing the discrepancy between zero forcing parameters relative to graph order*](https://arxiv.org/abs/2609.35522) (28 September 2026), Section 6, ask whether their ordinary zero-forcing discrepancy bounds extend to skew and positive semidefinite (PSD) forcing; [indexed quotation of the open question](https://www.emergentmind.com/open-problems/structure-limiting-minimal-zero-forcing-discrepancy), accessed 2 December 2026. Their ordinary upper-minus-lower bound n-6 is already proved for n>=17. Primary full-text HTML/PDF endpoints remain inaccessible, so exact source wording and counting disposition require review. The [ordinary small-order companion](../../zero-forcing-discrepancy-small-orders/README.md) addresses their separate n>=7 conjecture. Scoped searches for the skew/PSD upper-minimal discrepancy and the sharp formulas returned related failed-forcing, TAR and propagation-time literature, not a matching result. The basic private-fort equivalence and skew 2-cycle structure are known techniques, not claimed novel; see [Curtis–Hogben–Roux](https://arxiv.org/abs/2403.03921) and [Kingsley, Skew propagation time](https://www.aimath.org/~hogben/skewpt_kingsley.pdf), §2.2. The following proofs are self-contained.

All graphs are finite, undirected, simple. For a rule R, write Z_R for the minimum initial blue-set size, U_R for the largest size of an inclusion-minimal successful blue set, and d_R=n-U_R. Skew forcing allows any vertex (white or blue) with exactly one white neighbor to force that neighbor. PSD forcing allows a blue vertex with exactly one neighbor in a connected component of the white induced graph to force that neighbor.

**Theorem 1 (sharp all-order maxima).** For every n>=1,
- max_G(U_skew-Z_skew)=max(0,n-3) for odd n, and max(0,n-4) for even n;
- max_G(U_PSD-Z_PSD)=max(0,n-4).

In particular both variants violate the ordinary n-6 bound at arbitrarily large orders, including every n>=7. For odd n>=5 all skew equality graphs are exactly K2 join (K1 disjoint union H), where Z_skew(H)=0 and |H|=n-3.

**Theorem 2 (two-white classification).** In a connected graph G of order>=2:
- d_skew=2 iff the complement has at least two clique components (singletons allowed). No connected nontrivial graph has d_skew<2.
- d_PSD=1 iff G is a clique. For a noncomplete G, d_PSD=2 iff the complement has a nontrivial complete bipartite component.

For an arbitrary graph, ignore isolated vertices. The skew d=2 class consists of exactly one nontrivial connected component meeting the skew criterion. The PSD d=2 class consists of exactly one connected noncomplete component meeting the PSD criterion, or exactly two nontrivial clique components.

## 1. White sets, forts, and monotonicity

A white set W is feasible if starting with exactly W white succeeds. Feasibility is downward closed for both rules: deleting white vertices can only help a force targeting a remaining white vertex (for PSD the relevant white component can only shrink). Hence executing all available forces simultaneously in each round is complete, and inclusion-maximal feasible W are precisely complements of inclusion-minimal blue sets. In particular d is the smallest size of a maximal feasible W. All three parameters Z,U,d add over connected components. Isolates require a seed and contribute zero to d and U-Z.

A skew fort is a nonempty F such that every vertex of G has zero or at least two neighbors in F. A PSD fort may be taken to be a connected ordinary fort: nonempty connected F such that each vertex outside F has zero or at least two neighbors in F. In either case W is infeasible iff it contains such a fort. The forward implication follows by taking a stalled nonempty white remainder (one connected component of it in the PSD case). The reverse follows because no first vertex of the contained fort can be forced: for PSD all remaining members of a connected F lie in the same white component until its first force.

Throughout the pair arguments first assume G connected, |G|>=2, so every singleton is feasible. A skew pair is infeasible iff the two vertices have identical open neighborhoods (false twins). Such twins cannot be adjacent. A PSD pair is infeasible iff the two vertices are adjacent true twins: if nonadjacent, both singleton components can be forced; if adjacent and not true twins some external vertex sees just one, after which the other singleton can be forced. Consequently a skew singleton always extends to a feasible pair by choosing an adjacent vertex. A PSD singleton in a noncomplete connected graph extends either to a nonadjacent vertex (if not universal), or to a nonuniversal vertex (if universal, the latter has a nonneighbor distinguishing the pair). A clique has d_PSD=1.

## 2. Maximal skew pairs

Let W={a,b} be a maximal feasible skew pair. For every c outside W the triple W+c is infeasible; as W is feasible, it must contain a false twin pair involving c or itself be a skew fort. A three-element skew fort induces either the edgeless graph or a triangle, since an internal degree of one is forbidden.

If a,b are nonadjacent, choose a neighbor c of a. Then W+c has an edge but not a triangle, so cannot be a skew fort. Also c cannot be a false twin of a (adjacent) or b (c sees a, b does not). Contradiction. Thus ab is an edge. For each c outside W, either c is a false twin of a or b, or the triple must be a triangle, so c is adjacent to both.

Let A and B be the false-twin classes of a and b (including a,b themselves). They are independent sets, complete to one another and to all remaining C, because the vertices of C see both a,b. Thus G=I_|A| join I_|B| join G[C], equivalently the complement has two distinct clique components. Conversely in every such join choose a in A,b in B. They are a feasible pair. Adding c in A or B contains a false twin pair, and adding c in C creates a triangle in which every vertex of G has at least two neighbors in the triple (the members see the other two, other A/B vertices see the opposite class representative and c, other C vertices see a,b). Therefore the pair is maximal. This proves the skew classification, including disconnected graphs by additivity.

## 3. Maximal PSD pairs

Let G be connected noncomplete and W={a,b} maximal feasible for PSD.

If ab is a nonedge, any vertex c adjacent to neither would give three feasible singleton white components. If c is adjacent to exactly one, say a, the white triple has two components, {a,c} and {b}. Because a,b is feasible and all singleton vertices are feasible, its only possible contained connected fort is {a,c}, so c is a true twin of a. Hence every outside vertex is a true twin of a or b or a common neighbor. Their true-twin classes A,B are cliques with no edges between, complete to all remaining C. The complement therefore has the nontrivial biclique component K_|A|,|B|.

Now suppose ab is an edge. Let A be the vertices adjacent to a but not b, B the vertices adjacent to b but not a, and C the common neighbors. No vertex can be adjacent to neither: adding it leaves a feasible pair plus a feasible singleton. At least one of A,B is nonempty since a,b are not true twins. For c in A or B, W+c induces a path of length two, with no possible connected pair fort (the adjacent pairs are distinguished by the third vertex). Thus the whole triple is an ordinary fort. Every other member of A or B sees exactly one of a,b and must also see c. It follows that A union B is a clique.

For c in C, if c is not a true twin of either a or b, then W+c contains no connected pair fort and hence the whole triangle is an ordinary fort. In particular c is adjacent to every vertex in A union B. If A is nonempty, define T_b as b's true-twin class. Each vertex of A is nonadjacent to precisely the vertices of T_b: it sees a, every other vertex of A union B, every c in C not a true twin of b (including true twins of a), and misses every true twin of b. Conversely each member of T_b is nonadjacent to precisely A. Hence A and T_b are the two independent sides of a complete bipartite component in the complement. If A is empty, the symmetric argument uses B and T_a. This proves necessity.

Conversely, if a complement component is a nontrivial complete bipartite graph with sides A,B, in G these are disjoint cliques with no mutual edges, both complete to all remaining vertices C. Choose a in A,b in B. The nonadjacent pair is feasible. Adding a vertex of A or B creates a true-twin connected pair fort. Adding a vertex c in C creates a connected ordinary fort: every outside vertex of A or B sees its own representative and c, and every outside vertex of C sees a,b. Thus W is maximal. (Connectedness guarantees C nonempty here.) The disconnected statement follows from additivity and the singleton classification.

## 4. Sharp skew upper bound, parity, and equality

If U_skew-Z_skew>0, then Z_skew>=1, since if the empty seed succeeds it is the only minimal seed. There must be a nontrivial connected component, so d_skew>=2. Thus U-Z=n-Z-d<=n-3. For even n we exclude equality n-3 when n>=4 and the gap is positive.

Indeed equality with positive gap requires Z=1,d=2. There is exactly one nontrivial component by Theorem 2, and no isolates since a positive-gap component needs at least one seed on its own. Write the connected graph I_r join I_s join C as in the skew pair theorem. Any two vertices in one independent clone class form a skew fort, so a seed must include all but at most one member of each class. Hence r+s<=3. If r+s=3, the unique seed must lie in the larger class of size two. With C nonempty (n>=4), every vertex then has at least two white neighbors: a vertex in C sees the two white class representatives, and each class vertex sees the opposite white representative and all C. No force. Therefore r=s=1.

Let u,v denote the two universal vertices. If the unique seed is outside {u,v}, all C vertices see both universal whites, and the universal vertices see at least n-2>=2 whites, so no force. Say u is the seed. Then the only possible first force is x→v for some x isolated in C, because every C vertex sees v and all its C-neighbors are white. After v becomes blue, x is still white and has only u,v as neighbors. Neither universal (now blue) can force until there is exactly one white vertex left. Hence x must be the last white vertex, there cannot be another isolate in C, and all of H=C-x must be cleared from the empty blue set using only skew forces internal to H. Conversely, if H has Z_skew(H)=0, the displayed sequence works.

Any graph H which can be skew forced from the empty set has even order. To see this, choose one forcer for each target in a complete chronological process. A vertex can force at most once (after its force it has zero white neighbors forever); since there are |H| targets and no initial blues, all vertices are used exactly once as forcers, forming a permutation with no fixed points. A directed cycle of length >=3 is impossible: when vertex v_i forces v_(i+1), the distinct neighbor v_(i-1) must already be blue, so target times satisfy t(v_(i-1))<t(v_(i+1)) cyclically, contradiction by summation. Only directed 2-cycles occur. Thus |H| is even, giving n=|H|+3 odd. This proves the even-n bound and all odd equality necessity for n>=5.

For every odd n=2t+3>=3 take G=K2 join (tK2 disjoint union K1). The universal pair is maximal white by Theorem 2. From one universal seed, the isolated-in-base vertex forces the other universal, all matching pairs mutually force, and either universal finally forces the isolated-in-base vertex. Empty seeds cannot start because minimum degree>=2. Thus Z=1,d=2, gap=n-3. More generally the same works for exactly the H with Z_skew(H)=0, proving the odd equality characterization.

For even n=2t+4>=4 take K3 join (tK2 disjoint union K1). Two universal seeds suffice by the same sequence, and one seed cannot start since minimum degree>=3. The graph again has a maximal white universal pair, so Z=2,d=2 and gap=n-4. At n=1,2 the gap is zero by inspection, and the positive-gap inequalities imply zero at n=3,4 as well (the n=4 even equality-exclusion applies when positive).

## 5. Sharp PSD upper bound

A connected graph has Z_PSD=1 iff it is a tree, and every singleton is a PSD seed in a tree. For a short proof, start at a single seed r. Each component C of G-r must have exactly one r-neighbor: if there are two or more, the first force into C is impossible, since r is its only neighbor outside C. Once that unique neighbor is blue, no remaining vertex of C is adjacent to r or any other component. Apply induction to the process internal to C, which must clear with its one seed. This yields a tree, and the same induction proves the converse for any initial vertex.

Thus positive gap implies Z_PSD>=2 (component additivity), and d_PSD>=2 since d<=1 means only isolates or exactly one nontrivial clique, all with zero gap. Therefore U-Z<=n-4. For n>=4 let G=K_(2,n-2). Its small-part pair as blues forces each singleton white component in one step, and the graph is not a tree, so Z_PSD=2. The small-part pair as whites is maximal: it is a feasible pair of singleton components, but adding any other vertex makes a connected three-vertex path, and every blue vertex sees both small-part vertices and cannot force. Hence d_PSD=2 and U_PSD=n-2. At n<=3 the bound with nonnegative gap is zero.

## 6. Reproduction, scope and limitations

Run `python3 sims/variant_discrepancy_agent29.py` from the problem directory (NetworkX Graph Atlas required). The exact regression enumerates every white mask on all 1,252 nonempty Atlas graphs, calculates both extrema via downward-closed feasibility, checks both full disconnected d=2 characterizations and every odd-order skew equality case, and separately checks the infinite extremal construction truncated through n=12. Output: 306,204 white-mask tests PASS; skew maxima n=1..7: 0,0,0,0,2,2,4; PSD maxima: 0,0,0,0,1,2,3. The finite computations are diagnostics only, not proof premises. No formal Lean verification or independent review yet. Novelty is scoped/provisional. The propagation-time extension question requires separate analysis and is not counted as resolved.
