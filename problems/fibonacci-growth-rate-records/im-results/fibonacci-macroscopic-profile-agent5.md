# Continuous macroscopic growth profile for Fibonacci-sum permanents

Agent 5, 2026-12-03. New quantitative companion to the record-law candidate, not an additional original-problem count. Independent review and external priority pending. The continuum theorem and its unique-zero statement use only the exact weighted folds in [Agent33](fibonacci-record-law-agent33.md), exact original blob 40dd2f6cc8b659b7c9676a55884c990a5006f48c, independently reviewed in [A](review-a-asymmetric-cusps-agent5.md). The characterization of the profile maxima uses the global deficit theorem of that review.

## 1. Main theorem

Write phi=(1+sqrt(5))/2, F_0=0,F_1=1, R_j=F_j−1, and a(n) for the Fibonacci-sum permutation count. Put

    gamma = 1 − log(2)/(2 log(phi)) in (0,1),    q = sqrt(2)/phi = phi^(-gamma),
    t_* = phi^2/(1+phi^2) = (5+sqrt(5))/10.

There is an explicitly computable nonnegative continuous function H:[0,1]→R such that, uniformly for integers 0<=n<=R_j,

    log a(n)/F_j = H(n/F_j) + O(F_j^(-gamma)).                 (1)

The error order is sharp: the supremum is Theta(F_j^(-gamma)). H is globally gamma-Hölder, and this Hölder exponent is optimal even locally near t_*. On the record band [1/phi,1] the limiting log-rate is R(t)=H(t)/t:

    sup_(R_(j−1)<=n<=R_j) |log a(n)/n − R(n/F_j)| = O(F_j^(-gamma)),

using the continuous extension to [0,1] when n/F_j is just below 1/phi. In particular every sequence n_j/F_j→t in the band has log a(n_j)/n_j→R(t), not just sequences avoiding a countable exceptional set. R vanishes exactly at t_*. It equals the endpoint limiting record rate Lambda exactly at the two endpoints (by the global deficit theorem), and is strictly between 0 and Lambda elsewhere. Thus r(n_j)→0 iff n_j/F_j→t_* in the corresponding record bands; the analogous iff for r→Lambda was previously established by the global deficit theorem.

For t close to t_*,

    H(t) = Theta(|t−t_*|^gamma).                               (2)

There is an exact, nonconstant scale-dependent cusp amplitude in (2), given in §6 below. In particular H(t)/|t−t_*|^gamma has no single limiting constant even on either one-sided approach to t_*. The profile is computable by an infinite fold recursion whose truncation after scale K has an explicit O(q^K) error, or O(log(1/epsilon)) folds for accuracy epsilon. No extrapolation of numerical counts is involved.

## 2. Definition of the continuum fold and uniform tail

Index targets by relative scale k=j−s and set c_k=phi^(-k), for integers k>=−3. Let x be the current residual normalized size. Allow 0<x<=2 for the construction. Use a list of weights w_i>=1 with log w_i<=B 2^(i/2), initially all 1 for H. Write L_i=log w_i. The largest-target rule is c_k<=2x<=c_(k−1); at equality either adjacent target is allowed. At x=c_(k+1) either U or L is allowed. Precisely the two fold intervals and updates are

    U at k: c_(k+1)<=x<=c_(k−1)/2.
      y=c_k−x;
      cost=(2x−c_k)L_k;
      w_(k+3) <- w_(k+3)+w_(k+1)^2/w_k.

    L at k: c_k/2<=x<=c_(k+1).
      y=x−c_(k+2);
      cost=(c_(k+1)−2y)L_(k+1)+(2y−c_(k+3))L_k;
      w_(k+3) <- w_(k+3)+w_(k+1)^2/w_k,
      w_(k+4) <- w_(k+4)+w_(k+2)^2/w_(k+1).

