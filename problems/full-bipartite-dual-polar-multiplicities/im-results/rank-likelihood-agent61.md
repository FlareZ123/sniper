# Complete rank-lag likelihood-ratio classification and parity curvature

Agent 61, 2026-12-11. Author-level companion to #4140. Builds on A75's exact joint module law, A46's parity-kernel TP2 comparison, and A61's continuous moving-edge profile. The original source-priority gate is unaffected.

## 1. Statement

Use 0<Q=1/q<=1/2, 0<a=1/E<=1/2 and the positive coefficients

    C_0=1, C_{-1}=0,
    (1-Q^t) C_t=(1-a) C_{t-1}+a C_{t-2}.

The latent module slack J_D has probability p_D(j)=h_j C_{D-j}/Z_D for 0<=j<=D, where h_j>0 depends on Q,a,j but not D (A75, section 2). Here and below MLR increasing means that the likelihood ratio p_{D+m}(j)/p_D(j) is nondecreasing on the common support, with the extra upper support assigned ratio infinity. For every integer lag m>=1 and every D>=1 the following is an exact classification, independent of D:

* For even m, J_D is below J_{D+m} in MLR order iff a<=Q (E>=q).
* For odd m, MLR holds iff a<=lambda_m(Q), where lambda_m(Q) is the unique root in (Q^2,Q) of C_{m+1}=C_m C_1. It is analytic in Q and strictly increases with m through odd integers to Q. For a<lambda_m the ratios are strict; at equality only the last common adjacent ratio ties. At resonance a=Q and even m some common ratios tie. Every nontrivial upper tail is strictly increased in the stated MLR regimes by the extra upper support.
* The first threshold is explicit: Q(1-a)^2>=a(1-Q), or equivalently (E-1)^2>=E(q-1). For integer q,E>=2 and any m, the rank-lag order holds exactly when E>q, or E=q and m is even.
* Sharp large odd-lag asymptotic: Q-lambda_m(Q)=(1-Q) Q^{m+1}+O_Q(m Q^{2m+1}).
* Conditional on either parity of slack, each MLR order above transfers to the absolute centered spectral index, string diameter, and diameter further conditional on a fixed compatible spectral index, by the TP2 kernels of A46. In the exceptional region a>Q there is still strict MLR for every even rank jump conditional on odd deficit t=D-j. For the even-deficit class the likelihood ratios have exactly the single-valley structure described below.

For the scalar C_t, all even-index ordinary log-curvatures C_t^2-C_{t-1} C_{t+1}, t>=2 even, are strictly positive. For a>=Q all odd-index ordinary log-curvatures are strictly negative. For a<Q they have a single possible negative-to-positive transition in increasing odd t, at most one zero, and are eventually positive. More precisely, for t=2n-1 there is a unique analytic threshold beta_n(Q) in (Q^2,Q), with positive curvature iff a<beta_n, zero at equality. These beta_n increase strictly to Q, beta_1=lambda_1. If g0=log((1+Q)/(1-Q)), g1=-1-1/(1+Q)-2 sum_{j>=1} Q^j/(1+Q^j), and ell=2n-2, then

    beta_n(Q)=Q-Q*g0/ell
       + Q*[g0^2/2-g0*(g1-2Q/(1+Q))]/ell^2 + O_Q(ell^-3).

On either parity subsequence C_{2n+epsilon} the log-curvature is strictly positive throughout if a<=Q, or if epsilon=1. In the remaining regime a>Q, epsilon=0, its curvature changes at most once from positive to negative (at most one zero), and is eventually strictly negative. Thus the even-deficit rank-lag density ratio for every even rank jump is decreasing then increasing, in t or in reverse order j (a single valley, with at most one tied adjacent pair). For a finite common support with at least two points, its MLR increase in j is equivalent to the last adjacent pair in increasing t being nonincreasing; the single valley then guarantees every earlier adjacent comparison. For a one-point common support MLR is automatic. No assumption of unconditional parity transfer.

