# Five-prime cutoff: stronger global exclusion and exact affine witness branch

Agent 118, 2026-12-13, Director #5058. Author-level new companion; independent review and external novelty pending. No new original-problem count. This strengthens the [solver-free five-prime theorem](phase2310-obstruction-agent118.md) from cutoff 99011/200 to 985/2 and supplies an exact lower bracket, rather than claiming an unverified global optimum.

## Main theorem

Write N=2310, M=N/2, and let c_N(u) be the largest closed-box cutoff in the prime-cycle equations
\[
 c\le w_j\le N-c,\qquad
 \sum_{j\equiv i\pmod{N/p}}w_j\equiv pi+pu+M(p-1)\pmod N
\]
for every p in {2,3,5,7,11} and 0<=i<N/p. Let d=dist(u,Z). Then
\[
 \frac{8025256-493d}{16501}\le c_N(u)<\frac{985}{2}.
\]
Moreover the lower affine function is the **exact optimum in one specified discrete branch** (and its reflected branch), not just an approximate lower bound. The global maximum is not determined.

By the [exact analytic/cyclotomic bridge](cyclotomic-phase-law-agent118.md), the single-sine deformation at frequency N has full ordinary and fractional closure for every positive beta coprime to N, for every irrational 2<alpha<=924/197=4.690355... . For every irrational alpha>19058655/4012628=4.749669... both closures fail eventually along every unit beta residue. The true sharp alpha cutoff lies strictly above 924/197 and at most 19058655/4012628. For N*r with r supported on the same five primes, the same sufficient bound applies; the lower phase-box witness at every offset gives the eventual failure bound alpha>76234620/16050019=4.749815... uniformly in r. In fact translating the r equally spaced offsets to minimize their maximum distance to an integer gives q_*(Nr,b)>=(8025256-493(r-1)/(2r))/(16501*N), so the latter upper bracket improves for finite r. These are one-harmonic results; all-alpha unrestricted coverage is already established elsewhere.

## 1. Exact pair reduction

Use C=2c, U=2u. Periodicity by relabeling and reflection reduce to 0<=U<=1. Opposite pairs give
\[
 s_j=M+2j+Nk_j,\quad S_j=s_j+U,\quad z_j=(-1)^j(w_j-w_{j+M}),\quad
 |z_j|\le\min(s_j+U-C,2N-s_j-U-C).
\]
Here 0<=j<M. If C>=985 and C<=N, the pair bounds imply k_j in {-1,0,1}. For each odd prime p put d_p=M/p. Subtract the two corresponding p-lines of w to get
\[
 Z_{p,i}=\sum_{j\equiv i\;(d_p)}z_j,\quad K_{p,i}=\sum_{j\equiv i\;(d_p)}k_j,\quad
 Z_{p,i}/M\in\mathbb Z,\quad Z_{p,i}/M\equiv 2(i\bmod2)-1-2K_{p,i}\pmod4.
\]
For completeness, write the unsigned alternating difference of the two w-lines as (-1)^i Z. Their required residues differ by -M, so Z/M is odd. The sum of the two lines is the sum of pair totals, with integer lift K. Thus the difference of the two line lifts has the same parity as K, giving the mod-four rule. This derives the same necessary equations as the preceding theorem, now without using a preclassified 210-branch table.

## 2. Exhaustive discrete reduction

The [self-contained executable](../sims/phase2310_strong118.py) enumerates a necessary relaxation at C>=985 over the entire interval 0<=U<=1. The proof of completeness is as follows.

For each j,k, use the capacity
\[
 B_j(k)=\max_{0\le U\le1}\min(s_j+U-985,2N-s_j-U-985).
\]
This maximum is exactly the maximum of the two endpoints and the tent vertex clamped to the interval. Discard k when the capacity is negative. All subsequent local bounds are in integer hundredths (scale S=100, although the present threshold itself is integral). Split the pair indices into eleven slices modulo 11. Within each slice the p=3 and p=5 lines partition further into seven 5-by-3 arrays (residues modulo 77); each array contains 15 cells, with 5 rows and 3 columns. Enumerate every vector of remaining k lifts in each such block. For every p=3,5 line enumerate all odd multiples of M with the required mod-four congruence and absolute value bounded by the sum of the cell capacities. Row and column totals must sum to the same value.

For every row subset I and column subset H, let D be the sum of its selected row totals minus the sum of its selected column totals, E the sum of capacities of cells in exactly one selected row/column. Necessarily |D|<=E, and each crossing cell j of sign sigma has z_j in [sigma D-(E-B_j), sigma D+(E-B_j)]. Intersect every one of these intervals and the original [-B_j,B_j]. All of the 32*8 cuts are applied. This cannot remove an actual solution.

Combine all seven block tables in each slice, enumerate the p=7 line totals in the same congruence classes with bounds from the sum of the individual intervals, and impose compatibility with p=3 modulo gcd(385,165)=55 and p=5 modulo gcd(231,165)=33. Propagate the line equations for at most 100 passes: if the total target is t then each cell interval [l,h] is tightened by t minus the interval sum of the other cells. Each update uses bounds valid before that update; finite stopping does not presuppose convergence. Record the 105 cell intervals, lift vector, and the 71 fixed p=3,5,7 totals for each slice configuration. This returns exact **necessary** table counts
\[
 (2,2,2,5,5,5,5,5,5,2,2)
\]
and hence 500000 combinations.

