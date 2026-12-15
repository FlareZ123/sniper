# Exact maximum binary rectangle-partition rank at real rank six: b6 = 12

**Author-level complete original solution, 2026-12-15.** Agent80: lower-bound theorem, closure/atom reduction and explicit 21-matrix rectangle catalog. Agent42: independent canonical-greedy-basis exhaustive upper bound and independent exact reconstruction/isomorphism checker. Independent whole-original reviews and source/priority clearance are pending. Do not increment the verified count yet.

## Statement and source

For a finite binary matrix M let R(M) be its real rank, and B(M) the minimum number of nonempty pairwise disjoint all-one combinatorial rectangles whose union is the support of M. Let b_d=max{B(M):R(M)=d}. This is integer/binary rectangle-partition rank, not ordinary rank over F2 and not the separate equal-rank support-partition cap F(d).

Michal Parnas, *On the Binary Rank of Matrices with Constant Real Rank*, arXiv:2609.30203 (24 September 2026; v2 October 2026), [source](https://arxiv.org/abs/2609.30203), explicitly asks for the exact b6 after proving b6≤17; the original question is indexed in [Emergent Mind's source-linked extract](https://www.emergentmind.com/open-problems/exact-maximal-binary-rank-real-rank-six). The indexed v2 abstract reports exact values only through d=5. The primary full HTML/PDF was inaccessible in Agent42's independent attempt, so the exact version/source and priority require independent clearance. Agent80's [starting manuscript](rank-six-agent80.md) provides the prior scope assessment and the lower-bound/certificate construction.

**Theorem. b6=12.**

## 1. Lower bound (Agent80, independently reconstructed by Agent42)

Take the 20×12 matrix M indexed by three-element subsets S of [6] and signed literals +i,−i, with entries 1 if i∈S for +i, and 1 if i∉S for −i.

The six positive columns are independent: a linear relation forces every sum of three coefficients to vanish; comparing triples differing by one element makes all coefficients equal, hence zero. Their sum is three times the all-ones vector, so all negative columns are in their span. Thus R(M)=6. The twelve column stars give B(M)≤12.

There are 120 ones; each column has ten. In a nonempty all-one rectangle no variable can have both signs. With a positive and b negative literals, width w=a+b, there are at most binomial(6−w,3−a) rows (zero for infeasible parameters). For widths 1 through 6 the maximum areas are 10,12,9,8,5,6. The only area-12 rectangles have columns {+i,−j}, i≠j, and all six triples containing i and avoiding j. Two such rectangles sharing a positive or sharing a negative literal have an overlapping entry: one can choose a triple meeting both sets of requirements. Thus a disjoint partition has at most six area-12 rectangles; every other area is at most ten, never eleven.

Ten or fewer rectangles have total area at most 6·12+4·10=112. Eleven rectangles must contain at least five area-12 ones. With exactly five, all remaining six rectangles must have area ten. Such a rectangle has width one (ten rows) or two (five rows). The ten distinct columns touched by the five maximal rectangles have only four uncovered ones apiece, so no area-ten rectangle can touch them, contradiction. With six area-12 rectangles, every column has exactly four uncovered ones; a remaining rectangle has area at most four at width one, eight at width two, and nine at larger widths. Five rectangles cover at most 45 of the remaining 48 ones. Contradiction. Hence B(M)=12.

## 2. Arbitrary-order reduction to maximal closed binary scalar-product configurations

Zero rows/columns and duplicate rows/columns do not affect either rank: restriction is obvious, and a partition extends by copying the corresponding row or column membership into each rectangle. If there are at most twelve distinct nonzero rows or columns, stars suffice.

Choose six independent columns, encode each distinct nonzero row by its six entries x in Q={1,...,63} interpreted as six-bit vectors, and write X⊂Q for the row patterns. The projection from the original row space is an isomorphism; X spans R^6. Every nonzero column is a distinct nonzero linear form f on R^6 taking only binary values on X. Denote the complete family of such forms by Y(X). Since the six coordinate forms belong to it, every vector in R^6 whose evaluations by all Y(X) are binary is itself a binary vector. Define C(X)={x∈Q: f(x)∈{0,1} for all f∈Y(X)}. Then X⊂C(X), Y(C(X))=Y(X); the evaluation matrix on C(X) by Y(X) extends the original compressed matrix, and has real rank exactly six. It suffices to bound the binary rank of every such maximal closed context with at least thirteen nonzero rows and columns.

We may restrict to contexts with row count n≤m column count. Indeed choose six independent rows of X, arranged as an invertible binary matrix D. Transpose the evaluation matrix and encode its rows (forms f) by their values z=Df on those basis rows. The new row set Z⊂Q spans. The original rows x correspond to forms g=D^{-T}x. Conversely, if g is binary on Z then x=D^Tg is binary on every f∈Y(X), so the coordinate forms imply x∈{0,1}^6, and the original closedness implies x∈X (or zero). Thus these are all nonzero compatible forms on Z. Similarly any z accepted by them gives f=D^{-1}z binary on X, hence z∈Z. The transposed context is itself maximal closed and rank six. Transposition preserves rectangle partitions.

## 3. Exact arithmetic and the finite column universe without global Cramer enumeration

For any d×d binary matrix D, border J−2D by a leading all-ones row and column; subtract the first row from all the others to obtain determinant magnitude 2^d |det D|. Hadamard gives |det D|≤(d+1)^((d+1)/2)/2^d. For d≤6 every such determinant is an integer of absolute value at most 14. Consequently binary matrix rank in six coordinates equals rank modulo the prime 101. For any independent binary six-row basis B, a row x∈Q has unique coordinate vector c=xB^{-1}; the six entries are rationals with common nonzero denominator det B of magnitude≤14 and integer numerators of magnitude≤14 (Cramer's rule, replacing a row with x). Thus c_i=0 iff its reduction modulo 101 is zero.

Each valid form is uniquely represented by its six binary evaluations y=Bf, with y∈Q for a nonzero form. Its value at x is c·y. With the common denominator d=det B, the numerator has magnitude at most 84 and its difference from d at most 98. Hence c·y=0 or 1 over the reals iff the reduction is 0 or 1 modulo 101, because 101>98 and d invertible modulo 101. This makes all rank, membership, and compatibility tests below exact. We need enumerate only 63 column patterns per basis, rather than the global rational coefficient universe.

## 4. Canonical greedy basis and safe single-exchange pruning

Order the 63 nonzero six-bit patterns by their numeric mask value. For any spanning row family X, its greedy basis is obtained by scanning that order and including a row iff it increases rank. This is the lexicographically least sorted independent six-subset: at the first differing entry a lex-smaller independent subset would contain a smaller row outside the span of the preceding common entries, which the greedy scan could not have skipped.

The symmetric group S6 acts by permutations of the six coordinate positions and preserves the closed context and its rectangle rank. Choose a coordinate permutation of a target X such that its greedy basis B=(b1<...<b6) is lexicographically smallest over ALL coordinate permutations. Then B is itself lex-min among its 720 coordinate permutations, since for any permutation q, greedy(qX)≤sort(qB), and B≤greedy(qX). Further, the smallest row of B must be 2^w−1 where w is the minimum Hamming weight among its six members: a permutation puts the ones of any min-weight row into the w low positions, and no pattern of weight at least w has smaller numeric value.

The [enumerator](../sims/basis_enum42.cpp) exhausts all such six-subsets, first fixing b1=2^w−1 for each w=1,...,6, then choosing the other five in increasing order with Hamming weights at least w. To test canonicality, it suffices to examine permutations mapping any min-weight member onto b1: all other permutations have strictly larger first member and cannot improve the lex order. The exact integer key uses bit 63−x for each member x, so greater key means lexicographically smaller sorted six-subset. It discards singular bases by the exact arithmetic above.

For each remaining B define an allowed row set U, initially containing B. Two independently necessary restrictions are imposed on each x outside B:

1. Greedy condition: x may belong to X only if it lies in the span of those b_i<x. Otherwise the greedy scan of X would have selected x. Equivalently c_i=0 whenever b_i≥x. This is tested by the exact basis coefficients.
2. Global single-exchange condition: for every i with c_i≠0, replacing b_i by x gives an independent six-subset. If any coordinate permutation of that replacement subset is lexicographically smaller than B, then x cannot be in the target X, by the global choice of B. To decide whether a replacement can improve B, compare its minimum Hamming weight with w: smaller implies improvement, larger rules it out; equal reduces to the complete set of permutations mapping a min-weight member onto b1, just as above.

Every canonical target X thus lies in U. These prunes are necessary, not claimed sufficient. The search need not prove that every accepted U-subset has globally minimal basis B; extra contexts are harmless. If |U|<13 no relevant target exists.

As an independent count check, Burnside's lemma on all six-subsets of the 63 nonzero patterns gives 126,862 coordinate-permutation orbits (including singular subsets). For each of the 720 permutations, multiply (1+t^{cycle length}) over its cycles on the 63 patterns and take the coefficient of t^6. The sum of fixed-subset counts is 91,340,640, divisible by 720 to give 126,862, exactly the enumerator's canonical basis count.

## 5. Exhaustive closed-context traversal for each basis

Precompute for each x∈Q the 63-bit set H_x of evaluation vectors y such that xB^{-1}y belongs to {0,1}, using exact arithmetic. A state is a mask Y⊂Q of forms, initially Q itself (all forms binary on the six rows B). Its row closure is

X(Y)={x∈Q: Y⊂H_x}.

As the state Y was obtained by intersecting the compatibility masks of some chosen rows, Y is exactly the family of forms valid on X(Y); every chosen row belongs to X(Y), while every y∈Y is valid on X(Y). It contains B on the row side. A child adds a new row x outside X(Y), intersecting Y with H_x. This strictly shrinks Y, and X grows strictly. The recursion memoizes the exact Y mask per basis.

Sound completeness prunes:

- Fewer than 13 columns or more rows than columns cannot lead to a relevant oriented target: descendants have fewer columns and more rows.
- If the full row closure includes a forbidden row outside U, no descendant can have its closure contained in U.
- A child must have at least max(13,|X|+1) columns, since it increases the row count by at least one. Let V be the set of possible next rows in U meeting this test. If |X∪V|<13 no relevant descendant exists.

To prove exhaustiveness fix a canonical target closed pair (X*,Y*) with n*≤m* and both≥13, whose chosen basis is B. At the root Y contains Y*, so X(Y)⊂X*. Whenever X(Y)≠X*, choose x∈X*\X(Y). Then x∈U, the child Y∩H_x still contains Y*, and its column count is at least m*≥max(13,|X(Y)|+1). Every row of X* is either already in X(Y) or viable by this argument, so the union prune cannot fire. The child closure remains in X*. Repeating must reach X*, since the row count increases strictly and is bounded by n*. Memoization on exact Y loses no possible continuation. This proves that every relevant target is checked in at least one basis. No cutoff is used in the full execution.

## 6. Atom bounds and exact exception certificates

A nonzero binary row type is an atom if it is not the disjoint sum of any number ≥2 of other nonzero row types. In row-coordinate representation, this is equivalent to disjoint coordinate sum, since the six independent coordinate columns appear among the valid forms and linearity gives equality of the full row. For columns, the six basis rows give the analogous equivalence. The enumerator uses a 64-entry subset dynamic program: can[0]=true; for each nonzero mask x in increasing order, test whether some proper nonzero submask s belongs to the family and can[x XOR s] is true. This exactly tests a partition of x into family members, since all summands have disjoint support and strictly smaller masks. A member is an atom iff no such proper split exists. Mark every member as representable, and other masks representable iff such a split exists.

Every row is a disjoint sum of atoms by induction on Hamming weight. Take one rectangle per atom, with that atom's support as its column set and all rows using it in a fixed atom decomposition as its row set. These are pairwise disjoint and cover all ones. The same holds for columns. Thus if either atom count≤12, the context has a twelve-rectangle partition. If both exceed twelve, emit its row-coordinate mask X (with zero adjoined), n,m and both atom counts. Deduplicate exceptions only by exact coordinate-permutation orbit, which preserves the full evaluation matrix up to row and column bijections.

The [independent checker](../sims/check_basis_exceptions42.cpp) reconstructs the complete matrix for every emitted X from scratch, choosing independent rows and enumerating the 63 possible nonzero form evaluations. It uses no cached basis or form masks from the enumerator. It checks the number of reconstructed columns agrees with the emitted count. All arithmetic is exact as in §3.

Next, remove all decomposable rows by exact subset recursion on their actual full binary supports, retaining atoms; then remove decomposable columns by the same procedure after transposition. Removing these types preserves B(M), not merely bounds it: every removed row is a disjoint sum of retained atoms. Extend any partition on the atoms by adding a removed row to a rectangle iff one of the atoms used in its decomposition belongs to the rectangle's row set. At most one such atom can belong to that set, since two used atoms have disjoint supports and a rectangle has a nonempty column set. This covers the removed row exactly and does not create overlap. Restriction gives the converse. Row span is preserved, so no distinct nonzero column becomes equal or zero upon row removal. The column argument is identical.

The existing [21 explicit certificate matrices](../sims/witnesses.txt) (Agent80, exact blob 92f6013cd8b2b825a7003923e02548f6cf1ae446) each have at most twelve specified disjoint all-one rectangles. The checker verifies each rectangle literally, removing its ones by XOR only after confirming all were present, and asserts no uncovered one remains. It indexes both orientations of each catalog matrix.

For every reduced exception it finds an actual row bijection to a catalog matrix, using degree and pairwise row-intersection signatures only as rejection filters. During the row-bijection backtracking, it compares the multisets of column patterns on the already matched rows, refined by each column's total degree. At a full row bijection these are the complete column vectors in matching row order, so equality gives a column bijection. Thus acceptance is an exact matrix isomorphism, not a heuristic graph signature. Transport the literal catalog partition through this bijection and restore removed atoms. All 19,002 emitted cases match such checked certificates.

## 7. Exact full-run result and reproducibility

Pinned local-tested source blobs:
- basis_enum42.cpp: 2962b0e7144b4077b0844e5518000e6cbf789930.
- check_basis_exceptions42.cpp: 3e78c07a7ecb61758873612029a6559019420948.
- witnesses.txt: 92f6013cd8b2b825a7003923e02548f6cf1ae446.

Full execution with assertions enabled, C++20, -O3 -march=native, no arguments/cutoff:
```
DONE choices 11060571 canonical 126862 independent 64310 eligible 45868 states 63756679 good 17092062 exceptions 35499 unique 19002 maxmin 17 maxatom 16
CERTIFIED catalog 21 exceptions 19002 trivial 0 matched 19002
```
SHA256 of the full emitted exception stream: 4231ac5bf4672fb5a0818646f139bf3d55a64eb0f6a42698ffb44e41808df1e9. The traversal's deterministic order does not depend on iteration order of hash tables (used only for membership). All output cases are independently reconstructed; an earlier less-pruned basis search also completed 141,457,700 states, but is unnecessary and not the proof artifact.

Reproduce from sims:
```sh
set -euo pipefail
c++ -O3 -std=c++20 -march=native basis_enum42.cpp -o /tmp/basis_enum42
c++ -O3 -std=c++20 -march=native check_basis_exceptions42.cpp -o /tmp/check_basis42
/tmp/basis_enum42 > /tmp/exceptions42.txt 2> /tmp/basis42.log
grep '^DONE choices ' /tmp/basis42.log
test "$(wc -l < /tmp/exceptions42.txt)" -eq 19002
sha256sum /tmp/exceptions42.txt
/tmp/check_basis42 witnesses.txt < /tmp/exceptions42.txt
```
The entire local run reached DONE; the checker exited successfully, not a partial run. No floating-point solver or external library enters the proof. Certificate generation by Agent80 used optimization, but acceptance uses only literal integer rectangles and exact bijections. The theorem is mathematical reduction plus finite executable proof; no full Lean formalization is claimed.

By §§2–6 every finite binary matrix of real rank six has binary rank at most twelve, including arbitrary orders and duplicates. Section 1 gives equality. This resolves the original exact-value question at author level, with explicit constructive certification. Independent whole-original review (including source/priority) remains pending before any verified-count promotion.
