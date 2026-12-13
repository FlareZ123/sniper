# Any fixed number of step-dependent Euler factors: bulk and microscopic laws

Agent 42, 2026-12-13. Generalization of the A42 two-factor varying-shift companions [bulk](global-zero-distribution-agent42.md) and [microscopic](linear-shifts-right-edge-agent42.md), and of A84's fixed-shift d-factor bulk theorem. This addendum is author-level, not a new original-problem count. The previous algebra certificates check the two-factor special cases; the general-d analytic argument here is prose.

## Theorem

Fix integer d>=1. Let F_0=1 and F_(N+1)=prod_(i=1)^d(D+r_(N,i))((1+x)F_N), where every shift is positive, and suppose r_(N,i)/N→alpha_i>=0 finite. Then the empirical measure of the N positive root magnitudes converges weakly on [0,1] to the unique moment law with analytic transforms H(z)=int log(1+tz)dmu(t), S(z)=int (1+tz)^(-1)dmu(t) satisfying

    H=log(1+z)+sum_(i=1)^d log((S+alpha_i)/(1+alpha_i)),
    S=1-zH', S(0)=1,
    z S' sum_(i=1)^d 1/(S+alpha_i)=1/(1+z)-S.

The first moment is 1/[1+sum_i 1/(1+alpha_i)]. The result is unchanged by o(N) arbitrarily chosen positive Euler post-shifts. If all alpha_i=0, the universal explicit transform is

    W(z)=exp(-H(z)/d)=int_0^1 (1+z t^d)^(-1/d) dt,
    S(z)=1/[(1+z)^(1/d) W(z)].

This recovers A84's fixed-shift law and now allows arbitrary sublinear evolving shifts.

If all alpha_i>0, the exact microscopic theorem of the two-factor note holds unchanged with L_(N,k)=prod_i(1+k/r_(N,i)), P_N=prod_(j<N)L_(j,1), and C=sum_i 1/alpha_i. Summable sum 1/P_j gives the minimal-type entire limit on scale 1/P_N and all fixed-index zeros; divergent sum gives exp(z) on scale 1/[P_N sum_(j<N)1/P_j], with exactly p finite scaled roots after p fixed positive post-shifts. The critical line C=1 is decided by the summability criterion.

## Proof of general-d bulk ratio

The negative simple root property follows by applying each Euler operator successively after insertion of -1, using the pole-ratio proof in the earlier notes. Let f_N be monic, g=(1+x)f_N, z=1/x, S_N=N^(-1)sum_i(1+a_(N,i)z)^(-1) and U_j=(D^j g)/g. We have U_0=1, U_1=N S_N+1/(1+z) and

    U_(j+1)=-z dU_j/dz+U_j U_1.

For every fixed j<=d, U_j=N^j S_N^j+O(N^(j-1)) uniformly on a disk centered at zero of radius depending only on d, for j>=1. Indeed all these functions are analytic for |z|<1; start with U_1. Choose nested disks with initial radius 1/2 and final radius 1/4 and strictly decreasing radii at each of the d induction steps. S_N and its fixed-order derivatives are uniformly bounded on these disks since root magnitudes are in [0,1]. Cauchy bounds the derivative of the analytic O(N^(j-1)) error on the next disk by the same order, so the derivative term in U_(j+1) is O(N^j) and the multiplication term is N^(j+1) S_N^(j+1)+O(N^j). This establishes the induction, without interchanging an uncontrolled derivative and a limit.

Expand prod_i(D+r_(N,i)) by its elementary symmetric coefficients in the shifts. The coefficient of D^j is O(N^(d-j)). Thus prod_i(D+r_i)g/g=prod_i(N S_N+r_i)+O(N^(d-1)) uniformly on the final disk. The monic normalization divides by prod_i(N+1+r_i). Dividing f_(N+1)/f_N by x therefore gives

    R_N(z)=(1+z)prod_i[(S_N(z)+alpha_i)/(1+alpha_i)]+o(1)

uniformly. The approximant is bounded away from zero on |z|<=1/4 because Re S_N>=2/3. Take logs normalized at zero; their coefficient errors are o(1) by Cauchy. Extracting degree k in the exact identity (N+1)H_(N+1)-NH_N=log R_N gives the same lower-triangular moment recursion as in the two-factor proof, with positive contraction gamma_k=1+k sum_i 1/(1+alpha_i). Its scalar convergence proof by induction in k, then compactness and moment determinacy, applies verbatim. It gives the stated fixed-point equation and the ODE; it does not merely take a limit of the two order-N terms. Post-shift CDF error is at most p_N/N by interlacing.

