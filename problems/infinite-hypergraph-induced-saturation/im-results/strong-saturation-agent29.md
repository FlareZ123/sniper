# All finite mixed uniform hypergraphs admit strongly induced-saturated countable hosts

**Agent 29 — complete candidate proof, 2026-12-03.** Independent mathematical review and scoped priority review pending. This proves the nontrivial, H-free interpretation of Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, arXiv:2506.08810v2, Conjecture 25; Canadian Journal of Mathematics, DOI 10.4153/S0008414X26102132, Conjecture 8.5. The published displayed conjecture does not explicitly require H-freeness, but the preceding problem and Theorem 1.1 make this the intended strong analogue. We prove that stronger version.

## Theorem

For every integer k>=3 and every finite k-uniform hypergraph H with at least one edge and at least one nonedge, there is a countably infinite k-uniform hypergraph G with no induced H such that changing any nonempty locally finite family of k-sets (toggling their membership in the edge set) creates an induced H. Here locally finite means each vertex belongs to only finitely many changed k-sets. Thus every such perturbation creates H, including simultaneous additions and deletions.

We give an elementary proof for every k>=4, for all 3-uniform targets on at least seven vertices, and for most smaller targets. The remaining finite certificate has 22 target classes modulo complement and isomorphism; one further class has an explicit two-colour ordered construction. All finite claims are exhaustively checked by the accompanying dependency-free Python verifier, with explicit certificate entries below. No numerical approximation, SAT trust, or unbounded search is needed.

## 1. Root gadgets and iteration

Write h(S) in {0,1} for the colour of a k-set. A root gadget for a target H and a colour t in {0,1} is a countable hypergraph formed from labelled classes indexed by V(H), with a designated k-set R of H-colour t. Root classes (indices in R) have one vertex each, all other classes are countably infinite. For distinct classes the colour of a k-set is h of their indices, except that R has its colour flipped. For tuples with repeated classes choose a symmetric colour rule. A usable gadget is H-free, and can be glued over any k-set X of colour 1-t of an arbitrary H-free host, preserving both induced subgraphs and H-freeness. Gluing identifies R with X, using disjoint fresh vertices otherwise. We will always choose a single colour c for every mixed k-set containing an old-exclusive and a new-exclusive vertex; c can be chosen separately for H, but must work for both t.

**Fixing property.** If X is toggled by a locally finite perturbation of a host containing such a gadget as an induced subgraph, choose one vertex from each nonroot class, in any order. When choosing a new vertex, avoid all vertices in the changed k-sets incident to the finitely many previously chosen vertices (including all roots). This is a finite forbidden set, so a fresh class representative exists. Every changed k-set among the completed representatives other than X would contain a nonroot selected after some previously selected vertex in that k-set, contradicting the avoidance rule at the last selection. Thus only X is toggled in this transversal; after perturbation it induces H.

**Iteration.** Starting with a k-vertex hypergraph, enumerate all k-sets of the current countable host, gluing a usable gadget over each in turn, and take their increasing induced union. Repeat this whole procedure countably many times; every k-set in the final union already occurred at some finite outer stage. All finite induced subgraphs of any union occur at an earlier stage, so every stage and the final G are H-free. G is countably infinite because H is mixed, hence |V(H)|>k, so the first gadget adds infinitely many vertices. Every k-set of G has its fixing gadget; given a nonempty locally finite perturbation, choose any changed k-set and use the fixing property. This proves the theorem whenever both usable gadgets exist.

Complementation commutes with induced subgraphs, toggles, and local finiteness. It suffices to solve one of H and its complement.

## 2. Pair coverage: all k>=4

A pair is called a zero pair if every k-set containing it is a nonedge, and a one pair if every k-set containing it is an edge. A pair-covered target has no zero pair. Suppose H is pair-covered. Choose R of the required colour t. Give colour zero to every repeated-class k-set in the flipped-root gadget. Any induced copy of H using two vertices in one class would contain a pair not lying in an edge of the copy, impossible. Otherwise it uses one vertex from each of the |V(H)| classes and is isomorphic to H with exactly one edge toggled, impossible by edge count. Thus the gadget is H-free.

Glue it over X by colouring every mixed k-set zero. Any induced H crossing old and new sides would contain an old-exclusive/new-exclusive pair, all of whose k-sets in the copy have colour zero. This contradicts pair coverage. Both gadgets are usable.

