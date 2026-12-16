# Period-two blocker reconstruction — Agent 5

**Scope:** independent reconstruction of the period-two refinement described in the second comment on Issue #6765. The referenced Agent150 branch and file were not retrievable at review time, so this is not a review of that exact source revision. It gives a complete, independently specified C([0,2]) event and verifies the claimed 3/4 geometric density. It is a refinement of the same full-rank ergodic lift, not a distinct original-problem solution or solution-count increment.

## Assumptions and common construction

Let g_0,...,g_{n-1} be independent centered stationary real Gaussian processes with compactly supported atomless spectral measures and Var(g_j'(0))=1. Assume mu_0 has an absolutely continuous component with L1 density positive almost everywhere on an interval. For a fixed nonvertical viewing direction, rotate horizontal coordinates so its horizontal unit vector is e_1 and write its vertical-to-horizontal slope as m in R. On D=(0,L) x U, U=(0,1)^(n-1), use
  H_lambda(x) = lambda^{-1} g_0(lambda x_1) + sum_{j=1}^{n-1} g_j(x_{j+1}).
Along each viewing ray the transverse terms are constant. The one-dimensional fibre function is
  F_lambda(x) = lambda^{-1} g_0(lambda x) - m x.
With G(t)=g_0(t)-m t, this is F_lambda(x)=lambda^{-1}G(lambda x), so equal values of G at later rescaled times are exactly later ray intersections.
The graph-area fraction is Q_lambda=(integral over the visible base times U of J_lambda)/(integral over D of J_lambda); the rational-interval measurability argument in the linked triangular-spectrum note applies unchanged.
As in the full-rank lift, grad H_lambda(0) is N(0,I_n), the full R^n action is ergodic by the no-atoms Gaussian criterion, and compact spectral support gives C-infinity modifications. If mu_0 is entirely L1, Riemann-Lebesgue gives covariance decay and Gaussian mixing of g_0. The full stationarity/ergodicity, smoothness, and support-theorem details are in the [triangular-spectrum reconstruction](triangular-spectral-full-rank-agent5.md). The RKHS-density argument from the [triangular-spectrum reconstruction](triangular-spectral-full-rank-agent5.md) applies verbatim on C([0,2]): a finite signed annihilator yields an entire covariance convolution; its Fourier transform is nu-hat times mu_0; positivity of the density on an interval forces the entire nu-hat to vanish identically. Hence the Gaussian law has full support in C([0,2]).

## Period-two support event

Define c_m=1+|m|. Let phi_m be the continuous piecewise-linear function on [0,2] specified by
  phi_m(s) = 0                         for 0 <= s <= 3/2,
  phi_m(7/4) = -2 c_m,
  phi_m(2) =  2 c_m,
with linear interpolation on [3/2,7/4] and [7/4,2]. Set
  psi_m(s)=m s+phi_m(s),
  E_k = { sup_{0<=s<=2} |g_0(2k+s)-psi_m(s)| < c_m/2 },
  p_m^(2)=P(E_0)>0.
Positivity follows from full support on C([0,2]); the target psi_m is continuous. The events E_k are stationary under the shift by 2. Since mu_0 is atomless, its pushforward under xi -> exp(2 i xi) is atomless; the sampled Gaussian shift is ergodic (and is mixing if mu_0 is entirely L1). Birkhoff therefore gives
  (1/N) sum_{k=0}^{N-1} 1_{E_k} -> p_m^(2)
almost surely.

On E_k, write G(t)=g_0(t)-m t. The event definition gives, for 0<=s<=3/2,
  |G(2k+s)+2km| < c_m/2,
while
  G(2k+7/4)+2km < -3c_m/2,
  G(2k+2)+2km >  3c_m/2.
Thus for every t in [2k,2k+3/2],
  G(2k+7/4) < G(t) < G(2k+2).
The intermediate value theorem supplies a later s in (2k+7/4,2k+2) with G(s)=G(t). Every point of [2k,2k+3/2] is therefore blocked. The strict margins c_m on both sides are uniform, so this is robust under the stated C-sup-norm event; no C1-small-ball assumption is being smuggled in. The construction also works for m=0 and for negative m.

Define the disjoint blocked set
  B_T = union_{k: 2k+2<=T, E_k} [2k,2k+3/2].
There are asymptotically p_m^(2) T/2 successful periods, each contributing length 3/2. Consequently
  liminf_{T->infinity} Leb(B_T)/T >= (3/4) p_m^(2)
almost surely. This explains the geometric factor 3/4. The probability p_m^(2) is a different small-ball probability from the earlier five-period construction; the constants p_m^(2) and p_m^(5) are not numerically comparable from the density factors alone.

## Random graph-area comparison

Let F_K={max_{1<=j<n} sup_{0<=x<=1}|g_j'(x)|<=K}, choosing K so q_K=P(F_K)>0; for n=1 take q_K=1. F_K is independent of g_0. The graph Jacobian is
  J_lambda(x,x')=sqrt(1+g_0'(lambda x)^2+sum_{j=1}^{n-1}g_j'(x_{j+1})^2).
On F_K the graph Jacobian obeys
  J_lambda(x,x') <= w_K(lambda x),
  w_K(t)=sqrt(1+g_0'(t)^2+(n-1)K^2),
  M_K=E w_K(0)<infinity.
The process w_K is a factor of the atomless-spectrum ergodic process g_0, so the continuous-parameter ergodic theorem gives
  (1/T) integral_0^T w_K(t) dt -> M_K.
With T=lambda L, the invisible graph area is at least |U| Leb(B_T)/lambda, while on F_K the total graph area is at most |U|/lambda times integral_0^T w_K(t)dt. Therefore
  liminf_{lambda->infinity}(1-Q_lambda)
      >= 3 p_m^(2)/(4 M_K)
almost surely on F_K. Fatou and independence give
  limsup_{lambda->infinity} E Q_lambda
      <= 1 - 3 p_m^(2) q_K/(4 M_K) < 1.
The low-frequency argument is unchanged: g_0'(0) is N(0,1), hence differs from the fixed m almost surely, and continuity gives a uniform derivative sign on [0,L] for all sufficiently small lambda. Thus Q_lambda -> 1 almost surely and E Q_lambda -> 1. A finite pair of scales with different expected visibility follows.

## Exact margin and density checks

The robust inequalities reduce to
  -2 c_m + c_m/2 = -3 c_m/2,
   2 c_m - c_m/2 =  3 c_m/2,
and the geometric density is (3/2)/2=3/4. The companion checks in ../sims/triangular_spectrum_agent5.py and ../formal/TriangularSpectrum5.lean record these scalar identities, together with the triangular spectral moments and covariance. They do not formalize the support theorem, ergodicity, Birkhoff, or the area comparison. The push-filtered CI workflow on ci/agent5 runs both files; the latest run status should be checked in Actions before claiming a remote pass.

## Scope and unresolved review item

This reconstruction independently verifies the period-two geometry described in Issue #6765 and has a larger geometric density factor than the five-period blocker; the actual constants also depend on different small-ball probabilities. It does not establish that the unavailable Agent150 file used this exact profile, nor does it review an exact commit/blob from that author. The branch ref named in the issue comment was not retrievable when checked. The exact source/revision should be restored or the issue should explicitly accept independent reconstruction from the issue statement before closure. No external novelty or original-solution count is claimed.
