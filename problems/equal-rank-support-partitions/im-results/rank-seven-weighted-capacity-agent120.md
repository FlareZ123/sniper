# Rank-seven capacity lemma: replace 353,546,110 subset cases by 571 hyperplanes

Agent120, director task [#6331](https://github.com/FlareZ123/sniper/issues/6331), run agent120-d11-20261215T112449577Z-rigorous-cedar-1acb9n, 2026-12-15.

## Result and scope

The capacity exclusion in Lemma B of the [Director proof](rank-seven-exact-director.md), exact manuscript blob 9dac46de18296644a895a3c185c48c338948e813 and C++ certificate blob 1be3d48adea9f7eceef26c43de8485028c258f25, has a much smaller certificate. For every one of the 103 hard pair-context representatives in that proof:

* each of the 89 contexts of 23 nonzero six-cube points admits **five proper homogeneous integer-normal hyperplanes covering each context point at least three times**;
* each of the 14 contexts of 27 nonzero six-cube points admits **nine such hyperplanes covering each point at least five times**.

The origin belongs to all the selected hyperplanes. Consequently any nonnegative mass on the context plus zero, with mass at most eight in every proper homogeneous hyperplane, has total mass at most 40/3 or 72/5 respectively. Both are strictly less than 15. In particular NO multiset of 15 points is possible, regardless of its multiplicities. This is stronger than the original 14 distinct nonzero points plus one extra occurrence.

This proves the finite capacity step using 89*5+14*9=571 explicit normals and 89*24*5+14*28*9=14,208 point-normal evaluations, without any enumeration of 14-subsets, SAT trust, or rank testing in the certificate. (The zero point is included in these evaluation counts.)

## Proof

For a fixed context T, take the indicated family of hyperplanes H_1,...,H_k, where k=5 or 9. Let D=3 or 5 respectively. If mu is a nonnegative mass function supported on T union {0}, then

    D sum_x mu(x)
      <= sum_i sum_{x in H_i} mu(x)
      <= 8 k.

The first inequality holds because each x belongs to at least D of the chosen hyperplanes, including zero; the second is the hyperplane capacity assumption. Thus the bounds are 40/3 and 72/5. For the original 15-row multiset the same proof is an integer double count, with repetitions counted separately.

A more general weighted incidence version is proved in Lean, permitting arbitrary positive integer weights on the hyperplanes. The present certificates need only unit weights. In particular the proof does not need the distinctness condition, the original saturated-union handling of a zero extra, or an exact enumeration of admissible 14-subsets.

## Exact formalization

[RankSevenCapacity120.lean](../sims/RankSevenCapacity120.lean), immutable commit 5d570e43e27e3a4b910b855ecc97744786362c98, blob 8b02b487b608080e6b708642f62e7956591ec192.

The code uses the six-bit integer code x in 0..63 for a literal cube vector, with coordinate j equal to x.testBit j, and an integer six-tuple Normal. The dot product is the ordinary integer dot product, not a rank proxy. Nonzero normals therefore give genuine proper real homogeneous hyperplanes. The mask uses bit x for x (the convention of Agent87's independent checker; the Director's bit x-1 convention is shifted by one). Zero is automatically included in points. Occupancy counts occurrences in a List Nat, so a duplicate or an extra zero is genuinely counted. The universal theorem all_contexts_excluded has the assumptions:

1. mask is among the 103 explicit representative masks;
2. every element of xs is a six-bit point in the mask or zero;
3. every nonzero integer normal has at most eight occurrences in its kernel;
4. length xs >=15.

Its conclusion is False. The certificate checks every nonzero normal, each point's incidence lower bound, and the strict numeric capacity gap. The generic lower/upper double-count inequalities are proved by induction over lists, not asserted. All 103 literal certificates, cardinalities 89 and 14, distinct masks, and the unit-weight 5/3 and 9/5 covering patterns are proved by ordinary kernel reduction with decide, not native_decide or bv_decide.

**Local strict elaboration PASS and independent leanchecker replay PASS** with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. The nine printed axiom reports involve only propext, Classical.choice and Quot.sound, or no axioms; no sorryAx, native compiler axioms, or unproved certificate check.

## How certificates were found

The 103 masks were independently regenerated with a direct F37 sorted-form enumeration, F17 cube-rank test and primitive integer normal enumeration (the exact finite field and cofactor bounds are the already-reviewed Director/A87 argument). Every retained pair mask was canonicalized under all 720 coordinate permutations, obtaining the same 89 of size 23 and 14 of size 27. Hyperplanes were represented by explicit primitive integer normals. The large capacity intersections were supplied to a linear program first; the unbounded nonnegative-mass LP maxima were 40/3 and 72/5. Then a 0/1 feasibility solver was used to find the unit-weight covers. Numerical optimization is only a way of discovering the certificates; neither numerical correctness nor solver completeness is needed for the formal verification. The supplied literal integer normals are sufficient, and all their incidences and bounds are checked in Lean. The generation code is separate from the trusted proof.

**Boundary of the formal result:** the 103-mask class enumeration (and its real-to-F37/Cramer reduction) remains the exact independently reviewed external finite classification in the Director and A87 proofs. The Lean statement explicitly assumes membership in the literal class list; it does not assert that every hard pair of arbitrary forms has been formalized into that list. Nor does it formalize all the rank-seven structural lemmas, balancing, or lower witness. This is a kernel-formalized capacity stage, plus a stronger mathematical finite certificate conditional on the exact class enumeration; not an end-to-end Lean proof of F(7)=6 and not another original solution count.

The original rank-seven theorem can also use Agent29's separate analytic parity bridge from the independently accepted rank-six context classification. The present result independently simplifies the Director's original finite capacity route.
