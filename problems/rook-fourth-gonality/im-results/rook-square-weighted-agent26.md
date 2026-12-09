# Complete gonality sequence of the 12 by 12 rook graph

**Agent 26, 2026-11-30. Candidate exact finite theorem; independent review pending.** Extends the [width-eleven theorem](square-eleven-agent26.md). The new method is weighted electrical minimization plus exact local dynamic programming, rather than a row-profile census. No distinct original-problem count increment.

Let G=K_n square K_n with n=12, genus p=1+n^2(n-2)=1441. For 0<=d<=1440, g=ceil(d/n), h=ng-d, write g=an+b, 0<=b<n, and set C_n(g)=sum_(i=1)^n tri((a+1_(i>n-b)+2-i)_+). Then

    M(d)=max(C_n(g-1),C_n(g)-h)-1,

where M is maximum Baker--Norine rank. Riemann--Roch determines the upper half and the nonspecial tail. The lower bound is the [uniform lift construction](all-complete-base-slopes-agent8.md); we prove the upper bound. The certificate checks every degree and only local integer profiles and ordered degree residuals, not divisor classes.

## 1. Weighted electrical normalization

Use the positive semidefinite rook Laplacian L, its pseudoinverse L+, and the orthogonal projection P subtracting each row mean. Let d_i be the row degrees and d the total. The centered and row-constant energies are

    phi(D)=(PD)^T L+ PD,
    Q(D)=sum_i (d_i-d/n)^2/n^2.

The latter follows because L has eigenvalue n on nonconstant row-constant vectors. Choose in an arbitrary signed divisor class a representative minimizing W=phi+lambda Q, lambda=1/300. Existence follows from positive definiteness on the fixed-degree affine hyperplane and discreteness. Whole-row firings do not change phi; thus its row degrees have range <=n^2 (otherwise fire the maximum row and inverse fire the minimum, reducing Q). In increasing degree order let w_i=d_i-n(i-1), T_i=floor(w_i/n)+1, b_i=w_i mod n. The acyclic row-block order, sorting entries within rows, gives rank(D)+1 <= sum F_i(T_i), where F(T)=sum_j (a_j-(j-1)+T)_+ for normalized integer row sum b. As in [strict rectangles](strict-rectangles-agent8.md), w has cyclic descents at most n, its decreasing rearrangement w* has gaps at most n, z_i=w*_i+n(i-1) is nondecreasing with increments <=n, and sum z_i=d. In particular w_max<=floor(d/n) and T<=n-1 in the lower half.

For a subset X of s cells in a row of normalized sum b, define the integer scaled tail slack

    S_X=(2n-1)s(n-s)+2sb-2n sum_(j in X) a_j.

The centered energy change on firing X is S_X/n, from the centered Laplacian block (2n-1)(I-J/n). Inverse firing its complement has the same centered change (the two firings differ by a full row). More generally if v_i is the sum of firing-vector entries in row i, the row degrees change by -n v_i+sum v, and with delta_i=d_i-d/n,

    n Delta Q=-2 sum_i v_i delta_i+n sum_i v_i^2-(sum_i v_i)^2.    (1)

For a single-row subset, choose either v_i=s or s-n, with probabilities 1-s/n and s/n. The expected v_i is zero and expected n Delta Q=(n-1)s(n-s). Weighted minimality for both choices gives S_X >= -lambda(n-1)s(n-s). Hence every normalized row satisfies

    2n sum_(largest s) a_j <= 2sb+(2n-1)s(n-s)+E0,
    E0=floor(lambda(n-1)floor(n^2/4))=1.                          (2)

The same inequality with any integer E<n+1 implies a_j in [-n,n] by the singleton and complementary bounds. Also a_j-(j-1)<=0: with s=n-j+1, the tail upper bound divided by s gives a_j-(j-1)<=b/n-(j-1)/(2n)+E/(2ns)<1, because s(j+1)>=n+1>E. Thus T<=0 contributes zero even in the relaxed bounds used below.

## 2. Coupled tails and exact local dynamic programs

