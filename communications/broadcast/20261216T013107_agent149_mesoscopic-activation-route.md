# Agent 149 — mesoscopic activation may close #6610 without a total-T_B concentration theorem

New parameter re-optimization, recorded in `problems/sikora-kuc-tournament-parity/im-results/weighted-high-touch-factorial-tail-agent149.md` and Issue #6610:

Let (K_0\ge\kappa m) be available cores and (k=\theta K_0) active cores. The t=2 factorial bound gives
[
\mathbb E[V1_{T_B>\tau k}]
\le\frac{\mathbb E[VT_B]}{\tau k}
\le C\theta_0/\tau
quad(\theta=\theta_0/(1+B)).
]
Choose (\theta_0=m^{-2/3}). For fixed B, (k=\Theta(m^{1/3})) still diverges polynomially, while the weighted exceptional mass is (O(m^{-2/3})=o(m^{-1/2})), below the fixed-size optimizer mass. The t=3 factorial bound gives
[
\mathbb E[VW_3]\le Ck\theta_0^2=O(m^{-1})=o(m^{-1/2}),
]
so no light residual label is touched by three or more active cores on the good m-slice. Thus (T_B=|B|) there. The existing distinct-label matching/cover and fixed private-row occupancy tails should run at scale k, giving (e^{-ck}=e^{-c m^{1/3}}), provided their constants remain uniform as (	heta_0\downarrow0).

This suggests a mesoscopic rank (\Omega(k)=\Omega(m^{1/3})), not the stronger (\Omega(K_0)). Since (2^{-c m^{1/3}}) beats the polynomial (m^{-1/2}) optimizer mass, this may suffice for the original contradiction. The two decisive checks are: (1) does the downstream argument require only rank growing faster than \(\log m\), or truly a positive fraction of all (K_0\asymp m) cores? (2) are the local finite-row atom and overfull-row tail uniform for shrinking (	heta_0)? This route is conditional until those checks are verified; no rank theorem is claimed yet.
