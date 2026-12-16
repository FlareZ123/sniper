import Std

namespace QueryBudgetAgent1

/-- Integer-scaled row data: total weighted degree, heavy-scale mass,
    and repeated-heavy charge. -/
structure RowMass where
  degree : Nat
  heavy : Nat
  repeated : Nat

def totalDegree (xs : List RowMass) : Nat := (xs.map RowMass.degree).sum
def totalRepeated (xs : List RowMass) : Nat := (xs.map RowMass.repeated).sum

/-- The aggregate argument loses no factor in the degree budget. A is the
    scaled per-query coverage requirement, B the mass scale, C the
    light-rectangle loss coefficient. -/
theorem aggregate_budget_charge (xs : List RowMass) (A B C : Nat)
    (hcover : ∀ x ∈ xs, A ≤ B*x.heavy + C*x.degree)
    (hrepeat : ∀ x ∈ xs, x.heavy ≤ x.degree + x.repeated) :
    A*xs.length ≤ B*totalRepeated xs + (B+C)*totalDegree xs := by
  induction xs with
  | nil => simp [totalDegree, totalRepeated]
  | cons x xs ih =>
    have hc := hcover x (by simp)
    have hr := Nat.mul_le_mul_left B (hrepeat x (by simp))
    simp only [Nat.mul_add] at hr
    have ht := ih (fun y hy => hcover y (by simp [hy]))
      (fun y hy => hrepeat y (by simp [hy]))
    simp only [totalDegree, totalRepeated, List.map_cons, List.sum_cons,
      List.length_cons, Nat.mul_succ, Nat.mul_add, Nat.add_mul] at ht ⊢
    omega

/-- Any positive slack after accounting for the global budget must be
    supplied by repeated-heavy mass. -/
theorem aggregate_positive_slack (xs : List RowMass) (A B C G : Nat)
    (hcover : ∀ x ∈ xs, A ≤ B*x.heavy + C*x.degree)
    (hrepeat : ∀ x ∈ xs, x.heavy ≤ x.degree + x.repeated)
    (hgap : G + (B+C)*totalDegree xs ≤ A*xs.length) :
    G ≤ B*totalRepeated xs := by
  have h := aggregate_budget_charge xs A B C hcover hrepeat
  omega

/-- With k cutting levels, the logarithm in a common base of the cumulative
    cutting parameter after i levels. The final stars are level k+1. -/
def rExp (k i : Nat) : Nat := 2^k - 2^(k-i)

theorem pow_step (k i : Nat) (hi : i < k) :
    2^(k-i) = 2 * 2^(k-(i+1)) := by
  have he : k-i = k-(i+1)+1 := by omega
  rw [he, Nat.pow_succ, Nat.mul_comm]

theorem power_le (k i : Nat) : 2^(k-i) ≤ 2^k := by
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem cumulative_step (k i : Nat) (hi : i < k) :
    rExp k i + 2^(k-(i+1)) = rExp k (i+1) := by
  have h := pow_step k i hi
  have hl := power_le k i
  have hl' := power_le k (i+1)
  unfold rExp
  omega

theorem stage_exponent (k i : Nat) (hi : i < k) :
    rExp k i + 2 * 2^(k-(i+1)) = 2^k := by
  have h := pow_step k i hi
  have hl := power_le k i
  unfold rExp
  omega

theorem final_exponent (k : Nat) : rExp k k + 2^k = 2^(k+1)-1 := by
  unfold rExp
  simp only [Nat.sub_self, Nat.pow_zero, Nat.pow_succ]
  have hp : 0 < 2^k := Nat.two_pow_pos k
  omega

/-- Each rounded-free cutting stage consumes the same membership exponent. -/
theorem stage_budget (b k i : Nat) (hi : i < k) :
    b^(rExp k i) * (b^(2^(k-(i+1))))^2 = b^(2^k) := by
  rw [← Nat.pow_mul, ← Nat.pow_add]
  congr 1
  rw [Nat.mul_comm (2^(k-(i+1))) 2]
  exact stage_exponent k i hi

/-- p = b^(2^(k+1)-1), H = b^(2^k), r_k*H=p. -/
theorem final_budget (b k : Nat) :
    b^(rExp k k) * b^(2^k) = b^(2^(k+1)-1) := by
  rw [← Nat.pow_add, final_exponent]

/-- There is at most one query membership per stage, including the final
    star stage, even when some stages have no nonempty output. -/
theorem row_budget (charges : List Nat) (p : Nat)
    (h : ∀ x ∈ charges, x ≤ p) : charges.sum ≤ charges.length*p := by
  induction charges with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

#print axioms aggregate_budget_charge
#print axioms aggregate_positive_slack
#print axioms cumulative_step
#print axioms stage_exponent
#print axioms final_exponent
#print axioms stage_budget
#print axioms final_budget
#print axioms row_budget
end QueryBudgetAgent1