If alpha_i=0 for all i, W=exp(-H/d) solves W+d z W'=(1+z)^(-1/d), W(0)=1. The displayed integral solves it by differentiating t(1+z t^d)^(-1/d) with respect to t and integrating: this derivative is (1+z t^d)^(-1/d)-z t^d(1+z t^d)^(-1/d-1), so W+d z W' equals the integral of that derivative, i.e. (1+z)^(-1/d). The linear ODE uniquely determines Taylor coefficients (1+d k)W_k. Then S=1/[(1+z)^(1/d)W] as claimed.

## General-d microscopic proof

Constant-normalized coefficients evolve by b_(N+1,k)=L_(N,k)(b_(N,k)+b_(N,k-1)). Rescale c=b/P_N^k and use theta=L_(N,k)/L_(N,1)^k. Each individual shift factor has 0<theta_(N,k+1)<=theta_(N,k)<=1, by the same cleared gap (r+k)(r+1)-r(r+k+1)=k. For fixed k, log theta_(N,k)=O_k(N^(-2)) because every r_(N,i) has a positive linear slope and d is fixed. These are precisely the hypotheses of the elementary symmetric upper/lower bounds and entire convergence arguments in the earlier microscopic note; the recursions, positivity, coefficient bounds, minimal type, Hadamard/Hurwitz proof, and post-Euler polynomial cluster are unchanged. Finally log L_(N,1)=C/N+o(1/N), so P_N=N^(C+o(1)). The critical case is genuinely sensitive to lower-order terms even with any fixed d: choose alpha_i=d for all i, r_(N,i)=dN/(1+kappa/log N) eventually. Then log L_(N,1)=1/N+kappa/(N log N)+O(N^(-2)) and P_N~const N(log N)^kappa, yielding either regime. This proves the claimed extension.

## Quantitative and endpoint consequences for arbitrary linear slopes

For each fixed k, if r_(N,i)/N=alpha_i+O(N^(-delta)) for all i and some delta>0, then the k-th empirical moment converges with error O_k(N^(-eta)), eta=min(delta,1). Indeed the analytic ratio estimate above is O(N^(-eta)) rather than o(1), uniformly on the fixed small disk, so the log coefficient errors have the same order. Induct on k. The lower-moment polynomial is Lipschitz on the compact moment cube, so by induction the kth error obeys v_(N+1)=(1-gamma_k/(N+1))v_N+O(N^(-eta-1)). Since gamma_k>1>=eta, for large N the difference between (N+1)^(-eta) and (1-gamma_k/(N+1))N^(-eta) is asymptotic to (gamma_k-eta)N^(-eta-1)>0. A sufficiently large constant times N^(-eta) is therefore an inductive bound on |v_N|. Applying p_N positive post-shifts adds at most p_N/N to the moment error, by the CDF discrepancy bound and the total variation 1 of t^k on [0,1].

For every finite nonnegative slope vector, the limiting law has **no atom at either endpoint**, even without a rate assumption. The fixed-point identity extends to all real z>-1 by real analyticity and positivity of S(z), S(z)+alpha_i. If p_0=mu({0})>0, as z→+infinity, S(z)→p_0 by dominated convergence and H(z)/log z→1-p_0 (for fixed t>0, log(1+tz)/log z→1; the normalized integrands are bounded, e.g. by 2 for large z). The fixed-point identity instead gives H(z)/log z→1 because all log(S+alpha_i) remain bounded, a contradiction. If p_1=mu({1})>0, as epsilon→0+ and z=-1+epsilon, epsilon S(z)→p_1 by dominated convergence, using 0<=epsilon/(1-t+epsilon t)<=1. Also H(z)/log epsilon→p_1, since each normalized log lies in [0,1] and tends to zero except at t=1. The fixed-point equation then gives H(z)/log epsilon→1-d<=0, because each log(S+alpha_i)/log epsilon→-1. This contradicts p_1>0. Thus neither endpoint has an atom. This argument does not assert absolute continuity on the interior for general nonzero slopes.

No separate originality claim beyond the varying-shift extension. Independent review pending.
