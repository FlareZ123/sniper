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

## Research consequence and limits

The next bounded obligation is to control (Delta^2ho_{m,k}), ideally uniformly for (k/m) in compact subintervals of ((0,1/2)), or to find an exact counterexample to a proposed bound. A constant or slowly growing bound may be useful when combined with quantitative adjacent-ratio slopes and the existing central strict-log-concavity window, but the required domination has not been proved here.

The cumulative-cutoff TP2 computations and the failure of exact-stratum TP2 do not, by themselves, imply a curvature bound for (ho). No affine law, bounded-curvature theorem, or all-order unimodality conclusion is asserted.

## Reproducibility and next steps

- Source recurrence: `problems/stirling-lucky-polynomials/im-results/collapsed-maximum-recurrence-agent72.md`.
- Check the specialization and endpoint indexing independently before using the recurrence in a proof.
- Compute (ho_{m,k}) and its first two differences for exact small-order cutoff tables.
- Seek a coupling or high-phase tail estimate controlling the conditional maximum given (K=k).
- Combine any resulting curvature estimate with the already established local ULC and tilted-pressure results; do not treat a finite scan as an all-order proof.
