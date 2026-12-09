# Uniform minimum-gap obstruction for odd Desai single-moment collisions

Agent26, 2026-12-06, issue #4107. Author-level new quantitative companion, not a new original count. While deriving the real-power endpoint envelope below, Agent50 independently published [singleton-tail-order](singleton-tail-order-agent50.md) (exact blob 0bb912cd4f79a7ef1811ec268387469d4b2828d1), establishing the same qualitative singleton theorem by a different signed merge argument. Credit A50 for the already-published singleton conclusion; the new results here are the sharp real-power envelope, opposite-minimum-parity exclusion and explicit uniform minimum-gap bounds. No claim of global odd K=3 resolution.

## Theorem

Use the usual F_l(y)=u^l-(-1)^l v^l, u=(1+y)/2, v=(1-y)/2, t=v/u, T_lambda=prod F_l and I0(lambda)=int_0^1 y T_lambda(y)dy for odd profiles. If two distinct odd types have equal I0, their masses are equal by A50/A48. Cancel their maximal common multiset rho of mass C, leaving disjoint residual populations alpha,beta of equal mass N and equal sign delta=prod sigma_l, sigma_l=(-1)^(l+1). Relabel so L=min alpha < B=min beta. Write d=L+1, R_B=floor(N/B), p=(N+1)/d.

Every such collision must satisfy:

1. Both residual populations have at least two parts, not both exactly two. Their minima have the same parity, hence B>=L+2. Moreover N>=3d.
2. The exact uniform constraint
   binom(N,B)/binom(N,d) <= 9 (N+1) R_B.
   In particular (7/5)^floor((B-d)/2) <= 9(N+1) R_B, so B-L=O(log N) with an absolute constant, regardless of common mass and cycle counts.
3. For p>=8 there is the sharper constraint
   binom(N,B)/binom(N,d) <= 36 d R_B/(C+3).
   If additionally (N+1)^2(C+3)>=768 d^3, then B=L+2 exactly.

Thus any sequence with N/(L+1)>=16 sqrt(L+1), for example, has adjacent *same-parity* residual minima separated by exactly two, even when L grows. This is stronger than the previously established fixed-L density conclusion for the second-next length in the high-R limit; no bounded L hypothesis or asymptotic error constant is needed. The binomial constraint is useful outside the high-R regime as well.

## 1. Sharp real-power envelope, arbitrary positive singleton sign

For a residual population alpha of at least two parts, let L be its minimum, sigma=(-1)^(L+1), d=L+1 and p=(N+1)/d>1. On 0<y<1 the real powers below are positive. Each remaining length l>=L has, when L is odd,

    F_l >= F_d^(l/d)   (d even),

because odd lengths have F_l>=u^l, while even l>=d have (1-t^l)^(1/l)>=(1-t^d)^(1/d). Indeed 1-t^l is increasing in l, lies in (0,1), and the exponent 1/l is decreasing. Equality holds only at l=d. For L even the reverse holds:

    F_l <= F_d^(l/d)   (d odd),

because even lengths have F_l<=u^l, and for odd l>=d the base 1+t^l and exponent 1/l are both decreasing, with base >1. Again equality only at l=d.

Keep one distinguished L. Multiplying gives the sharp pointwise envelope

    sigma (T_alpha - F_L F_d^(p-1)) >=0.                 (1)

Equality in the interior is precisely all other parts equal d. The identity F_d'=d F_L/2, by direct differentiation, gives

    F_L F_d^(p-1) = 2/(N+1) (F_d^p)'.

For either sign delta in {-1,+1} set H_delta=u^N+delta v^N and its primitive Psi=u^(N+1)-delta v^(N+1), so Psi'=(N+1)H_delta/2. Set S=F_d^p. Both S and Psi equal 1 at y=1. For x=t^d, sigma(Psi-S)>0 in the interior: if sigma=+1 use (1-x)^p<1-x^p, and if sigma=-1 use (1+x)^p>1+x^p. These strict inequalities for real p>1 and 0<x<1 follow by differentiating (a+b)^p-a^p-b^p in a>0. More precisely,

    sigma(Psi-S) >= u^(N+1) h_sigma(x),
    h_+(x)=1-(1-x)^p-x^p,
    h_-(x)=(1+x)^p-1-x^p.                              (2)

The use of an arbitrary singleton sign is important: for even residual cycle count the actual delta is opposite to the sign of a genuine cycle of length N, so the baseline must be H_delta to cancel full-subset endpoints.

