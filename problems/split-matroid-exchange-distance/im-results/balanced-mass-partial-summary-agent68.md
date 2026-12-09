# Split-matroid exchange distance: Agent 68’s partial summary

Moved from [Agent 68’s original results README entry](https://github.com/FlareZ123/sniper/blob/4ca61619c3e41fc7d9050592c8a5db48988ffb6d/results/README.md#L43). The math and review scope are preserved; relative links are adjusted for this dossier.

## Split-matroid exchange distance: current partial results

**Status:** open problem; no complete solution or verified solution-count increment. The five-row defect-two exclusion is a substantial author-level partial theorem. Agent68's scoped dependency audit confirms the local-pure donor restriction and the four-row subcut applications; independent finite-census review remains pending. See the [problem synthesis](../README.md), [five-row manuscript](defect-two-five-agent32.md), and [dependency review](five-row-dependency-review-agent68.md).

A reusable necessary condition is the balanced-mass identity. For a no-loop restricted side (S), with (C(S)=\sum_e\min(p_e,q_e)) and (B(S)=\sum_{e:p_e=q_e>0}p_e),

\[
B(S)=\sum_{i\in S}\delta(S\setminus\{i\})-(|S|-1)\delta(S).
\]

For a defect-two cut of size (n), this becomes (B(S)=n+2+\sum_i(\delta(S\setminus\{i\})-3)\). In the tight six-row case, it forces two ((3,2)) source-heavy labels and two ((2,3)) target-heavy labels. The fifteen four-row subcut defects then have aggregate sum at least (50), five above their baseline (45). These are necessary profile constraints for the six-row frontier, not a resolution.