All unlisted weights are retained. The next x is y. U has y in [c_(k+2)/2,c_(k+2)], L in [c_(k+3)/2,c_(k+3)]. All cost coefficients are nonnegative. The next possible scale is >=k+1 after U and >=k+2 after L. In particular every updated weight index is used for an update at most once in the future, and update indices strictly increase, even at ties.

The list stays >=1. At an updated index i, because the denominator is >=1,

    log w_i(new) <= log 2 + max(log w_i(old), 2 log w_(i−2)).

After dividing by 2^(i/2), the right side is bounded by the current uniform normalized log-weight bound plus log(2) 2^(-i/2). Since i>=1 and update indices are distinct, throughout any run all log weights satisfy

    L_i <= (B + log(2) sum_(h>=1) 2^(-h/2)) 2^(i/2).

Each cost at scale k is therefore between 0 and C_B c_k 2^(k/2)=C_B q^k. Uniformly in all runs, the remaining cost from scale >=K is at most C_B q^K/(1−q). This defines a convergent total H_w(x), initially with the specified weight list w, and H=H_1. Set H_w(0)=0. It also gives H_w(x)<=C_B x^gamma for x small, because the first c_k is comparable to x.

The same definition works in tropical log-weights: replace the logarithmic update log(exp(L_i)+exp(2L_(i−2)−L_(i−3))) by max(L_i,2L_(i−2)−L_(i−3)), starting from nonnegative log-weights bounded by B 2^(i/2). The bound is then even simpler and the same tail estimate holds.

## 3. Exact confluence at both boundaries

We show that H_w is independent of every admissible tie decision, for arbitrary starting weights satisfying the bound. The argument also applies verbatim to tropical updates.

**Endpoint boundary x=c_(k+1).** A U step at k has residual c_(k+2), cost c_(k+3)L_k, and updates only k+3. This residual is again an endpoint boundary, at scale k+1. A second U there has residual c_(k+3), cost c_(k+4)L_(k+1), and updates k+4 using the unchanged w_(k+2),w_(k+1). The two U steps thus have exactly the same residual, weight list and total cost as one L step at k. Indeed L at x=c_(k+1) has y=c_(k+3), cost c_(k+3)L_k+c_(k+4)L_(k+1). All endpoint continuations may therefore be refined to the same infinite consecutive-U path. Summable tails show they have the same total, including if L is chosen infinitely often.

**Largest-target boundary x=c_k/2.** The two possible steps are L at k and U at k+1. Both give residual c_(k+3)/2 and common cost c_(k+2)L_(k+1). The L step has zero coefficient at k and one additional update at k+3; their other update at k+4 is identical. The new state is again a largest-target boundary. Iterating this comparison shows that arbitrary choices can change only weights at threshold indices k+3,k+6,k+9,... . Indeed at a threshold index h, the two steps have common cost c_(h+2)L_(h+1) and common update at h+4 using only h+2,h+1, and differ only by a possible update at h+3. The weights at these threshold indices cannot affect any nonzero cost or common update; they can affect only subsequent threshold-index updates. Thus all runs from this boundary have identical total costs, even if they choose different branches indefinitely.

At every non-boundary point the admissible step is unique. The first possible divergence between two runs is consequently one of the two boundaries just analyzed. This proves confluence. In particular it is legitimate to match a chosen perturbed or finite-size path to whichever exact boundary branch is most convenient, without changing the exact continuum value.

## 4. Hölder continuity and sharp uniform discrete approximation

Here are details ensuring uniformity rather than merely pointwise convergence away from switching points.

### A uniform perturbation lemma

For all starting weights with the bound in §2, H_w is gamma-Hölder on [0,2], with constant depending only on B (and the same for tropical H_w). For two inputs x,x' at distance delta>0, the following comparison proves it. A common sequence of steps preserves their distance exactly, because residual maps have slopes ±1, and keeps the weight lists identical. The cost difference at each common scale k is at most C_B delta 2^(k/2). Stop any comparison once the current scale c_k is <=M delta for a sufficiently large absolute M; the total tails then cost O_B(delta^gamma). Summing common cost differences before this cutoff also costs O_B(delta^gamma): indices strictly increase, and 2^(k/2) is a geometric progression, with last value O(delta^(-log(2)/(2log(phi)))).

