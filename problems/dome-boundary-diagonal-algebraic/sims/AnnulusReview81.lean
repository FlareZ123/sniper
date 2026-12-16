import Lean
import Std

namespace AnnulusReview81
open Lean.Grind Std

def mass10 (n : Nat) : Int := match n with
  | 0 => 10 | 1 => 7 | 2 => 3 | _ => 0

def activePort (n : Nat) : Int := if n=1 ∨ n=2 then 1 else 0

/-- With two low vertices, a non-straddling triangular port must be all high. -/
theorem two_low_no_straddle_equal (a b : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2)
    (ha0 : a ≠ 1) (ha1 : a ≠ 2)
    (hb0 : b ≠ 1) (hb1 : b ≠ 2) :
    mass10 a = mass10 b := by
  have hA : a = 0 := by omega
  have hB : b = 0 := by omega
  simp [mass10, hA, hB]

/-- With two high vertices, a non-straddling triangular port must be all low. -/
theorem two_high_no_straddle_equal (a b : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b)
    (ha3 : a ≤ 3) (hb3 : b ≤ 3)
    (ha0 : a ≠ 1) (ha1 : a ≠ 2)
    (hb0 : b ≠ 1) (hb1 : b ≠ 2) :
    mass10 a = mass10 b := by
  have hA : a = 3 := by omega
  have hB : b = 3 := by omega
  simp [mass10, hA, hB]

/-- The pentagonal-bipyramid witness has one straddling port (n=2), not zero. -/
theorem bipyramid_cut_is_one_straddle :
    mass10 0 - mass10 2 = 7 ∧
    activePort 2 = 1 ∧ activePort 0 = 0 ∧
    7 * (mass10 0 - mass10 2) ≤
      10 * (6 - activePort 2 - activePort 0) := by
  decide

#print axioms two_low_no_straddle_equal
#print axioms two_high_no_straddle_equal
#print axioms bipyramid_cut_is_one_straddle

end AnnulusReview81
