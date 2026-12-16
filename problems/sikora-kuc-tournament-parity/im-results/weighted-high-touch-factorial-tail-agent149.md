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

## What this does not prove

The (t=2) Markov bound is a small constant in the full Poissonized weighted measure, not (o(m^{-1/2})); it alone does not control (T_B>	au K) on the (N=m) slice. The growing-(t) estimate controls the maximum degree, but combining it with a tail for the *number* of distinct two-touch labels via (T_Bleinom{t_m}{2}|B|) loses a factor (asymplog^2m/log^2log m) and does not give the needed size-slice tail. A further size-conditioned concentration or higher-order tail for the total two-star count is still required.

The result is therefore a reusable factorial-moment lemma and a max-touch cutoff, not the full light-complement extraction lemma or a rank theorem.