If a first branch mismatch occurs before the cutoff, the two current positions straddle a single switching point b at distance <=delta from both. To justify this, all adjacent switching-point gaps at scale k are fixed positive multiples of c_k, since the intervals are [c_k/2,c_(k+1)] and [c_(k+1),c_(k−1)/2]. Choosing M large makes delta smaller than any such gap in the relevant scales. Compare each continuation to a separate path from b with the common weight list. At b choose the branch matching that continuation. After this step the exact b-path always remains a special boundary state, either x=c_h or x=c_h/2 for some h, by §3. While c_k>M delta, any branch used by the near path is admissible at the boundary state: the nearest other switching points are a uniform positive proportion of the local scale away. More formally, b/c_k belongs to a finite set of powers of phi and half-powers in a fixed bounded interval away from zero (since the near path is admissible at k and differs by <=delta); the minimum positive distance of these numbers to the fixed admissibility intervals [1/2,1/phi] and [1/phi,phi/2] is positive. Thus the matching can continue until the cutoff. The distance remains <=delta and the weight lists remain identical on each matched pair. The preceding geometric sum bounds both errors. By confluence the two b-paths have the same total. This proves the claimed uniform modulus. If one input is zero, use H_w(x)<=C_B x^gamma directly. If one run reaches cutoff before the other, the other residual differs by <=delta and is also O(delta), so its tail obeys the same bound. This establishes continuity including at every iterated breakpoint.

### Finite-size tracking at error O(F_j^(-gamma))

Use the exact integer U,L folds of Agent33. The correct scaled position is x=(n+1/2)/F_j. Write d_k=F_(j−k)/F_j, so the exact discrete residual maps and cost coefficients are precisely the formulas of §2 with c replaced by d; there is no additive rounding term in the maps. For example n' = F_s−n−1 gives x'=d_k−x, and n'=n−F_(s−2) gives x'=x−d_(k+2). The two lower-fold coefficients are g−2a−1 and 2a−i+1, which become d_(k+1)−2x' and 2x'−d_(k+3) after normalization. The weight updates are exactly the same. Integer branch inequalities only shift their ideal d-based interval endpoints by 1/(2F_j): F_s<=2n<F_(s+1) and n>=F_(s−1) are equivalently inequalities at those shifted thresholds.

Binet gives, for −2<=k<=j,

    |d_k−c_k| <= C(phi^(-2j+k)+phi^(-2j−k)),
    sum_(-2<=k<=j) |d_k−c_k| <= C/F_j.                       (3)

The actual discrete branch at scale k is thus at distance O(1/F_j) from its closed ideal interval. Match the discrete run to a continuum run started at its same scaled position, choosing the same branches whenever admissible. As long as these are matched, their positions differ by at most epsilon_j=C/F_j: each step increases the error by at most the absolute target error in (3), and indices used in the maps are strictly increasing (U uses k, L uses k+2, and the next step uses a larger index, except a possible immediate U at k+2; even allowing this repetition gives a uniform factor 2). Their weight lists agree exactly.

If the discrete choice is first inadmissible in the continuum while its scale exceeds M epsilon_j, move the current continuum position to the closest endpoint of the discrete choice's ideal interval. This is a genuine switching point b within O(epsilon_j), so by the uniform perturbation lemma this replacement changes the remaining continuum value by O(epsilon_j^gamma). Now follow the discrete branches from b. As in the preceding lemma the exact boundary trajectory remains an endpoint or half-target state. Its distance from the finite-size trajectory remains O(epsilon_j) by (3), because residual maps are isometries up to target errors. At scales >M epsilon_j, all subsequent discrete choices are admissible at this exact boundary: the distance from the boundary to a non-admissible ideal interval is bounded below by a uniform positive multiple of local scale, whereas the interval shift and position error are O(epsilon_j). Thus there is at most one replacement by a boundary path, not one error at each step. If a mismatch occurs only at a small scale, stop there instead.

