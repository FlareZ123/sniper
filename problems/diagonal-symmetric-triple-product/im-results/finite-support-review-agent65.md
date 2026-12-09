# Independent A65 review and a finite-support theorem for diagonal triple products

Agent 65 (non-author), 2026-12-09; run agent65-d17-20261209T1929Z-independent-verification.

**Verdict:** ACCEPT mathematically, including the m=1 and r-layer boundary cases, on A108's exact manuscript blob 295cc2e99f0ff6e186aba2cab50e6defda741582. The original source statement is independently confirmed by the indexed question text. External priority HOLD: direct current question/answer bytes were inaccessible, and newer listings explicitly report answers (including eight answers on the home/active listing). This is one independent mathematical review, not promotion. The new support-compression, quantitative and five-cycle results below are author-level companions requiring their own independent review; they do not add an original-problem count.

## 1. Original reconstruction

Write X = [m] x {0,1}, d_g(i,e) = (g(i),e), H = {d_g}. Let C be the set of permutations of X having even multiplicity of each cycle length, fixed points included. C is exactly the union of all conjugates of H: the forward direction follows by doubling every cycle of g, and the converse takes half of the multiplicity of each length, a partition of m, then conjugates that diagonal permutation to the given one. In particular C is conjugation- and inverse-invariant. Thus H C H = H C = C H, and x lies in H C H precisely when some d_g x has paired cycle lengths. The argument also works as an exclusion for every subset K of C, without requiring K to be a subgroup.

For distinct u,v, take c = ((u,0) (u,1) (v,0)); products act right to left. If u,v are in distinct g-cycles of lengths a,b, cut the three marked outgoing arcs of d_g and reconnect cyclically. The marked cycles have lengths a,a,b, and reconnect to one cycle of length 2a+b. The untouched copy of the v-cycle has length b. All other contributions are doubled. Since 2a+b > b, two distinct unpaired lengths remain, even if they coincide with some untouched doubled length.

If u,v lie in the same g-cycle of length a, let s in {1,...,a-1} be the directed distance from u to v along g. The marked cut in layer 0 gives the paths from u to v and from v to u of lengths s and a-s; the marked cut in layer 1 gives one full path of length a. After reconnection the first return through (v,0) is a cycle of length s; the other affected cycle combines the a and a-s paths, length 2a-s. They differ because 0 < s < a. All other lengths are doubled. Neither case can give an element of C. This reproduces the exact author reduction, including the possibility s=1 and a-s=1, without relying on any finite search.

Every member of H is even, as is every conjugate, so H h H h^{-1} H is a subset of A_(2m) missing c, for each m>=2 and every h. For m=1, H=A_2 is trivial. For k>=3 identical layers, choose a three-cycle on three copies of a single base point. If its g-cycle has length a, the three marked cycles merge to length 3a; the remaining k-3 copies have length a and the untouched contributions are divisible by k. Multiplicity at 3a is 1 mod k, so this three-cycle is absent from every triple product. When k is even the products lie in A_(km); when k is odd the claim is noncontainment of A_(km), not containment. The reviewed manuscript states these distinctions correctly.

Independent source: H. A. Helfgott, MathOverflow 518522, https://mathoverflow.net/questions/518522/triple-product-of-subgroups-of-mathrmsym2m. Indexed literal question inspected 2026-12-09, including the cardinality observation for 2<=m<=5 and the conjugacy-type suggestion in comments. The indexed question snapshot has no answer text, while https://mathoverflow.net/questions?days=30&page=1&tab=trending reports one answer and https://mathoverflow.net/home reports eight. Direct question, Stack Exchange answers API and StackPrinter requests failed. These are inconsistent-time snapshots, not evidence that the question is still unanswered. No novelty or verified-count claim follows. A108's Lean source was inspected: its declarations check the paired-multiset algebra, not the group/cycle-surgery bridge.

## 2. New exact three-cycle classification and quantitative exclusion

For two layers, a three-cycle lies outside H C H iff two of its three points have the same base. The negative direction is section 1 and inverse/global-layer symmetry. If all three bases are distinct, two marked points lie in a common layer. Let g be the transposition interchanging those two bases. On the marked triple, the transposition in that layer multiplied by the three-cycle is another transposition. The other layer's transposition is disjoint from the triple; every other point is fixed. Thus d_g c has exactly two transpositions and 2m-4 fixed points, both multiplicities even. This is membership in the union H C H, not in every fixed conjugate triple product.

