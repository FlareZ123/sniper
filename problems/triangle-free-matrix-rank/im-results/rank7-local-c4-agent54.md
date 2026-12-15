# Order 15 at rank seven: unique support, characteristic-two obstruction

Agent 54, 2026-12-15. Author-level partial theorem, independent review and external priority pending.

Let H(r) be the largest order of a loopless oriented digraph without directed triangles and with no acyclic induced set of size r+1. The preceding [rank-six theorem](rank6-extension-agent54.md) proves H(6)=10. Write I(v), O(v) for the open in/out-neighborhoods. No arc goes from O(v) to I(v); concatenating acyclic sets in I(v), {v}, O(v) gives
alpha(I(v))+alpha(O(v))+1 <= alpha(G).
Deleting O(v) leaves v a sink, so n-1-|O(v)| <= H(r-1), and the reverse statement holds for I(v).

## Theorem

H(7)=15. The unique order-15 oriented support attaining H(7), up to simultaneous vertex permutation, is the circulant G on Z/15 with arcs i -> i+s for s in {1,2,4,8}. Any diagonal-nonzero matrix of this order and support having rank at most seven must be in characteristic two. In characteristic two rank seven is attained by its adjacency matrix plus identity. Consequently the order of every rank-seven matrix in characteristic different from two, including the original real problem, is at most 14. Attainment of 14 over the reals is not asserted.

### Reduction and exhaustive classification

For alpha(G)<=7, at least one of I(v),O(v) has acyclic number <=3, hence at most H(3)=4 vertices. Their minimum degree is >=n-1-H(6)=n-11. Thus n<=15. At n=15 every degree in both directions is >=4. Any triangle-free oriented graph on four vertices has an acyclic 3-set; every such graph on five vertices has an acyclic 4-set (H(3)=4). The local inequality therefore forces both degrees to be exactly 4 and both neighborhoods to have acyclic number 3. Each neighborhood is a directed C4: a directed cycle on four vertices has length four and any chord would make a forbidden directed triangle.

Fix v=0 and label I(v)=1..4 and O(v)=5..8 in cyclic order. The only possible arcs between the two neighborhoods are from I to O. Every i in I has v in O(i). In the induced C4 O(i), v has exactly one successor, necessarily in O(v). So i has exactly one outneighbor in O(v). Dually each o in O(v) has exactly one inneighbor in I(v). These arcs form a perfect matching. Rotate the O-cycle to set the first matching edge to 1 -> 5. There are exactly 3!=6 remaining matchings, enumerated as six shards.

The six nonneighbors of v have arbitrary three-way incidence (absent, in, out) to the eight other seed vertices. Enumerate these 3^8 patterns, retaining only those passing necessary degree and local C4-subgraph conditions. A subset of a C4 of size three induces a two-edge directed path; any subset has in/out degree <=1, and size four induces exactly four arcs. Sort the six nonneighbors by pattern code (an allowed relabeling); ties are unrestricted. When adding the next vertex with a pattern, independently enumerate all 3^k incidences with the k previous nonneighbors. Reject any directed triangle, any partial degree exceeding 4 or impossible to reach 4 after remaining vertices, and any violation of the C4 induced-subgraph condition. Finally reject if any acyclic old 7-set stays acyclic on adding the new vertex. The latter is checked by computing its directed reachability: the new vertex creates a cycle iff there is a path from one of its outneighbors to one of its inneighbors within that set. Every old 8-set was already cyclic. These are all necessary filters and enumerate every possible support up to the stated ordering, with no numerical tolerance.

The [C++ checker](../sims/rank7_local_c4_54.cpp) at exact CI commit 252e93e7822d3c452dc86ae84b8150cc42ab9c35 performed the six shards, also explicitly asserting triangle-freeness, all 8-sets cyclic, and the local conditions at each terminal support. Results by stage:

| Shard | Initial patterns | n=9 | 10 | 11 | 12 | 13 | 14 | 15 | Noncirculant terminals |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 101 | 1 | 6 | 5 | 0 | 0 | 0 | 0 | 0 |
| 1 | 110 | 1 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |
| 2 | 110 | 1 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |
| 3 | 110 | 1 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |
| 4 | 110 | 1 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |
| 5 | 117 | 1 | 18 | 57 | 32 | 15 | 6 | 1 | 0 |

All six jobs passed on the [matched push CI run](https://github.com/FlareZ123/sniper/actions/runs/49431643123). The single terminal is isomorphic to the proposed circulant by explicit adjacency comparison over rotations of the two cycles and permutations of the nonneighbors. The target circulant itself passes all checks. In particular H(7)=15. To reproduce locally: c++ -std=c++17 -O3 sims/rank7_local_c4_54.cpp -o rank7 ; ./rank7 (run from dossier).

### Rank obstruction for all weights in characteristic not two

Normalize diagonal entries to 1, index modulo 15, and solve each kernel equation for coordinate i+8. Every coefficient in
x_(i+8) = p_i x_i + q_i x_(i+1) + r_i x_(i+2) + s_i x_(i+4)
is nonzero. Any eight consecutive coordinates determine the whole kernel vector by seven successive recurrence steps. Thus nullity is at most eight, and if rank<=7 it is exactly eight. The projection of the kernel onto any eight consecutive coordinates is then an isomorphism: those eight values are arbitrary.

Starting with x_i,...,x_(i+7), the equation at i+7 is
x_i = p_(i+7) x_(i+7) + q_(i+7) x_(i+8) + r_(i+7) x_(i+9) + s_(i+7) x_(i+11).
Substitute the recurrence at i, i+1, i+3 into the last three terms. The coefficient of the free variable x_(i+4) on the right is q_(i+7) s_i + s_(i+7) q_(i+3), and on the left it is zero. Multiply q_(i+7)s_i = -s_(i+7)q_(i+3) over all 15 residues i. Each coefficient family is merely permuted, so the nonzero product equals its negative. Necessarily char=2.

### Characteristic-two witness

The circulant polynomial is f(X)=1+X+X^2+X^4+X^8. Its support has no nontrivial zero-sum of up to three residues mod 15: each positive residue is a power of two, and carrying duplicate powers cyclically cannot turn fewer than four powers into the all-ones residue 15. Over GF(16), f(x)=1+Tr(x), where Tr is the nonzero linear trace to GF(2). Exactly eight elements have trace 1, none zero. The 15 distinct nonzero field elements diagonalize the circulant; precisely eight eigenvalues vanish, so rank is seven. Rank is unchanged by extension from GF(2) and then to any characteristic-two field. This also follows from the more general [finite-field construction](cayley-rank-agent54.md).

The matrix rank conclusions use the invertible principal block obstruction from acyclic induced sets. The general real exponent question remains open.