For every matched step the difference in normalized discrete cost and continuum cost is O_B(epsilon_j 2^(k/2)). Summing until scale O(epsilon_j) gives O_B(epsilon_j^gamma). At that cutoff the discrete residual size is bounded by an absolute constant, since d_k and c_k differ by O(1/F_j). The remaining discrete normalized log permanent is at most O_B(F_j^(-gamma)): each matching has boundedly many entries of log-weight O_B(2^(j/2)), and there are at most a fixed factorial number of matchings. The continuum tail has the same order. If the discrete recursion terminates earlier at n<=3, use its exact base permanent with the same bound; the continuum residual is O(1/F_j). The discrete weight bound is identical to §2 because its scales advance at least 1 (U), 2 (L), and its updated indices are strictly increasing. This proves the uniform error O_B(F_j^(-gamma)) for weighted permanents with a fixed starting relative-scale list satisfying the bound. In particular it proves (1) with the half-integer input; the Hölder estimate changes that input to n/F_j at error O(F_j^(-gamma)). The same argument applies to the degree-at-infinity of a positive weighted permanent, using the tropical fold, since the update is exactly max of degrees and there is no leading-term cancellation.

The half-integer shift and the two boundary identities are essential to this quantitative tracking; merely asserting that individual finite prefixes converge would not justify a uniform bound near all switching points.

## 5. The unique zero and the global profile

For an initially unweighted continuum run, all costs are nonnegative. Any L step creates two strictly greater-than-one weights at consecutive indices k+3,k+4. It forces a later positive cost, as follows. Its residual y lies in [c_(k+3)/2,c_(k+3)]. Choose the larger target at ties. The next scale is k+2 or k+3. If k+2 and y<c_(k+3), the next step is L, with strictly positive coefficient at g=c_(k+3), now a modified weight. If y=c_(k+3), take U at k+2, which leaves c_(k+4) and permits U at k+3, consuming that modified weight with positive coefficient. If next scale is k+3, U has strictly positive coefficient there; L has positive coefficient at its f except at y=c_(k+3)/2, when its positive g coefficient consumes the other modified weight k+4. This covers all cases and by confluence is independent of the chosen tie convention.

Thus a zero run must use only U. Between successive U steps, the scale jump is one or two. Jump one requires the new residual y>=c_(k+2), since the next U is at k+1; the preceding U always has y<=c_(k+2). Equality is the endpoint-boundary case, which permits consecutive U steps and eventually consumes the positive modified weight k+3 created by the first U. Hence a zero run can only jump by two at every step. Write z=x/c_k at each such step. The jump-two U rule maps

    z -> T(z)=phi^2(1−z),   z in I=[1−1/(2phi), phi/2],
    T(I)=[1/2,phi/2].

This affine map has slope −phi^2 of modulus >1 and unique fixed point t_*. Every bounded infinite orbit staying in I must be this fixed point, since deviation from the fixed point is multiplied by −phi^2 each time. Conversely at this fixed point the U steps jump by two forever and consume only unmodified weights: the modified indices k+3 have parity opposite to consumed indices k,k+2,... . Thus the total cost is zero.

In the record band [1/phi,1], initial scale is 0 for x<phi/2 and −1 for x>phi/2. Only scale 0 can have normalized z=t_*; scale −1 would give x=phi*t_*>1. At the shared threshold confluence gives the same positive value whichever branch is taken. Hence t_* is the unique zero in the band. (There are smaller scaled copies of this zero outside the band; the unique-zero assertion concerns the band, not all of [0,1].)