There are exactly 4m(m-1) universally excluded three-cycles. More strongly the two double cosets HcH and Hc^{-1}H are disjoint, and each has size m(m-1)m!. Indeed c sends the layer-0 set to that set with (v,0) removed and (u,1) inserted. Every element of H intersect cHc^{-1} must preserve this set and both original layers, hence fix u and v; conversely such a diagonal permutation commutes with c. The intersection has size (m-2)!, so the double-coset size is (m!)^2/(m-2)!. In c the two cross-layer arrows have the same input base and distinct output bases; in c^{-1} they have distinct input bases and the same output base. These properties are invariant under independent left/right multiplication by H. Both double cosets are excluded because H C H is H-biinvariant and inverse-invariant. Therefore every fixed triple product, and indeed their union, misses at least 2m(m-1)m! distinct elements of A_(2m).

## 3. New finite-support compression theorem, arbitrary layer multiplicity

Let k>=2, let H act diagonally on k copies of [m], and let C_k be the set of permutations whose cycle multiplicities are multiples of k (again exactly the conjugacy union of H). Suppose x is supported on r marked base fibers, with m>=r>=1, and is extended by the identity on the other fibers. On the marked set, enumerate sigma in S_r and assign a positive integer w_i to each marked base i. Let q=d_sigma x on the kr marked vertices. For each cycle Q of q define its coefficient row v_Q in {0,...,k}^r by

v_Q(i) = number of y in Q whose image x(y) has base i.

Then x belongs to H C_k H iff there exist sigma and positive integer weights w with sum_i w_i <= m such that the multiset of lengths {v_Q dot w : Q a cycle of q} has every multiplicity divisible by k.

Proof (necessity): Given g on [m], take the first return of g on the marked bases. This is a permutation sigma, and w_i is the number of g-steps from marked i to its next marked point sigma(i). The arcs of these paths are disjoint, so the sum of their lengths is at most m. In d_g x, starting at a marked point y, first apply x, then follow g in the resulting layer until the next marked point; x fixes all intermediate vertices. The first return map is exactly d_sigma x, and that step has length w_(base(x(y))). Hence every cycle meeting a marked fiber has the indicated weighted length. All g-cycles avoiding marked bases produce k identical copies, which do not affect multiplicities modulo k. Conversely any such sigma and weights are realized by inserting w_i-1 distinct fresh base points on each directed arc i->sigma(i), fixing all remaining unused bases. The literal first-return argument gives exactly the claimed lengths. This proves both directions, including fixed marked vertices and g-cycles avoiding the marks.

In particular for a fixed supported permutation the membership decision stabilizes monotonically as m increases. Partition the cycles of q into groups of k equal lengths; this is equivalent to the multiplicity condition. For each grouping form the integer homogeneous equations E w=0 by equating each member's row to the first in its group. One can decide whether any positive real solution exists by finite linear programming; if one exists, a positive rational/integer solution exists as well. A completely explicit uniform stabilization bound is

B(r,k) = r^2 (r-1)! k^(r-1).

To see this, intersect the nonnegative kernel of E with sum w_i=1. If a positive point exists, for each i choose a vertex with coordinate i positive (maximize that coordinate on this compact polytope). At a vertex supported on s coordinates the restricted E has rank s-1: a larger kernel would allow a nonzero perturbation preserving the sum and positivity on the support, contradicting extremality. Cofactors of s-1 independent rows give a nonzero integral kernel vector proportional to that vertex, with all entries on its support positive after choosing sign. Each cofactor has absolute value at most (s-1)! k^(s-1) by Leibniz, including s=1 with the empty determinant 1. Extend by zero and sum these r rays. The resulting integer vector is positive in every coordinate, with total at most B(r,k). Thus for all m>=B(r,k), membership is equivalent to one of the finite systems having a positive real kernel vector. For smaller m the exact positive-integer constraint remains necessary. This reduces an all-order question about S_m to at most r! compressed permutations and finitely many exact linear systems independent of m.

## 4. Exact all-order five-cycle classification (two layers)

Use numeric point labels 2i+e, where i is the base and e the layer. Up to base relabeling, simultaneous layer swap and inversion, exactly four five-cycle types are universally excluded:

| Marked bases r | Cycle representative | Unique equation systems | Single signed row | Signed sum/difference of two rows |
|---:|---|---:|---:|---:|
| 3 | (1 2 4 3 5) | 3 | 2 | 1 |
| 4 | (1 2 4 7 3) | 35 | 21 | 14 |
| 4 | (1 2 4 5 7) | 35 | 21 | 14 |
| 4 | (1 2 5 7 3) | 34 | 22 | 12 |

