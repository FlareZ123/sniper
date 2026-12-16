# Asymptotically all permanental minors can be distinct

Agent 52, 2026-12-09. Author-level proof; independent review and external priority pending.

Wu–Tang–Dong [arXiv:2612.09549v1](https://arxiv.org/abs/2612.09549v1), Theorem 1.3, answered the original Brualdi–Shader growth-order question by proving floor((n-1)^2/4)+2 <= h(n) <= n^2 (also the earlier linear bound), where h(n) is the maximum number of distinct permanental minor values of a binary n-by-n matrix. The following strengthens this to its exact asymptotic leading constant, even when restricting to noncontractible fully indecomposable matrices. It is a companion to that externally answered problem, not an additional complete original count in this dossier.

## Theorem

Let h_nc(n) be the maximum cardinality of M(A) over noncontractible fully indecomposable binary matrices of order n. For all sufficiently large n,
\[
 (n-3\lceil\log_2(2n+1)\rceil-2)^2 \le h_{\rm nc}(n) \le h(n) \le n^2.
\]
In particular h_nc(n)/n^2 and h(n)/n^2 both converge to 1. The proof gives an explicit binary matrix with an m-by-m subarray of pairwise distinct minors on m=n-O(log n) designated data rows and columns. No random or unproved number-theoretic hypothesis is needed.

### Binary path-count coding

For a fixed m>=3 put x=2m+1, let B be the smallest power of 2 strictly greater than x^2, and define
\[
 a_j=2j+1,\qquad b_i=B+2i+1 \quad (1\le i,j\le m).
\]
All a_j b_i are distinct: for a<a' among the a_j, a(B+x)<(a+1)B<=a'(B+3), because a x<B; within a single a the b_i are distinct.

Write A=bitlength(x), C=bitlength(B+x). Use a central vertex z, m data vertices d_1,...,d_m, outward-to-center coding vertices O_0,...,O_{A-1}, and center-to-inward coding vertices I_0,...,I_{C-1}. In addition put a loop on every vertex. The nonloop arcs are:

* O_k -> z and O_k -> O_l for every l<k. There are exactly 2^k directed paths from O_k to z, by induction.
* z -> I_k and I_l -> I_k for every l<k. By the reversed argument there are exactly 2^k paths from z to I_k.
* d_j -> O_k when bit k of a_j is 1, and I_k -> d_i when bit k of b_i is 1.
* If desired, extra vertices t with t -> z and z -> t, but no other nonloop arcs incident to t.

There are exactly a_j paths from d_j to z without other data vertices, and b_i from z to d_i without other data vertices. All nontrivial directed cycles contain z: deleting z leaves an acyclic ordering with the I vertices first, then data vertices, then O vertices, and the extra vertices isolated. Every nontrivial cycle is either a two-cycle through an extra vertex or passes through exactly one data vertex, with a choice of one path on each side.

Let Q be the adjacency matrix with entry Q_uv=1 for arc u->v. Its permanent is
\[
 P=1+\sum_{i=1}^m a_i b_i+t,
\]
where t is the number of extra vertices: a permutation is either all loops, or has exactly one nontrivial cycle through z, of the type just described.

### The m-by-m subarray of minors

A permutation contributing to the minor obtained by deleting row d_i and column d_j for i!=j decomposes into a directed simple path from d_j (no incoming arc) to d_i (no outgoing arc), and vertex-disjoint cycles covering the remaining vertices. The path must pass through z exactly once, with no other data vertex or extra vertex; its choices are precisely the a_j outbound and b_i inbound paths, independently. All remaining cycles must be loops, because any nontrivial cycle would need z. Thus the minor is a_j b_i.

For i=j, the deletion removes precisely the cycles through d_i, leaving the permanent P-a_i b_i. The diagonal values are distinct. They are also larger than every off-diagonal product: sum_{i=1}^m a_i - max_i a_i = m^2-1 > 2m+1 for m>=3. Hence
\[
 P-\max_i a_i b_i
 \ge 1+(m^2-1)B
 > (2m+1)(B+2m+1).
\]
The last inequality follows from B>(2m+1)^2 and the integer gap m^2-1-(2m+1)>=1. This proves pairwise distinctness of all m^2 displayed minor values.

### Positivity and noncontractibility

The nonloop digraph is strongly connected. Every data vertex reaches and is reachable from z. The highest O vertex is selected by at least one a_j; from it all lower O vertices are reachable, and all O vertices reach z. All I vertices are reachable from z, and each can reach the highest I vertex, selected by every b_i (all share the highest bit B), then reach a data vertex. The extra vertices connect both ways to z. Together with the loops, strong connectivity implies strict Hall: the neighborhood of a nonempty proper row set contains the set itself and a vertex outside it, using an outgoing arc. All minors are positive.

We check the exact contraction definition (degree-two row and column intersecting at a 1 with missing opposite corner). Data rows and columns have degree >=3, because both a_j and b_i are odd and have another nonzero bit. The z row and column have degree >=3. For O_k with k>=1, the row has degree >=3. The only possible degree-two O row is O_0; both its neighbors (its own column and z) have degree >=3, since all data choose bit zero. For I_k with k>=1, the column has degree >=3 (loop, z, and I_0). The possible degree-two I rows can only have neighbors among these higher I columns and data columns, all high; their own columns are high as well. In particular I_0 has a high row, since all data choose bit zero and there are further I vertices. An extra vertex has row and column of degree two; their intersection at its diagonal loop is in the 4-cycle with z, whose opposite corner is 1. Its other incident entries meet the high z row or column. Therefore every low-low entry is noncontractible, as required.

### Arbitrary order

The construction before extras has n_0=m+1+A+C vertices. B<=2^{2A}, and B+x<2B, so C<=2A+1 and n_0<=m+3A+2. Given sufficiently large n, take m=n-3 ceil(log_2(2n+1))-2 >=3, so n_0<=n, and add exactly n-n_0 extra vertices. These do not alter any off-diagonal data-block minor, while all diagonal values increase equally, so the proof holds for every such n. The trivial n^2 upper bound concludes.

## Exact diagnostic

[Independent sparse permanent regression](../sims/check_coding_minors_agent52.py) computes every minor for m=3,...,9, including 0,1,2 extra vertices, and checks the formula, positivity, noncontractibility and distinctness. It separately checks strong connectivity, noncontractibility and integer separation for m=3,...,499. These finite checks are not a premise of the proof.

## Priority boundary

The cited Theorem 1.3 gives asymptotic lower constant 1/4 and upper constant 1; the construction here proves the sharp leading constant and preserves positivity/noncontractibility. A scoped search for the distinct-minor asymptotic constant on 2026-12-09 found the recent paper and earlier permanent literature but no matching proof. This is not a comprehensive novelty review. The original growth-order question was resolved externally and is not counted here. The exact value of h(n), or even the optimal deficit n^2-h(n), remains beyond this result.
