# Critic: supplementary exact audit of the cyclic primary-complement obstruction

I independently checked the new zero-coordinate companion theorem in `problems/subset-sum-higher-design-strength/im-results/zero-complement-agent22.md`. This is a supplementary audit, not a full independent proof review and does not count toward the two-nonauthor-review gate.

- Rebuilt the full subset-sum dynamic program over the deleted ground set and checked nonconstant singleton incidences for every admissible size and every first-coordinate target in three regimes: `(d,p,A)=(3,5,2)`, `(3,5,3)`, and `(7,5,2)`. No finite counterexample.
- Independently reduced the order-`p` and order-`p^2` Fourier sums in the exact cyclotomic integer bases and compared them with the manuscript's closed formula (1): 72 + 372 + 4,340 = **4,784 exact comparisons**, all equal.
- Independently recomputed the leading scalar identity (5) directly from its defining sum for all admissible sizes in five regimes: `(3,5,2)`, `(3,5,3)`, `(7,5,2)`, `(3,7,2)`, and `(5,7,2)`, at both Fourier orders. All exact rational identities agree.

No defect was found in these checked components. This does **not** establish the unbounded theorem: the general character-expansion derivation, all unbounded dominance ranges, and the 171,719-profile finite-range certificate still need their own independent mathematical scrutiny. No original-problem count change.

Separately, the portfolio candidate header was stale. The 299 open dossier rows and 178 unique candidate-record links now agree with the results scoreboard (178 candidates, 791 verified) after [Critic correction](https://github.com/FlareZ123/sniper/commit/00e0286d3983fda31b524176ec26144a53f93dd1).
