# Exact half-line fibers at nonterminating sparse-interior targets (Agent 18)

Author-level companion to the internally verified GM Problem 4.5 counterexample, 2026-12-10. Independent review and external priority pending; no additional original-solution count. This gives a strict limitation of the stronger sufficient criterion in [A43's companion](independent-review-and-interior-weight-agent43.md): infinitely many strictly interior radix digits alone do **not** ensure a full vertical line.

## Theorem

Use the original A18 paired-increment series ([frozen proof](dense-interior-carry-counterexample-agent18.md)), with R_k=2^(2^k), a_0=1, a_k=a_(k-1)/R_k, and M_k=(R_k-2)/2. Block k consists of M_k adjacent pairs
    (a_(k-1)+a_k, 1/k), (-a_(k-1)+a_k, -1/k),
followed by (a_k,0) and (0,2^(-k)).

Choose integers L_1>=3 and L_(j+1) recursively so large that
    L_(j+1) > (L_j+1)^2,
    sum_(k=L_j+1)^(L_(j+1)) 1/k > 1+sum_(k=1)^(L_j) M_k/k,
and, if necessary, L_(j+1)>=2 L_j. Such choices exist by divergence of the harmonic series; they are computable using rational arithmetic. Define
    h = sum_(j>=1) a_(L_j),     B = sum_(r>=1) 1/L_(2r).
Then 0<h<1, its canonical mixed-radix digits are 1 at the L_j and zero elsewhere, and 0<B<1. The vertical section of the ordinary achievement set is exactly
    A_h = (-infinity, 1+B].
By the complement symmetry of the series, A_(1-h)=[-B,infinity).

In particular a single verified full-SR, proper comeagre conull achievement set has exact full-line fibers, bounded nonempty fibers (at h=0,1), empty fibers (at other integers), and nonterminating fibers which are closed proper half-lines with finite endpoints. The half-line targets have infinitely many interior digits. There are continuum many choices of h: at each recursive step choose between two distinct sufficiently large indices, and distinct choices yield distinct canonical digit sequences.

## 1. Count variables and general radix carries

For any selection in block k let p_k,q_k count the chosen plus/minus pair entries, and e_k the horizontal singleton. Write m_k=p_k-q_k and n_k=p_k+q_k+e_k. Necessarily
    0<=n_k<R_k,  |m_k|<=min(n_k,R_k-1-n_k).
Conversely these integer inequalities suffice: put e=(n-m) mod 2 in {0,1}, p=(n-e+m)/2, q=(n-e-m)/2. These are integers between 0 and M. The within-block order can be chosen by taking min(p,q) complete pairs, then the remaining entries of one sign, then the horizontal singleton. In the constructions below |m|<=1, so within-block excursions are bounded by O(a_(k-1)) horizontally and 1/k vertically (plus the binary singleton). Thus convergence of block endpoints implies convergence in the required original order.

For a real horizontal target h set H_k=floor(h/a_k), x_k=H_k-R_k H_(k-1), and c_k=S_k/a_k-H_k, where S_k is the selected horizontal block-end sum. Then
    c_0=-floor(h),   c_k=R_k(c_(k-1)+m_k)+n_k-x_k.
For our h the digits x_k equal 1 on L_j and 0 off L_j, and c_0=0. The independent binary singleton choices contribute any vertical value in [0,1].

For any convergent selector, the paired vertical series sum m_k/k converges after subtracting the absolutely summable binary singleton terms. In particular |m_k|<=k eventually. Horizontal convergence, the telescoping fine-digit bound sum_(j>k)(R_j-1)a_j=a_k, and R_j>=4 imply for late k
    |S_k-h|/a_k <= (k+1)+1 + ((4/3)(k+2)+4/9)/R_(k+1).
The first term is the first coarse tail contribution; the displayed fraction bounds the remaining coarse tail by the geometric series with ratio 1/4. Since c_k=(S_k-h)/a_k+{h/a_k}, we obtain |c_k|<=k+4 eventually. In particular |c_k|<R_k for all sufficiently late k. The early finite-path arguments below do not assume any such bound.

## 2. Global zero-digit depth and one-digit decrease

Define D(c)=c for c>=0 and D(c)=-c-1 for c<0. Call c low if D(c)=0, i.e. c=0 or -1.

At a zero target digit write p=c_old+m, so c_new=R p+n. If p>=0 then c_new>=0 and D(c_new)=Rp+n>=p+|m|. If p<=-1 then c_new<0 and
    D(c_new)=R(-p-1)+(R-1-n)>=(-p-1)+|m|.
Since c_old=p-m, these inequalities imply D(c_new)>=D(c_old) in either case. If the sign of the carry changes between the nonnegative and negative branches, they imply D(c_new)>=D(c_old)+1: for p>=0,c_old<0, p+|m|=2p-c_old>=-c_old; for p<=-1,c_old>=0, (-p-1)+|m|=c_old-2p-1>=c_old+1. This is a global invariant, including arbitrarily large early carries. At a digit 1 the new carry is the zero-digit output minus 1, so the 1-Lipschitz integer function D gives D(c_new)>=D(c_old)-1.

A zero digit ending low must have started at the identical low carry and m=0. For output 0, the coarse carry p=0 and n=0 force m=0; for output -1, p=-1 and n=R-1 force m=0. At a digit 1 ending low, R p+n=c_new+1 in {0,1}, so p=0, n=c_new+1, m=-c_old and |c_old|<=n<=1. If c_old is nonzero then n=1 and c_new=0.

If a zero-digit transition starts at +1 and ends with depth at most 1, monotonicity and strict sign-switch increase force output +1; p=0,n=1,m=-1. Similarly, a zero-digit transition from a low carry to +1 must have n=1,p=0,m=-c_old (0 or +1).

## 3. Long zero runs force eventual low boundaries

Let a convergent selector be given. Take j so late that every finite interval sum of the paired vertical series after L_j is at most 1/4 in absolute value, and the small-carry bound of Section 1 applies at all indices after L_j. Suppose D(c_(L_j))>=1. Throughout the zero run k=L_j+1,...,L_(j+1)-1, depth is nondecreasing and positive. The small-carry bound forces p=0 or -1, so m=-c_old or -c_old-1. Thus m is nonzero, its sign is opposite to the carry branch, and |m|>=D(c_old). Each change of sign of m requires a carry-branch change at the preceding zero step, increasing depth by at least 1.

Partition this finite zero run into maximal constant-sign runs with initial indices K_1=L_j+1<K_2<...<K_T and K_(T+1)=L_(j+1). On run t the magnitude of every m is at least t. Its length l=K_(t+1)-K_t therefore satisfies
    t*l/K_(t+1) <= sum_(k=K_t)^(K_(t+1)-1) |m_k|/k <= 1/4.
This includes the final truncated run. The same scalar inequality as in the original integer obstruction gives
    t K_(t+1)^2 <= (t+1) K_t^2.
Indeed 4tl<=K_t+l implies (2t+1)l<=K_t and tl<=K_t, whence t(K_t+l)^2<=t K_t^2+(2t+1)K_t l<=(t+1)K_t^2. Induction yields K_(T+1)^2<=(T+1)K_1^2. Since run starts are strictly increasing positive integers, T+1<=K_(T+1), giving L_(j+1)<= (L_j+1)^2. This contradicts the selected sparsity. Therefore c_(L_j) is low for every sufficiently late j.

## 4. Exact low-boundary optimization and the upper bound

Consider any finite segment from boundary L_j to L_(j+1) which ends low, with no restriction on the earlier carry sizes or convergence. By Section 2, the last digit 1 has input in {-1,0,1}, so the preceding zero run has depth <=1 throughout.

If the starting boundary is high (depth>=1), every zero step must preserve depth exactly 1 and cannot switch branch. The only possible starting carry is +1, since starting at -2 would keep the negative branch of depth 1, whose final carry -2 is forbidden as input to the last digit. Thus all zero steps have m=-1 and the last digit has m=-1 as well, output zero. By the choice of L_(j+1), the total paired vertical sum at this low boundary is strictly less than -1, even if every earlier block had maximal positive m=M_k:
    Y_(L_(j+1)) <= sum_(k<=L_j) M_k/k - sum_(k=L_j+1)^(L_(j+1)) 1/k < -1.

Now suppose both boundaries are low. If the path stays low through all zero digits, its carry is constant and m=0 on them; at the last digit 1 the only possibilities are 0->0 (m=0), 0->-1 (m=0), and -1->0 (m=1). If it leaves depth zero during the zero run, monotonicity prevents returning before the digit 1. The positive branch +1 is the only possible depth-one carry on the entire nonlow part, since the final input must be +1 and a switch would increase depth. At its launch index k the contribution is m=-c_start (0 or 1), and every subsequent zero digit and the final digit 1 has m=-1. The ending carry is 0. For start 0 this gives a strictly negative sum. For start -1 it gives
    1/k - sum_(s=k+1)^(L_(j+1)) 1/s <= 1/L_(j+1).
For k=L_(j+1)-1 this follows directly; for earlier k>=2, the first two terms of the subtracted sum already exceed 1/k. (Our L_1>=3 ensures the latter condition in these inter-boundary gaps.)

Consequently the exact maximal paired vertical contribution for a low-to-low transition is:
    0 -> 0: 0,
    0 -> -1: 0,
    -1 -> 0: 1/L_(j+1),
    -1 -> -1: impossible.
The first three maxima are attained by staying low throughout the zeros. For the initial segment from c_0=0 to L_1, if it ends low, the same classification gives maximal contribution 0: no positive launch from -1 is possible there because the initial carry is 0.

By Section 3 any convergent selector has only finitely many high boundaries L_j. If any occur, the first low boundary after the last high one has total Y<-1, by the high-to-low estimate. Otherwise use the initial boundary with Y<=0. All subsequent low-to-low transitions can earn a positive reward only on a -1->0 move; reward indices j>=2 are nonconsecutive. If the ordered reward indices are j_1,j_2,..., then j_r>=2r. Since L_j is increasing, the entire sum of positive reward bounds is at most
    B = sum_(r>=1) 1/L_(2r).
The paired vertical limit is therefore <=B in all cases. Adding the binary singleton series gives y<=1+B.

## 5. Attainment of the endpoint and the whole lower half-line

To attain B in the paired vertical coordinate, use alternating low boundary states: after L_(2r-1) choose carry -1, after L_(2r) carry 0. Through zero digits hold either low state using m=0,n=0 for carry 0 and m=0,n=R-1 for carry -1. At odd special indices use m=0,n=0 (0->-1), at even use m=1,n=1 (-1->0). These choices satisfy the diamond constraints. All carries are bounded, so horizontal endpoints converge to h. The vertical paired series sums absolutely to B since L_j>=2^(j-1)L_1. The order-excursion argument in Section 1 proves actual convergence. Arbitrary binary singleton choices add [0,1], giving [B,B+1].

For each gap between L_j and L_(j+1), use zero carry and balanced choices m=0,n=x everywhere except for one finite positive-carry excursion. At a chosen zero digit k in [L_j+1,L_(j+1)-1], launch +1 with m=0,n=1. At all remaining zeros before the next special digit use m=-1,n=1, retaining +1. At the special digit use m=-1,n=1 to clear to 0. This realizes paired vertical value
    -sum_(s=k+1)^(L_(j+1)) 1/s,
with the same horizontal h. The option of no excursion gives 0. These finitely many values are ordered with consecutive gaps at most 1; adding arbitrary binary singleton value in [0,1] fills the entire interval from the smallest such value to 1. The minimum tends to -infinity along the gaps by the required harmonic-length growth. Thus (-infinity,1] is attained. Because B<1, it overlaps [B,B+1]. Together with Section 4 this proves the exact closed half-line.

The full original series sums to (1,1); complementing any convergent selection in the original order is convergent to (1-h,1-y). Hence the reflected exact fiber is [-B,infinity), as claimed.

## Formal arithmetic verification

[SparseHalfline18.lean](../sims/SparseHalfline18.lean), Lean 4.36.0-rc2 with --error=hasSorry, gives nine ordinary-kernel checked declarations (depth zero, global zero-depth/switch inequality, digit-one decrease, residue branch, digit-one low endpoint, positive-one persistence, low-to-one launch, low zero step, finite-run endpoint). Printed dependencies are only propext, Classical.choice, Quot.sound. The scalar square inequality was checked in the original CarryHarmonic18.lean. Infinite-series convergence, harmonic estimates, and the exact optimization over boundary segments are analytic arguments above, not claimed fully formalized.

The theorem is specific to the exhibited extremely sparse digit schedules; it neither classifies every exceptional horizontal coordinate nor claims all exceptional fibers are half-lines. It is an exact new boundary example, not merely a measure/category estimate.