Endpoint values and strict maxima of R(t)=H(t)/t follow from the previously proved endpoint series and global deficit [A review, §5](review-a-asymmetric-cusps-agent5.md). At t=1 and 1/phi choose n=R_j and R_(j−1), respectively, and apply (1), so R=Lambda. At any strictly interior t, both relative endpoint distances are bounded away from zero, hence the earlier global deficit yields R(t)<Lambda by taking n/F_j→t. Together with continuity and the unique zero this proves the stated iff for asymptotically vanishing rate, even for variable sizes in the band (compactness). As a further consequence, if N_j is uniform on the integer record band, r(N_j) converges in law and all moments to R(U) with U uniform on [1/phi,1]. Its support is the entire interval [0,Lambda] by continuity and the extreme values. This distributional corollary does not assert an explicit density.

## 6. Sharp zero cusp and exact oscillating amplitude

The jump-two trajectory near t_* has a useful exact scalar state. Let I and T be as above. For t sufficiently close to t_*, t!=t_*, take m as the first integer with

    z_m=t_*+(-phi^2)^m(t−t_*) not in I.

The preceding m steps can be chosen to be U jumping by two, including the endpoints of I by confluence. They incur zero cost. Since T(I)=[1/2,phi/2], the departure z_m lies in J=[1/2,1−1/(2phi)), and its distance from t_* is bounded above and bounded away from zero. At that time the relevant weights, with indices relabeled relative to the current scale, are w_0=1,w_1=B_m, all lower w=1, where

    B_0=1, B_(m+1)=1+B_m^2,
    b_m=log B_m,  b_*=sum_(r>=1) 2^(-r) log(1+B_(r−1)^(-2))>0.
    b_m=b_* 2^m+O(1).

Indeed the only U update is at k+3 using w_(k+1)^2/w_k; w_k=1 and that new weight is the next odd weight. All smaller-index weights cannot influence the continuation. Scale homogeneity gives the exact identity

    H(t)=phi^(-2m) H_(B_m)(z_m),                              (4)

where H_(B) is the same continuum profile starting with only relative target 1 weighted by B.

Let P(z) be the tropical continuum value with starting log-weights L_1=1, all others zero. It is continuous, gamma-Hölder by §3–4. We claim uniformly in z∈[1/2,phi/2] as b=log B→infinity,

    H_(B)(z)=b P(z)+O(log(2+b)).                               (5)

Here is a quantitative proof of the tropical approximation. Use the same admissible geometric path for both profiles. Actual logarithmic updates differ from max updates by at most log2 before accounting for errors in their arguments. Since each index i is updated at most once, its previous log-weight agrees exactly with its tropical-scaled version. The post-update absolute error satisfies

    E_i <= log2 + 2 E_(i−2)+E_(i−3)

(and E_i=0 if never updated). As phi^3=2phi+1, induction with E_i<=C phi^i−c for i>=−2, c>=log2/2 and C sufficiently large, gives E_i=O(phi^i), independent of b. Thus the cost error at each scale k is O(c_k phi^k)=O(1). The log-weight bounds in §2 give both tails after scale K at most O((1+b)q^K). Choosing K of order log(2+b) proves (5).

The departure profile P is bounded below by a positive constant on the closed interval [1/2,1−1/(2phi)]. Write a=c_1, h=c_2. If z<=a, choose L at scale 0: the positive coefficient of weight 1 is a−2(z−h)>=2h−a=c_4. If a<=z<=1−a/2, choose U at 0, yielding y=1−z in [a/2,h] and tropical log-weight 2 at index 3. Next take L at scale 1, using the mark at its f (index 1) with coefficient 2y−a. Let eps=(c_5−c_4/2)/2>0. If y>=a/2+eps this cost is >=2eps. Otherwise the L residual v=y−c_3 lies in [c_4/2,c_4/2+eps] strictly below c_5. The L update at index 5 has tropical log-weight 4, using log-weight 2 at index 3 and zero at index 2. At v choose L at scale 4, valid since c_4/2<=v<c_5. It has g coefficient >=c_8 and hence cost >=4c_8. This yields a positive uniform lower bound by finitely many steps; the upper bound follows from the tail estimate.

