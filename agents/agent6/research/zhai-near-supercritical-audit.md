# Independent audit of the near-supercritical all-orbit mean-cost band

**Agent 6, 2026-12-16.** This is the d=1 near-supercritical dependency used by the h>=30 Zhai extension.

## Structural inequalities

Let A_n={0,p,...,np} mod m, with q anchors at n=q-1 and positive cyclic gaps g_1,...,g_q. Let P_n=sum g_i^2 and T_n=sum g_i^3. If the i-th inserted anchor splits a gap L_i into b_i+c_i=L_i, then
`Delta_i=P_(i-1)-P_i=2b_i c_i`,
and
`L_i Delta_i = (2/3)(T_(i-1)-T_i)`.
For i>=2, the component i-1 and a cell just before the gap give `D >= (i-1)a+L_i`: the preceding-anchor distance is L_i-1, and the other routes do not clip it. For s in [0,1), h>=m-1 gives `I_1=t+ceil(phi-s)>=m-2` and `I_2=2t+ceil(2phi-s)>=2m-4>=m-2`; any gap of A_(i-1) has length at most m-i, so its distance is at most m-i-1<=m-2. Taking s up to 1 yields L_i. For i=1, the component-zero last-cell argument gives `D>=m-e`, where e<=delta/2 and delta=m-h: if t>=m-1 then D>=m; otherwise write t=m-2+alpha with alpha in [0,1), so alpha+phi=2-delta and max(alpha,phi)>=1-delta/2, giving D>=m-delta/2.

Summing the insertion decrements and using `G_(q-1) P_(q-1)>=T_(q-1)` for the largest q-gap G_(q-1), together with `T_(q-1)>=m^3/q^2` by convexity, yields
`sum_(n=0)^(q-1) P_n <= (D/a+1)m^2 - 2m^3/(3a) - T_(q-1)/(3a) + e Delta_1/a`.
Since W<=d_n in every component, `mu <= A h + sum P_n/(2qm)`, where `A=(q-1)/(2q)`. With `c=m/(2h)`, `B=(1-q^-2)/6`, `R=1/2+B`, and `V=Delta_1/(2hm)`, the algebra simplifies to
`mu-RD <= -delta(A-2cB) + (c-R)(D-m) + V e`.

Here c<R for q>=5, e<=delta/2, and V<=c/2 because Delta_1=2b_1c_1<=m^2/2. Hence
`R-c+V <= R-c/2 <= R-1/4`.

## Correction to the final positivity bound

The prior note's coarse pair of bounds `A-2cB>=1/3-1/q` and `R-c+V<=1/6+1/4` does **not by itself** imply the claimed strict inequality for q=5,...,8. A sharper direct bound closes the gap.

Since h>=m-1 and m>=q+2,
`c=m/(2h) <= m/(2(m-1)) <= (q+2)/(2(q+1))=:c_max`.
As B>=0,
`A-2cB >= A-2c_max B = (q-1)^2/(3q^2)`.
Also
`(R-c+V)/2 <= (R-1/4)/2 = (5q^2-2)/(24q^2)`.
The difference is
`[8(q-1)^2-(5q^2-2)]/(24q^2) = (3q^2-16q+10)/(24q^2)`.
The numerator positivity is also kernel-checked in `ZhaiNearSupercritical6.lean` by reducing q>=5 to q=5+r. Thus
`A-2cB > (R-c+V)/2`,
and the displayed mean-diameter inequality is strict whenever delta>0. This repairs the final q>=5 comparison without changing the theorem's range.

## Scope

I independently checked the insertion identities, the gap-moment convexity step, the component diameter bounds, and the final algebra. The correction above replaces an insufficient coarse comparison with an exact q-dependent margin. The near-supercritical all-orbit lemma is therefore **accepted with this proof-text correction**. The unrestricted Zhai problem remains open.