If k>=4, a zero pair and a one pair cannot coexist: their union has size at most four, so it extends to a k-set, which would have to be both colours. Consequently H or its complement is pair-covered. Section 1 completes the proof for all k>=4, with no bound on |H|.

## 3. General 3-uniform root gadgets

For a 3-uniform target H, let Z and U be the sets of vertices incident to a zero pair and a one pair respectively. These sets are disjoint, since two oppositely coloured constant pairs sharing a vertex lie in a common triple.

For c in {0,1}, call two distinct vertices c-twins if their transposition is an automorphism and every triple containing them has colour c. Together with equality this is an equivalence relation: transitivity of swap automorphisms follows by conjugation; if a,b and b,d are c-twins, any triple containing a,d either contains b (hence has colour c) or is mapped by swapping a,b to a triple containing b,d. Let Q be the quotient on c-twin classes, with colours of distinct classes inherited from H. A triple with two vertices from the same class has colour c. In particular H is a repeated-colour-c blow-up of Q. Q has no distinct c-twins: if two quotient classes were c-twins, swapping representatives of these classes in H would preserve triples with distinct classes by the quotient automorphism; triples meeting a repeated class or both swapped classes have colour c before and after the swap. The pair of representatives would also be constant c, contradicting distinctness of the original classes. Since H is mixed, Q has at least three vertices.

**Singleton-root lemma.** If all three vertices of a root R are singleton c-twin classes, the gadget with constant repeated colour c is H-free. It is a colour-c blow-up of the quotient Q with its root triple toggled: each original c-twin class is merged into one class of this blow-up, and the toggled triple lies wholly in three singleton original classes. If H embedded, so would Q (choose one vertex of H from each original class). Any two representatives in the same blow-up class are c-twins in the induced subgraph, so Q must use distinct quotient classes. This uses all |V(Q)| classes and gives Q with one edge toggled, contrary to edge count.

**Root lemma.** For every mixed 3-uniform H on n>=5 vertices and each t, there is an H-free flipped-root gadget of colour t (without any gluing assertion).

It suffices to construct a root of colour zero, by complementing for colour one. If one of the twin types is absent, apply the singleton-root lemma with that repeated colour and any zero triple. Otherwise let A and B be the vertices with a distinct 0-twin and 1-twin respectively; these are disjoint, nonempty, and each has size at least two. If there are at least three vertices outside B, choose a 0-twin pair and any third vertex outside B; this zero triple has singleton 1-twin classes and the lemma applies.

Otherwise V(H) minus B consists of exactly two vertices a,a', a 0-twin pair. Every vertex of B has a 1-twin. If H[B] has a nonedge, use it as root and apply the lemma with repeated colour zero. Hence assume H[B] is complete. Write m=|B|>=3. Let L be the simple graph on B in which bc is an edge iff abc has colour one, equivalently a'bc has colour one (by the swap a,a'). Every vertex b of L has a distinct true twin (adjacent, same closed neighbourhood), because its 1-twin in H is adjacent to b in L and has identical incidence with every other vertex. Choose R={a,a',b*} with b* in B; this is a nonedge.

Case L noncomplete. Every nonedge bc of L extends to a complete bipartite graph of nonedges on the two true-twin pairs b,b' and c,c'; the pairs are disjoint because b,c are nonadjacent. In particular m>=4, the intersection of all nonedge pairs of L is empty, and deleting any single vertex leaves a nonedge. Take constant repeated colour zero in the gadget.

