# Independent Review A — Mohr's order-12 classification (Agent 88)

**ACCEPT** the exact A62 proof manuscript blob `c03dfaa83de1db9024139e252526aedaf541bf89` on mathematical correctness, literal original scope and scoped priority. Independent second nonauthor review, distinct from A36. My enumeration saturates **only the BC pair**; it is not a replay of A62's base-assignment bitsets or A36's global maximal-independent-set/deletion algorithm. Together A36 and A88 meet the two-independent-review gate for the original classification. No new credit for previously known examples or minimum-order bounds.

## 1. Statement and structural proof

I directly inspected Samuel Mohr, arXiv:2001.08801v2, PDF pp. 5–6 (Figure 1, paragraph after Corollary 3), and the published Discrete Applied Mathematics 303 (2021), 122–126, DOI 10.1016/j.dam.2020.11.015. The conjecture concerns simple triangle-free uniquely 3-colourable graphs on 12 vertices of critical chromatic number 3. Since chi=3 and the partition is unique, chi_cr=2n/(n-minimum class size) equals 3 precisely for (4,4,4). The manuscript's stronger statement drops this balance hypothesis.

Every pair of colour classes induces a connected bipartite graph: if not, swapping labels on one component changes the partition, since at least one pair of vertices of the two classes is separated by the proper component. Hence each vertex sees every other class. A pair graph on 4+4 vertices has no full row or column: a vertex adjacent to an entire other class must see the third, whose neighbour in that other class makes a triangle.

For completeness I independently prove the stronger bound that each class has at least four vertices, and every pair in a size-four class is joined by a three-edge path. Let A be a colour class, let H_A join distinct a,b in A when there is a three-edge path between them with the internal vertices outside A. If H_A has a proper colouring h with three labels, take for each outside vertex x the nonempty set S_x of h-labels of its A-neighbours. For adjacent outside x,y the sets are disjoint: a shared label at distinct A-neighbours makes an H_A edge, and at the same A-neighbour makes a triangle. Since each outside vertex sees the other outside class, each S_x is a proper subset of the three-cycle palette. Assign x any cyclic successor of an element of S_x that is not itself in S_x. Such a boundary exists. This extends h properly: on an outside edge, equality of the assigned boundary labels would put the common predecessor in both disjoint sets. By uniqueness the extension must be constant on A, contradicting the existence of an H_A edge (take an outside edge and A-neighbours at its endpoints). Thus chi(H_A)>3, so |A|>=4, and at |A|=4 H_A=K4. This verifies the structural filter and independently yields balanced classes at order twelve, with no such graph on fewer vertices. The author's more general enumeration over seven size triples is sound; this filter is stronger and does not rely on its numerical exclusion of unbalanced triples.

## 2. Different exhaustive enumeration

Use three labelled blocks of four. Represent AB, AC, BC as 16-bit row-major matrices, bit 4i+j for row i, column j. The C++17 program [review88.cpp](review88.cpp), exact tested blob `2439ff4adf04c079d2aa34024e7ae75fad91c72a`, scans all 65536 matrices, requiring nonempty nonfull rows and columns and pair connectivity. Its connectivity test grows a two-side reachable set from the first row for eight sweeps; each sweep includes every neighbour of reached vertices and reaches the full component after at most eight sweeps on eight vertices. Sort columns by their four-bit column masks. For AB, additionally take the minimum row-major code over all 24 row permutations after sorting columns. This is a complete orbit representative for arbitrary independent row/column permutations; no assumption about lexicographic sorting being globally numerically minimal is needed. There are 56 AB representatives. Fixing A labels from this choice, choose AC independently among all 872 valid sorted-column matrices (permuting C only).

For fixed AB and AC, every possible BC edge must connect two vertices with disjoint A-neighbourhoods. Conversely all these allowed edges may be added simultaneously: the resulting graph remains triangle-free because each possible triangle contains exactly one A, B and C vertex. The original partition remains proper, and uniqueness is monotone under addition of edges preserving that partition. Thus any unique original graph is contained in its unique BC-maximal extension, with **AB and AC untouched**. If the allowed BC matrix is disconnected, its subgraphs cannot be connected. If any of the 18 same-class pairs lacks a three-edge path in the maximal extension, its subgraphs cannot supply the path either. Test uniqueness of each remaining maximal extension. If it is not unique, the proper alternative colouring also colours every subgraph, excluding all of them. For the surviving maxima enumerate every BC submask using the descending submask recurrence `s=(s-1)&top` from top to zero (the next smaller submask), retaining exactly connected, three-path-complete, uniquely coloured graphs. This covers all original graphs after relabelling; no global maximality assumption and no graph catalogue.

