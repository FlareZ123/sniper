import Std.Tactic

namespace PrivateBoxClose14

inductive PairState where
  | bc | ab | bb
  deriving DecidableEq, Repr

open PairState

-- At the one prime dividing A-C but not B-C, bb is isolated.
def rCompat (x y : PairState) : Prop := (x = bb) = (y = bb)

-- A prime not dividing A-C must isolate at least one of bc and ab.
def otherCompat (kind : Bool) (x y : PairState) : Prop :=
  if kind then (x = bc) = (y = bc) else (x = ab) = (y = ab)

theorem lockedRectangle (kind : Bool) (x y : PairState)
    (hx : otherCompat kind bc x) (hy : otherCompat kind ab y)
    (hr : rCompat x y) : x = bc ∧ y = ab := by
  cases kind <;> cases x <;> cases y <;>
    simp [otherCompat, rCompat] at *

-- Bounds for the first normalized lower digit in the two relevant slabs.
theorem firstSmall3 (a b : Int) (ha : -3 <= a ∧ a <= 3)
    (hb : -3 <= b ∧ b <= 3) : -6 <= a-b ∧ a-b <= 6 := by omega

theorem firstSmall5 (a b : Int) (ha : -5 <= a ∧ a <= 5)
    (hb : -5 <= b ∧ b <= 5) : -10 <= a-b ∧ a-b <= 10 := by omega

theorem smallNonzeroNoPrime (a : Int) (ha : -3 <= a ∧ a <= 3)
    (hna : a ≠ 0) (p : Int) (hp : 5 <= p) : ¬ p ∣ a := by
  intro h
  have hz : a = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by omega)
  exact hna hz

theorem pow3mod5 (h : Nat) : (3 : Int)^h % 5 ≠ 0 := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [Int.pow_succ, Int.mul_emod]
    change ((3 : Int)^h % 5 * 3) % 5 ≠ 0
    omega

theorem tailNoFive (m : Int) (h : Nat) (hm : -3 <= m ∧ m <= 3)
    (hne : m ≠ 0) : ¬ (5 : Int) ∣ (3 : Int)^h * m := by
  intro hdiv
  have hz := Int.emod_eq_zero_of_dvd hdiv
  rw [Int.mul_emod] at hz
  have ha := pow3mod5 h
  have hb : m % 5 ≠ 0 := by omega
  have cs : (3 : Int)^h % 5 = 1 ∨ (3 : Int)^h % 5 = 2 ∨
      (3 : Int)^h % 5 = 3 ∨ (3 : Int)^h % 5 = 4 := by omega
  rcases cs with hh | hh | hh | hh <;> rw [hh] at hz <;> omega

#print axioms lockedRectangle
#print axioms firstSmall3
#print axioms firstSmall5
#print axioms smallNonzeroNoPrime
#print axioms pow3mod5
#print axioms tailNoFive
end PrivateBoxClose14