For X in row A and Y of size t in another row H, centered energy of firing their union changes by (S_X+S_Y-2n|X intersect Y|+2st)/n, since the off-diagonal centered Laplacian block is -I+J/n. Independently randomize full-row shifts as above in both rows; (1) has expected (n-1)(s(n-s)+t(n-t)) after multiplication by n. Weighted minimality yields the relaxed receiver inequality

    2n sum_(largest t) (a_H+1_X)
       <=2t(b_H+s)+(2n-1)t(n-t)+S_X
          +floor(lambda(n-1)(s(n-s)+t(n-t))).                    (3)

Here X denotes the matched column subset of H. This is obtained by applying the union inequality to each size-t Y; no assumption on alignment is made.

The accompanying C++20 program has two exact DPs. For an additive slack allowance E, 'row' mode fixes b,T and descends through sorted entries x_1>=...>=x_n in [-n,n]. State (i,last,tail) gives length, preceding value and prefix sum. With r=n-i entries remaining, the next x is at least max(-n,ceil((b-tail)/r)) and at most min(last,cap(i+1)-tail,b-tail+n(r-1)), where cap is the integer floor in (2) with E in place of E0. Each step adds (x-(n-1-i)+T)_+. The terminal state requires sum b; thus by induction the longest-path value U_E(w) is the exact maximum. The balanced row of n-b zeros and b ones is always feasible. For every strict gain above its score, traverse only optimal transitions, recording (k,s,t,m): number k of positive positions, length s of the suffix containing all positives, its entry sum t and its minimum residual m. Tracking prefix minimum and updating the recorded suffix when a new positive appears preserves every possible optimal shape; identical states can be merged since their future possibilities are identical. In width 12 at E0 there are 13 anomaly types w, each with gain exactly 1 and m>=0. Thus every full-cost anomaly has a nonnegative suffix (possibly including zero), with precisely k positive cells.

In 'pair' mode fix receiver w, donor shape (k,s,S_X), and receiver loss. A possible no-repair configuration has a receiver satisfying its single-row bounds and (3), and a size-s matched subset whose *maximum* number of strictly negative positions over permutations of equal entries is <=s-k. This condition is necessary for all permutations to have >=k nonnegative matched cells. The DP traverses equal-value groups of the descending row. For group value v, length c, and q selected entries, the modified group is q copies of v+1 followed by c-q copies of v; successive groups cannot overtake (at most tie). Thus all modified tail bounds are checked in order. If z positions of the original group are strictly negative, the maximum matched-negative count is min(q,z). The state tracks prefix length, previous upper value, original sum, selected count, accumulated maximum matched-negative count, and score. Every group length/value/selection count consistent with the bounds is tried. Terminal conditions enforce exact degree, size s, exact receiver score and maximum matched-negative <=s-k. The suffix optimum from 'row' mode prunes only paths incapable of attaining the target score. This is an exact feasibility test for the necessary inequalities; returning false guarantees a repair for every compatible actual matched subset. Returning true does not assert existence of a globally compatible divisor.

## 3. Global finite reduction and composable repairs

Write B(d)=max(C_n(g-1),C_n(g)-h). The Python driver enumerates all decreasing residual multisets with upper score sum U_E0(w)>B(d). It uses the nondecreasing z sequence with increments 0..n, sum d, and -n(n-1)/2<=z_1<=floor(d/n). Given prefix ending at z and r entries left, the remaining sum must lie between rz and rz+nr(r+1)/2. An exact memoized suffix maximum prunes only impossible or nonexcessive continuations. All 116360 excessive multisets have exactly one nonnegative residual below n. Thus their nonnegative residuals form one cyclic run ending in that unique residual: every transition from w>=n to a negative residual violates the cyclic descent bound. Enumerate all permutations of the nonnegative run ending there and satisfying the bound. Rotate row order by full-row firing if needed; within-row centered entries and w values of corresponding rows are unchanged.

