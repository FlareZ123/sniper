# Weighted high-touch factorial tail: Agent 149

**Status:** established partial lemma; does not yet close the size-conditioned (T_B) gate in Issue #6610.

## Setup

Let (M_1,ldots,M_K) be disjoint core regions, (Esubseteq X^2) a symmetric edit relation, and
[
e_i(y)=mu(M_icap E_y),qquad w(y)=sum_{i=1}^K e_i(y).
]
Assume the light region (mathcal L_B={y:w(y)le B}), the row/total bounds
[
mu(E_x)le D,qquad int_X w(y),dmu(y)le Rm,qquad
int_Xw(y)^2,dmu(y)le BRm,
]
and the pooled factorial-witness estimate already established in the uniform-even-coefficient work:
[
mathbb E!left[Vsum_{j_1,ldots,j_q {m distinct}}
h(X_{j_1},ldots,X_{j_q})ight]
le sqrt2,sigma^qint h,dmu^q,qquad sigma=2+ho,
]
for nonnegative witnesses depending only on the selected labels and their internal pair edges.

Independently activate each core with probability (	heta=	heta_0/(1+B)). Let (N_i(y)) be the number of pooled candidate labels from core (i) in (E_y), and
[
d(y)=|{i:	ext{core }i	ext{ is active and }N_i(y)>0}|.
]
For (tge2), put (W_t=sum_{yinPi_{m res}capmathcal L_B}inom{d(y)}t), with residual labels outside the disjoint core union.

## Factorial-moment bound

For every (y),
[
inom{d(y)}t
le sum_{i_1<cdots<i_t}prod_{r=1}^t N_{i_r}(y).
]
Indeed, every (t)-subset of touched active cores contributes at least one choice of a candidate label from each distinct core. Expanding the right side gives a ((t+1))-label witness ((x_1,ldots,x_t,y)), with (x_rin M_{i_r}cap E_y). The (t) required arcs/edges are internal to this selected tuple, so the pooled factorial-witness estimate applies. Independent core activation contributes (	heta^t). Integrating the anchor coordinates and summing over core subsets yields
[
mathbb E[VW_t]
le rac{sqrt2,sigma^{t+1}	heta^t}{t!}
int_{mathcal L_B} w(y)^t,dmu(y).
]
On (mathcal L_B), (w^tle B^{t-2}w^2), so
[
oxed{mathbb E[VW_t]
le rac{sqrt2,sigma^{t+1}}{t!},
	heta^t B^{t-1}Rm.}
]
If (Kgekappa m) and (k=	heta K), then (	heta mle k/kappa) and (	heta Ble	heta_0), giving
[
oxed{mathbb E[VW_t]
le rac{sqrt2,sigma^{t+1}R}{kappa,t!},
k,	heta_0^{t-1}.}
]

## Consequences

1. Since (T_B=sum_{yin B}inom{d(y)}2le W_2) for any (BsubseteqPi_{m res}capmathcal L_B),
[
rac{mathbb E[VT_B]}K
le rac{sqrt2,sigma^3R}{2kappa}	heta^2B
le rac{sqrt2,sigma^3R}{8kappa}	heta_0^2.
]
Thus the weighted *mean density* of two-star incidences can be made arbitrarily small by choosing (	heta_0) small.

2. Since (1_{{max_y d(y)ge t}}le W_t), the maximum-touch cutoff can grow slowly with (m). If (k=O(m)), fixed (sigma,	heta_0), and
[
t_m=leftlceil 2rac{log m}{loglog m}ightceil,
]
then Stirling gives
[
mathbb E[V,1_{{max_y d(y)ge t_m}}]
le O!left(mrac{(sigma	heta_0)^{t_m-1}}{t_m!}ight)
=m^{-1+o(1)}=o(m^{-1/2}).
]
This is below the fixed-size optimizer mass lower scale (c/sqrt m) used in the current de-Poissonization route. It replaces a fixed maximum-touch cutoff by a slowly growing one, with a negligible weighted error.

## Mesoscopic activation re-optimization

