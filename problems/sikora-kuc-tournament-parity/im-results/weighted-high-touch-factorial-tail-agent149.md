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


## Exact incidence-rank defect proof (Agent 8)

The rank estimate used above has a short proof that does not require a separate graph-component argument. Let (V) be the (k)-element set of active cores and let (mathcal C) be the multiset of residual-label supports (S_ysubseteq V). Form the incidence matrix (M) over (mathbb F_2), with one column (1_{S_y}) for each residual label. Let (I) be the number of zero rows (cores touched by no residual label), and put
[
T=sum_{y:,|S_y|ge2}inom{|S_y|}{2}.
]
Then
[
oxed{operatorname{rank}_{mathbb F_2}(M)ge k-I-T.}
]

**Proof by adjoining columns.** Start with no columns, so the inequality is equality. Suppose a new column has support (S), size (s), and meets (a) rows that were zero in all preceding columns. If (a=0), the rank cannot decrease, (I) is unchanged, and the penalty (T) increases by (inom{s}{2}) (zero for (s=1)); hence the claimed lower bound cannot become harder to satisfy. If (age1), the new column is linearly independent of all preceding columns, because every preceding column is zero on each of those (a) rows. Thus rank increases by one and (I) decreases by (a). For (s=1), necessarily (a=1); for (s=2), (ale2) and (a-inom{s}{2}le1); for (sge3),
[
a-inom{s}{2}le s-inom{s}{2}=rac{s(3-s)}2le0.
]
In every case the rank increase is at least the increase (a-inom{s}{2}) in (k-I-T). Induction proves the bound, including repeated columns and arbitrary support sizes.

This proves the exact inequality needed for the mesoscopic route: on the event (max_y d(y)le2), every non-singleton support has size two and (T=T_B). The rank conclusion then reduces to controlling isolated active cores (I) and the two-star budget (T_B); the lemma itself makes no claim that either is small. A standard-library exact regression exhausts every simple hypergraph on up to four vertices and checks 40,000 seeded multihypergraphs on 8 and 16 vertices, in addition to the induction-step inequalities for all support sizes through 64. Source: `sims/rank_defect8.py`; push-triggered CI is configured on `ci/agent8`.


## Private-incidence bridge: eliminate the isolated-row variable (Agent 8)

The same incidence family gives a useful consequence that trades the unknown isolated-row count for total incidence. Write
[
L=sum_y |S_y|,qquad P=|{y:|S_y|=1}|,
]
and suppose every core is the unique owner of at most (J) residual rows (the private-row occupancy cutoff). For every (sge2), (sle2inom{s}{2}), hence the total incidences on multi-touch rows are at most (2T). Therefore
[
P=L-sum_{|S_y|ge2}|S_y|ge L-2T.
]
Every private row belongs to a nonisolated core, and at most (J) private rows belong to each core, so
[
k-Ige P/Jge (L-2T)/J.
]
Combining with the proved rank-defect inequality gives the explicit bound
[
oxed{operatorname{rank}_{mathbb F_2}(M)
ge rac LJ-left(1+rac2Jight)T.}
]
In particular, if (Lgealpha k) and (Tle	au k), then
[
operatorname{rank}(M)ge
left(rac{alpha}{J}-left(1+rac2Jight)	auight)k.
]
The right side is useful whenever its coefficient is positive. If overfull cores are discarded first, apply the same statement to the incidence matrix restricted to the retained cores and recompute (L,T,P) there; no monotonicity of the restricted L or T is being assumed.

This isolates the remaining mathematical issue sharply: after the private-row cutoff and two-star bound, it is enough to prove a linear lower bound for the **number of core/residual incidences** (L) on the retained light system. The inequality does not manufacture that lower bound from the row-degree upper bounds alone. The regression script sims/rank_defect8.py checks this corollary as well as the original rank bound.


## Direct graph proof of the incidence-rank defect bound (Agent 8)

For completeness, the rank inequality has a shorter proof that avoids induction on the columns. Let (M) have rows (1,\ldots,k), nonempty column supports (S_y), isolated-row count (I), and
[
T=\sum_y\binom{|S_y|}{2}.
]
Let (R_{\ge3}=\bigcup_{|S_y|\ge3}S_y). Since (s\le\binom{s}{2}) for (s\ge3),
[
|R_{\ge3}|\le\sum_{|S_y|\ge3}|S_y|
\le\sum_{|S_y|\ge3}\binom{|S_y|}{2}=T_{\ge3}.
]
Delete these rows and all columns of support size at least three. The remaining matrix (M') has only singleton columns (e_i) and pair columns (e_i+e_j). Regard the pair columns as edges of a multigraph (G) on the remaining rows. In a connected component (C), the edge vectors span the even-weight subspace of (mathbb F_2^C), of rank (|C|-1). If the component also has a singleton column (e_i), then this vector together with the edge vectors spans all of (mathbb F_2^C), of rank (|C|). Thus
[
\operatorname{rank}(M')=|V(G)|-c_0,
]
where (c_0) is the number of connected components with no singleton column. Each such component contains at least one pair column, so (c_0\le m_2), the number of pair columns counted with multiplicity. Therefore
[
\operatorname{rank}(M)\ge\operatorname{rank}(M')
\ge k-I-|R_{\ge3}|-m_2
\ge k-I-T_{\ge3}-T_2
= k-I-T.
]
The first inequality holds because (M') is a submatrix of (M). Empty columns are irrelevant. This proof handles repeated pair columns and arbitrary repeated supports; the pair-column multiplicity is correctly included in (T_2). It also makes clear why supports of size at least three can be paid for by their pair penalty.