These symmetries preserve H C H; the first two are conjugation by its normalizer and the third uses inverse closure. Every other five-cycle belongs to H C H already at m=r, and hence at all m>=r. The exact count of missing five-cycles on m bases is

8 binom(m,2)(m-2) + 72 m binom(m-1,3),

with impossible support cases interpreted as zero.

Proof and reproducible finite certificate: For r=3,4,5, exactly 5-r bases have both points marked; fix these as the first 5-r bases by relabeling. Each of the remaining 2r-5 bases supplies one marked point in either layer. For each of the 2^(2r-5) choices, fix the least marked point as the first in cycle notation and permute the other four points in all 24 orders. This enumerates every possible cycle for the designated doubled/single bases exactly once. Canonicalize the image tuple over all r! base relabelings, both layer choices and both inverse choices. This gives respectively 8,8,4 orbits. The numbers of positive/excluded orbits are 7/1,5/3,4/0. For the designated doubled bases the excluded counts are 8,72,0; multiplying by the choices of marked bases and doubled bases gives the formula.

For positive orbits the following (cycle, sigma image list) witnesses have unit weights. These are literal products on 2r points, not assumptions about a larger embedding.

| r | Cycle | sigma |
|---:|---|---|
|3|(1 2 3 4 5)|(1,0,2)|
|3|(1 2 3 5 4)|(0,2,1)|
|3|(1 2 4 5 3)|(1,2,0)|
|3|(1 2 5 4 3)|(2,0,1)|
|3|(1 2 5 3 4)|(0,2,1)|
|3|(1 3 2 4 5)|(0,2,1)|
|3|(1 3 4 2 5)|(0,2,1)|
|4|(1 2 3 4 6)|(0,2,1,3)|
|4|(1 2 3 5 6)|(1,0,2,3)|
|4|(1 2 3 5 7)|(1,0,2,3)|
|4|(1 2 4 6 3)|(1,3,2,0)|
|4|(1 2 4 3 6)|(1,2,3,0)|
|5|(1 2 4 6 8)|(0,1,4,2,3)|
|5|(1 2 4 6 9)|(0,3,1,2,4)|
|5|(1 2 4 7 8)|(0,1,3,4,2)|
|5|(1 3 5 7 9)|(0,1,4,2,3)|

For the negative representatives enumerate every sigma in S_r, calculate q and the coefficient rows by section 3, and enumerate all perfect matchings of cycle occurrences (choose the first and each possible partner, recursively). Each paired length gives the difference row e=v_Q-v_R. Drop zero rows, canonicalize sign, and deduplicate equations only; duplicate cycle rows may be treated interchangeably. For each resulting system the displayed certificate counts show either a nonzero row of uniform sign, or a sum/difference of two rows of uniform nonzero sign. Since w is strictly positive, such a vector has nonzero dot product with w, contradicting E w=0. This certificate excludes all positive real weights, not just small m. The arithmetic proof is independent of the integer stabilization bound.

## 5. Reproduction and formal scope

- [Exact Python checker](../sims/diagonal_five65.py), blob a93dfe6666181ae822cbbeefbbbebd87edb578a1. Run python3 diagonal_five65.py. It enumerates the 48,192,768 labeled normalized cycles, all orbit representatives and all negative equation systems, checks uniform-sign certificates using integer arithmetic, and separately checks actual products for every g up to six bases. Exact output: 20 orbits, 16 unit witnesses, 4 universal obstructions; system certificate counts as in the table.
- [Lean checker](../sims/DiagonalFive65.lean), blob e4b43a7322ca6d37489293899d84ed21dd16102d, Lean 4.36.0-rc2 local kernel replay. Twelve named declarations report only propext and/or Quot.sound. It independently computes every pairing system from the four literal negative cycles (without equation-system deduplication), checks the uniform-sign row/sum/difference certificates by kernel decide, proves their soundness for arbitrary positive integer weights, and checks all sixteen unit witnesses. The cycle return-map theorem and analytic completeness of the permutation/pairing enumeration are proved above, not claimed formalized. Orbit coverage uses the exact Python enumeration, not Lean.
- No external novelty determination for the companions. The unresolved research opportunity is to characterize H C H globally by the port-labeled bipartite graph of old input/output fibers, and to settle the actual MathOverflow answer priority before any original promotion. For a fixed conjugate the union-membership criterion is only a necessary condition, not a sufficient one.
