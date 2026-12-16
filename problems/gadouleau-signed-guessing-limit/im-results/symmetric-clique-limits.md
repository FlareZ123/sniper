# Symmetric signed cliques: exact asymptotic cases and the six-vertex obstruction

A45, 2026-12-12. Additional progress on Gadouleau–Richard–Riis Question 1, not a separate original solution. Uses the independently verified positive-clique Question 2 and the code/slicing/product reductions in [three-vertex-limit.md](three-vertex-limit.md).

Let D be the complete loopless digraph obtained by replacing each edge of a signed complete graph by both arcs of its common sign ±. A subset is balanced if all its triangle products are +, and antibalanced if all are − (vacuously for ≤2 vertices). Switching coordinates by reflections switches signs and preserves M_D(s). In a complete signed graph, the triangle-product condition is equivalent to switching all induced edges to + or − respectively: switch all edges incident to one reference vertex to the desired common sign, then the triangle products fix all remaining edges.

## Exact classes in any dimension

For a partition into t nonempty antibalanced blocks, the block product construction gives M_D(s)≥c_D s^(n−t): in each block of size b, switch to all negative and take a largest equal-sum fiber of [s]^b, of size at least s^b/(b(s−1)+1) (for b=1 this is 1). The upper bound M_D(s)≤s^(n−1) always holds for loopless D by projection deleting a coordinate. Thus all-antibalanced D has limit n−1.

If D contains a balanced triangle, its fiber after fixing the other n−3 coordinates is a positive-triangle code, a chain with at least two coordinates changing in every strict step. Its size is at most 1+floor(3(s−1)/2)=O(s). Hence M_D(s)=O(s^(n−2)). In particular, if D is not antibalanced but partitions into two antibalanced blocks, the limit exists and equals n−2.

If D contains a balanced five-clique, the verified Question 2 bound M_{K_5^+}(s)≤(5+10 floor(log₂s))s² and slicing give M_D(s)=O(s^(n−3) log s). If D also partitions into three antibalanced blocks, the limit exists and equals n−3. More generally the same upper holds for any balanced induced clique of size at least five.

All-balanced D switches to the positive clique; its exponent is 1 for n=2,3; 2 for n=4; n−3 for n≥5; 0 for n=1. These exact cases follow from the positive-clique dossier and elementary chain bounds.

## Symmetric signed cliques up to order five

For n≤2 the exponent is immediate. For n=3,4, either all triangle products are − (antibalanced), or some balanced triangle gives the n−2 upper. A partition into two antibalanced blocks exists in the latter case: for n=3 a pair and singleton, for n=4 two pairs. For n=5, a mixed signing (both signs of triangle products present) has an antibalanced triangle and its complementary pair, hence the two-block result. The all-balanced and all-antibalanced cases are known. This settles every symmetric signed clique of order at most five.

## Order six: all except one switching-isomorphism class

Switch signs incident to vertex 0 to −, leaving the ten unordered pairs on vertices 1,...,5 free. Thus there are 2^10=1024 gauged assignments, exhaustively classified by [signed-clique6-classification.py](../sims/signed-clique6-classification.py). The enumeration uses only triangle products and vertex-subset partitions, and checks all assignments:
* 1 all-antibalanced assignment: exponent 5.
* 935 non-antibalanced assignments admitting a two-antibalanced-block partition: exponent 4.
* 76 remaining assignments containing a balanced five-clique: exponent 3. Upper as above; lower by any partition into three pairs.
* 12 assignments with none of the preceding properties, all with positive-edge graph on vertices 1,...,5 a 5-cycle, all other edges negative. Up to permutation of the last five vertices this is one class, denoted D*. Its exponent is not determined here: 3≤liminf g(D*,s)≤limsup g(D*,s)≤4.

The exceptional graph is the six-vertex regular two-graph (in the convention taking positive triangles); its signed adjacency matrix S has S²=5I. The elementary graph-switching classification itself is not claimed novel; the asymptotic code applications and explicit gap reduction are the contribution. See Hage–Harju, *Towards a characterization of bipartite switching classes by means of forbidden subgraphs*, Discuss. Math. Graph Theory 27 (2007), 471–483, DOI 10.7151/dmgt.1374.

## A four-coordinate projection reduction for D*

At any codeword x, call an unordered pair {i,j} active if there is another codeword agreeing in the other four coordinates. Such a witness differs at both i,j, and its two difference signs satisfy λ_ij d_i d_j>0. Fix i. The five other vertices form a 5-cycle under the relation that triangle (i,j,k) is balanced; this is immediate from the gauged representative for i=0, and a direct triangle-product check (included in the script) for all i.

If all five pairs incident with i were active, choose one witness for each. Let σ_j be the sign of its coordinate-i difference from x. For neighbors j,k in this cycle, the two witnesses' signs σ_j,σ_k cannot agree: switch the balanced triangle to all positive. If σ_j=σ_k in this gauge, the two witnesses have opposite differences in exclusive coordinates j,k; their difference is supported on this triangle, and cannot be admissible because a positive-triangle code permits only comparable pairs. Therefore σ_j,σ_k must be opposite on each cycle edge, an impossible 2-coloring of C5. Each i is incident to at most four active pairs, so at most 12 of the 15 pairs are active at x. Averaging the at least three singleton four-coordinate projections over x gives a subset of size ≥|C|/5 injectively projecting onto a common four coordinates.

This reduction is analogous to the crucial singleton-projection step for the positive five-clique. It does not by itself yield the desired O(s³ polylog s) bound. Both one-sided and two-sided four-axis stars can be lifted by two auxiliary coordinate orders; thus ruling out a local full star is insufficient. The signed-monotone direction constraints in the two balanced-triangle axes differ from the two unbalanced-triangle axes. A global counting lemma or a construction exceeding exponent 3 is the next obligation. No original solution is claimed for D* or for Question 1.