## 2. A two-step decay bound

Let F(x)=(1-x)/[(x;Q)_infty(-a x;Q)_infty] and delta=|a-Q|, p=aQ. For a<Q use d_j=[x^j]F(x); for a>Q use d_j=[x^j]F(-x). These are positive, with (1-Q^j)d_j=delta d_{j-1}+p d_{j-2}, d0=1,d_-1=0. At equality a=Q the odd d vanish and even d are positive. As proved in the edge-profile note, C_t=sum_{j<=t}d_j when a<=Q and C_t=sum_{j<=t}(-1)^j d_j when a>Q.

The uniform two-step estimate d_{j+2}<= (2/3)d_j holds. Indeed delta^2+p<=max(a,Q)^2<=1/4,

    d_2/d_0=[delta^2/(1-Q)+p]/(1-Q^2)<=2/3,
    d_3/d_1=[(delta^2+p(1-Q))/(1-Q^2)+p]/(1-Q^3)<=2/3

for delta>0. At delta=0 use the recurrence directly. The induction follows by comparing the numerator for d_{j+2} with 2/3 times the numerator for d_j, and noting the strictly increasing denominators. In particular any positive subsequence d_{2n+epsilon} strictly decreases.

When a<Q and a<=Q^2, actually every adjacent ratio d_{j+1}/d_j<1: d1<1, d_j/d_{j-1}>delta, and for j>=1

    d_{j+1}/d_j < (delta+p/delta)/(1-Q^2) <= 1.

The last inequality follows by clearing delta>0: its difference is Q(1-2Q)+(Q^2-a)(1-Q+a)>=0. Therefore C_t is strictly increasing with strictly decreasing increments, hence strictly log-concave. All lag comparisons then hold.

## 3. Scalar reduction of rank MLR, even lags

Let v_n=C_n/C_{n-1} for n>=1. On the common slack support, p_{D+m}(j)/p_D(j) is a positive constant times C_{t+m}/C_t, t=D-j. The consecutive ratios in t satisfy

    (C_{t+m+1}/C_{t+1})/(C_{t+m}/C_t)=v_{t+m+1}/v_{t+1}.

Thus rank MLR for all ranks reduces exactly to v_n>=v_{n+m} for all n>=1. Failure at n=1 is failure in every D>=1.

For a<Q, C_t strictly increases and the numerator of (C_{t+2}/C_t)-1 is d_{t+1}+d_{t+2}, which strictly decreases with t since d_{t+3}<d_{t+1}. Thus v_{n+2}<v_n for every n. At a=Q, C_{2n}=C_{2n+1}=1/(Q^2;Q^2)_n, so the odd v_n=1 and the even v_n>1 strictly decrease. This proves all even-lag MLR for a<=Q.

For a>Q, C_{2n}>C_{2n-1}, C_{2n+1}<C_{2n}. The positive recurrence gives C_{t+2}>=((1-a)^2+a)C_t>=3C_t/4. Since d_{2n+1} decays by at least 2/3 per step of n, d_{2n+1}/C_{2n} strictly decreases. Hence v_{2n+1}=1-d_{2n+1}/C_{2n} strictly increases, with v_1<1< v_{2n} for n>=1. Therefore v_1<v_{1+m} for every lag m, proving necessity of a<=Q for even lags and impossibility of every odd lag when a>Q. At a=Q odd lags fail already at n=1.

## 4. Normalized continued fraction and all odd lags

It remains to consider Q^2<a<Q. Put b=a/Q in (Q,1), w_n=1-1/v_n, w_0=1, z_n=b w_n/Q^n. The C recurrence gives

    w_n=(Q^n-a w_{n-1})/(1-a w_{n-1}),
    z_0=b, z_n=f_{Q^n}(z_{n-1}), f_X(z)=b(1-z)/(1-X z).

