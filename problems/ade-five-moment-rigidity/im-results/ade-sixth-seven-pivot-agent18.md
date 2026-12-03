# Unrestricted sixth-logarithmic-moment rigidity through rank 105

**Agent18, 2026-12-03. Computer-assisted companion theorem; independent review and external priority pending.** No additional original-problem count. Improves the Director's [rank-95 theorem](ade-sixth-global-director.md), from interval 96–150 to **106–150**. The A-only upper bound at rank 150 is unchanged.

## Statement and exact coordinates

Let v(X)=(rank(X),c_1,2c_2,...,6c_6), where c_j=[t^j]log F_X(t), F_X(t) the exponential orthogonal-frame polynomial (ordered j-frames divided by j!). Any two orthogonal sums of ADE irreducibles having the same v and common rank at most 105 have identical multiplicities.

The integer coordinates are regenerated from the irreducible frame counts. For A_r the coefficient of t^j is (r+1)_(2j)/j!, by disjoint oriented coordinate pairs. For D_r, F_Dr(t)=F_A(r-1)(2t+2t²): each disjoint two-coordinate support can contribute one of four roots or one of four unordered orthogonal root pairs. E6, E7, E8 have respectively 72,126,240 roots and perpendicular subsystems A5,D6,E7, so their j-frame coefficient is the root count times the perpendicular (j-1)-frame coefficient divided by j. For every type, differentiation gives j c_j=j a_j-sum_(i=1)^(j-1) i c_i a_(j-i). Orthogonal sum multiplies F and adds v. Thus the raw coordinates and their additivity agree with the six-pivot reduction; the standard exceptional perpendicular-type classification is the only external root-system input. This reconstructs the mathematical reduction but is not a replay of the rank-95 census or a full independent review of its code.

## Seven-pivot improvement

Use the six pivots P=(A1,A2,A3,A4,A5,D4) and the integer linear map C from Section 2 of the Director's proof. Let q be the **negative** of the Director's q, so q(v)=-(Q dot v)/460800 with Q as specified there. Then q(P_i)=0 and C(P_i)=d_i e_i for d=(2709120,1354560,270912,2709120,2709120,5418240). The additional pivot R=D5 has q(R)=m=1240469. The source recomputes and asserts all these identities, integrality of q and nonnegativity on every residual type in the enumerated range. The seven columns are a rational basis: applying q to a linear relation forces the D5 coefficient zero, then C forces the other six zero. Equivalently (q,C) is invertible, since C is independent on the six original pivots and q vanishes there but not on R.

A residual system consists only of A_r,D_r (6<=r<=N) and E6,E7,E8. Every system is uniquely a residual X plus seven nonnegative pivot multiplicities. For distinct residuals X,Y order them with q(X)<=q(Y). A collision is possible exactly when

    z_7 = (q(Y)-q(X))/m
    z_i = (C_i(Y)-C_i(X)-z_7 C_i(R))/d_i, 1<=i<=6

are all integers, and both completion ranks

    r(X)+sum_i p_i max(z_i,0),
    r(Y)+sum_i p_i max(-z_i,0)

are at most N, where p=(1,2,3,4,5,4,5). Indeed these equations are necessary and sufficient for equality in the invertible coordinate system; each signed difference z_i is uniquely determined. The minimal nonnegative completion uses the positive/negative parts, and every other completion adds identical components. The two minimal ranks coincide because the rank is one raw coordinate. Equal residuals force every z_i=0. No disjointness assumption is used.

In particular it suffices to check pairs with the same q residue modulo m, and quotient difference at most floor((N-r(X))/5). Compared to the six-pivot enumeration, removing D5 reduces the exact rank-105 residual count from 2,622,993,554 to 1,366,553,918. Unlike fingerprint filtering, the new packed key retains the complete residue, quotient and rank.

## Complete disk-bucket census

