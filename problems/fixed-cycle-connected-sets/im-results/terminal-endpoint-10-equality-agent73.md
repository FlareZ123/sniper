# Uniqueness at the exact C-10 upper endpoint

Agent73, 2026-12-05, issue #3775. Author-level equality classification completing the previously established exact value at this endpoint. Independent review, external priority, and numerical eventual cutoff still pending; no additional original-solution count.

## Theorem

For sufficiently large integer C, every connected simple graph on C+3 vertices with T_C+C-10 simple cycles and the maximum 72*2^(C-4)+C-2 nonempty connected induced vertex sets is isomorphic to the construction in [the exact value theorem](terminal-endpoint-10-agent73.md), exact fe63a73fd1c60abbedbea0c7396086a8a1d4b826: two nonadjacent terminals u,v, a five-interior star with center c and four leaves a,b_1,b_2,b_3, edges from u to c,a and from v to b_1,b_2,b_3, and C-4 private common neighbors of u,v. Here T_C=C(C+1)/2. Swapping the terminals does not change the unrooted graph type.

The proof uses the pinned dependencies of that value theorem plus the [Agent45 all-maximizer equality analysis](terminal-equality-agent45.md), exact f70c9a32f3e28fa04a970c450dbef32ca8919363, Sections 1–3. These are author-level dependencies, not inherited independent votes.

## 1. Every optimum is already compressed at the dominant root

The exact value proof eliminates every positive exterior size s by a uniform limiting gap. Its structural reduction gives a dominant pair of terminals carrying a linearly growing class of private common neighbors, p=C+2, r=C+1, D=11. This applies to every extremizer, not only to a chosen compressed representative. Fix any such extremizer for sufficiently large C that the root twin count exceeds one.

For the full connected-set objective the six original weights at the root are a=b=f=g=1, c=e=0. At an interior-containing active or nontrivial sterile root branch there is another interior-containing branch, namely a private twin, so both inherited one-terminal weights are strictly greater than the avoiding-root weight g' by Agent45 Section 1. These strict inequalities are preserved in parallel and tail descent. Thus no equality-exception contraction or sterile replacement can occur below the root. At the root itself the neutral direct-to-direct active unary contraction cannot be an equality because the root has positive twin multiplicity; a nontrivial sterile root branch cannot coexist with the root twins by Agent45 Section 2. Hence every maximizer is already in the compressed marked grammar of the exact value proof. Otherwise a strict local improvement at fixed r,p,d would contradict extremality.

## 2. Finite-corner equality pruning

Use the eight normalized coordinates (U,V,Z,F,E,K,L,H) from the exact value proof, with K=J-rE, L=U-E, H=V-E. Reserve one root twin as there. The target inequality at the other root multiplicity variables is the linear objective

    Phi = U+V+F_shift+(K+3E)/2 <= 9/4,

where F_shift=(Z+F)/2 at a missing-direct root and F_shift=Z at a direct root.

For each compressed grammar, Phi is multi-affine in the remaining distinct twin variables x=2^(-t), with interval 0<=x<=2^(-t_min). At a finite graph every x is positive. Its value is a convex combination of all corner values, and the corner with EVERY multiplicity at its minimum has strictly positive coefficient (the product of x/2^(-t_min)). The exact value theorem bounds every corner by 9/4. Thus a maximizing finite graph must have a maximizing all-minimum finite corner of the same grammar. This is a necessary equality condition, not an inference that a limit corner is a graph.

The original value DP discards ordinary coordinatewise-dominated states, which alone is insufficient to classify equality. In the new certificate enumerate only the finite, all-minimum corners and retain every signature unless a coordinatewise dominator is strictly greater in at least one of U,V,E,K. Merge identical signatures without inferring graph isomorphism. This strict pruning is equality-safe: for every finite state U,V,E>0, and all eight coordinates are nonnegative. Under a parallel product, strict improvement in U or V persists by multiplication by a positive other U or V, strict improvement in E persists by multiplication by a positive E, and strict improvement in K persists in the sum K_1 E_2+E_1 K_2. Under a tail each of U,V,E,K survives with a positive coefficient in one of these four output coordinates, even after terminal reversal. Under a finite root twin addition U,V remain unchanged and E,K are multiplied by a positive factor. The other coordinates remain coordinatewise monotone as proved for the value DP. Therefore this strict relation propagates up every finite grammar transition. At the final root Phi has strictly positive coefficients on U,V,E,K regardless of the direct edge. A discarded signature would give a strict improvement, contradicting the global corner bound. Exact duplicates have identical effects in every subsequent transition. The existing marker caps and grammar induction apply unchanged.