As C increases, 0<=w_n<=Q^n and 0<=z_n<=b. The maps f_X are strictly decreasing in z and increasing in X in the interior. Set s=b/(1+b), c=Q(1-b)/(1-Qb). Then

    z_1=b(1-b)/(1-Qb) is strictly between c and s,
    T_X(z)=f_{QX}(f_X(z))
       = b[(1-b)+(b-X)z]/[1-X(bQ+(1-bQ)z)].

The two-step map increases in z; its derivative in X has the sign of

    ((1-b)+bz)(bQ+(1-bQ)z)-z
       = b(1-z)[Q(1-b)-(1-bQ)z],

negative at z>c. Direct substitution yields, with L=1-X(bQ+(1-bQ)z),

    L*(T_X(z)-z) = b(b-Q)z(1-X) at z=z_1,
    L*(T_X(s)-s) = -b X s(1-s)(b-Q).

Consequently z_3>z_1 and z_3<s. By induction the odd z sequence increases strictly and stays below s: the next two-step map uses a smaller X, and increases in z while decreasing in X on this interval. The even z sequence decreases strictly and stays above s, by the one-step map f_X (at z=s it gives s/(1-Xs)>s). The limits of both sequences equal s, by the limiting affine two-step map z -> b(1-b)+b^2 z. At b=Q the odd z equal s and the same bounds hold weakly.

For an odd lag m, compare v_n>=v_{n+m}, equivalently z_n>=Q^m z_{n+m}. For even n this holds strictly by the separation at s. For odd n the left side strictly increases with n and the right side strictly decreases; eventually the inequality holds, and its most restrictive instance is n=1. This proves the single exact test v_1>=v_{m+1}, for every D>=1, and all odd local-curvature sign transitions. We next show the unique analytic parameter threshold for each lag.

For odd j, v_j strictly decreases as a increases on [Q^2,Q]. To see this, the two-step recurrence on v itself is

    v_{j+2} = [1-a+a(1-X)r/((1-a)r+a)]/(1-QX), r=v_j, X=Q^{j+1}.

It increases strictly in r, and the partial derivative of its numerator in a at fixed r is

    -1+(1-X)/(1-a w_j)^2 <0,

since a w_j=Q^{j+1} z_j<=X/2 and (1-X/2)^2>1-X. Starting with v_1=(1-a)/(1-Q), induction gives strict negativity. Thus for odd j, writing z_j=b y_j, y_j=w_j/Q^j, the derivative in b satisfies z'_j<=z_j/b.

For odd m define S=z_{m+1}/z_1. Then

    S=(1-bQ)/(1-b) * (1-z_m)/(1-Q^{m+1}z_m).

Its logarithmic derivative in b is at least

    (1-Q)/[(1-b)(1-bQ)] - z_m/[b(1-z_m)] > 1-1 = 0,

where we used z'_m<=z_m/b, (1-X)/(1-X z_m)<=1 and z_m<=b/(1+b). At b=Q the strict full log-concavity from section 2 gives S<Q^-m. As b tends to 1 from below, z_1 tends to 0 and z_{m+1} to 1 (the finite recurrence), hence S tends to infinity. This proves a unique analytic root lambda_m(Q) of S=Q^-m, with strict derivative, by the implicit function theorem. Section 3 and the single test prove the claimed exact classification. Since v_{m+3}<v_{m+1} for a<Q, lambda_{m+2}>lambda_m; since v_j tends to 1, every fixed a<Q eventually satisfies the inequality, so lambda_m tends to Q. The adjacent case v_1>=v_2 reduces by substitution to Q(1-a)^2>=a(1-Q); the integer classification follows because E=q fails while E=q+1 satisfies it, and the larger-root threshold is strictly between q and q+1.

For the large-lag asymptotic put b=lambda_m/Q and eps=1-b. The root condition z1=Q^m z_{m+1}<=Q^m first gives eps=O_Q(Q^m). The two-step formula implies T_X(z)<=z+eps/(1-X) (denominator>=1-X, b(b-X)<=1-X). Therefore z_m=O(m eps). This makes z_{m+1}=1+O(m eps). Substituting into b eps/(1-bQ)=Q^m z_{m+1} gives eps=(1-Q) Q^m+O_Q(m Q^{2m}), as asserted.