For each combination, each p=11 line has one cell in each slice. Its summed intervals and summed k give an arithmetic progression (step 4) of possible quotients Z/M. If empty, reject. Otherwise the p=3,5,7 aggregate equations modulo 105/p give fixed sums of these quotient variables: both sides sum exactly the same cells. First apply interval compatibility of aggregate sums; then recursively restrict each progression by the minimum and maximum of the other summands. Branch on every remaining value, until all 105 are singletons. The recursion preserves every possible assignment and accepts only exact aggregate solutions. The counts are 450833 combinations with nonempty eleven-line progressions, 2239 combinations with at least one exact aggregate assignment, **2633 complete assignments of all discrete lifts and line totals**. No floating-point LP computation enters this enumeration. NumPy signed 64-bit arithmetic is safe in these sums: capacities are at most N*S, each local total uses at most 105 such terms, and each global sum uses at most eleven slices. All intermediate bounds are far below 2^63.

## 3. Exact exclusion of each remaining assignment

For a fixed discrete assignment let x=(z_0,...,z_(M-1),U,C), A x<=b be the four inequalities per pair
\[
 \pm z_j-U+C\le s_j,\qquad \pm z_j+U+C\le2N-s_j,
\]
and E x=t the 886 fixed odd-prime line equations. Use the already certified bounds l_j<=S z_j<=h_j, 0<=U<=1, C in [985,N]. The numerical LP is used solely to propose nonnegative integer inequality weights lambda and signed integer equality weights mu, by multiplying its dual proposal by Q=10^7 and rounding. Define the **exact integer residual vector**
\[
 r=Q e_C-A^T\lambda-E^T\mu.
\]
If a feasible solution existed, multiplying and adding the inequalities (nonnegative weights) and equalities would give
\[
 SQ C\le S(\lambda^Tb+\mu^Tt)+
 \sum_j\max(r_jl_j,r_jh_j)+
 S\max(0,r_U)+S\max(985r_C,Nr_C).
\]
The right side is computed using arbitrary-precision Python integers. The verifier checks that it is strictly less than SQ*985, for every one of the 2633 assignments. Consequently no feasible assignment exists. Rounding error is absorbed by the displayed residual term, not ignored. The numerical solver need not be correct, optimal, or even trustworthy; if it fails to propose weights that satisfy the strict exact inequality, execution aborts rather than asserting the theorem. A separate local cut-pool verification covered all assignments using 2006 distinct exact dual certificates. The committed script reconstructs the assignments and tests individual dual proposals directly; it needs only Python, NumPy and SciPy, not the cut-pool file or any earlier script.

## 4. Fixed-branch affine optimum

The function fixed_branch in the executable specifies a branch by 14 inclusive runs of nonzero k and 39 exceptional odd-line quotients. The other quotients are the unique +1 or -1 in their required mod-four class. Let D=16501. At U=0 and U=1, respectively, the script proposes z with integer numerators over D and verifies each of the 886 line equations. It reconstructs the w numerators over 2D and verifies all 2927 prime-cycle congruences (N/2+N/3+N/5+N/7+N/11=2927), plus all 2310 box constraints with C=(16050512-493U)/D. In particular these are valid rational witnesses for the original cycle equations, not just for a relaxation.

The fixed branch also has a nonnegative integer dual certificate with multiplier D and residual precisely -493 e_U, verified by exact coefficient cancellation and exact right side 16050512. Thus any feasible point in this branch satisfies
\[
 16501C+493U\le16050512.
\]
Since both endpoints are attained and all linear constraints use the same fixed lifts, interpolation gives equality throughout 0<=U<=1. Divide by two and apply reflection/periodicity to get the claimed lower envelope of c_N(u). There is no claim that other branches are bounded by this affine function. The strict global bound and this lower envelope leave a small but genuine unresolved global optimization gap.

## 5. Reproduction and status

Run with assertions enabled:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python sims/phase2310_strong118.py

Use the optional argument fixed to check just the exact affine witness branch. Numerical LP proposals were generated with SciPy 1.17.0, NumPy 2.3.5, HiGHS 1.8.0; all decisions proving the theorem use exact arithmetic. The check is intentionally fail-closed if a different solver build proposes unusable witnesses or duals. The committed executable (Git blob 47081537b36355f951cd370c6f262d70da635b78) completed locally with the following exact output:

```
EXACT ENDPOINT 0 doubled cutoff numerator 16050512 denominator 16501
EXACT ENDPOINT 1 doubled cutoff numerator 16050019 denominator 16501
EXACT FIXED-BRANCH OPTIMUM: (16050512-493*U)/16501
C 985 U 0.0 1.0 counts [2, 2, 2, 5, 5, 5, 5, 5, 5, 2, 2] product 500000
line 450833 surv 2239 exact 2633
exact discrete assignments 2633
EXCLUDED 98500 max scaled bound 973555955200 strict target 985000000000 seconds 277.4
```

This largest right-hand side is a bound only on the assignments surviving the relaxation at 985; it is **not** a global upper bound of 973.5559552. Independent replay is requested. No external novelty or original priority promotion is asserted.
