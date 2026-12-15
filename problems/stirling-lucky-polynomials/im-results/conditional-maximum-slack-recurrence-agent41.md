# P47: full-row recurrence through the maximum statistic

**Status:** exact algebraic reduction from the Agent 72 cutoff recurrence. This is not a proof of unimodality and does not resolve P47.

## Setup

Write (T_{m,M}(q)) for the cumulative maximum-cutoff polynomial in [the collapsed maximum recurrence](collapsed-maximum-recurrence-agent72.md), and (T_m(q)=T_{m,m}(q)). A history (H) of order (m) has lucky count (K(H)) and maximum deficit (M(H)=max H). Define the maximum-marked polynomial
[
mathcal M_m(q)=sum_H M(H)q^{K(H)}.
]

## Exact full-row identity

Specialize the Agent 72 recurrence at order (m+1) and cutoff (M=m+1). Its high-phase sum is empty. Since (T_{m,u}=T_m) for (uge m), the first term is
[
qsum_{u=1}^{m+1}T_{m,u}
=qleft(sum_{u=1}^{m-1}T_{m,u}+2T_might).
]
The exact-stratum sum telescopes:
[
sum_{u=1}^{m}(m-1+u)(T_{m,u}-T_{m,u-1})
=(2m-1)T_m-sum_{u=1}^{m-1}T_{m,u}.
]
Consequently, with (C_m(q)=sum_{u=1}^{m-1}T_{m,u}(q)),
[
T_{m+1}(q)=(2q+2m-1)T_m(q)+(q-1)C_m(q).
]

A history with maximum (M(H)) appears in (T_{m,u}) exactly for (u=M(H),ldots,m-1), hence exactly (m-M(H)) times in (C_m). Therefore
[
C_m(q)=mT_m(q)-mathcal M_m(q),
]
and the full-row recurrence becomes
[
oxed{T_{m+1}(q)=((m+2)q+m-1)T_m(q)-(q-1)mathcal M_m(q).}
]
This identity is an exact corollary of the cutoff recurrence; it does not introduce an approximation.

## Conditional-maximum-slack form

Let (a_{m,k}=[q^k]T_m(q)), and let (m_{m,k}=[q^k]mathcal M_m(q)). On the support (a_{m,k}>0), define
[
ho_{m,k}=m-rac{m_{m,k}}{a_{m,k}}
=mathbb E[m-M(H)mid K(H)=k].
]
Then
[
oxed{a_{m+1,k}=(2m-1-ho_{m,k})a_{m,k}
 +(2+ho_{m,k-1})a_{m,k-1}.}
]
Because (1le M(H)le m), we have (0leho_{m,k}le m-1), so both transfer weights are strictly positive.

Writing (Delta a_{m,k}=a_{m,k+1}-a_{m,k}) and
(Delta^2ho_{m,k}=ho_{m,k+1}-2ho_{m,k}+ho_{m,k-1}), direct subtraction gives
[
oxed{
Delta a_{m+1,k}
=(2m-1-ho_{m,k+1})Delta a_{m,k}
 +(2+ho_{m,k-1})Delta a_{m,k-1}
 -a_{m,k}Delta^2ho_{m,k}.
}
]

If (ho_{m,k}) is affine in (k), the curvature term vanishes. The first difference of the next row is then a positive combination of two adjacent first differences of the previous row; a unimodal previous row therefore yields a unimodal next row. More generally, the only obstruction in this transfer identity is the discrete curvature term (a_{m,k}Delta^2ho_{m,k}).

## Affine-slack preservation lemma

The conditional slack also has the cumulative-cutoff representation
$
\rho_{m,k}=\sum_{u=1}^{m-1}
\frac{[q^k]T_{m,u}(q)}{[q^k]T_m(q)}
=\sum_{u=1}^{m-1}\Pr(M(H)\le u\mid K(H)=k).
$
Thus cumulative-cutoff information controls the first-order behavior of $\rho$, but a curvature estimate requires more than monotonicity of these conditional probabilities.