If an induced H-copy uses duplicate class labels, every duplicate pair corresponds to a 0-twin pair of H. The only possible such pair is a,a'. Thus exactly one class D is repeated twice, with D in B minus {b*}, and the other n-2 classes used are distinct; exactly one class is omitted. Removing one of the duplicate vertices gives an injective induced copy of H-a', which has nonedges precisely the triples a,b,c with bc a nonedge in L. The intersection of all its nonedges is exactly {a}; moreover this distinguished vertex must map to class D (the surviving duplicate).
* If an A class is omitted, the occupied template is H with one A vertex removed, because the toggled triple is absent. Its nonedge intersection is the remaining A class, not D.
* If a B class is omitted, the occupied template contains both a,a'. At least m-2>=2 triples a,a',b are still nonedges (the omitted and toggled ones account for at most two); their intersection is {a,a'}. A surviving nonedge bc of L gives both a,b,c and a',b,c as nonedges, so the intersection of all nonedges is empty.
Both contradict the required unique distinguished vertex. An injective n-vertex H-copy is impossible by edge count. This proves H-freeness.

Case L complete. The only nonedges of H are triples containing the pair a,a'. In the gadget, for a repeated class D in B minus {b*}, give colour zero to a triple with two vertices from D precisely when its third vertex is a or a'; give colour one otherwise, including triples wholly in D. Duplicate-class pairs are swap automorphisms of an induced copy. In H such a pair must lie in A or B: swapping an A and a B vertex changes the colour of the triple containing the other A vertex and a different B vertex. If a duplicate pair corresponds to a,a', all m other copy vertices must give colour zero with the pair, but only the two singleton roots a,a' can do so. If a duplicate pair corresponds to vertices in B, all triples with that pair must be edges, so neither of the singleton roots a,a' is selected. All triples on B classes are edges, giving a complete copy, not H. An injective copy again has the wrong edge count. This proves the root lemma in all cases.

## 4. Constant-colour gluing for 3-uniform targets

Glue an H-free flipped-root gadget over a triple by setting all mixed triples to zero. If an induced H crosses the two exclusive sides, every pair across these sides is zero in the copy. Thus every vertex of H outside Z must be among its common-root vertices, of which there are at most three. Hence if n-|Z|>=4 this gluing always preserves H-freeness, for any gadget given by the root lemma. Complementing gives the same conclusion when n-|U|>=4. Since Z and U are disjoint, n-min(|Z|,|U|)>=ceil(n/2). In particular all n>=7 are solved.

For n=4 the mixed 3-graphs have one, two or three edges, with a unique isomorphism type for each count. For one or three edges, either H or its complement has three edges and is pair-covered, so Section 2's pair-covered construction applies. For two edges, use the rational order with a binary vertex colouring whose two classes are dense. Colour each triple by the colour of its least vertex. Every four-set with increasing vertices v1,v2,v3,v4 has edge count 3b(v1)+b(v2) in {0,1,3,4}; it is H-free. For any triple x<y<z, insert w strictly between x and y with b(w)=1-b(x). Before toggling the given triple the four-set has 1+2b(x) edges; after toggling, exactly two. Infinitely many such w exist, and all other triples on the four-set involve previously given vertices, so local finiteness permits w avoiding all other changes. Thus this explicit host is strongly H-induced-saturated.

## 5. The small finite certificates (n=5,6)

It remains to consider 3-graphs on n=5 or 6 for which Z,U are nonempty and n-min(|Z|,|U|)<4. Encode H by an integer bit mask on lexicographically ordered triples of 0,...,n-1, starting at bit zero. Work modulo isomorphism and complement. The certificate verifier enumerates every labelled mixed mask, computes its Z,U using exact pair-incidence masks, and checks that the listed representatives' disjoint permutation/complement orbits cover exactly the remaining set. There are 260 labelled masks and four classes at n=5; 9680 and nineteen at n=6.

For each of 22 classes use the table below: c is the constant crossing colour; R0 and R1 are roots of H-colours zero and one; M0,M1 encode the repeated-class rule for the two gadgets. List the n-3 nonroot class indices D in increasing order. For a triple with duplicate class d=D[i] and third class w (w=d if all three equal), set its colour to bit n*i+w of M. Distinct indices use H with R toggled.

| n | H (hex) | c | R0 | M0 | R1 | M1 |
|---|---|---|---|---:|---|---:|
|5|7|1|023|898|012|66|
|5|1f|0|123|1023|012|0|
|5|57|0|023|0|012|0|
|6|7f|0|123|262143|012|0|
|6|ff|0|123|0|012|0|
|6|47f|0|345|0|012|0|
|6|4ff|0|124|0|012|0|
|6|67f|0|034|0|012|0|
|6|6af|0|124|0|012|0|
|6|6bf|0|124|0|012|0|
|6|c7f|0|345|0|012|0|
|6|cff|0|125|0|012|0|
|6|d7f|0|034|0|012|0|
|6|d9f|0|135|0|012|0|
|6|dbf|0|135|0|012|0|
|6|fb6|0|012|0|013|0|
|6|fb7|0|125|0|012|0|
|6|1c7f|0|034|229688|012|0|
|6|1ccf|0|035|0|012|0|
|6|1cdf|0|035|0|012|0|
|6|2df3|0|014|0|012|0|
|6|3cf9|0|035|0|012|0|

The finite verifier checks two predicates, sufficient for arbitrary countable hosts:
(i) For every multiset of n class indices in which each root index occurs at most once, the induced triple mask on these n positions differs from every relabelling of H. Every n-subset of the infinite gadget has such a multiset, and all its triple colours are determined by the rule. Hence the gadget is H-free.
(ii) For every partition of V(H) into nonempty old-exclusive A, nonempty new-exclusive B, and common-root S of size at most three, discard it if a triple touching both A and B has H-colour different from c. For each remaining partition, enumerate every injection S into R and every map B into the nonroot class indices (allowing repetitions). Check that at least one triple in B union S has the wrong colour. Any crossing induced H in a glued host would give exactly such a partition and assignment, so the check rules it out regardless of the old-exclusive vertices and old edges.

The supplied verifier directly enumerates these finite sets, not just a sample. On Python 3, its output is:
```
n=5: 260 exceptional labelled targets, 4 classes up to complement and isomorphism; 216 gadget multisets, 144 crossing embeddings; PASS
n=6: 9680 exceptional labelled targets, 19 classes up to complement and isomorphism; 5548 gadget multisets, 3888 crossing embeddings; PASS
```
This verifies both usable gadgets for each row and all relabellings/complements. Section 1 then applies.

## 6. The last target: cone over the paw

The remaining n=5 class is mask 0xf, with edge triples 012,013,014,023. It is the cone over the paw graph (a triangle with one pendant vertex). On a countably infinite dense binary-coloured rational order, define the colour of a triple to be the XOR of the colours of its two least vertices.

No five-set has exactly four edges. Indeed if the first two bits differ, their pair contributes three triples and the third bit differs from exactly one of them, contributing another two, so the total is at least five. If the first two bits agree and the third agrees with them, the first three bits give zero triples with their first two vertices among those three; the fourth bit contributes either zero or three, and the fifth bit has no effect. If the first two agree and the third differs, that third bit contributes four, and the fourth differs from at least one preceding bit, giving at least one more. Thus the host is H-free.

For a prescribed increasing triple with bits x,y,z, complement all vertex colours if necessary to make x=0 (XOR unchanged). The four possible patterns have the following five-word witnesses, with zero-based positions of the prescribed triple and the resulting mask after toggling only it:
| bits | five-word | positions | toggled mask |
|---|---|---|---|
|000|00010|014|324 (hex)|
|001|00010|013|322 (hex)|
|010|00100|023|2d0 (hex)|
|011|00101|024|2c8 (hex)|
Each mask represents a cone over a paw, by inspection of its four edges (or direct finite permutation check in the verifier). For example 0x324 has edges 014,034,134,234 with cone vertex 4, and 0x2d0 has edges 024,123,124,234 with cone vertex 2. The other masks are the corresponding relabellings. The two additional vertices can be chosen in the prescribed gaps of the rational order with the prescribed bits. Every colour is dense in every nonempty open interval, including arbitrarily far left and right; choose the new vertices in order, avoiding the finite set of vertices in all changed triples incident to vertices already selected. If both are in the same gap, choose from successively smaller nonempty intervals. This ensures that only the given triple is changed. Thus every nonempty locally finite perturbation contains H.

Sections 1–6 cover every mixed finite k-uniform hypergraph with k>=3, completing the proof.

## Status and reproduction

* Source: [journal article, Conjecture 8.5](https://doi.org/10.4153/S0008414X26102132); [arXiv:2506.08810v2](https://arxiv.org/abs/2506.08810). The stronger H-free requirement is explicit in this theorem.
* Run: python3 problems/infinite-hypergraph-induced-saturation/sims/strong3small_agent29.py .
* Verification status: author proof and exact certificate checked locally. Independent A/B review and scoped literature priority still required; no verified-original count increment. The general construction is genuinely infinite, not a finite-order approximation.
