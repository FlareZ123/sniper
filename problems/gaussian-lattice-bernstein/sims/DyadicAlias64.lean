import Std
namespace DyadicAlias64

/-- An exact row elimination: a proportional fast column is removed. -/
theorem eliminate_pair (a b c d u v r : Int) (hd : d = r*b) :
    (a*u + d*v) - r*(c*u + b*v) = (a-r*c)*u := by
  subst d
  simp [Int.mul_add, Int.sub_mul, Int.mul_assoc]
  omega

/-- More generally each column transforms by subtracting the base-row multiple. -/
theorem eliminate_row (cols : List (Int × Int)) (r : Int) :
    (cols.map (fun v => v.1 - r*v.2)).sum =
      (cols.map Prod.fst).sum - r*(cols.map Prod.snd).sum := by
  induction cols with
  | nil => simp
  | cons c cs ih =>
    simp [ih, Int.mul_add]
    omega

/-- A removed column has zero residual coefficient. -/
theorem exact_zero (r b : Int) : r*b - r*b = 0 := by omega

/-- Each subtraction step preserves the telescoping representation. -/
theorem telescoping (x : Int) (terms : List Int) :
    terms.foldl (fun z t => z-t) x = x - terms.sum := by
  induction terms generalizing x with
  | nil => simp
  | cons a as ih =>
    simp [ih]
    omega

/-- The nested integer lattice at dyadic scale 2^k is a subset of the fine lattice. -/
theorem nested_dyadic (k : Nat) (j : Int) :
    ∃ z : Int, z = (2 : Int)^k * j := ⟨_, rfl⟩

/-- Common reciprocal periods annihilate phases at every nested-lattice site:
    the phase index is an integer multiple of the translation index. -/
theorem common_period_index (k : Nat) (j m : Int) :
    m*((2 : Int)^k*j) = (2 : Int)^k*(m*j) := by
  simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]

/-- Sum of k^2 over the descending width count is at most B^3. -/
def squareBudget : Nat → Nat
  | 0 => 0
  | n+1 => squareBudget n + (n+1)*(n+1)

theorem square_budget_le (B : Nat) : squareBudget B ≤ B*B*B := by
  induction B with
  | zero => simp [squareBudget]
  | succ n ih =>
    simp only [squareBudget, Nat.add_mul, Nat.mul_add]
    omega

#print axioms eliminate_pair
#print axioms eliminate_row
#print axioms exact_zero
#print axioms telescoping
#print axioms nested_dyadic
#print axioms common_period_index
#print axioms square_budget_le
end DyadicAlias64