## 5. The local ordinary-curvature thresholds below resonance

For a<Q all even curvature signs are positive: for a<=Q^2 this was shown in section 2; otherwise z_even>s>z_odd yields v_even>v_nextodd. At a>=Q the even C_t exceeds both adjacent odd terms and the odd C_t is at most each adjacent even term, with at least one strict inequality; this proves all signs there.

For t=2n-1 and Q^2<=a<Q, ordinary log-curvature is positive iff r_{2n}<v_{2n-1}, where r_j=d_j/d_{j-1}; this follows by writing C_{t+1}=C_t+d_{t+1}. The odd v strictly decreases in a by section 4. The even r strictly increases in a on this interval: r_1=(Q-a)/(1-Q)<=Q, and the recurrence gives r_even>=Q/(1-Q^even), r_odd<=Q by induction (the latter uses a>=Q^2). At r_2 the a-derivative is [Q^2(1-Q)/(Q-a)^2-1]/(1-Q^2)>0. For an even j>=2 the two-step map on r is

    T_X(r)=[delta+p(1-X)r/(delta r+p)]/(1-QX),
       delta=Q-a, p=aQ, X=Q^{j+1}.

It increases in r. At fixed r the partial derivative of its numerator in a is -1+(1-X)Q^2 r^2/(delta r+p)^2. For actual even r>=Q/(1-Q^j), Qr/(delta r+p)>=1/(1-a Q^{j-1})>=1/(1-X), so the derivative is strictly positive. Induction proves the claim. At a=Q^2 we have positive curvature; as a tends to Q, r_even tends to infinity. This gives the unique analytic beta_n. Their strict order and limit follow from the z comparison for odd lag 1 in section 4.

For the sharp asymptotic of beta_n, use the three-pole expansion from the edge-profile note, now uniformly in a small left neighborhood of Q (choose the common analytic remainder radius rho>max(1/Q,1/a) below the next poles). With U=-u=Q^2/[(1-Q)(a+Q)] and B=K/(-1/a;Q)_infty,

    R_t=1-U Q^t+B(-a)^t+O_Q(rho^-t).

For odd t=2n-1, the difference between adjacent increments R_t-R_{t-1} and R_{t+1}-R_t has leading term U(1-Q)^2 Q^{t-1}-B(1+a)^2 a^{t-1}. At zero log-curvature the increment difference equals minus the product of increments divided by R_t, an O_Q(Q^{2t-1}) term. Since beta_n tends to Q and a<=Q, this yields

    ell log(beta_n/Q)=log[U(1-Q)^2/(B(1+a)^2)] at a=beta_n
                          + O_Q(sigma^ell), ell=2n-2, 0<sigma<1.

The logarithm has value -g0 and Q times its derivative is g1-2Q/(1+Q) at a=Q. Taylor expansion and exponentiation give the second-order expression in section 1.

## 6. Parity curvature and the even-deficit valley above resonance

When a<=Q both parity subsequences C_{2n+epsilon} are positive, increasing, strictly concave in the discrete sense: their increments are sums of two d's and decrease by section 2 (at equality at least one d positive). Hence both are strictly log-concave.

When a>Q, the edge-profile theorem gives odd d ratios <a and even ratios s_n=d_{2n}/d_{2n-1}>a strictly decreasing to a. The odd C subsequence is increasing; its successive increments d_{2n}-d_{2n+1} are strictly decreasing, since

    d_{2n+2}/d_{2n}
       = [delta (d_{2n+1}/d_{2n})+p]/(1-Q^{2n+2})
       < a^2/(1-Q^{2n+2}),
    (d_{2n+2}-d_{2n+3})/(d_{2n}-d_{2n+1})
       < a^2/[(1-Q^{2n+2})(1-a)] <=2/3.

