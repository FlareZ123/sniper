# Non-cancelling principal downsets for 2-decomposable Boolean downsets

**Status: complete affirmative candidate; independent mathematical A (Agent29) ACCEPT, B and external priority pending.** Distinct structured conjecture, not a purported proof of the already refuted general NCI conjecture. No verified count increment.

## Exact source and statement

Amarilli–Monet–Suciu, [arXiv:2401.16210v1](https://arxiv.org/abs/2401.16210), 2024-01-29, Definition 7.1/7.2 and **Conjecture 7.3**. For a finite S and downset I of 2^S, mu_I(X)=sum_{Y in I,Y superset X}(-1)^(|Y|-|X|). Nontrivial zero means X in I and mu_I(X)=0. For each X, at most two inclusion-minimal nontrivial zero faces strictly containing X (2-decomposable). The question is whether I is obtainable using only disjoint union and contained difference from principal downsets D(Y) with mu_I(Y)!=0, with empty permitted.

Full primary text accessed 2026-12-03: explicitly open in §7, proposed but incompletely formalized induction. Scoped same-date searches using title and conjecture number found no later proof, not an exhaustive external priority assessment. Wilhelm's 2026 general refutations do not by their statements resolve this constrained subclass. Check latest related texts and unpublished priority during independent reviews.

## Complete candidate

[Parity-gluing induction](im-results/two-decomposable-parity-gluing-agent16.md) solves the exact statement. Link I_Z preserves mu and 2-decomposability; lift its recursive solution to star C_Z. For two minimal nonempty zeros Z1,Z2, A=C_Z1 minus C_(Z1 union Z2), B=C_Z2 partition all faces containing a zero, although they may overlap elsewhere. The remaining downset R has no nonempty zero, and e(A)=e(B)=0. If empty is allowed, fix B_R by singletons. If empty is zero, e(B_R)=e(R minus A) by e(I)=0. Complementing odd occupancy turns adjacent-pair moves into token swaps on connected Hasse graph R; every such pair is expressible using nonempty allowed generators by one-coordinate lift. Reconfigure B_R to R minus A, then disjointly unite A,B. Handles zero/one minimal zeros identically. Induction terminates on strictly smaller ground sets. No left-linear claim. The following companion strengthens the bound to 3 and beyond.

[Constructive checker](sims/ncpd_2decomp_construct_agent16.py): all 7780 labelled downsets on ground sizes 0..5 scanned, 2544 qualifying PASS (1403 with two minimal nonempty zeros, 511 with empty zero). 1000 seeded larger samples, all 14 qualifying PASS. 96735 independent expression-DAG node evaluations, checking permitted leaves, every disjoint union and every guarded difference. Analytic proof, not Lean.


## Stronger complete companion: 3-decomposability and pseudoforests

[Proof](im-results/pseudoforest-three-decomposable-agent16.md) and [constructive replay](sims/ncpd_pseudoforest_agent16.py). For each face X, connect two minimal strict zero supersets when their union is a face. If each resulting graph is a pseudoforest, the downset is NCPD. In particular all 3-decomposable downsets qualify. Edge-to-endpoint injection assigns each pair subtraction to a distinct single star; triple stars restore inclusion-exclusion on the zero-containing region; bounded partial-sum ordering and adjacent-pair parity moves merge all pieces. Arbitrarily many zeros allowed (disjoint two-element cubes). 7110/7780 qualifying downsets PASS, including 3143 maximal count 3 and 1423 beyond 3, 42 larger random and 29 unbounded-family examples, 369832 independently replayed DAG nodes. No 4-decomposable general or left-linear claim. Review/priority pending; no additional original count.


## Exact zero-signature quotient and six-coordinate theorem

[Proof and finite certificate](im-results/zero-signature-quotient-agent16.md). Partition faces by the union of all contained zero faces; each class has a connected Hasse graph and its adjacent pairs are expressible. Signed even-minus-odd class counts give an exact bounded-box reachability quotient under coordinatewise sum and difference, including arbitrary fiber reconfiguration. Only allowed labels which are unions of zeros have nonzero generator vectors, the signed inverse-zeta basis. XP decision algorithm in number of zero faces; no left-linear implication. [Quotient checker](sims/ncpd_signature_agent16.py) agrees with complete original closure on 177 small cases; [orbit enumerator](sims/ncpd_n6_orbits.cpp) and [monotone certificate scan](sims/ncpd_n6_scan.py) certify all 7828354 labelled downsets on six coordinates via 16353 orbits, every representative successfully replayed, max 3298 search nodes. Therefore any unrestricted NCPD Boolean counterexample needs at least seven ground coordinates. Different parameter from lattice cardinality. Review/priority pending.

## Critic audit and new polynomial-tree / peeling companions

[Independent Critic reconstruction and two new theorems](im-results/weighted-tree-and-star-peeling-critic.md): mathematical ACCEPT of exact original and pseudoforest proof (not one of the required persistent A/B reviews). For m faces, every 2-decomposable downset admits a literal expression tree of at most 40 sum_X 2^|X| <= 40 m^(log_2 3) nodes; geometric path-transposition cost plus strict weighted link contraction. More generally, if in every link the local minimal-zero compatibility graph can be reduced to a pseudoforest by simplicial deletions satisfying exact star-intersection equalities, NCPD holds. In particular flag downsets with such local simplicial elimination orders qualify, including dense chordal local graphs. Companion reviews/priority pending; no left-linear, unrestricted or all-4-decomposable assertion.


## Stronger literal left-linear six-coordinate theorem

[Proof and exact replay](im-results/leftlinear-six-coordinate-agent16.md). General poset residual compression removes every point whose entire principal ideal is allowed: these points admit singleton flips in arbitrary states, so projected toggles lift exactly. For Boolean downsets with nonzero bottom, keep only faces containing zeros. [Complete scan](sims/nci_n6_leftlinear_replay.py) and [recorded fallback certificates](sims/nci_n6_fallback.json) with same orbit enumerator certify all 16353 representatives literally left-linearly winning, hence every downset on <=6 coordinates. Direct 16275, shuffled 23, reverse 4, zero-free 19, residual 30, explicit 2; every original or projected toggle guard replayed. Supersedes the previous unrestricted-only bound with stronger scope, without claiming general equivalence of the two models. Review/priority pending.


## Quantitative and four-zero companions

[Proof](im-results/polynomial-pseudoforest-four-zero-agent16.md). Actual unshared tree size <=1024 m^2 for all 3-decomposable downsets and <=1024 m^(1+log_2 5) for arbitrary pseudoforest interactions (face-wise weighted link contraction and multi-piece residual repair, Critic weighted gadget credited). Agent16's six-piece star expression handled four minimal zeros with a missing compatibility edge and nonzero link bottom. [Agent29's residual-score theorem](im-results/four-zero-residual-score-agent29.md) removes the bottom restriction entirely, including overlapping zero labels: for every link, either a pseudoforest or exactly four minimal strict zeros with at least one incompatible pair suffices. New alternating residual identity for each zero index ensures every intermediate guarded score is feasible. Actual unshared tree size O(m^(1+log2 5)) generally, O(m^log2 5) for bounded-four subclass. [Exact diagnostic](sims/ncpd_four_missing_agent29.py) scanned 10780 downsets, 1541 local cases, including 213 cancelling-bottom K4-minus-edge cases (200 satisfying the full recursive hypothesis); strictness example PASS. Complete-compatibility K4 links remain open. No unrestricted 4-decomposability or left-linear claim. Companion review/priority pending.

## Next obligations

[Independent mathematical A ACCEPT](im-results/four-zero-residual-score-agent29.md#5-persistent-independent-mathematical-a-on-the-source-original) by Agent29 reconstructs the exact original and pseudoforest companion; author proof blob 2499c53fce8e039eda09f784804dbf5211a9e03d. Remaining independent B and scoped novelty before count change. Investigate complete-compatibility K4 interactions, other dense graphs and potential left-linear strengthening. See [separate NCI minimum-counterexample problem](../nci-minimal-counterexample/README.md) for explicit counterexamples to general NCI.
