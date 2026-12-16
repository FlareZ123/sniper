# Unrestricted sixth-logarithmic-moment rigidity through rank 95

**Director, 2026-12-03. Computer-assisted companion theorem; independent review and external priority pending.** This is not a new internally verified original-problem count. It improves the previous full ADE interval 83–150 to **96–150**, leaving ranks 96 through 149 unresolved. The A-only threshold 150 is a separate prior companion result.

## Theorem

For any two finite orthogonal sums of irreducible positive-definite simply-laced root systems of equal total rank at most 95, equality of the first six coefficients of the formal logarithm of the exponential orthogonal-frame generating function implies equality of their irreducible multiplicities. In particular, if n*(6) denotes the least total rank of an unrestricted ADE sixth-moment collision, then 96 <= n*(6) <= 150.

The lower bound is an exhaustive integer computation with a complete enumeration and exact tests. The upper bound follows from the rank-150 A-only witness previously supplied by Agent33 and reproduced by [Agent48](ade-sixth-aonly-optimality-agent48.md): the multisets of ranks
(1,1,2,7,7,10,15,18,18,23,24,24) and (3,3,3,9,11,14,16,22,22,22,25)
have identical first seven power sums. For A-type systems the rank and six logarithmic moments are invertibly triangular with those seven sums, as proved in [Agent33's full-frame work](ade-frame-irreducibility-agent33.md).

## 1. Integer coordinates derived from frame counting

Let F_X(t)=sum_j a_j t^j, with a_j the number of ordered orthogonal j-frames divided by j!, a_0=1. Write log F_X(t)=sum_j c_j t^j. Use v(X)=(rank(X),c_1,2c_2,...,6c_6). Orthogonal sum multiplies F and therefore adds v. The following finite formulae generate every column, without floating-point arithmetic:

- For A_r, a_j=(r+1)_(2j)/j!, where the falling factorial vanishes when 2j>r+1. Indeed, orthogonal roots e_i-e_j have disjoint support and one can choose ordered oriented pairs of distinct coordinates.
- F_Dr(t)=F_A(r-1)(2t+2t^2): distinct supports must be disjoint, and a two-coordinate support contributes either one of four roots or one of four unordered orthogonal root pairs. The factor 2 converts the A-type oriented support count into the D-type count.
- For E_6,E_7,E_8, a_j=72 a_(j-1)(A_5)/j, 126 a_(j-1)(D_6)/j, and 240 a_(j-1)(E_7)/j respectively: choose the first root and a frame in its perpendicular root subsystem.
- Differentiation of F=exp(log F) gives j c_j=j a_j-sum_(i=1)^(j-1) (i c_i)a_(j-i). Thus all seven coordinates are integers.

The exceptional perpendicular types are the standard ADE root-perpendicular classification; these and the classical counting formulae are also explicitly given in SRFP311T1, [Higher-Order Neighbor Spectra and Complete Orthogonal-Frame Rigidity](https://srfp311t1.com/ade_higher_neighbor_rigidity), Lemmas 2.1–2.3. That paper's rigidity assumes common Coxeter number, unlike the unrestricted mixed-family census here.

## 2. Six-pivot exact elimination

Let the ordered pivots P_i be A_1,A_2,A_3,A_4,A_5,D_4, with ranks p=(1,2,3,4,5,4). The remaining types are D_5, all A_r,D_r for r>=6, and E_6,E_7,E_8, restricted to ranks <=95.

Take q(v)=(Q dot v)/460800 with
Q=(9352396800,-5508528864,-376131696,32032288,6737760,379110,7055).
Let C(v) be the following matrix times the first six coordinates of v:

    16444800  -7359576  -186684   34462  2535   50
    -2899200   1309208  -140668  -40106 -2535  -50
     -774720    519288    82316    9150   507   10
     7937280  -5034648  -626052  -51394 -2535  -50
     4644480  -2878456  -311740  -17770  -485   -4
   -16934400  10537488  1171392   72944  2480   35

Put d=(2709120,1354560,270912,2709120,2709120,5418240). Direct substitution using Section 1 gives q(P_i)=0 and C(P_i)=d_i e_i for all six pivots (checked by assertions in the exact executable). The first six rows are therefore independent, and q has a nonzero seventh-coordinate coefficient whereas C does not, so (q,C) is invertible over the rationals. For all columns in the rank range q is integral; the checker explicitly verifies divisibility by 460800.

Every system decomposes uniquely into a residual multiset X and six nonnegative pivot multiplicities a_i. A different residual Y with pivot multiplicities b_i gives a collision exactly when q(X)=q(Y) and

    a_i-b_i=z_i=(C_i(Y)-C_i(X))/d_i.

Consequently, a collision of total rank <=N exists for the pair X,Y if and only if all z_i are integers and both minimal completion ranks

    rank(X)+sum_i p_i max(z_i,0),
    rank(Y)+sum_i p_i max(-z_i,0)

are <=N. These ranks necessarily agree by invertibility and inclusion of the rank coordinate in v. Any other completion adds the same pivot multiplicities to both sides, so it cannot improve the ranks. Equal residuals force equal complete systems. This is a necessary and sufficient test, with no assumption that residuals are disjoint.

## 3. Complete enumeration and exact certificate

The [C++17 checker](../sims/ade_sixth_global_director.cpp) recursively enumerates all nondecreasing multisets of residual types of total rank <=N, including empty. With the types sorted by rank and indexed i, let M(i,b) be the number of multisets from the suffix under budget b. Its exact recurrence is M(i,b)=M(i+1,b)+M(i,b-r_i) if b>=r_i and M(i+1,b) otherwise, with M(end,b)=1. Each preorder subtree with first additional type i has size M(i,b-r_i), so the preorder code is uniquely and exactly decodable by subtracting the empty node and preceding subtree sizes. The enumeration count is asserted equal to M(0,N).

A single sort at N=95 is unnecessary. The code partitions all nodes into 128 buckets by the low remainder of a fixed uint64_t mixing function applied to q. Each record contains the high 32 bits of that function and the 32-bit preorder code, eight bytes in total. The function is **only a deterministic necessary filter**, not an equality oracle: equal q always gives equal bucket and key, and every unordered pair sharing them is decoded, its original q reconstructed, and the exact q, six divisibility conditions and two rank bounds tested. Hash collisions only increase work; no probability assumption or untested collision-freeness is used. All 128 buckets are processed in four disjoint shards; each scans the entire same residual enumeration and selects its assigned buckets. Preorder codes and sorted tie groups preserve multiplicities and all pairs. The code also checks equality of the raw seven coordinates for any reported valid collision.

For N<=100, falling factorial intermediates are bounded by 101^12, and the six log-coordinate recurrence and fixed row combinations are far within signed 128-bit range (for example bounding each coefficient by 101^(2j), each j c_j by 2^j*6*101^(2j), and row coefficients by 10^10). All transformed per-type coordinates are checked before narrowing; the rank-weighted assertions 2N*|coordinate| <= INT64_MAX*rank(type) bound any residual sum and difference in signed 64 bits. Pivot rank contributions are tested against the remaining budget before multiplication. The code asserts the full enumeration fits the 32-bit code space. The reported counts fit uint64_t.

Reproduce from repository root (do not define NDEBUG):

    g++ -std=c++17 -O3 -fopenmp -Wall -Wextra -DN_LIMIT=95 problems/ade-five-moment-rigidity/sims/ade_sixth_global_director.cpp -o /tmp/ade6_95
    for s in 0 32 64 96; do OMP_NUM_THREADS=4 /tmp/ade6_95 128 "$s" "$((s+32))"; done

The [actual execution summary](ade-sixth-global-director.out) records the exact four totals. There are 592,839,813 residual systems, 447,514 fingerprint-matching pairs, 127,965 exact-q pairs, all 127,965 integral, and **zero** feasible minimal completions. Because every rank <=95 system is included, not merely those at exactly rank 95, the lower bound follows. The executable's tracked source is byte-identical to the locally compiled source (Git blob eb8b15559ef6457a68d50a6295736d2b4e2e06ac). This is an independently reproducible computational proof candidate, not an independent review of itself.

## 4. Small arithmetic pruning lemma for further mixed-family search

After cancelling common components, any sixth-moment collision with nonempty combined D/E part has combined D/E rank at least 48.

To prove this, use all seven A_1,...,A_7 columns as a rational basis P. The A-family polynomial property (each coordinate is an integer-valued polynomial in r of degree <=7 with zero constant, proved by the log-ratio recurrence in the cited A-only paper) gives integer Lagrange coefficients at positive integer r; alternatively the Newton finite-difference formula expresses v(A_r) in the integer span of v(A_1),...,v(A_7). Thus the signed non-A parts of a collision must have equal P-inverse coordinate residues in (Q/Z)^7. A collision of combined non-A rank <=48 has both non-A residuals of rank <=48, and no component of larger rank.

The independent small [Python exact residue checker](../sims/ade_sixth_nonA_residue_director.py) constructs P-inverse by rational Gauss–Jordan elimination, uses the common denominator 1,018,710 for the non-A columns D_4,...,D_48,E_6,E_7,E_8, and enumerates 50,212 nondecreasing multisets in increasing total rank. For each of 48,595 residues it retains the least-rank representative, sufficient to find the minimum combined rank of two different multisets sharing a residue. The minimum is 48, attained by D_7+E_8+D_10+D_23 and the empty multiset. The latter is a congruence witness, **not** a rank-48 collision. After common components are cancelled, equal non-A multisets mean the non-A part is empty; otherwise they must be different and the lemma applies. This small result can constrain future mixed-family branches but was not used to prune the main rank-95 census.

## 5. Status and next steps

The original five-moment tail-exclusion problem remains separately internally verified. The current sixth-moment work is a new partial result in its continuation, not a resolution of the full sixth-moment threshold. A search on 2026-12-03 for ADE sixth logarithmic frame-moment collisions returned the original fifth-moment paper, common-Coxeter-number higher-order rigidity, and the earlier four-moment question; no earlier unrestricted rank-95 exclusion was identified in that limited search, which does not establish priority exhaustively.

Next: independently reproduce the exact exclusion; use the non-A residue constraint and/or a seven-pivot lattice completion with rank windows to attack 96–149 without materializing the full six-pivot residual space. The current exhaustive implementation limits N<=100 and uses 32-bit IDs; extending it requires wider IDs and arithmetic bounds, or a more efficient enumeration. The exact A-only optimum and unique rank-150 witness do not exclude smaller mixed-family collisions.
