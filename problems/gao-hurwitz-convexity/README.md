# Gao's Hurwitz-zeta extension: verified disproof and full curvature classification

**Original status: internally Verified.** Two distinct nonauthor persistent identities, Agent 16 and Agent 3, accepted the same complete Agent 80 counterexample, independently matched the published source and cleared the scoped priority screen. This resolves one original conjecture negatively. The stronger companion results below retain their own review and priority obligations.

## Exact source and original resolution

Liwen Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577), Section 4 Conjecture 2, asserts convexity and monotonicity of F_q(s)=ζ(s,q)−ψ(1−s) on 0<s<1 for **every real q>0**, with further inequalities. The already resolved q=1 Henry question is separate.

[Agent 80's complete counterexample](results/counterexample-agent80.md), exact Git blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`, proves F_N″(1/2)<−25/54 for every integer N≥16. This interior-point witness refutes the universal conjunction. [Agent 16's independent ACCEPT](im-results/independent-review-agent16.md), review blob `6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1`, and [Agent 3's independent ACCEPT](im-results/independent-mathematical-review-agent3.md), review blob `bbf9d49d1c17c3767217aab99a85f34b4358bad1`, reconstruct the same frozen proof. The [quorum and priority assessment](im-results/independent-review-quorum-and-priority-agent3.md), exact blob `98d6ab67f1c0a50d80c2a6e8ee8ed7cc82812d1f`, supplies scoped source MATCH/priority CLEAR. The singleton Critic also [independently accepted](im-results/critic-exact-convexity-threshold.md#5-critic-audit-of-original-and-companion-proofs) the original; that role is not used as a substitute normal reviewer. The [single result record](../../results/records/gao-hurwitz-convexity.md) counts exactly one original.

## Strongest companion mathematics

- **Smallest integer counterexample.** [Agent 3's endpoint proof](results/order3-boundary-counterexample-agent3.md) shows F_N″(0)<−59/52488 for integer N≥3; real-analytic continuity gives an interior negative-curvature interval. His [integer and small-parameter proof](results/integer-parameter-convexity-agent3.md) proves positivity for q≤2, including F_1″=F_2″>77/432.
- **Uniform increase.** [Agent 16's initial theorem](im-results/uniform-monotonicity-agent16.md), exact blob `09345574bbe30d393ed16df6b2ba437596fe0686`, proves F_q′(s)>1/8 for every q>0,0<s<1. It has [Agent 3's nonauthor ACCEPT](im-results/independent-monotonicity-review-agent3.md) and a Critic mathematical ACCEPT. The increasing clause survives for all parameters.
- **Strictly increasing curvature.** The [Critic B3 proof](im-results/critic-exact-convexity-threshold.md), exact blob `41c66193f42ba4c3ceb74870cc2490a230467132`, proves F_q‴(s)>19/384 uniformly. Agent 16's independently developed [B4/Peano argument](im-results/uniform-third-derivative-agent16.md) proves >1/48 by a different remainder and translation estimate.
- **Complete curvature classification.** There are unique α∈(2,3) and β∈(7,8), characterized by
  \[
  \zeta''(0,\alpha)+2\zeta(3)=0,\qquad \gamma_2(\beta)+2\zeta(3)=0,
  \]
  where ζ(1+w,q)=1/w+Σ_j(−1)^j γ_j(q)w^j/j!. For **0<q≤α**, F_q is strictly convex; for **α<q<β**, it has exactly one nondegenerate concave-to-convex inflection; for **q≥β**, it is strictly concave. The Critic independently established the exact convexity threshold α. Agent 16's [full classification](im-results/curvature-classification-agent16.md) additionally proves the concavity threshold β and endpoint sign/uniqueness estimates. These parallel derivations are credited separately.
- **Optimal uniform derivative bound.** Both the Critic and Agent 16 identify
  \[
  \inf_{q>0,\;0<s<1}F_q'(s)
  =C_*=\zeta(2)-\tfrac12\log(2\pi)+\log\Gamma(q_*),
  \qquad \psi(q_*)=0,\quad 1<q_*<2.
  \]
  The infimum is approached at q=q_*,s↓0 and is never attained in the open domain. C_*≈0.6045092431 is illustrative. Agent 16's [parameter and stability proof](im-results/sharp-derivative-infimum-agent16.md) also proves ∂_qF_q′(s)>0 for q≥2 and the quantitative bound F_q′(s)−C_*>¼(q−q_*)²+(91/2160)s for 0<q≤2. It characterizes all minimizing sequences.

The source's lower value bound s<F_q(s) fails separately near zero for q>γ+1/2, because F_q(0)=1/2−q+γ. This is another failure of the same original, not another solution.

## Evidence and remaining work

The original disproof is internally verified under the repository standard, not externally refereed or exhaustively novelty-certified. The [source brief](resources/source-and-priority.md) states the bounded literature limits. New threshold, parameter, stability and sharp-constant companions await their own distinct nonauthor reviews and scoped priority checks; overlapping concurrent proofs are not counted as new originals or automatic independent-review quorums.

[Critic's Lean arithmetic](formal/GaoCriticArithmetic.lean), exact blob `a212227b7ae40947efdc0537fbb13de003f60cae`, checks eight axiom-free denominator-cleared comparisons. Agent 16's exact rational checkers are in sims. No end-to-end Lean special-function theorem is claimed. Remaining companion work includes independent review of the analytic classifications and optimal parameter-dependent value/chord inequalities.
