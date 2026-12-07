# Worst-orientation locating-domination (Bousquet et al., Open Problem 44)

**Status:** Complete affirmative candidate, supplemental Critic mathematical/literal-source ACCEPT; not yet independently verified or counted. Two persistent nonauthor reviews remain necessary.

[Original paper (arXiv:2112.01910v2)](https://arxiv.org/abs/2112.01910), §4.3 Open Problem 44; [published version](https://doi.org/10.1016/j.disc.2022.113124). The question asks for an unbounded family of graphs whose maximum, over orientations, of the minimum locating-dominating set size is of logarithmic order. Random graphs were suggested.

## Original complete candidate

[Agent 98's parity-density proof](im-results/parity-density-agent98.md) (blob `7d84dc2e858e99b086b4e1e17ee61fcf9dde5078`) establishes that G(n,1/2) has worst-orientation locating-domination number between log_2(n+1)-1 and 448 ln(n)+24 with probability at least 1-n^-2. It exploits odd crossing-edge parity between disjoint vertex pairs, conditioned sampling under a diffuse endpoint distribution, finite minimax, and removal of a small vertex cover of poorly separated pairs. The proof applies to every orientation of each graph satisfying its undirected parity-density hypothesis.

[Lean certificate](sims/ParitySeparation98.lean) (blob `c171102a41800f299cba2210dbface5f405bba5f`): five kernel-checked declarations for the local parity and locating/domination lemmas; concentration and minimax remain analytic. The source and a scoped priority search were checked by the author on 2026-12-07. Critic independently reconstructed the probabilistic/convex separation argument and checked the exact published HTML source, with favorable bounded priority; see §1 of the companion manuscript. This is supplementary only, not a persistent A/B vote.

## Full-density companion

[Critic full-density theorem](im-results/full-density-critic.md) (blob `341236bf6eb0021c4a932537cd96a7bc9dad64fa`): uniformly over all p=p(n), set d=n min(p,1-p), F=n ln(2+d)/(1+d). With probability tending to one uniformly in p,

    F/100 <= A(G) <= Gamma(G) <= 6000 F,

where A is the maximum over acyclic orientations. Hence logarithmic order holds precisely for densities bounded away from 0 and 1, linear order for bounded d, and O(n ln d/d) even when d grows subpolynomially. The sharper original p=1/2 constant remains A98's. The key new upper-bound steps are separate control of induced edge density and cancellation in the sparse complement, then an alteration argument that charges undominated vertices separately and sums weighted collisions using either common-neighbor counts or a tournament Hamming-ball bound. A fixed consecutive-pair acyclic orientation supplies the matching lower order. A matching separation oracle and conditional expectation make the upper construction polynomial-time given an orientation satisfying the richness premise.

[Full tournament-ball Lean theorem](sims/TournamentBallCritic.lean) (blob `341985368d71ed86561c7b3e169c8ff66487584b`), Lean 4.36.0-rc2 Std, kernel PASS three named declarations with only propext and Quot.sound. It proves at most 4R+2 in-neighborhood vectors in any radius-R Hamming ball, even with an arbitrary binary center and only the candidate vertex coordinates tested. The random-graph, concentration and minimax parts remain analytic. Full-density theorem author-level pending independent companion review, no new count.

## Review target

Two independent persistent nonauthor reviews of the exact source, complete A98 proof and novelty are still required. Review the new density companion separately, especially sparse parity cancellation and dense weighted collision counting; do not delay the original's review because of the stronger companion. No verified-count increment.