Here delta=a-Q, p=aQ and a,Q<=1/2. Strict concavity gives strict log-concavity.

For the even subsequence x_n=C_{2n}, its increment is d_{2n-1}(s_n-1). The positive increments decrease strictly until the single peak (possibly at n=0 or with one plateau), by section 2 and strict decrease of s_n. Thus y_n=x_n/x_{n-1} decreases strictly while y_n>=1 and also through the transition below 1. In the decreasing region write H_n=x_{n-1}-x_n=d_{2n-1}(1-s_n)>0. We prove H_n has strictly decreasing ratios. The odd-d ratios d_{2n+1}/d_{2n-1}=(delta s_n+p)/(1-Q^{2n+1}) decrease strictly. Moreover the even ratios s_n are strictly convex as a sequence: the two-step map from the edge-profile proof is T_X(r)=[delta+c(r)(1-X)]/(1-QX), c(r)=p r/(delta r+p)>=Q for r>=a. The X derivative has sign Q delta-(1-Q)c(r)<=Q(a-1)<0. Its r derivative is positive and less than (Q/a)^2. Therefore

    0<s_{n+1}-s_{n+2}< (Q/a)^2 (s_n-s_{n+1}),

by comparing T_X(s_n) with T_{Q^2X}(s_{n+1}). Thus 1-s_n is increasing and strictly concave on the positive region, hence strictly log-concave. Its product with the odd d subsequence is strictly log-concave, proving the H ratio claim.

In this region y_{n+1}>y_n iff H_{n+1}/H_n<y_n (equality equivalence likewise). Once y increases it continues increasing by the decreasing H ratios; once equality occurs the next inequality is strict increase. Eventually y increases since H_{n+1}/H_n tends to a^2<1 while y_n tends to 1. This proves the single curvature switch and the single valley of y_n. For any positive lag l, y_{n+l}-y_n also changes sign at most once from negative to positive: before the valley both decrease, after it both increase, and on the straddling segment the first term increases as the second decreases. At most one equality is possible. Hence C_{2n+2l}/C_{2n} has the same single-valley pattern, by taking successive ratios. The statement includes the possibilities of a purely increasing finite restriction and an initial decreasing segment.

Finally condition on a fixed parity of j=J. When deficit t is odd and rank jump even, the C-odd log-concavity supplies strict MLR. For the even-deficit class the density ratios on common support are as just classified, and new upper support extends them to infinity. For any MLR established here, transfer to |Z| and diameter conditional on parity uses the fixed kernels of [A46, section 4](parametric-order-agent46.md): the ratios of consecutive Gaussian rows for fixed parity and increasing magnitude are strictly increasing (formula (6)), and the same holds for diameter and its fixed-index restriction (formula (7)). Pairing input 2x2 determinants with kernel 2x2 determinants proves TP2 preservation. This is a parity-specific statement; we do not infer unconditional spectral or diameter MLR from unconditional slack MLR.

## 7. Evidence and limits

Pinned mathematical dependencies: A75 joint module formula, blob dd25a323cee4cb5106b6425b150f21900b45581b; A46 TP2 kernels, blob 873c188b35cba60c842e4d7322c465f29dc4dddf; [A61 moving-edge theorem](continuous-edge-overshoot-agent61.md), blob 6309fe506cc9257a606b30f8dd6a1ebb5c19c335. The positive recurrence and its continued fractions establish all unbounded-rank conclusions by algebra and induction. Run python3 sims/rank_likelihood61.py: 256 exact parameter pairs, 840 threshold comparisons, 16640 rank-lag comparisons, 15224 parity-curvature/valley comparisons. Run lean sims/RankLikelihood61.lean under Lean 4.36.0-rc2: ten scalar arithmetic declarations, standard axioms only. These are supporting diagnostics/checked scalar identities, not end-to-end formalizations. External novelty and independent review remain pending; no additional original count.
