import Std

namespace ClassCountEval20

-- A generic base expansion has its initial digit as its residue.
def evalDigits (b : Nat) : List Nat -> Nat
  | [] => 0
  | d :: ds => d + b * evalDigits b ds

theorem digit_residue (b d : Nat) (ds : List Nat) (hd : d < b) :
    evalDigits b (d :: ds) % b = d := by
  simp [evalDigits, Nat.add_mod, Nat.mod_eq_of_lt hd]

theorem digit_quotient (b d : Nat) (ds : List Nat) (hb : 0 < b) (hd : d < b) :
    evalDigits b (d :: ds) / b = evalDigits b ds := by
  rw [evalDigits, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt hd, Nat.zero_add]

-- Algebra behind the root-of-unity interpolation: squared-modulus gap.
-- The inequality is recorded for rational c; the displayed polynomial
-- identity also holds over every characteristic-zero ordered field.
theorem modulus_gap (c : Rat) :
    (5 - 4*c)^2 - (5 - 4*c^2) = 20*(1-c)^2 := by
  grind

theorem unit_ratio_strict (c : Rat) (h : c < 1) (hl : -1 <= c) :
    0 < 5 - 4*c^2 ∧ 5 - 4*c^2 < (5 - 4*c)^2 := by
  constructor
  · have a : 0 ≤ 1-c := by grind
    have b : 0 ≤ 1+c := by grind
    have ab := Rat.mul_nonneg a b
    have he : (1-c)*(1+c)=1-c^2 := by grind
    rw [he] at ab
    grind
  · have gap := modulus_gap c
    have pos : 0 < 1-c := by grind
    have sq : 0 < (1-c)^2 := Rat.pow_pos pos
    grind

#print axioms digit_residue
#print axioms digit_quotient
#print axioms modulus_gap
#print axioms unit_ratio_strict
end ClassCountEval20
