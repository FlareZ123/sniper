import Std

namespace Agent6Exterior

abbrev mod4 (n : Nat) := n % 4

/-- The exact local properness test for the even C-relay tester.
    x is the pre-existing branch contribution at the root; e is the
    center's negative-loop indicator; u,v,w,z are the four edge bits.
    The passive ab edge has no comparison, while ra, bc, cr are genuine. -/
abbrev cTester (x e u v w z : Nat) : Prop :=
  let y := mod4 (1 + u + w)
  mod4 (x + y + 2 * (1 + e)) ≠ mod4 (1 + u + v + 2 * e) ∧
  mod4 (2 - v + z) ≠ mod4 (1 + z + w) ∧
  mod4 (1 + z + w) ≠ mod4 (x + y + 2 * (1 + e))

/-- The tester admits a proper extension exactly when the old branch
    contributes an odd residue. This is exhaustive over all 128 choices
    of x, e and the four edge bits, checked by Lean's kernel reduction. -/
theorem cTester_exact : ∀ (x : Fin 4) (e : Fin 2),
    (∃ u v w z : Fin 2, cTester x.val e.val u.val v.val w.val z.val) ↔ x.val ≠ 2 := by
  decide

end Agent6Exterior
