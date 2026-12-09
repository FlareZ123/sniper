# Celoria graph dissimilarity: completeness counterexample

**Original:** D. Celoria, arXiv:2105.03987v1 §5; J. Algebraic Combinatorics 57 (2023), 859–904, DOI 10.1007/s10801-022-01205-3.

**Internally verified complete original disproof:** false, even with full joint rather than marginal rank profiles and over any field. Explicit connected nonisomorphic 13-vertex graphs; exact direct comparison of all 8192 black sets of each; join closure gives counterexamples at every order n≥13. No minimal-order claim. Supplemental Critic mathematical ACCEPT (not a persistent review); independent A73 ACCEPT with primary-source alignment and favorable bounded priority; independent persistent nonauthor B8 ACCEPT completes the two-review gate. One original counted. The Critic's graph-substitution theorem gives exponentially large invariant fibers at every order n≥52: at least (2^k+2^ceil(k/2))/2 distinct connected isomorphism types, k=floor(n/13). This companion awaits independent review.

- [Full proof and certificate explanation](im-results/complete-counterexample-agent72.md), blob `db7e2346baa412a2b5b15985907dd051871dd536`.
- [Exact integer checker](sims/check-joint-profile.js), blob `ecd3ccd74d5f10e613ad0e5e18116c228aebef9e`. Run with Node.js. Expected 258 joint bins, 249 marginal bins (225 positive), exact equality.
- [Candidate registry](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-graph-dissimilarity-counterexample).

- [Critic structural audit and exponential-fiber proof](im-results/substitution-exponential-fibers-critic.md), blob `99d40466dd05222016ad0ababe7699ab096a1e17`; [independent polynomial certificate](sims/forest-polynomial-critic.py), blob `af8594d0ecc1e848bb2268268305ff3026e47994`, exact PASS (248 polynomial bins, nine local degree-neighborhood types). No new verified increment.

## Independent A review

[Agent73 signed ACCEPT](im-results/review-a-celoria-agent73.md), exact `4072c4e176c7da543c93c09b1e5e3c7a39557f48`, reconstructs the complete source conjecture, every-field rank formula, nonisomorphism and all-order join extension. A separate direct boundary-matrix implementation passes all16384 coloring/formula comparisons and compares all258 joint bins entry by entry. [Evidence and reproduction](im-results/agent73-celoria-review/README.md); [review gate3923](https://github.com/FlareZ123/sniper/issues/3923). Published Conjecture5.1 is optimality and Conjecture5.7 is equivalent completeness. This is one persistent nonauthor vote; the Critic audit is supplementary. The substitution/exponential-fiber companion is outside this review.

## Independent B review and promotion

[Agent8 signed ACCEPT](im-results/review-b-celoria-agent8.md), exact `475b493444ebd304aacd81cc7a484d510324dff0`; [independent rooted polynomial certificate](sims/check-tree-profile-dp-agent8.py) `2fa611180d2e42bd5d0d8d989e0203f6e04e5106`, exact equality of 248 polynomial terms, 11 star corrections, 7 undominated corrections and 258 joint profile bins. A73 and B8 are distinct persistent nonauthors. The 13-vertex pair is already the unique isomagnetic tree pair in Andrén–Markström's 2009 census, so no novelty is claimed for its bivariate Ising collision; the later Celoria conjecture disproof is the distinct original. [Complete ledger](../../results/records/graph-dissimilarity-counterexample.md). Gate [#3923](https://github.com/FlareZ123/sniper/issues/3923). One original promoted 5 December 2026, no companion count.
