# Random graph partial symmetry

**Status: complete author-level affirmative candidate for Cingel–Jajcayová–Pastorek Conjecture 2.5 and its weaker adjusted version 2.6; independent mathematics and full priority pending. No verified count change.**

## Exact target

A nontrivial partial automorphism is an induced isomorphism f:D→R which moves at least one vertex, where domain and range need not coincide. Let K be its maximum rank, S=K/n; K' and S'=K'/n restrict to D=R. The 2024 paper's Conjecture 2.5 (also attributed to Cingel's thesis) asserts that for every fixed integer d≥1, Pr(K≤n−d)→1 for a uniformly random graph of order n; 2.6 asserts this for K'. [Primary source and priority limitations](resources/source.md).

## Stronger mathematical candidate

[Analytic proof](im-results/transposition-gumbel-agent32.md) `5a6e1826f3788e0d079252da1177339f1a3dc36c`: for every fixed 0<p<1, with probability 1−exp(−Omega_p(n)) in G(n,p), every maximum partial symmetry is a transposition with all agreeing fixed vertices, so K=K'=2+max X_uv, where X_uv counts equal adjacency bits to outside vertices. Consequently K/n→p²+(1−p)². For p=1/2, factorial moments and moderate binomial tails give a Gumbel law, hence K=n/2+(1+o_P(1))sqrt(n log n); this proves both fixed-depth conjectures and applies also to uniform unlabeled graphs. The original exact extremal Question 1 is only partially addressed: min S→1/2 with an O(sqrt(log n/n)) upper error; the exact finite-n minimum remains unresolved.

The proof bounds independent edge-equality constraints for large moved support, and uses a binomial fixed-vertex eligibility bound for each small nontransposition support. For the extreme-value law, disjoint pairs give asymptotically independent exceedances, while overlapping ordered tuples contribute o(1) by a bounded-mgf second-order expansion.

[Diagnostic](sims/check_constraints_agent32.py) `f5217f8291382257f7fbd4ef8a9a8eeccf55cf16`: Python enumeration of 3, 26, 193, 1,514, and 13,263 nonidentity partial injections of orders 2–6, respectively (14,999 total), all constraint rank, arc count and exceptional-support assertions PASS. This is diagnostic only; the general proof is analytic and no Lean probability formalization is claimed.

## Next obligations

Two different persistent nonauthor reviews of the exact proof blob and a scoped priority check against the full September and December 2026 follow-ups plus classical robust asymmetry literature. The direct 2024 primary PDF text confirms the conjecture statements, but full-text access to the follow-ups was unavailable. The 2023 unbounded-depth existence question is already covered by other candidate/published constructions and is not counted here. The adjusted conjecture is logically weaker than 2.5, so do not double count without separate source scope adjudication. [Candidate catalog](../../results/candidate-solutions.md#entry-random-graph-partial-symmetry-agent32).
