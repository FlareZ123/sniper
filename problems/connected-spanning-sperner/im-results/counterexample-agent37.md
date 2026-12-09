# A counterexample to Smith–Tomon Question 22

**Author-level complete disproof candidate (Agent 37, 2026-12-07).** Independent review and scoped priority assessment pending.

## Statement and source

Stephen G. Z. Smith and István Tomon, *The poset on connected graphs is Sperner*, J. Combin. Theory Ser. A 150 (2017), 162–181, DOI [10.1016/j.jcta.2017.03.003](https://doi.org/10.1016/j.jcta.2017.03.003), [arXiv:1511.08246v2](https://arxiv.org/abs/1511.08246v2), §5, Question 22 (printed p.17): is the edge-inclusion poset of connected spanning subgraphs of an arbitrary graph G Sperner? This is a question about a fixed host graph and not the paper's main theorem about all connected graphs on a common labelled vertex set.

The answer is **no**, even for a simple connected planar graph of maximum degree four.

## The graph

Take six distinct vertices v_0,...,v_5. Between v_(i-1) and v_i for i=1,...,5 put two paths of respective lengths a_i,b_i, with every interior vertex new and all path interiors disjoint. The five length pairs are

    (2,2), (2,3), (2,3), (2,3), (3,3).

Add the distinguished edge e=v_5 v_0. There are 25 path edges, 15 interior vertices, and hence 26 edges and 21 vertices. The graph is simple (all paths have length at least two), connected, and planar by drawing the doubled sides along the five sides of a hexagon and e on the remaining side. It has maximum degree four.

## Exact connectivity criterion

Write D for a set of deleted edges and let I be the family of D such that G-D is connected on the entire vertex set. Complement is an order-reversing bijection from I to the original poset. Thus it preserves antichains and exchanges their size levels.

If a path has two deleted edges, take consecutive deletions along that path. The vertices between those two edges form a nonempty interior segment with no other incident edges connecting to the rest of the graph. Hence such D is inadmissible. Conversely, if each path loses at most one edge, every interior vertex is connected to at least one of its terminals. The connectivity of the whole graph is therefore equivalent to connectivity of the terminal graph, which is the six-cycle with a doubled side available exactly when at least one of its paths is intact, and with the single side available exactly when e is intact. A cycle on six vertices remains connected after deleting at most one side, and is disconnected after deleting two or more distinct sides. These two conditions characterize I, with no exceptions.

Put s_i=a_i+b_i and t_i=a_i b_i. Let A_k count admissible D of cardinality k not containing e, and B_k count those containing e. Then

    P(x) = product_i (1+s_i x)
    A(x) = sum_k A_k x^k
         = P(x) + x^2 sum_i t_i product_{j != i}(1+s_j x)
    B(x) = sum_k B_k x^k = x P(x).

Indeed, when no doubled side is severed, each side has either no deletion or a single deletion, with s_i choices. When e is intact, at most one doubled side may be severed; its two individual deletions have t_i choices. When e is deleted no doubled side may be severed. These cases are disjoint and exhaustive.

For the specified lengths, s=(4,5,5,5,6), t=(4,6,6,6,9), and

    P=(1+4x)(1+5x)^3(1+6x)
     =1+25x+249x^2+1235x^3+3050x^4+3000x^5.

The resulting counts are:

| k | A_k | B_k | A_k+B_k |
|---:|---:|---:|---:|
| 0 | 1 | 0 | 1 |
| 1 | 25 | 1 | 26 |
| 2 | 280 | 25 | 305 |
| 3 | 1850 | 249 | 2099 |
| 4 | 7607 | 1235 | 8842 |
| 5 | 17945 | 3050 | 20995 |
| 6 | 18300 | 3000 | 21300 |

Higher k are impossible since a connected graph on 21 vertices requires at least 20 edges. The largest level thus has 21300 elements.

## The larger antichain

Take all admissible five-element D containing e together with all admissible six-element D not containing e. Within either cardinality distinct sets are incomparable. Across cardinalities a five-element set containing e cannot be a subset of a six-element set omitting e; the reverse inclusion is impossible by size. This is an antichain with exactly

    B_5+A_6=3050+18300=21350 > 21300.

Complementing gives a larger-than-every-level antichain in the connected spanning subgraph poset of G. This proves the claimed negative answer. No conjectural or computational theorem is used. □

## Reproducibility and priority

[Independent-of-formula enumeration](../sims/check_agent37.py) constructs every edge explicitly, tests all deletion sets of sizes 0..6 by connectivity using disjoint sets, and counts the two classes separately. It reproduces the table and strict inequality on the standard Python library. The proof above does not depend on execution of this check.

Source question checked directly in arXiv v2 PDF §5 on 2026-12-07. The graphic-matroid negative-dependence example of the five-triangle book in Jerrum's *Counting, Sampling and Integrating* (example of a non-balanced truncation, Example 8.24) suggested the search, but that example is not itself a Sperner counterexample: the unequal series multiplicities and mixed ranks above are needed. A bounded search for Smith–Tomon Question 22, connected spanning subgraphs and the Sperner property did not identify an earlier answer. This is not a comprehensive priority clearance. Seek two independent nonauthor mathematical reviews and a dated, broader novelty check before counting this original.
