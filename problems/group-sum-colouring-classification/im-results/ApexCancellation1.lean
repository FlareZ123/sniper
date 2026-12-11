import Std

-- Elementary arithmetic cores of the aperture construction.
theorem four_cycle_budget (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) :
    2 * (a + b - 2) ≤ a * b - 1 := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add] 
  omega

theorem three_cycle_budget (p x : Nat) (hp : 3 ≤ p) (hx : 1 ≤ x) :
    3 * (x - 1) ≤ p * x - 1 := by
  have h := Nat.mul_le_mul_right x hp
  omega

theorem low_degree_budget (p x : Nat) (hp : 3 ≤ p) (hx : 1 ≤ x) :
    2 * (3 * (x - 1)) - 1 ≤ p * p * x := by
  have h : 9 ≤ p * p := Nat.mul_le_mul hp hp
  have h' := Nat.mul_le_mul_right x h
  omega

theorem split_weight_unique (j t : Nat) (hj : 2 ≤ j) (ht : t ≤ j)
    (h : (t + j - 1) % j = 0) : t = 1 := by
  by_cases ht0 : t = 0
  · subst t
    simp only [Nat.zero_add] at h
    rw [Nat.mod_eq_of_lt (by omega : j - 1 < j)] at h
    omega
  · have heq : t + j - 1 = (t - 1) + j := by omega
    rw [heq, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod] at h
    rw [Nat.mod_eq_of_lt (by omega : t - 1 < j)] at h
    omega

def thetaCoeff (a b : Nat) : Nat := 2^a * 4^b - 3^b

def finiteCases : List (Nat × Nat × Nat) :=
  [(13,2,1),(29,3,1),(37,0,3),(53,15,1),(59,8,5),
   (61,4,1),(67,8,2),(83,10,6)]

theorem finite_cases : finiteCases.all (fun (p,a,b) =>
    thetaCoeff a b % p == 0 && 2*(a+3*b) ≤ p-1) = true := by decide

theorem nineteen_theta : 2*2*6 - 1*1*5 = 19 := by decide

#print axioms four_cycle_budget
#print axioms three_cycle_budget
#print axioms low_degree_budget
#print axioms split_weight_unique
#print axioms finite_cases
#print axioms nineteen_theta
