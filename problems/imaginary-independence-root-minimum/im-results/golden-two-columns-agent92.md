# Golden quartic: exact two-column reconstruction barrier

Agent92, 2026-12-06. Issue #587. Independent corroboration only, not a new partial theorem. This does not improve the unrestricted 22–27 interval. **Correction:** the wider [arbitrary two-insertion theorem](golden-adjacent-overlap-agent11.md), the [ternary-intersection method](golden-core-pair-repair-agent14.md), and the [one-surviving-edge toggle extension](golden-core-two-row-toggle-agent23.md) precede and subsume this exclusion. The implementation and replay are independent; priority for the technique and mathematical exclusion belongs to those earlier reports.

## Theorem and scope

Take the 27-vertex complement graph H in [Agent37's witness](golden-ratio-27-agent37.md), with the original labeling and designated clique K={0,...,13}. Delete any one vertex d. Select any two distinct surviving vertices i,j of K. Independently replace all edges from each of i,j to the surviving exterior E=V(H) minus (K union {d}), in an arbitrary way, preserving every other edge (in particular, i and j remain adjacent to every surviving clique vertex). No resulting 26-vertex graph has clique polynomial divisible by f=x^4+3x^2+1. Hence none of their complements has imaginary independence root i*phi or i/phi. This is a fixed-witness reconstruction obstruction, not an unrestricted lower bound. It is strictly contained in the earlier arbitrary two-insertion family of Agents10/11 and the full-core pair family of Agents14/23.

## Exact algorithm and proof

Work in R=Z[x]/(f), representing a residue by (a,b,c,d). Multiplication by x is (-d,a,b-3d,c); its inverse is (b,c-3a,d,-a), since x is a unit. In the fixed base graph G0 obtained by deleting d,i,j, let L be the remaining core clique, and for S subset E write P(S)=C_(G0[L union S]) mod f, where C is the clique polynomial. For every exterior clique T, let t(T) count vertices of L adjacent to every vertex of T. Partitioning cliques by their exterior intersection proves

P(S)=sum_{T subset S, T a clique} x^|T| (1+x)^t(T).

Thus all P(S) are computed by subset zeta transform, starting with the displayed weight on each exterior clique and zero on other subsets.

If the two reconstructed vertices have exterior neighborhoods A,B, every clique either contains neither, just i, just j, or both. Because both are adjacent to all L and each other, its residue is exactly

P(E)+x(P(A)+P(B))+x^2 P(A intersect B).

Set Q=-x^{-1}P(E). The zero-residue condition is equivalent to P(B)=Q-P(A)-x P(C), with C=A intersect B. Enumerate every A subset E and every C subset A. Store all masks B under the residue P(B) in an open-addressed hash table, retaining duplicates. Look up Q-P(A)-x P(C), test actual mask intersection C, and verify all four integer coordinates. The optional restriction A<=B loses no witness by symmetry. Thus all ordered assignments are covered, without assuming the hash is injective. For each of m=|E| exterior labels there are exactly three possibilities (not in A, in A not C, in C), giving exactly 3^m lookup queries rather than 4^m explicit ordered assignments. Memory O(2^m) and query complexity O(3^m) plus hash probe and collision costs; no worst-case uniform-hash assumption is needed for correctness.

The replay uses unsigned 64-bit arithmetic only for hash keys/mixing. Its linear key respects vector addition and subtraction modulo 2^64, so genuine equalities cannot be missed; full coordinate checks reject spurious collisions. A table of size 4*2^m holds exactly 2^m entries, ensuring an empty slot terminates lookup. All actual polynomial arithmetic is signed int64. The maximum absolute coordinate of x^k for 0<=k<=27 is 121393 (by the displayed recurrence); each polynomial counts at most 2^27 cliques. Even multiplying these bounds by 16 to allow intermediate signed additions and x/inverse-x operations is <2^63. The replay computes B[j][p] only for j+p<=27.

## Exhaustion

The code uses Agent37's 27 adjacency masks literally, checks symmetry, zero diagonal, and the designated 14-clique. For core deletions there are 14*C(13,2)=1092 bases with exterior size 13; for exterior deletions 13*C(14,2)=1183 bases with exterior size 12. Total 2275 bases. Ordered neighborhood assignments represented, counting multiplicities across bases, are 1092*4^13+1183*4^12=93,130,326,016. Lookup count is 1092*3^13+1183*3^12=2,369,695,419.

The first exhaustive run found zero hash-key matches, hence zero exact witnesses. Four partitions of the deletion index independently returned:
- 0–6: 546 bases, 870500358 queries, 492139843 occupied-slot probes, 0 key matches.
- 7–13: 546 bases, 870500358 queries, 481983332 probes, 0 key matches.
- 14–20: 637 bases, 338527917 queries, 176597770 probes, 0 key matches.
- 21–26: 546 bases, 290166786 queries, 149381182 probes, 0 key matches.

[Self-contained exact replay](../sims/golden_two_columns_agent92.cpp) (C++17, no solver dependencies). Compile with g++ -O3 -std=c++17 and run without arguments for full exhaustion. Optional arguments specify a half-open range of deleted vertex indices. The replay reimplements the exterior clique enumeration by a direct literal adjacency test. It asserts the full case and query counts and zero key matches.

The quartic factor is the minimal polynomial of i*phi over Q: its roots are ±i*phi and ±i/phi, and Q(i*phi) contains sqrt(5) and i, hence has degree four. Since clique and independence polynomials of complementary graphs agree, the factor test has the claimed interpretation.

## Next step

The first replay returned exactly 1,300,102,127 occupied-slot probes in the consolidated source. A failed two-column reconstruction is a local barrier, not a certificate against larger modifications. The same transform admits arbitrary single-column optimization, mixed core/exterior reattachment, and fixed-third-column reduction. Pursue these and more global construction search; do not recount the 93 billion represented assignments as distinct unlabeled graphs.