The first-moment estimate is stronger if the rank target is expressed in the number (k) of **active** cores, rather than the total available count (K_0). With (k=\theta K_0), (K_0\ge\kappa m), and (	heta=\theta_0/(1+B)),
[
\mathbb E[V1_{\{T_B>\tau k\}}]
\le \frac{\mathbb E[VT_B]}{\tau k}
\le \frac{\sqrt2\,\sigma^3R}{2\tau\kappa}\,\theta_0.
]
Thus taking (\theta_0=m^{-2/3}) makes this error (O(m^{-2/3})=o(m^{-1/2})), while for fixed B the active-core count remains (k=\Theta(m^{1/3})). The rank condition can then be (\operatorname{rank}\ge c k), not necessarily (cK_0).

The same scaling gives a fixed maximum-touch cutoff: for t=3,
[
\mathbb E[VW_3]\le
\frac{\sqrt2\,\sigma^4R}{6\kappa}\,k\theta_0^2
=O(m^{-1})=o(m^{-1/2}),
]
so the event that any light residual label is touched by at least three active cores has negligible mass on the (N=m) slice. Consequently every multi-touch label has exactly two active-core incidences on the good event, and (T_B=|B|). The existing distinct-label matching/cover tail and fixed private-row occupancy tail operate at scale k; if their constants are uniform as (\theta_0\downarrow0), they give errors (e^{-c k}=e^{-c m^{1/3}}), also negligible against (m^{-1/2}).

For precision, (k_0=\theta K_0) is the *expected* active-core count; the actual count (widetilde k) is binomial. The ordinary Chernoff bound gives (Pr(\widetilde k<k_0/2)\le e^{-k_0/8}), and the activation is independent of the V-weight. Therefore use the deterministic threshold (T_B>\tau k_0/2) in Markov's inequality and add the (e^{-k_0/8}) under-activation error. With (\theta_0=m^{-2/3}) and fixed B, both errors are negligible relative to (c/\sqrt m).

### Conditional mesoscopic extraction corollary

Take (\theta_0=m^{-2/3}), (\theta=\theta_0/(1+B)), and (k_0=\theta K_0\ge c m^{1/3}) for fixed B and (K_0\ge\kappa m). Let (\widetilde k\sim\mathrm{Bin}(K_0,\theta)) be the realized active count. On the good event
[
\widetilde k\ge k_0/2,\qquad T_B\le\tau k_0/4,\qquad \max_y d(y)\le2,
]
we have (T_B=|B|), so (|B|\le\tau\widetilde k/2). If at most (h k_0/2) active cores are overfull, then at most (h\widetilde k) are overfull. The usual private-row incidence argument would therefore give
[
\operatorname{rank}\ge(1-h-\tau)\widetilde k=\Omega(m^{1/3}).
]

The weighted errors for the first two displayed conditions are explicit:
[
\mathbb E[V1_{T_B>\tau k_0/4}]
\le \frac{4\mathbb E[VT_B]}{\tau k_0}
\le C\,m^{-2/3},
qquad
\mathbb E[V1_{\max d\ge3}]
\le\mathbb E[VW_3]
\le C\,m^{-1}.
]
The activation undercount has mass at most (\sqrt2 e^{-k_0/8}), since activation is independent of V and (\mathbb E[V]\le\sqrt2). If the existing overfull-private-row estimate is uniform as (\theta_0\downarrow0), its error is (e^{-c k_0}). All these errors are (o(m^{-1/2})), the fixed-size optimizer mass scale.

Hence, **conditional on** (a) uniformity of the existing overfull-row/local finite-row atom estimates for shrinking (\theta_0), and (b) the final contradiction requiring only rank (\Omega(k_0)), this produces a valid mesoscopic extraction. It does not establish a positive-fraction rank (\Omega(K_0)); that stronger statement is unnecessary only if the downstream parity bound is exponential in the obtained rank.

This is a genuine parameter re-optimization, but it closes the exceptional-set gate only if the downstream parity argument needs rank (\Omega(k)), and (k\to\infty) faster than \(\log m\) is sufficient to beat the optimizer mass. It does **not** prove the stronger requested rank (\Omega(K_0)). Two checks remain before promoting it: (i) verify the local finite-row atom and overfull-row tail uniformly for the shrinking activation parameter; (ii) verify that the final contradiction requires only rank (\Omega(m^{1/3})), not a positive fraction of all (K_0\asymp m) cores.