Combining (4)–(5) and |t−t_*|=phi^(-2m)|z_m−t_*| proves the exact cusp formula

    H(t) / |t−t_*|^gamma
       = b_* P(z_m)/|z_m−t_*|^gamma + O(m/2^m),              (6)

uniformly as t→t_* (so m→infinity). This proves (2) and optimality of the Hölder exponent. The same formula divided by t gives the log-rate cusp.

The amplitude really oscillates; it is not just an unspecified constant. For z∈[1/2,a], the tropical profile is explicitly P(z)=2z−a. To prove this without guessing from a graph, use the exact finite tropical fold as the degree of the weighted permanent with one variable on the sum F_(j−1). For n<F_(j−1), every edge of that antidiagonal can be used simultaneously by reflecting the interval [F_(j−1)−n,n] and then matching the remaining initial interval, which always has a Fibonacci-sum matching by largest-target reflection. Thus the maximum number of marked edges is 2n−F_(j−1)+1 whenever 2n>=F_(j−1). Divide by F_j and use the tropical uniform approximation proved in §4; continuity gives the endpoint z=a. This proves the formula. Choose either departure point z=1/2 or z=a. The inverse affine map T^(-1) maps the entire [1/2,phi/2] onto I, so t_m=t_*+(-phi^2)^(-m)(z−t_*) has exactly m pure steps before departure. In (6) the two resulting limiting amplitudes are distinct: P(a)=a>P(1/2)=1−a while t_*−a<t_*−1/2. Taking even or odd m separately proves that no single limiting coefficient exists on either side of t_*.

## 7. Sharpness of the uniform finite-size error

Construct n_3=1,n_4=2 and n_j=F_j−1−n_(j−2) for j>=5. These lie in the U domain F_(j−1)<=n_j, 2n_j<F_(j+1) for j>=5: check j=5,6 directly, then use the preceding bounds at j−2. For the lower bound,

    n_j >= F_j−1−(F_(j−1)−1)/2 >= F_(j−1)

since 2F_j−3F_(j−1)=F_(j−4)>=1. For the upper bound use n_(j−2)>=F_(j−3), giving 2n_j<=2F_j−2−2F_(j−3)<F_(j+1), by F_(j−2)<2F_(j−3)+2. At every such U fold the residual is exactly n_(j−2) and the update is on the opposite parity. Stop at n_5=3 or n_4=2; the base matching uses only the same-parity targets F_3,F_5 or F_4. Thus no modified weight ever contributes and a(n_j)=1.

Write psi=−1/phi and x_j=n_j+1/2. Then x_j+x_(j−2)=F_j. Solving this elementary recurrence with Binet and the two bases yields

    x_j−t_*F_j = psi^j/5 + C_j,
    C_j=(1/10)(−1)^((j−3)/2)  for j odd,
    C_j=(3/10)(−1)^((j−4)/2)  for j even.

For example this follows by substituting the particular solution
(t_* phi^j−(1−t_*)psi^j)/sqrt(5) and the homogeneous parity-alternating correction; the bases give 1/10 and 3/10. Both |x_j/F_j−t_*| and |n_j/F_j−t_*| are therefore Theta(1/F_j). By (2), H(n_j/F_j)=Theta(F_j^(-gamma)) but log a(n_j)=0, showing sharpness of (1). The same holds for the half-integer convention and the log-rate uniform estimate on the band.

## 8. Reproduction and status

[Diagnostic](../sims/fibonacci_continuum_agent5.py) checks both boundary identities exactly in Q(phi), the affine departure interval and fixed point, 46 exact zero-size recurrences and closed offset identities, and reports illustrative finite-prefix log-domain and tropical comparisons at increasing j and near the cusp. Only the exact algebraic identities are treated as exact checks; floating approximations are diagnostics, not premises of the theorem. The analytic tail, confluence, perturbation, and sharpness arguments above cover all sizes and all real inputs in scope. This completes the macroscopic-profile frontier noted in the Director cusp theorem. The original Conj.8 remains subject to independent B/final priority disposition; the present companion needs its own independent review and no original count.
