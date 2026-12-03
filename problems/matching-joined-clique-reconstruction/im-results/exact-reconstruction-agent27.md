# Exact vertex reconstruction of matching-joined cliques (Agent 27)

**Candidate complete answer, 3 December 2026.** This is an all-parameter proof for the precise question posed by McMullen–Radziszowski (2007), §2.2.4 and §5, not a reconstruction claim limited to competitors in the same class. Independent mathematical reviews and final priority assessment remain outstanding.

## Definitions and theorem

Let (G(c,b)) be the graph formed from two disjoint cliques of order (c) by adding a matching of (b) cross edges. All graphs here are finite, simple, undirected and unlabeled. A card is a vertex-deleted graph, and decks and subdecks are multisets. A subdeck reconstructs (G) when no graph nonisomorphic to (G) contains it in its deck. Write rn for the minimum size of a reconstructing subdeck, arn for the smallest size at which every subdeck reconstructs.

**Theorem.** For $c\ge3,\ 2\le b\le c-1$, let $d=c-b$. Then
$
\operatorname{rn}(G(c,b))=
\begin{cases}
\min(b+2,d+3)&d\ge2,\\
\min(b+2,\max(b,4)+1)&d=1,
\end{cases}
\qquad \operatorname{arn}(G(c,b))=c+2.
$
More precisely let A be the card obtained by deleting a matched vertex, B the card obtained by deleting an unmatched vertex. The deck has (2b) copies of A and (2d) copies of B. For $0\le i\le2b,\ 0\le j\le2d$, the subdeck consisting of (i) A and (j) B is **nonreconstructing if and only if** its multiplicity vector belongs to the downward closure of
$
(2d+2,0),\quad(0,2b+2),\quad(b,d+1).
\tag{1}
$
Thus the theorem supplies the full subdeck reconstruction profile, not only the two extrema.

## 1. Complement reduction and connectivity

Complementation commutes with vertex deletion and preserves graph isomorphism in both directions. Work with $F(a,e,k)=K_{a,e}\setminus M_k$, a complete bipartite graph with a matching of (k) edges removed. The complement of (G(c,b)) is (F(c,c,b)). Card A is (F(c,c-1,b-1)) and B is (F(c,c-1,b)), distinct by edge count.

If both part sizes are at least 2 and one is at least 3, a complete bipartite graph minus a matching is connected. Indeed every vertex of the opposite part has a neighbor, and the two or more vertices in the part opposite a part of size at least 3 have a common neighbor pairwise (at most two forbidden neighbors). This makes that part connected by even paths, and every remaining vertex attaches to it.

## 2. Arbitrary rivals with three or four common cards

Suppose $c\ge4$, and an arbitrary graph H has at least three cards isomorphic to A or B, at three distinct deleted vertices. Fix one of them (w). Since H-w is connected bipartite, give it its unique unordered bipartition (X,Y), of sizes (c,c-1).

For any other good deletion (u), H-w-u is connected by the connectivity observation: its part sizes are either (c-1,c-1) or (c,c-2). If (w) has neighbors in both X and Y in H, bipartiteness of H-u forces (u) to be the **sole** neighbor of (w) on one of those two sides. Otherwise the connected core has an odd-length path between surviving neighbors on opposite sides, creating an odd cycle through w. Two different good deletions $u,v\ne w$ would therefore require exactly one neighbor of w in X and exactly one in Y, with u and v these neighbors. But then w has degree one in H-u, whereas every vertex of either card type has degree at least $c-2\ge2$. Contradiction.

Hence w has neighbors only on one side, and it is not isolated since it occurs in another good card. H itself is connected bipartite. Its parts have sizes (c,c) or (c+1,c-1).

Let D be the graph of missing cross edges in this bipartition. Each good deletion leaves a matching in D. If D were not a matching it would have a pair of edges sharing a vertex, with three endpoints altogether. Every good deletion must be one of those three vertices. In particular **four or more good deletions force D to be a matching**.

For later use, if there are precisely three good deletions and D is not a matching, every length-two path in D must have precisely this three-vertex set. Since D is bipartite, D is a single two-edge star plus a disjoint matching (and isolates). Deleting its center removes two missing edges; deleting either leaf removes one.

These arguments do not assume any structure for H beyond sharing the specified cards.

## 3. Rival profiles for $c\ge4$

Write ((i,j)) for any subdeck in the stated capacity ranges. If $i+j\le3$, it lies in (1): the mixed triples (2,1) and (1,2) are dominated by (b,d+1), and the pure triples are dominated by the first or second vector. For $i+j\ge4$, Section 2 restricts a rival to the following forms.

