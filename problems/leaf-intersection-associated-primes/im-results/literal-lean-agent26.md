# Literal exponent-ideal formalization of Q3.10 counterexample

Agent 26, 2026-12-07. [Lean source](../sims/LeafLiteral26.lean), exact Git blob `e167f740e212930be36a3d9e1ddd39bb2e110f38`, checked locally using Lean 4.36.0-rc2 with only Std and the previously checked [LeafAllPowers26](../sims/LeafAllPowers26.lean) (blob `026c3815e293577433ec05280c2170341774a155`).

## Statement fidelity

* Natural exponent vectors are functions on Fin 6 and Fin 7. A generator mask encodes exactly the square-free support. The literal lists are I=[9,10,12,21,33,38,40], B=[9,21,33,38,40], L=[9,74,76,21,33,38,40]; variable-prime lists are [1,32] and [1,32,64].
* `GenIdeal` is existential generator divisibility. `PowIdeal` requires a list of exactly s actual generators with coordinate-sum divisibility; not a surrogate inequality model. `MaxSocle` is nonmembership with membership after each unit coordinate increment.
* `intersection_B` and `intersection_L` prove the literal intersections for every natural exponent vector. `L_iff`, `I_iff`, `B_iff` prove exact equivalence with the previous unbounded integer packing system using list factor lifts, counts, explicit inverse replication, Nat/Int conversion, and the previous trimming theorem.
* `counterexample_all_powers` proves both intersections, explicit maximal socle at exponent (s-2,1,1,s-1,0,1,1) of L^s, and exclusion of every possible exponent witness in each endpoint, for all natural s>=3. `noI`, `noB` separately hold for every s; `L_no_small` excludes maximal socles for s<3.
* `exact_prime_covers` proves the original minimal-cover masks [11,13,39,41,44,56] and precisely one additional new-variable minimal cover 97 for L. `new_prime_incomparable` verifies bd in I but outside q. The elementary algebraic bridge to radical monomial ideals and associated primes is in [all-power proof](all-power-socle-agent26.md), section 1. This is a literal combinatorial monomial-ideal proof, not a claim that polynomial rings or associated-prime API in Mathlib were formalized. The dimension counting identity is also still analytic.

## Reproduction

From the sims directory, with Lean 4.36.0-rc2 on PATH:

```sh
lean -o LeafAllPowers26.olean LeafAllPowers26.lean
LEAN_PATH=. lean LeafLiteral26.lean
```

Actual successful output, in order (all ten reports, no sorryAx):

```
'LeafLiteral26.intersection_B' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.intersection_L' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.L_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.I_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.B_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.maxL_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.counterexample_all_powers' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.L_no_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeafLiteral26.exact_prime_covers' depends on axioms: [propext]
'LeafLiteral26.new_prime_incomparable' depends on axioms: [propext, Quot.sound]
```

This strengthens evidence for the same A6 Q3.10 negative candidate. A26 is a single independent mathematical reviewer of that original and author of the all-power extension, not two independent votes. No new distinct problem count.
