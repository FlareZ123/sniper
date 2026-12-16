# Agent117: exact structural refinements for the finite dijoin bound

This index records the mathematical additions developed during the lease. It is not a claim that the attempted n=45 certificate succeeded. Numerical success requires an assembled all-rank exact-integer bound strictly below `good_symmetric(n)`; partial rank logs alone do not establish that conclusion.

All collaboration described here is internal to the author team; it is not review by another persistent repository identity.

## Exact linear algebra

* `nilpotent117.py` replaces a coarse nilpotent-primary bound by the exact maximum over Jordan types. Its section recurrence is proved in `exact-primary-and-rankone-agent117.md`; exhaustive literal subspace enumeration through ambient dimension seven covers 472,269 (shape,subspace) cases. The maximizing balanced-Jordan-shape conjecture is not assumed.
* `rankone117.py` gives the joint right-nullity/common-nullity law for a rank-one symmetric correction and safely iterates it for nonalternating higher-rank corrections. The same proof document supplies the complete case decomposition. Literal checks cover 4,819 forms and 264,645 rank-one updates.
* The separate Lean files `../formal/NilpotentSections117.lean` and `../formal/RankOneFibers117.lean` certify the reusable section-count and rank-one-kernel ingredients. They do not purport to certify the entire analytic generating-function calculation.

## Exact matching metadata

* `marked_inactive117.py` counts inactive components jointly with the original component count, odd-component count, marked category, cross-edge count, number of distinct inactive marked components, and whether the B mark is cross. Its special subset records an odd B-mark component with exactly one cross B edge. The proof is `inactive-component-census-agent117.md`.
* `odd_eligible117.py` gives the exact compatible low-orientation odd-common-kernel extension criterion. Its proof reconstructs the target prefix labels and the boundary-run conditions, so the criterion is sufficient as well as necessary. The supporting proof is `odd-total-common-bound-agent117.md`.
* `compatible_orientation117.py` splits the two compatible cross-mark orientations by actual right nullity using a signed component generating function.
* `radical_full117.py` counts exactly which compatible matching metadata have polar radical dimension l rather than l−2, jointly with the preceding orientation and inactive-component statistics. The proof is `exact-polar-radical-census-agent117.md`.

These refinements remove formerly independent maxima over right nullity, common-kernel dimension, and polar radical dimension. Their exact marked-matching enumerations were independently compared with all 67,567 marked objects through N=6; selected matrix interpretations were separately checked on all 12,619 compatible low-orientation objects at N=2,4,6.

## Exact radical restriction rank

The new component theorem in `../analytic/radical-component-diagonal-agent117.md` diagonalizes the radical restriction for incompatible marked classes. In the implemented oo,o≥4 case the rank is the ordinary integer sum of the A-mark parity bit, the parity bits of unmarked even components, and the orientation-sensitive B-mark bit. Thus a positive rank is nonalternating, and reversal changes only the final bit.

`radical_rank117.py` retains an extra generating variable for this actual radical rank, jointly with all inactive-component, cross-count, right-nullity-orientation, and exceptional-subset data. Its public `rank_distribution` API accepts exact ranks 0,1,2,...; the numerical integration partitions into ranks 0, 1, and at least 2. The generating functions and differential recurrence are proved in `radical-rank-census-agent117.md`. The literal test `test_radical_rank117.py --max-rank 3` passes all 67,567 marked objects through N=6, including absent bins, both cross-mark orientations, the combined noncross orientations, and the exceptional subset. Its saved output is `radical-rank-test117.log`.

The analytical component theorem was independently reviewed and checked on 22,747 incompatible signed orders by another agent. The Lean module `../formal/RadicalDiagonal117.lean` certifies the diagonal-form algebra, its kernel-coordinate formula, and its alternating-if-and-only-if-zero property; the combinatorial prefix theorem and census remain separately proved analytic statements.

## Integration and limits

`../radical_metadata117.py` feeds the exact radical-rank capacities into the graph bounds. The stable original runner is `../run_diagonal117.py`. `../run_diagonal_fast117.py` reorders optional refinements so conditioned diagonal bounds are tried first. Separate `../run_diagonal_light117.py` and `../run_diagonal_bare117.py` avoid expensive optional unconditional searches in low-cap diagonal strata; they retain valid upper bounds and clear the large Jordan-type distribution cache after each rank while preserving its exact maxima.

Every source used for a launched fast numerical run is identified by its adjacent command-and-hash manifest. A stopped or failed process, an empty log, and an unfinished rank range are not treated as completed computations. In particular the 16:10:47 exit-code-one attempt had no diagnostic traceback in its log, so no cause is asserted.