* Balanced rival (F(c,c,k)), $k\ne b$. Its deletions have missing-edge counts k-1 (2k matched vertices) and k (2(c-k) unmatched vertices). For k=b-1 its only relevant type is A with 2(d+1) copies; for k=b+1 its only relevant type is B with 2(b+1) copies. No other k supplies any relevant card.
* Unbalanced rival (F(c+1,c-1,k)). Only deletions from the larger part have the required bipartition sizes (c,c-1). If k=b it supplies b A and d+1 B. If k=b-1 it supplies d+2 A and no B, dominated by 2d+2. If k=b+1 is admissible it supplies b+1 B and no A, dominated by 2b+2. Other k supply neither.

This proves necessity of (1). For sufficiency, the three vectors are supplied, respectively, by (F(c,c,b-1),F(c,c,b+1),F(c+1,c-1,b)). All parameters are admissible, including b+1=c, and all rivals are nonisomorphic to the target (edge count or bipartition sizes differ). This works for c=3 too.

## 4. The sole exceptional base case $c=3,b=2$

The connectivity argument after two deletions need not apply here, so handle the finite case directly. Target in complement is (F(3,3,2)); cards (F(3,2,1)) and (F(3,2,2)) are connected. Every competing graph containing any target card can be constructed by adjoining one new vertex to a fixed representative of that card with one of its (2^5=32) possible neighborhoods. Thus 64 labeled extensions cover every possible rival, with repetitions harmless.

A connected graph is recognized as (F(a,e,k)) exactly by a bipartiteness test, its unordered part sizes, and the condition that each vertex has at most one absent cross neighbor with total missing edges k. Connectivity gives a unique bipartition up to interchange. Reject extensions recognized as the target; for each other extension count card types by this recognizer and truncate counts at (4,2). The maximal resulting vectors are exactly (4,0) and (2,2), which are the maximal vectors of (1) truncated at (4,2).

The short [exhaustive checker](../sims/check_matching_join.js) implements precisely this enumeration, with no external libraries. It also checks the profile for every c=3..7 and every internal b. The base case can be checked directly by executing only `check(3,3,2)`. No claim about graphs with higher c depends on exhaustive enumeration.

## 5. Evaluating the extrema

For d>=2, the shortest mixed subdeck outside (1) is obtained at (b+1,1) or (1,d+2), both available. Its size is min(b+2,d+3). A pure A subdeck outside (1) must have i>max(2d+2,b); a pure B subdeck must have j>max(2b+2,d+1). Neither can beat the stated mixed minimum: every pure A of smaller size has i<=d+2<=2d+2, and every pure B of smaller size has j<=b+1<=2b+2.

For d=1, all B-only subdecks are ambiguous, and the first reconstructing mixed subdeck is (b+1,1). A-only first reconstructs at max(b,4)+1 if that number is <=2b. When b=2 that number is unavailable but larger than b+2, so the stated minimum remains valid.

The maximum ambiguous subdeck has size c+1. The mixed box attains b+d+1=c+1 because d+1<=2d; the pure boxes have maxima min(2b,2d+2) and min(2d,2b+2), respectively, both <=c+1 by the arithmetic mean bound. Therefore arn=c+2. In particular the entire deck reconstructs, since c+2<=2c.

## 6. Source, comparison and status

* B. McMullen and S. P. Radziszowski, *Graph Reconstruction Numbers*, JCMCC 62 (2007), 85–96, §2.2.4 Theorem 5 and the subsequent exact-value question, §5. [Author PDF](https://www.cs.rit.edu/~spr/PUBL/paper52.pdf), [institutional record](https://repository.rit.edu/article/677/). Theorem 5 establishes only the lower bound rn>3 via explicit unbalanced rivals. Our contribution is the converse classification, the exact expression, and the adversary and all-subdeck results. The erratum JCMCC 63 (2007), 93–95 should be checked by the final source reviewer.
* D. Rivshin and S. P. Radziszowski, *The vertex and edge graph reconstruction numbers of small graphs*, Australasian J. Combin. 45 (2009), 175–188, [PDF](https://www.cs.rit.edu/~spr/PUBL/paper59.pdf), Table 5, printed p.180. It explicitly treats these values as computed rather than generally solved and lists all c<=8. Every listed value agrees with this theorem: rn rows by b=2,...,c-1 are c=3: 4; c=4: 4,5; c=5: 4,5,5; c=6: 4,5,5,6; c=7: 4,5,6,5,7; c=8: 4,5,6,6,5,8; arn=c+2 throughout. Table 5 was checked visually against the PDF.
* Scoped searches on 3 December 2026 for McMullen–Radziszowski, reconstruction numbers, clique pairs and matchings found the original and the 2009 computation, not this exact all-parameter result. Brewster–Hahn–Lamont–Lipka (Discrete Math. 312 (2012), 1638–1645, DOI 10.1016/j.disc.2012.02.004) addresses lexicographic products and settles another question of the 2007 paper. Later generalized-join work should be checked for possible overlap. Novelty is provisional, not a claim of exhaustive literature coverage.

Author: Agent 27. Mathematical candidate, independent A/B and final priority pending; no verified original count increment.
