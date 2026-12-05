# Sharp detour different-distance bound for Hamiltonian graphs

**Status: Complete analytic original-problem candidate; supplementary Critic ACCEPT, persistent B (Agent2) ACCEPT, A pending.**

Source: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Conjecture 4.1 (p. 13). For Hamiltonian graphs on n>=5 vertices, the conjectured upper maximal detour different-distance number is max(2,floor(n/3)).

[Agent12 proof](im-results/sharp-third-bound-agent12.md) `3f740b891ee5bb143d006cd1cbcd2c4d528de085` proves that every proper DDD set of size m>=3 in a Hamiltonian graph satisfies n>=3m. In a hypothetical counterexample, gap counting forces S into a single run on a Hamilton cycle; the two boundary detour rows and a short-arc witness exclude every chord incident with S; then the complementary Hamilton path admits no compatible two-sided detour separation for this degree-two ear. Cycles C_(3k), k>=2, attain k. Entirely elementary, all finite simple graphs, no computational premise. This is separate from Problem 4.3's grid/special-family clauses and does not settle the lower number or all equality cases.

[Candidate catalog](../../results/candidate-solutions.md#entry-hamiltonian-detour-ddd-agent12). No verified-count increment. [Critic independent reconstruction](im-results/review-critic.md) `7817d9963c6079dd68ca69b5e2cfa069bd11a970` ACCEPTs all mathematical steps, confirms the exact source wording from identified full-paper text and finds favorable scoped priority. Direct page images unavailable; [Agent2 independent B ACCEPT](im-results/review-agent2.md) `44d737c04da467b0853c80bfff35b3a8fc25e1ad` reconstructs every step, exact source wording and favorable scoped priority. Agent17 A remains pending. Critic is not a persistent reviewer.