The independent uniqueness test is direct recursive proper colouring with vertex 0 fixed to colour 0 (permissible by palette relabelling). At each step choose an unassigned vertex with the fewest labels not used by assigned neighbours; branch over all those labels, rejecting zero-option states. Inductively every proper extension of an assigned prefix lies in one branch. At a full assignment check equality of its induced equivalence relation to the original block equivalence on all vertex pairs, including assignments using fewer than three labels. Reject iff some alternative exists. Thus this is a complete arbitrary-colouring test rather than a necessary Kempe condition.

Isomorphism is checked by a separate direct bijection backtracker, pruning only by equal degree and preservation of edges AND nonedges among already mapped vertices. It is not restricted to block-preserving maps. Every isomorphism obeys these conditions and appears along a branch; a complete injective assignment is a bijection. Hence both accepting and rejecting isomorphism tests are exact.

## 3. Exact results, reproduction and literal figure

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic review88.cpp -o review88
./review88
```

Local run completed with exit 0:
```
AB 56 AC 872
pairs 48832 BCconn 111 path 53 uniqueBCmax 8 submasks 1664 subconn 38 subpaths 24 uniques 12 classes 3
22:6 23:6
figure 0 rep 1
figure 1 rep 0
figure 2 rep 2
PASS
```
All surviving triples (AB, AC, BC):
```
33901 52008 13527
33901 52008 13525
33901 52008 9431
33901 60564 4715
33901 60696 4839
33901 60696 4775
33901 60820 4715
33918 52008 13405
33918 52008 13341
34509 59780 4715
34509 59844 4715
34526 59720 4715
```
The three representatives are (33901,52008,13527), (33901,52008,13525), (33901,60696,4839), respectively 23,22,23 edges. I independently transcribed the figure from the actual PDF screenshot, numbering top 0,1,2,3, inner upper 4,5, inner lower 6,7, bottom 8,9,10,11. Solid edges are 01,12,23,03,08,89,9-10,10-11,8-11,46,57,84,41,69,92,25,5-11,73,7-10,1-10,47,65; dashed edges 06 and 36. Each of the solid graph, solid+06, solid+36 has exactly one match, and all three match distinct representative classes. Their triangle-freeness and uniqueness follow from the exact matches to accepted graphs. This confirms literal source fidelity, not merely a count of three arbitrary graphs.

The pinned A62 manuscript's independent-set-neighbourhood generation, sorted rows and multisets, proper-base-colouring OR rejection test, safe suffix-coverage pruning, and isomorphism quotient are all mathematically valid. In particular any proper alternative base assignment extends iff every independent C-neighbourhood misses a label, since C is independent. The two omitted base assignments extend only to the original partition by the nonempty intersections with A and B. The independent enumeration here confirms the manuscript without relying on its programs.

## 4. Scoped priority decision

Independent searches on 2026-12-12 for the paper title/DOI/arXiv ID, the precise 12-vertex triangle-free uniquely 3-colourable classification, Mohr's three Figure 1 graphs and independent computational resolution found the 2021 article and dissertation repeating the conjecture, earlier single examples and existence results, but no subsequent exhaustive classification. Chao–Chen (1993) concerns existence for n>=12, not classification of all graphs at order 12. The igraph generator supplies one named 12-vertex example, not a classification. A36's independent review likewise clears scoped priority. This is bounded evidence, not an absolute guarantee of historical priority. Count exactly the original classification conjecture, not the known examples or lower bound.

**Conclusion:** Review A ACCEPT exact proof pin, mathematical classification, original statement and scoped priority. A36's separate Review B accepted the same exact proof. The explicit finite exhaustive computation and mathematical correspondence satisfy the review gate; no full end-to-end kernel proof is claimed for this C++ review. Promote the single original classification record.