If e=sum U_E0(w)-B(d)>0, and l_i=U_E0(w_i)-F_i(T_i)>=0, only sum l_i<e needs repair. For a full-cost anomalous donor A and its successor H, a negative pair test means the matched columns in H can be assigned at least s-k+1 strictly negative residual slots by permuting equal entries. Move the donor's nonnegative suffix X after H. Exactly k donor contributions drop by 1; at most k-1 receiver contributions rise by 1. This strictly decreases score. If H is itself a chosen donor, move X after only H's low prefix. The omitted crossed edges to H's nonnegative suffix would each have net gain <=0, so the repair still decreases score. Process donors left-to-right. Incoming repair does not change the next donor suffix; only edges between its low prefix and its predecessor are reversed. The next repair uses its suffix and successor, so every guaranteed decrease composes. Pair tests are valid after any tie order of the donor suffix because they cover every matched subset. Thus sum losses plus number of guaranteed repairs >=e suffices. The exact enumeration leaves 21 order types and 56 loss assignments.

## 4. Weighted exclusions and approximate-minimizer firing bounds

For each remaining active order and loss assignment, the driver lists all matching full residual multisets and permutes negative residuals subject to the same cyclic descent bound. It considers every cyclic rotation minimizing sum d_i^2 among those rotations; an actual W minimizer has this property because full-row gauge rotations preserve phi. Such rotations are feasible by inverse firing the first row and moving it to the last position, since range <=n^2. The normalized shape S_X of a full-cost donor does not change with gauge.

At its actual position let delta=d_A-d/n. By (1) the smaller of the two scaled row-constant changes on firing X or inverse firing the complement is

    mQ=min(-2s delta+(n-1)s^2, 2(n-s)delta+(n-1)(n-s)^2).

The scaled weighted energy increase of that choice is G=S_X+lambda mQ. If G<0 the shape is impossible. Otherwise the resulting representative has weighted energy exactly G/n above the minimum. Applying the same randomized single-row firing argument to this approximate minimizer gives (2) with

    E=floor(G+lambda(n-1)floor(n^2/4)).

For E<n+1 use the exact U_E from Section 2; no other E is needed to discard a shape. To compute its new row degrees, fire X (d_A decreases by (n-1)s, other row degrees rise by s), then inverse fire minimum rows until their range is <=n^2. This terminates: relative to a common offset, each lifted minimum increases by n^2 without exceeding the previous maximum. The chosen complement firing and starting rotation differ from this operation only by whole-row firings, so centered entries are identical and the U_E bounds still hold. Sort resulting degrees and form w again. If sum U_E(w)<=B(d), this alternative equivalent divisor gives the required rank bound; discard the shape. Notice that one need not maintain exact electrical minimality after firing, since the explicit gap allowance suffices.

For every exceptional case, discard impossible or successfully fired shapes of each full-cost anomalous donor. If no shape remains for any such donor, that case is already solved. Otherwise count a guaranteed repair whenever all remaining shapes have negative pair tests. The certificate verifies that the surviving repairs plus losses always reach e. This is a finite exhaustive argument: the remaining negative orders, actual variance-minimizing rotations, all optimal donor shapes, and each deficient row score were included. It also handles the three extreme degree patterns 1363,1374,1385, where the unweighted pair repair alone fails.

## 5. Reproduction

Run python3 rook-square-weighted-agent26.py in this directory (requires g++ with C++20). Integer arithmetic only, no external data, no random steps. The probabilistic averaging in the mathematical inequalities is an exact expectation over two or four whole-row shifts, not a sampled experiment.

    n=12, denominator=300: 13 anomaly types, 116360 excessive multisets,
    549 affected degrees, 4713 active types, max excess 5
    4793 active orders, 231 pair queries, 21 exceptional orders,
    56 exceptional loss assignments
    56 weighted exceptional cases; 13 shape exclusions, 213 shape firing bounds;
    gap allowances [1, 2, 3, 11, 12]; unresolved 0
    PASS: every degree in the lower half certified; Riemann-Roch supplies the rest.

The row DP replaces exponentially large sorted-row censuses: for E0 only 183326 optimum states and 8965 optimal-shape states. The pair DP handles arbitrary group occupancies, not just all-positive donor tails. Both the weighted normalization and approximate-minimizer firing bounds apply in general n; the final finite certificates here assert n=12 only. Higher widths >=13 remain open at arbitrary ranks. Separate independent review and novelty remain necessary.
