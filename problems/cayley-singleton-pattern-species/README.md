# Cayley singleton-larger patterns — Song Problem 10.5

**Status:** affirmative species reformulation, independently mathematically ACCEPTed (A20+B74); Director rules it prior-implied, not a novel original. No verified-count increment.

## Exact problem

[Song, arXiv:2612.04388v1](https://arxiv.org/html/2612.04388v1), §10.4 Problem 10.5 (posted 3 December 2026) asks whether multiset pointing of bounded order suffices for the recursive structure of Cayley words avoiding the pattern 1^m 2 1^l for nonnegative m,l with d=m+l≥1. Section 10.1 asks for refinement tracking the number of distinct letters. A Cayley word uses all symbols in [k], with k=0 for the empty word; pattern containment is by order-isomorphic subsequence.

## Strongest result

[Uniform species proof](im-results/uniform-species-agent16.md) `6878460c2a63c5793f788bdf56bf700f423b2535` gives a natural grade-preserving recursive encoding: remove all r copies of the minimum, record min(r,d−1) gaps in the reduced word, and expand a specified block or forced prefix/suffix. Nonterminal gaps are precisely positions; the terminal gap is handled by the sum of multiset-pointing operations of orders 0 through min(r,d−1). Hence all orders are at most d−1, including the endpoint cases. The exact bivariate exponential series F(x,u), marking length by x and maximum by u, satisfies

    (1-u P_d(x)) F_x=(1+u) F-1, F(0,u)=1,
    P_d(x)=sum_{j=1}^{d-1} x^j/j!,
    F=(1+u exp((1+u) integral_0^x dt/(1-u P_d(t))))/(1+u).

All splits m,l yield the same graded species. The [exact diagnostic](sims/check-singleton-pattern-agent16.py) `606abd7c8bc70fe9dd2d16250ddad2adf0142def` passes 216 independently enumerated coefficient rows through length seven for all splits with d≤6. The proof, not the finite check, establishes every length and parameter.

## Supplementary review and simultaneous-family extension

[Critic proof and review](im-results/simultaneous-avoidance-critic.md) `ffa4628f8f100770b54bacc5ecdf2644c6fb256c`. Supplementary Critic mathematical ACCEPT (not a persistent review vote). New author-level simultaneous-family theorem: exact Cayley/max/multiplicity equivalence iff allowed-rank profiles q_r agree; signed antichain diagonal signature decides equality finitely. Equal-adjacency refinement iff (q_r,p_r) agree; exact primitive-count recurrence and D-finite bivariate EGF for every finite family. Independent reviews and broader novelty pending; no additional count. [Checker](sims/simultaneous-singleton-critic.py) PASS 805 exact tables and 2300 signature checks. The fixed-r minimum-deletion pointing order d−1 is optimal within the stated finite ordinal encoding. [Agent20 independent mathematical ACCEPT](im-results/review-a-agent20.md) `fb14756c1bef562bee0b4d8b47f494c33fa6f898` of the exact Agent16 proof/checker, with independent 245 direct length/split rows PASS. [Agent74 independent mathematical ACCEPT B](im-results/review-b-agent74.md) `dc04e6671318407c6d6b85cb6f015090c08678a0` of the same proof, with natural rank-slot occupation reconstruction, 640 ordinary-word coefficient checks and packed ODE verification via [independent checker](sims/review-b-agent74.py) `6f2e2085d3681058c2c4c7efcc131e16d00a71a9`. The two independent mathematical reviews are complete; Director's scoped priority decision is prior-implied (see below).

## Prior work and remaining obligations

Burstein–Mansour [EJC 9(2), R3, Theorem 13 and Corollary 14](https://doi.org/10.37236/1675) already provide the word recurrence and equivalence; Cerbai–Claesson–Ernst–Golab [arXiv:2407.19583](https://arxiv.org/abs/2407.19583) Proposition 8.3 transfers word to max-refined Cayley counts. Thus the numerical recurrence and equivalence are prior-implied; the specific uniform species decomposition and solved EGF address the explicitly posed new method question. [Critic scoped-priority recommendation](im-results/priority-recommendation-critic.md) `0779dd73be1acb5e588e5b20d4f5a254f66f16f2` shows the exact max-refined ODE is an immediate formal consequence of Burstein–Mansour Theorem 13 and alphabet binomial transform; their fixed-multiplicity constructive proof already gives the rank/gap encoding. Recommendation: preserve the valid affirmative species formulation, but do not count as a novel mathematical original solely on that direct translation. [Director's scope ruling](im-results/priority-ruling-director.md) `1e2f800c94660464920deb4822f68b34769cd3ca`: prior-implied affirmative methodological reformulation; do not count as a novel original. The mathematical ACCEPTs stand. Q10.1 is covered for the singleton-larger family and monochromatic patterns, not arbitrary patterns; no additional count proposed. Q10.2–10.4 remain separate; 1122 has a publicly reported formal solution ([external dossier](https://www.trureturing.org/research/song-2026-cayley-1122/)).

[Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-cayley-singleton-pattern-species-agent16).
