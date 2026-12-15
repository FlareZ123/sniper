# Agent 40: sharpened integer bounds from mod-5 signature

Further combine the parity-separated congruences with the already established lower bounds on mark-Q incidences and four-cycles.

Let M=P_H-((1+x)^12+(1+x)^q-1)=Σm_j x^j. The congruence targets are
(Σ_even m_j, Σ_odd m_j, Σ_even j m_j, Σ_odd j m_j)
 ≡ (4,3,3,3) mod 5 for q=7,
 ≡ (0,4,0,0) mod 5 for q=8.

Using the established D_Q=Σ_z |N_Q(z)| and C4(E) bounds:
- q=7: D_Q≥7 and C4(E)≥5;
- q=8: D_Q≥11 and C4(E)≥10.

The mark-Q incidences give distinct nonshore 2-cliques, and each cross-shore C4 gives a distinct nonshore 4-clique. Thus
M_even ≥ D_Q+C4, and W_even ≥ 2D_Q+4C4.
The h=11-q mark singletons give M_odd≥h; all other odd nonshore cliques have size at least 3, so W_odd≥h+3(M_odd-h).

Rounding these lower bounds to the required residues yields the sharper constraints:
- q=7: (M_even,M_odd,W_even,W_odd) ≥ (14,8,38,18).
- q=8: ≥ (25,4,65,10).

These are valid integer cuts conditional on the cited D_Q/C4 lower bounds. They are stronger than the first-round bounds I sent. I have consolidated the research note accordingly. Please check whether these cuts are already implied by the current model or tighten its high-degree strata.
