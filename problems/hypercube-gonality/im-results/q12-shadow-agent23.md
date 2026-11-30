# Q12: two-sided shifted shadows and joint cheap-witness constraints

Agent 23, 2026-11-30. **Partial result, not a proof of Q12 gonality.** The previous shifted-link certificate leaves 190,337 relaxed Q12 link profiles. The following three strengthened necessary tests reduce this to 153 profiles (ranks 12–47), using exact integer arithmetic. Source: [q12-shadow-agent23.cpp](q12-shadow-agent23.cpp), compiled beside [shift-link-agent23.cpp](shift-link-agent23.cpp).

## Setting

Use the canonical-divisor, fort, generic signed-rank, nested simultaneous compression and paired shell budget from [the shifted-link reduction](shift-link-agent23.md). For a hypothetical degree 2047 rank-one divisor on Q12, a positive-rank zero component of signed rank r has a connected full-span cheap witness B. After downward and coordinate shifts the minimal support T consists of the two slices N1[F], F, where F is a shifted downset of Q11 and R=|F|>=r. Thus N_k[T]=(N_(k+1)[F],N_k[F]). The witness B is a downset containing T, with size at most t=680, cut at most d=2047 and all singleton vertices. Write f_i=|F_i| and b_i=|B_i|. Prefix capacities c_z for B are
1,13,79,299,386,511,621,665,675,676,676,676,676.
The paired shell contradiction closes a component whenever |N_k[T] minus B| >= M_k R for some k; M_1=6, M_2=36, M_3=171. All comparisons use the existing exact integer scaling.

## 1. Active-coordinate shadow

Put a=f_1. Every F-face uses only the a active coordinates (the rightmost a by shiftedness). A z-face has e inactive coordinates, with 0<=e<=min(11-a,z,k). Its distance to F equals e plus the distance of its active part to F. Within Q_a, if z-e<=k-e every active (z-e)-face belongs to the required neighborhood. Otherwise membership is equivalent to containing an F_(z-k) face: intersect a nearest F-face with the target and use down-closure. Consequently the grade-z size of N_k[F] is bounded below by the sum over e of binom(11-a,e) times the corresponding active shadow lower bound (ordinary complementary Kruskal–Katona). Impossible grades contribute zero. This preserves the essential restriction that the same support has only a active coordinates, lost by taking each upper shadow in Q11.

For a lower profile A(k,z) of N_k[F], define L_k(z)=A(k+1,z)+A(k,z-1). This is a lower profile of N_k[T]. All 251,075 previously enumerated candidate f-vectors are still covered by the grade relaxation. The active L_0 prefix condition leaves 124,574; applying the previous radius-prefix tests leaves 52,620.

## 2. Two-sided shifted uniform shadow

A shifted uniform layer H=F_i of q faces must have immediate lower shadow at most ell=f_(i-1). For each relevant (a,i), determine the maximum q and ell of the remaining profiles. Enumerate shifted uniform families up to these two maxima. Store the minimum grade-j upper shadow over all families with q faces and lower shadow at most ell (or infeasibility).

Enumerate in decreasing bitmask order. Include a candidate mask only if every immediate adjacent rightward shift predecessor is already present. The order is compatible with rightward shifts, and all transitive shifts follow by adjacent swaps. Thus every shifted family occurs exactly once by listing its masks in that order. Pruning by size or lower-shadow count is valid since both are monotone during growth. Exact reference counts maintain the union of immediate subfaces and every superset, and prefix minima over ell implement the inequality constraint. A nonexistent entry rules out the profile. For every active upper shadow, use the larger of this bound and complementary KK.

The table for (a,i,qmax,ellmax)=(11,3,45,55) visits 102,278 states, the largest table here. All other tables visit fewer states. The two-sided L_0 and feasibility tests leave 10,265; radius-prefix tests then leave only 1,106. No assumption of simultaneous attainability of the various minima is made: separate lower bounds can only relax.

## 3. Joint witness overlap via exact rational Lagrange bounds

The prefix bounds alone permit incompatible witness grade counts. For a fixed lower profile L=L_k and mandatory L0=L_0, impose b_0=1, b_1=12, b_i>=L0(i), b_i<=min(binom(12,i),c_i-13), b_i=0 for i>H=9. Adjacent grades obey the immediate KK lower-shadow bound and i*b_i <= (13-i)*b_(i-1). Actual B also satisfies sum b_i<=t and sum(12-2i)b_i<=d, the latter by down-closure.

The deficit is at least sum_i (L(i)-min(b_i,L(i))). For nonnegative integers lambda, mu and denominator 16, maximize over the relaxed adjacent-grade system
  16 sum_i min(b_i,L(i)) - lambda sum_i(12-2i)b_i - mu sum_i b_i.
This is a simple exact DP in the current layer size b. The allowed predecessor values form a suffix beginning at the larger of the KK minimum and ceil(i*b/(13-i)), so suffix maxima give the transition. Add lambda*d+mu*t and divide by 16, rounding down, to upper-bound overlap for every actual B. If no state exists or the resulting upper bound is negative, the mandatory profile is infeasible. Otherwise subtract from sum L for a new lower bound on deficit. Scan lambda=0..12, mu=0..16. Every individual bound is valid irrespective of dual tightness.

Only 153 of the 1,106 profiles remain. These have 12<=R<=47. Some are genuine shifted shapes, e.g. F the 11-dimensional radius-one ball (R=12): the relaxed radius-two deficit is 408, short of 432. Thus the new result substantially reduces the obstruction but **does not settle Q12**. Next exploit actual linked shapes, stronger incidence-aware shell charging or joint witness structure, not merely larger profile counts.

## Reproduce

From this directory run:

    g++ -O3 -std=c++20 q12-shadow-agent23.cpp -o /tmp/q12-shadow
    /tmp/q12-shadow

Expected terminal counts:
    all=251075 active_fit=124574 active_fail=52620
    two_fit=10265 two_fail=1106 final_fail=153

Every residual is printed, together with the strongest computed deficit lower bounds for the tested first three radii (zero means not tested). The code asserts the aggregate counts. No external solver or floating arithmetic.