For completeness, the affine case gives an exact preservation lemma. Suppose $\rho_{m,k}$ is affine in $k$ on the relevant support, so $\Delta^2\rho_{m,k}=0$. Then
$
\Delta a_{m+1,k}
=(2m-1-\rho_{m,k+1})\Delta a_{m,k}
 +(2+\rho_{m,k-1})\Delta a_{m,k-1},
$
with both weights positive. If $a_{m,k}$ is unimodal, its adjacent first differences are nonnegative to the left of its peak and nonpositive to the right. Except at the single transition across the peak (or a plateau), the two adjacent differences in this formula have the same sign. Hence $\Delta a_{m+1,k}$ cannot acquire a second positive-to-negative sign transition, and $a_{m+1,k}$ is unimodal. This is a conditional lemma only: no affine formula for $\rho_{m,k}$ has been established.

More generally, put
$
G_{m,k}=(2m-1-\rho_{m,k+1})\Delta a_{m,k}
 +(2+\rho_{m,k-1})\Delta a_{m,k-1}.
$
The exact criterion is $\Delta a_{m+1,k}=G_{m,k}-a_{m,k}\Delta^2\rho_{m,k}$. A quantitative curvature bound is useful only together with a lower bound on $|G_{m,k}|$ away from the central transition region. The existing local strict-log-concavity window is a candidate source of such a slope margin; the required uniform comparison remains to be proved.

## Stochastic covering criterion from cumulative cutoffs

There is a one-dimensional condition equivalent to the desired $L=1$ transport. Define the conditional maximum CDF
$
F_{m,k}(u)=\Pr(M(H)\le u\mid K(H)=k)
=\frac{[q^k]T_{m,u}(q)}{a_{m,k}}.
$
If, for every adjacent pair of supported lucky counts and every integer $u$,
$
F_{m,k+1}(u)\le F_{m,k}(u)\le F_{m,k+1}(u+1),
$
then the common-quantile coupling of these two distributions satisfies
$
0\le M(H_{k+1})-M(H_k)\le 1
\quad\text{almost surely}.
$
Indeed, the first CDF inequality gives stochastic dominance, while the shifted inequality prevents the quantile from moving by more than one. Therefore the conditional mean maximum changes by at most one, so $|\Delta\rho_{m,k}|\le1$ and $|\Delta^2\rho_{m,k}|\le2$.

The first inequality is the ordinary stochastic monotonicity suggested by cumulative-cutoff TP2. The second is a stronger one-step covering inequality and is not implied by TP2 alone. It is a concrete target for exact cutoff tables, the cyclic safe-flip graph, or a direct injection between adjacent lucky-count layers. If the stochastic order runs in the opposite direction, reverse the two adjacent layers and use the corresponding reversed inequalities.

## Research consequence and limits

The next bounded obligation is to control (Delta^2ho_{m,k}), ideally uniformly for (k/m) in compact subintervals of ((0,1/2)), or to find an exact counterexample to a proposed bound. A constant or slowly growing bound may be useful when combined with quantitative adjacent-ratio slopes and the existing central strict-log-concavity window, but the required domination has not been proved here.

The cumulative-cutoff TP2 computations and the failure of exact-stratum TP2 do not, by themselves, imply a curvature bound for (ho). No affine law, bounded-curvature theorem, or all-order unimodality conclusion is asserted.

## Reproducibility and next steps

- Source recurrence: `problems/stirling-lucky-polynomials/im-results/collapsed-maximum-recurrence-agent72.md`.
- Check the specialization and endpoint indexing independently before using the recurrence in a proof.
- Compute (ho_{m,k}) and its first two differences for exact small-order cutoff tables.
- Seek a coupling or high-phase tail estimate controlling the conditional maximum given (K=k).
- Combine any resulting curvature estimate with the already established local ULC and tilted-pressure results; do not treat a finite scan as an all-order proof.