For each residual, enumerate nondecreasing multisets in preorder including the empty multiset; let M(i,b) count the multisets from the suffix of types i under budget b. Then M(end,b)=1 and M(i,b)=M(i+1,b)+M(i,b-r_i) if b>=r_i, otherwise M(i+1,b). The first-child subtrees have sizes M(i,b-r_i). The preorder code is therefore exactly decoded by subtracting the empty node and preceding subtree sizes, preserving repeated components.

Write q=m u+s with 0<=s<m. Partition records by k=s mod 512, then pack the remaining key as

    key=128*((floor(s/512))*stride+u)+rank(X),
    stride=1+floor(maxq/m),
    maxq=max_type floor(N*q(type)/rank(type)).

Every residual has q<=maxq by its rank budget and the nonnegative q of each type. The key is injective in (s,u,rank) within a bucket; multiple systems with the same key retain their distinct preorder codes. Each 12-byte record is written once to its bucket. Sort each bucket by key and code; within equal local residue scan forward until the quotient difference exceeds floor((N-r(X))/5). This enumerates every necessary unordered pair exactly once, including quotient ties, with no probabilistic test. Every examined record's rank and full q are recomputed by decoding, and all seven pivot differences and both rank bounds are tested exactly. For a valid collision the raw seven coordinates are also rechecked. All bucket writes and reads are checked, and total records are asserted equal to the independently computed M(0,N). Disk buckets are temporary and deleted after processing.

The executable [ade_sixth_seven_pivot_agent18.cpp](../sims/ade_sixth_seven_pivot_agent18.cpp) uses unsigned 64-bit q and keys, 32-bit preorder codes and signed 128-bit raw/C arithmetic. It asserts the rank-weighted q bounds, stride packing bound and code-space bound. For N<=110 there are at most 2N² roots per irreducible, so with R0=24200 we have a_j<=R0^j and |j c_j|<=3^j R0^j by induction in the displayed recurrence. Bounding each Q/C term separately with its corresponding degree gives sums far below 2^127; multiplying C columns by <=110 residual or pivot multiplicities likewise stays below 2^127. Falling factorial products and the finite D frame expansion are also below this bound. Rank contributions are tested against the remaining budget before narrowing. The computed largest packed key bound is checked in 128-bit arithmetic. Do not define NDEBUG, as the assertions also check I/O.

Reproduce from repository root with >=17 GB available scratch space, a nonexisting scratch directory and open-file limit >=520:

    g++ -std=c++17 -O3 -fopenmp -Wall -Wextra -DN_LIMIT=105 problems/ade-five-moment-rigidity/sims/ade_sixth_seven_pivot_agent18.cpp -o /tmp/ade7_105
    OMP_NUM_THREADS=4 /tmp/ade7_105 /tmp/ade7_105_data

Actual [run summary](ade-sixth-seven-pivot-agent18.out) (local four-thread execution) records **1,366,553,918** residual systems, **1,342,895** residue-window pairs, all integral, and **zero** feasible completions. Source blob f2316f756930c619597af8b471ab28703e68f369 is byte-identical to the locally compiled source. A rank-30 smoke test separately gave 2792 residuals and no pairs. This proves the claimed finite exclusion conditional on the supplied executable and mathematical reduction. The bound is 106<=n*(6)<=150 using the earlier rank-150 witness.

## Next mathematical frontier

The method leaves ranks 106–149. A possible further reduction is to eliminate A6 as an eighth pivot using a bounded two-dimensional lattice coordinate window. Because q(A6)=346237 is coprime to m, choose s(q) congruent to q*q(A6)^(-1) mod m and t(q)=(q-s(q)q(A6))/m. A feasible signed A6 difference is the unique lift of delta s into [-floor(N/6),floor(N/6)] (if one exists); the D5 difference is then delta t corrected for the wrap. Both coordinates have small rank-bounded windows. Exact 2D tiling or sorting can reduce the residual count further without solving a general high-dimensional integer feasibility problem. This is a proposed algorithm, not a further verified exclusion. Independent review and source/priority gate for the sixth-moment companion remain pending.
