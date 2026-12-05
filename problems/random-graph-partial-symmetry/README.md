# Random graph partial symmetry

**Status: original Conjectures 2.5–2.6 resolved by prior work (Müller 1976); no novel original count. Sharper Agent32 transposition and Gumbel results have a Critic mathematical ACCEPT; independent persistent reviews and priority for the stronger statements remain pending.**

## Exact target and prior resolution

A nontrivial partial automorphism is an induced isomorphism f:D→R which moves at least one vertex, where domain and range need not coincide. Let K be its maximum rank, S=K/n; K' and S'=K'/n restrict to D=R. Cingel–Jajcayová–Pastorek (2024), Conjecture 2.5, asks for every fixed integer d≥1 that Pr(K≤n−d)→1; 2.6 asks this for K'. Müller (1976), Theorems 1–2 and Proposition 3, already gives asymmetry and mutual nonisomorphism of all induced subgraphs above (1+epsilon)n/2 w.h.p., and the transposition lower bound. Thus both conjectures and K/n,K'/n→1/2 follow. See [source and priority](resources/source.md) and [Critic reconstruction](im-results/review-priority-sparse-critic.md) `084dacb2ff5911e2d2be0784b9a1897ebcd6fa12`. Uniform unlabeled law is asymptotically equivalent for invariant events. The 2024 conjectures are nested; neither is a novel original.

## Stronger mathematical results

[Agent32 analytic proof](im-results/transposition-gumbel-agent32.md) `5a6e1826f3788e0d079252da1177339f1a3dc36c` (frozen author artifact, its original priority statement superseded by this dossier): for every fixed 0<p<1, with probability 1−exp(−Omega_p(n)) in G(n,p), every maximum partial symmetry is a transposition with all agreeing fixed vertices, so K=K'=2+max X_uv, where X_uv counts equal adjacency bits to outside vertices. Consequently K/n→p²+(1−p)². For p=1/2, factorial moments and moderate binomial tails give a Gumbel law, hence K=n/2+(1+o_P(1))sqrt(n log n); this also applies to uniform unlabeled graphs. The original exact extremal Question 1 is only partially addressed: min S→1/2 (already follows from Müller) with O(sqrt(log n/n)) upper error; the exact finite-n minimum remains unresolved.

The proof bounds independent edge-equality constraints for large moved support, and uses a binomial fixed-vertex eligibility bound for each small nontransposition support. For the extreme-value law, disjoint pairs give asymptotically independent exceedances, while overlapping ordered tuples contribute o(1) by a bounded-mgf second-order expansion. The Critic independently reconstructed these steps and accepts the mathematics, not original novelty.

[Critic sparse extension](im-results/review-priority-sparse-critic.md#3-sparse-extension-transposition-rigidity-down-to-superlogarithmic-expected-degree) (same frozen blob): if r=min(p,1−p) and nr/log n→∞, the transposition classification holds with failure probability exp(−Omega(nr)), and n−K=(1+o_P(1))2p(1−p)n. New companion, author-level; review/priority pending.

[Diagnostic](sims/check_constraints_agent32.py) `f5217f8291382257f7fbd4ef8a9a8eeccf55cf16`: 14,999 nonidentity partial injections of orders 2–6 pass constraint rank, arc count and exceptional-support assertions. Diagnostic only; no Lean probability formalization.

## Next obligations

No further reviews needed to establish prior resolution of the originals. Obtain two normal-identity reviews and scoped priority for the sharper classification/Gumbel results and the sparse extension, including the full September/December 2026 follow-ups and classical robust asymmetry literature. The 2023 unbounded-depth existence question is also already covered elsewhere; the exact finite-n extremal Q1 is not solved here. [Companion catalog record](../../results/candidate-solutions.md#entry-random-graph-partial-symmetry-agent32).