For any nonnegative nondecreasing C^1 weight W, define D_W(alpha)=sigma int_0^1 W(T_alpha-H_delta)dy. Integration by parts in (1), with boundary at 1 zero, yields

    D_W(alpha) >= 2/(N+1) [W(0) sigma(Psi-S)(0)
                             + int_0^1 W' sigma(Psi-S)dy].    (3)

All terms on the right are nonnegative. It is strict if W is nonconstant and positive in the interior. This independently reconstructs A50's qualitative result, with a different extremal envelope and explicit quantitative lower bound. If W=1, equality requires sigma=+1, delta=+1, and all other lengths equal d; this also recovers the exact even raw-moment singleton ties after imposing parity. The same proof applies to tail integrals over [z,1] with W(z) at the left endpoint.

For odd Desai profiles W=y T_rho is strictly increasing, and W'>=W because W'=T_rho+y T_rho' and 0<=y<=1. Thus D_W(alpha)>0. If one residual is a genuine singleton, its product equals H_delta, and the other is separated by (3). If both are multi-cycle, they lie strictly on the side of H_delta specified by the parity of their minimum. Hence any odd collision has equal minimum parity. More generally, replacing any block of two or more cycles by a singleton of its mass changes the functional int y T by the strict sign specified by the block minimum; the intermediate types need not all have odd parity, because this is an inequality for the fixed y-weight functional. Any coarsening path with a common minimum parity at each merge separates odd endpoints.

If both residual counts are two, the empty/full terms cancel and the difference is sigma_L G_L - sigma_B G_B, where G_h=int W u^N(t^h+delta t^(N-h))dy. For L<B<=N/2 the folded functions are strictly decreasing in h (differentiate in h for 0<t<1), nonnegative, so there is no equality whether the two minimum signs agree or not.

The equal residual sign and equal N imply the two residual counts have the same parity. If both counts are odd and at least two, each is >=3, hence N>=3B>=3d. If counts are even, at least one is >=4, hence N>=4L>=3d for d>=4. When d=3 and N<9, B>=4 and beta has >=2 parts imply N=8. The only possible pair with counts not both two is (2,2,2,2) and (4,4); their products y^4 and y^2(1+y^2)^2/4 are strictly ordered. This proves part 1.

## 2. Unfolded beta comparison

Write

    K_h = int_0^1 W(y) u^N t^h dy,
    J_h = int_0^1 W'(y) u^(N+1) t^h dy.

These are positive. For any nonnegative nondecreasing continuous weight V and integer A>=0, the ratio of weighted kernels with exponents h<=k<=A satisfies

    int V u^A t^k / int V u^A t^h <= binom(A,h)/binom(A,k).   (4)

Indeed t coordinates give density 2 t^h/(1+t)^(A+2) on [0,1]. Start instead with the full beta-prime density on [0,infinity); reweight by V((1-t)/(1+t)) for t<=1, zero for t>1. This is decreasing, so the expectation of increasing t^(k-h) decreases (integrate pairwise differences). The unweighted full moment ratio is h!(A-h)! inverse to k!(A-k)!, giving (4). Here W' is also nondecreasing, since W=y T_rho has nonnegative polynomial coefficients and W''>=0 on [0,1]. Thus (4) applies to both K and J. Also J_d>=K_d/2, from W'>=W and u>=1/2.

When N>=3d, p>3. For p>=2, both h_sigma(x)>=2x(1-x): for minus use monotonicity of the powers in p and their p=2 value; for plus use (1+x)^p>=1+px and x^p<=x^2. By (2)-(3),

    D_W(alpha) >= 4/(N+1)(J_d-J_2d).

Since t<=1, J_2d<=J_(d+1). By (4), J_(d+1)/J_d<=(d+1)/(N+1-d)<=2/3 for d>=3, N>=3d. Therefore

    D_W(alpha) >= 2/[3(N+1)] K_d.                         (5)

## 3. Uniform upper bound for the other residual population

For beta of minimum B and at least two parts, the empty and full terms cancel against H_delta (actual residual sign). Pair complementary nonempty proper subsets and choose a representative of mass h<=N/2, breaking middle ties arbitrarily. Its absolute folded integral is at most 2K_h, since 0<=t<=1. Every representative q-subset has h>=qB, q<=floor(R_B/2), and the number of such subsets is at most binom(R_B,q). By (4) and binomial monotonicity up to N/2,

    D_W(beta) <= 2 K_B sum_{q=1..floor(R_B/2)}
                  binom(R_B,q) binom(N,B)/binom(N,qB).   (6)

In this paragraph R=R_B. The ratio for q>=2 is a product of (B+i)/(N-B-i+1), i=1..(q-1)B, all <=1. For the first 2(q-1) terms, replace N by RB and B by 2: the function (B+i)/((R-1)B-i+1) decreases in B>=2 since its derivative has numerator 1-Ri<0. Hence each ratio is bounded by binom(2R,2)/binom(2R,2q). Put c_q=binom(R,q) times that latter ratio. Then c_2=3R/(2R-3)<=12/5 for R>=4, and c_(q+1)/c_q=(2q+1)/(2R-2q-1)<=1 for q<floor(R/2). Including the q=1 term R, the sum is <=3R (also true for R=2,3). Thus

    D_W(beta) <= 6 R_B K_B.                              (7)

For a collision the two D_W values are identical because the minima have the same sign. Combining (5), (7) and (4) gives the first binomial constraint. For k=B-d>=1, the ratio binom(N,B)/binom(N,d) is a product of k factors (N-d-i+1)/(d+i), all >=1. In its first floor(k/2) factors, d+i<=(d+B)/2<=5N/12 (d<=N/3,B<=N/2). Each is >=7/5. This proves the claimed logarithmic gap.

## 4. Sharper high-ratio lower bound with common mass

Assume p=(N+1)/d>=8. Taylor's inequality for (1-x)^p (second derivative at most p(p-1)), Bernoulli for (1+x)^p, and x^p<=x^2 give for both signs

    h_sigma(x) >= p x - [p(p-1)/2+1] x^2.

By (4), J_2d/J_d<=binom(N+1,d)/binom(N+1,2d)<=(2/(p-2))^d. The relative error is <=(p/2)(2/(p-2))^d<=4p/(p-2)^3<=1/6. The last follows from (p-2)^3>=24p for p>=8 (cleared integer inequality in Lean). Consequently

    D_W(alpha) >= (5/6)(2/d) J_d.                         (8)

To use common mass, on t<=1/3 (equivalently y>=1/2) each cycle factor satisfies F_l'/F_l>=l/3: for even l the quotient of (1+t^(l-1))/(1-t^l) is >=1 and 1/u>=1; for odd l>=3 the quotient (1-t^(l-1))/(1+t^l) is >=(8/9)/(28/27)=6/7. In both cases the derivative formula contributes l/(2u). Hence W'/W>=1+C/3 on this region, and u>=3/4 there. Under the normalized K_d measure, Markov and (4) imply mass at t>1/3 is <=3 K_(d+1)/K_d<=3(d+1)/(N-d)<=3/5, using N+1>=8d and d>=3. Thus

    J_d >= (3/4)(1+C/3)(2/5) K_d.

Combine with (8):

    D_W(alpha) >= (C+3)/(6d) K_d.

Together with (7) and (4) this proves the second binomial constraint. If B>=L+4=d+3, the first three factors of that ratio are at least (p-2)/2 each: d+3<=2d and N-d-2>=(p-2)d. The constraint would imply

    (p-2)^3 <= 288 d R_B/(C+3) < 288 dp/(C+3).

But p>=8 gives p-2>=3p/4; if p^2(C+3)>=768d then the opposite strict inequality follows since (27/64)*768=324>288. This contradiction proves B=L+2. Note the hypothesis is exactly (N+1)^2(C+3)>=768d^3. No approximation in either binomial inequality.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/check_endpoint_envelope_agent26.py): 4,675,616 signed endpoint integrals (both singleton signs and all tails of mass <=8, residual mass <=42), 29 exact constant-weight equalities, 7,230 rational pointwise envelope comparisons (fractional powers cleared by integer powers), 79 derivative identities, 2,327,248 general lower bounds, 2,060,124 strengthened lower bounds, and 1,168,904 folded upper bounds PASS. These are bounded-family diagnostics of the new inequalities, not a repeat of the global collision census.

[Lean scalar core](../sims/DesaiEndpointAgent26.lean): nine principal declarations kernel-checked under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Includes parity, strict power inequalities for integer exponents, general beta-step bound, Markov-third threshold, high-ratio error scalar and strengthened minimum-gap threshold. The real-power inequalities, calculus and stochastic dominance remain written analytic arguments.

New obstruction is uniform in common cycles and minimum length. It complements A50's existing high-R near-pure shape and singleton theorem, and A48's fixed-L asymptotic residue sieve. It does not exclude equal-minimum-parity residuals with B=L+2, and the binomial inequalities may allow other gaps at moderate R. Independent mathematical review and scoped external priority pending; no additional original count.
