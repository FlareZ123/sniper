import Std

namespace MPFOneError135

/-- Sum of products of the two factor degrees. -/
def prodDegSum : List (Nat × Nat) → Nat
  | [] => 0
  | (b, c) :: xs => b * c + prodDegSum xs

/-- Sum of the two factor degrees over all vertices. -/
def degreeSum : List (Nat × Nat) → Nat
  | [] => 0
  | (b, c) :: xs => b + c + degreeSum xs

/-- Number of vertices whose two factor degrees are both even. -/
def evenEvenCount : List (Nat × Nat) → Nat
  | [] => 0
  | (b, c) :: xs =>
      (if b % 2 = 0 ∧ c % 2 = 0 then 1 else 0) + evenEvenCount xs

theorem local_degree_parity (b c : Nat) :
    (b * c + 1) % 2 =
      (b + c + (if b % 2 = 0 ∧ c % 2 = 0 then 1 else 0)) % 2 := by
  rw [Nat.add_mod, Nat.mul_mod]
  have hb : b % 2 = 0 ∨ b % 2 = 1 := Nat.mod_two_eq_zero_or_one b
  have hc : c % 2 = 0 ∨ c % 2 = 1 := Nat.mod_two_eq_zero_or_one c
  rcases hb with hb | hb <;> rcases hc with hc | hc
  all_goals
    have hbEq : b = 2 * (b / 2) + b % 2 := by omega
    have hcEq : c = 2 * (c / 2) + c % 2 := by omega
    rw [hbEq, hcEq]
    simp [hb, hc, Nat.add_mod]

theorem degree_parity_identity (xs : List (Nat × Nat)) :
    (prodDegSum xs + xs.length) % 2 =
      (degreeSum xs + evenEvenCount xs) % 2 := by
  induction xs with
  | nil => simp [prodDegSum, degreeSum, evenEvenCount]
  | cons x xs ih =>
    rcases x with ⟨b, c⟩
    simp only [prodDegSum, degreeSum, evenEvenCount, List.length_cons]
    rw [show b * c + prodDegSum xs + (xs.length + 1) =
      (b * c + 1) + (prodDegSum xs + xs.length) by omega]
    rw [show b + c + degreeSum xs +
      ((if b % 2 = 0 ∧ c % 2 = 0 then 1 else 0) + evenEvenCount xs) =
      (b + c + (if b % 2 = 0 ∧ c % 2 = 0 then 1 else 0)) +
      (degreeSum xs + evenEvenCount xs) by omega]
    rw [Nat.add_mod, Nat.add_mod, local_degree_parity, ih]
    simpa only [Nat.mod_mod] using
      (Nat.add_mod (b + c + (if b % 2 = 0 ∧ c % 2 = 0 then 1 else 0))
        (degreeSum xs + evenEvenCount xs) 2).symm

/-- If the sum of factor degrees is even (as it is for two undirected graphs),
the parity correction is exactly the number of even-even degree vertices. -/
theorem even_degree_sum_parity (xs : List (Nat × Nat))
    (hEven : degreeSum xs % 2 = 0) :
    prodDegSum xs % 2 = (xs.length + evenEvenCount xs) % 2 := by
  have h := degree_parity_identity xs
  omega

/-- A rank-one perturbation cannot increase an even alternating rank
past an even upper bound on both factor ranks. -/
theorem even_rank_dominance (rA rB rC rP : Nat)
    (hA : rA % 2 = 0) (hB : rB % 2 = 0) (hC : rC % 2 = 0)
    (hP : rP ≤ min rB rC) (hPerturb : rA ≤ rP + 1) :
    rA ≤ min rB rC := by
  omega

theorem missing_error_parity (n m ee total : Nat)
    (hTotal : total + 1 = 2 * m)
    (hParity : (total + n) % 2 = ee % 2) :
    ee % 2 = (n + 1) % 2 := by
  omega

theorem excess_error_parity (n m p ee total : Nat)
    (hp : 2 ≤ p) (hTotal : total + 1 = 2 * m + p)
    (hParity : (total + n) % 2 = ee % 2) :
    ee % 2 = (n + p - 1) % 2 := by
  omega

theorem spurious_error_parity (n m p ee total : Nat)
    (_hp : 1 ≤ p) (hTotal : total = 2 * m + p)
    (hParity : (total + n) % 2 = ee % 2) :
    ee % 2 = (n + p) % 2 := by
  omega

#print axioms local_degree_parity
#print axioms degree_parity_identity
#print axioms even_degree_sum_parity
#print axioms missing_error_parity
#print axioms excess_error_parity
#print axioms spurious_error_parity

end MPFOneError135
