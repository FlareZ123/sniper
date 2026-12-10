import Std

namespace LongRowConductor60

/-- The fundamental integral carry: eliminate one interior shift at a time. -/
theorem carry_linear (t A : Int) : A * (t+1) = (A-1)*t + (t+A) := by
  simp [Int.mul_add, Int.sub_mul]
  omega

theorem carry_word (t A g : Int) :
    A * ((t+1)*g) = (A-1)*(t*g) + (t+A)*g := by
  rw [← Int.mul_assoc, carry_linear, Int.add_mul, Int.mul_assoc]

/-- All unnormalized expansion weights of b factors t+1, before grouping by
    endpoint exponent.  Choosing t contributes A-1, choosing t+A contributes 1. -/
def weights (A : Nat) : Nat → List Nat
  | 0 => [1]
  | b+1 => weights A b ++ (weights A b).map (fun x => (A-1)*x)

theorem sum_mul_map (a : Nat) (xs : List Nat) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem weights_mass (A b : Nat) (hA : 1 ≤ A) : (weights A b).sum = A^b := by
  induction b with
  | zero => simp [weights]
  | succ b ih =>
    simp only [weights, List.sum_append, sum_mul_map, ih, Nat.pow_succ]
    have he : A-1+1=A := by omega
    calc
      A^b + (A-1)*A^b = (A-1)*A^b + 1*A^b := by simp [Nat.add_comm]
      _ = (A-1+1)*A^b := by rw [Nat.add_mul]
      _ = A^b*A := by rw [he, Nat.mul_comm]

/-- A residue digit per ungrouped expansion term cannot exceed A-1.
    Together with weights_mass this is the per-level carry budget. -/
def weighted (xs : List (Nat × Nat)) : Nat := (xs.map (fun p => p.1*p.2)).sum

theorem weighted_le (C : Nat) (xs : List (Nat × Nat))
    (h : ∀ p, p ∈ xs → p.1 ≤ C) :
    weighted xs ≤ C*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp [weighted]
  | cons p xs ih =>
    have hp : p.1 ≤ C := h p (by simp)
    have ht : ∀ q, q ∈ xs → q.1 ≤ C := fun q hq => h q (by simp [hq])
    have h1 := Nat.mul_le_mul_right p.2 hp
    have h2 := ih ht
    simp only [weighted, List.map_cons, List.sum_cons, Nat.mul_add] at h2 ⊢
    omega

theorem residue_budget (A b : Nat) (hA : 1 ≤ A)
    (xs : List (Nat × Nat))
    (hd : ∀ p, p ∈ xs → p.1 ≤ A-1)
    (hm : (xs.map Prod.snd).sum ≤ (weights A b).sum) :
    weighted xs ≤ (A-1)*A^b := by
  exact Nat.le_trans (weighted_le (A-1) xs hd)
    (Nat.mul_le_mul_left (A-1) (by rwa [weights_mass A b hA] at hm))

/-- Uniform polynomial tail bound after clearing denominators. -/
theorem growth_scaled (D M C L e : Nat) (hD : 1 ≤ D) (he : 1 ≤ e)
    (hL : D*(M+C+1) ≤ L) :
    D*M*L^(e-1) + D*(C+1) ≤ L^e := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le he
  have hL1 : 1 ≤ L := by
    have h := Nat.mul_le_mul hD (by omega : 1 ≤ M+C+1)
    omega
  have hpow : 1 ≤ L^q := Nat.one_le_pow q L hL1
  have h0 := Nat.mul_le_mul_right (L^q) hL
  have h1 := Nat.mul_le_mul_left (D*(C+1)) hpow
  simp only [Nat.one_add, Nat.succ_sub_one, Nat.pow_succ, Nat.mul_add, Nat.mul_one] at h0 h1 ⊢
  rw [Nat.mul_comm L (L^q)] at h0
  simp only [Nat.add_mul] at h0 h1
  omega

/-- The height-minus-one failure in one defect-six example: the quotient's
    endpoint evaluation is strictly negative. -/
def exampleQ (t : Int) : Int :=
  480 + 9536*t + 30384*t^2 + 51440*t^3 + 42000*t^4 + 15344*t^5 + 2016*t^6

theorem example_endpoint : exampleQ (-3) = -480 := by decide

theorem example_derivative_sign : (-3)*(-2)*(-1)*exampleQ (-3) = 2880 := by decide

end LongRowConductor60

#print axioms LongRowConductor60.carry_linear
#print axioms LongRowConductor60.carry_word
#print axioms LongRowConductor60.weights_mass
#print axioms LongRowConductor60.weighted_le
#print axioms LongRowConductor60.residue_budget
#print axioms LongRowConductor60.growth_scaled
#print axioms LongRowConductor60.example_endpoint
#print axioms LongRowConductor60.example_derivative_sign
