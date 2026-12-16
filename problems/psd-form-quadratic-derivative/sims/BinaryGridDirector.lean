import Std

namespace BinaryGridDirector

def hS (n : Rat) (a c : Nat) : Rat :=
  2 * a * (2 * (a : Rat) - 1) + 2 * c * (2 * (c : Rat) - 1) +
    8 * a * c * (2 / n - 1)

def hZ (b : Nat) : Rat := 2 * b * (2 * (b : Rat) - 1)

def cubature (a c b : Nat) : Rat :=
  (8192 / 621 : Rat) * (1^a * 0^c * (69/64 : Rat)^b + 0^a * 1^c * (69/64 : Rat)^b) +
  (9472 / 621 : Rat) * (1^a * 0^c * 0^b + 0^a * 1^c * 0^b) +
  (112 / 9 : Rat) * ((1/2 : Rat)^a * (1/2 : Rat)^c * 0^b) +
  (13 / 48 : Rat) * (0^a * 0^c * 1^b)

theorem cubature_exact :
    ∀ a c b : Fin 4, a.val + c.val + b.val = 3 →
      hS 9 a.val c.val + (10/9 : Rat) * hZ b.val = cubature a.val c.val b.val := by
  decide +kernel

theorem cubature_positive :
    (0 : Rat) < 8192 / 621 ∧ (0 : Rat) < 9472 / 621 ∧
      (0 : Rat) < 112 / 9 ∧ (0 : Rat) < 13 / 48 := by
  decide +kernel

theorem witness_hZ : hZ 3 - 4 * hZ 2 + (4 + 19/4 : Rat) * hZ 1 = -1/2 := by
  decide +kernel

def hSScaled (n a c : Int) : Int :=
  n * (2*a*(2*a-1) + 2*c*(2*c-1)) + 8*a*c*(2-n)

theorem witness_hS_identity (n : Int) :
    4*hSScaled n 0 0 - 8*hSScaled n 1 0 - 8*hSScaled n 0 1 +
      4*hSScaled n 2 0 + 4*hSScaled n 0 2 + 27*hSScaled n 1 1 =
      432 - 44*n := by
  simp [hSScaled]
  omega

theorem witness_hS_scaled (n : Int) (hn : 10 ≤ n) :
    108 - 11 * n < 0 := by omega

theorem perturbation_margins :
    (-1/2 : Rat) + 126 / 4000 < 0 ∧
    (-1/5 : Rat) + 396 / 4000 < 0 := by decide +kernel

#print axioms cubature_exact
#print axioms cubature_positive
#print axioms witness_hZ
#print axioms witness_hS_identity
#print axioms witness_hS_scaled
#print axioms perturbation_margins

end BinaryGridDirector