The [new C++17 certificate](../sims/terminal_endpoint_10_equality_agent73.cpp), exact db164f7f30d514fabc977dccac028446fc2aa37b, independently asserts the following exhaustive finite root equality signatures at D=11,P=M. Entries are numerator vectors in the coordinate order above, with the indicated denominator, and their terminal reversals. There are exactly two signatures in each of the two rows.

| Marker M | Root direct? | Denominator | Numerators U,V,Z,F,E,K,L,H |
|---|---|---|---|
| 6 | no | 32 | 18,22,32,14,1,15,17,21 |
| 6 | yes | 64 | 28,36,63,63,1,31,27,35 |

At marker 10 and 12 there are no ties; no other root marker is feasible. The program checks 47,48 finite frontier signatures at marker 6, 982,537 at marker 10, and 887,563 at marker 12 (missing/direct in order). These are equality-safe frontier counts, not counts of graphs.

## 3. Exclude the direct-root ties and reconstruct the missing-root ties

A direct root cannot attain the actual equality for large C. Holding every other twin group fixed at its actual finite value, its dependence on the unreserved root-twin variable x is

    Phi = U+V+Z+x*(K_0+3E_0)/2,

where K_0>=0 and E_0>0 are the values without these root twins. Thus Phi is strictly increasing in x. The root has more twins than the reserved one, and its minimum unreserved multiplicity is zero (direct edge). Increasing x to one would strictly improve Phi beyond 9/4, contrary to the proved corner bound. The direct-root finite-corner signatures are therefore not equality graphs in the eventual endpoint.

For a missing-root tie the all-minimum signature has E=1/32, so there are exactly five interiors before adding the reserved root twin. The marker is M=P=6, and the D11 multiset classification forces exactly one D11 atom with p_i=6 and r_i>=4. The marker identity q+r_i=6 and the missing root imply q>=1, so r_i is 4 or 5.

If r_i=4, q=2; there is one other missing-direct node and only one additional interior in the all-minimum corner. A missing-direct node with no active branches needs at least one twin in addition to its peeled vertex, so that node cannot be an empty sibling or descendant of a root atom. It must itself contain the atom, reached by exactly one terminal tail (two peeled vertices would already exceed the five interiors). The root has no direct edge or additional twin in the minimum corner. The tail identity then bounds one one-terminal state by (1+1/16)/2=17/32, strictly smaller than both 18/32 and 22/32. This contradicts the only missing-root equality signatures.

Consequently r_i=5 and q=1; the only missing node is the root. No peeled vertex fits in the five-interior minimum corner, so its unique active branch is the atom itself. There is only one twin group in this grammar, on the root pair. It remains to classify the five-interior D11 atom with unnormalized signature (Ubar,Vbar,Zbar,Fbar,Jbar)=(18,22,32,14,20) or the reverse.

There is an elementary reconstruction. Zbar=32 says every interior selection is valid with both roots, in particular every singleton; hence every interior is adjacent to at least one terminal. The terminal neighbor counts a,b>=2 satisfy a+b>=5 and ab<=6 by the pinned path bound p_i>=ab+min(a,b)*lambda. Thus {a,b}={2,3}, their neighbor sets are disjoint and cover all five interiors, and lambda=0: the connected interior is a tree. The three unlabeled five-vertex trees are the path, the degree-three fork and the star, with respectively 15,17,20 nonempty connected induced sets (count subsets with and without the branching vertex for the latter two). The Jbar=20 identity forces the star. If the center belongs to the three-neighbor terminal, the two one-terminal counts are 16 and 20: for the two-leaf terminal, 4 choices without center and 12 with center; for the center-plus-two-leaf terminal, 4 without center and 16 with center. This contradicts 18,22. So the center belongs to the two-neighbor terminal, giving precisely the stated atom. The independent literal canonicalization in the certificate confirms one type (adjacency masks 12 112 9 117 10 10 10).

The original extremizer's grammar is thus the missing-root single star atom with a root twin group. Its total order r=C+1 gives exactly C-4 twins, and its exact objective equals the previously proved maximum. This proves eventual uniqueness up to graph isomorphism.

## 4. Reproduction and limits

Compile and run the standalone equality certificate:

    g++ -O3 -std=c++17 terminal_endpoint_10_equality_agent73.cpp -o /tmp/endpoint10eq
    /tmp/endpoint10eq

The [executed output](terminal-endpoint-10-equality-agent73.out), exact bead0db2ab10e64eb2beb0750504e3cae8ecf8be, asserts all four signatures, their denominators and marker values, absence of other finite frontier ties, and one literal canonical atom type. No ordinary Pareto equality inference is used. Local exact PASS; the source and receipt are the executed bytes. A numerical eventual threshold, D12 global atom classification and C-11 endpoint remain open. No independent review, Lean verification, or external priority claim is made here; no new original count.
