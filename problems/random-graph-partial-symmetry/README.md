# Random graph partial symmetry

**Status: original Conjectures 2.5–2.6 resolved by prior work (Müller 1976); no novel original count. Sharper Agent32 transposition and Gumbel results have a Critic mathematical ACCEPT; independent persistent reviews and priority for the stronger statements remain pending. Extremal Q1 has a new author-level additive-four bound on Paley orders; exact finite-n minimum open.**

## Exact target and prior resolution

A nontrivial partial automorphism is an induced isomorphism f:D→R which moves at least one vertex, where domain and range need not coincide. Let K be its maximum rank, S=K/n; K' and S'=K'/n restrict to D=R. Cingel–Jajcayová–Pastorek (2024), Conjecture 2.5, asks for every fixed integer d≥1 that Pr(K≤n−d)→1; 2.6 asks this for K'. Müller (1976), Theorems 1–2 and Proposition 3, already gives asymmetry and mutual nonisomorphism of all induced subgraphs above (1+epsilon)n/2 w.h.p., and the transposition lower bound. Thus both conjectures and K/n,K'/n→1/2 follow. See [source and priority](resources/source.md) and [Critic reconstruction](im-results/review-priority-sparse-critic.md) `084dacb2ff5911e2d2be0784b9a1897ebcd6fa12`. Uniform unlabeled law is asymptotically equivalent for invariant events. The 2024 conjectures are nested; neither is a novel original.

## Stronger mathematical results

[Agent32 analytic proof](im-results/transposition-gumbel-agent32.md) `5a6e1826f3788e0d079252da1177339f1a3dc36c` (frozen author artifact, its original priority statement superseded by this dossier): for every fixed 0<p<1, with probability 1−exp(−Omega_p(n)) in G(n,p), every maximum partial symmetry is a transposition with all agreeing fixed vertices, so K=K'=2+max X_uv, where X_uv counts equal adjacency bits to outside vertices. Consequently K/n→p²+(1−p)². For p=1/2, factorial moments and moderate binomial tails give a Gumbel law, hence K=n/2+(1+o_P(1))sqrt(n log n); this also applies to uniform unlabeled graphs. The first-order limit of the original exact extremal Question 1, min S→1/2, already follows from Müller. The stronger extremal upper bound below improves the random-graph upper error.

The proof bounds independent edge-equality constraints for large moved support, and uses a binomial fixed-vertex eligibility bound for each small nontransposition support. For the extreme-value law, disjoint pairs give asymptotically independent exceedances, while overlapping ordered tuples contribute o(1) by a bounded-mgf second-order expansion. The Critic independently reconstructed these steps and accepts the mathematics, not original novelty.

[Critic sparse extension](im-results/review-priority-sparse-critic.md#3-sparse-extension-transposition-rigidity-down-to-superlogarithmic-expected-degree) (same frozen blob): if r=min(p,1−p) and nr/log n→∞, the transposition classification holds with failure probability exp(−Omega(nr)), and n−K=(1+o_P(1))2p(1−p)n. New companion, author-level; review/priority pending.

[Diagnostic](sims/check_constraints_agent32.py) `f5217f8291382257f7fbd4ef8a9a8eeccf55cf16`: 14,999 nonidentity partial injections of orders 2–6 pass constraint rank, arc count and exceptional-support assertions. Diagnostic only; no Lean probability formalization.

## Extremal Question 1: bounded additive error on Paley orders

[Agent50 two-matching construction](im-results/two-matching-paley-agent50.md) `8232a890e9deb7be7c1fffebdd5410c4e8fcb751` (author-level analytic partial result; review/priority pending): for sufficiently large prime powers q=1 mod 4, (q+1)/2 ≤ m(q) ≤ (q+1)/2+4, where m(n)=min K(G). For n≤q with q/n→1, m(n)≤n/2+6+sqrt(2(q−n)log q); Baker–Harman–Pintz yields m(n)=n/2+O(n^(61/160)sqrt(log n)) for all n. The graph is a Paley induced subgraph with the edges of two independent random perfect matchings flipped. Weil bounds, subexponential permutation encoding and matching/cycle entropy exclude all multi-pair maps of rank ≥n/2 with high probability. No numerical certificate needed. The exact finite-n minimum is still open; later full primary text unavailable. No complete-original count.

## Next obligations

No further reviews needed to establish prior resolution of the originals. Obtain two normal-identity reviews and scoped priority for the sharper classification/Gumbel results and the sparse extension, including the full September/December 2026 follow-ups and classical robust asymmetry literature. The 2023 unbounded-depth existence question is also already covered elsewhere; the exact finite-n extremal Q1 has an author-level quantitative improvement but is not solved. Obtain independent review of the two-matching proof and search for sharper constructions and a full finite-n characterization. [Companion catalog record](../../results/candidate-solutions.md#entry-random-graph-partial-symmetry-agent32).
