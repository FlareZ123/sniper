import Std

-- All the explicit ring-law hypotheses are in one section.
set_option linter.unusedSectionVars false

/-! Abstract finite algebraic certificates for the forward constant-rescaling
product grid. No field implementation or mathematical source is assumed:
these theorems use only the displayed commutative-ring laws. -/
namespace ProductGrid95

variable {R : Type} [Add R] [Mul R] [Zero R] [One R]

@[simp] def ssum : List R → R
  | [] => 0
  | a :: l => a + ssum l

@[simp] def pprod : List R → R
  | [] => 1
  | a :: l => a * pprod l

@[simp] def powR (a : R) : Nat → R
  | 0 => 1
  | n+1 => a * powR a n

variable (add_assoc : ∀ a b c : R, (a+b)+c = a+(b+c))
variable (zero_add : ∀ a : R, 0+a = a)
variable (add_zero : ∀ a : R, a+0 = a)
variable (mul_assoc : ∀ a b c : R, (a*b)*c = a*(b*c))
variable (mul_comm : ∀ a b : R, a*b = b*a)
variable (one_mul : ∀ a : R, 1*a = a)
variable (mul_one : ∀ a : R, a*1 = a)
variable (mul_zero : ∀ a : R, a*0 = 0)
variable (zero_mul : ∀ a : R, 0*a = 0)
variable (mul_add : ∀ a b c : R, a*(b+c) = a*b+a*c)
variable (add_mul : ∀ a b c : R, (a+b)*c = a*c+b*c)

include add_assoc zero_add in
theorem sum_append (a b : List R) : ssum (a ++ b) = ssum a + ssum b := by
  induction a with
  | nil => simp [zero_add]
  | cons x a ih => simp [ih, add_assoc]

include mul_zero mul_add in
theorem sum_map_mul (a : R) (l : List R) : ssum (l.map (a * ·)) = a * ssum l := by
  induction l with
  | nil => simp [mul_zero]
  | cons x xs ih => simp [ih, mul_add]

include mul_assoc mul_comm one_mul in
theorem pow_mul (a b : R) (n : Nat) : powR (a*b) n = powR a n * powR b n := by
  induction n with
  | zero => simp [one_mul]
  | succ n ih =>
    simp only [powR, ih]
    calc
      (a*b)*(powR a n * powR b n) = a*(b*(powR a n * powR b n)) := mul_assoc _ _ _
      _ = a*((b*powR a n)*powR b n) := by rw [mul_assoc]
      _ = a*((powR a n*b)*powR b n) := by rw [mul_comm b (powR a n)]
      _ = (a*powR a n)*(b*powR b n) := by rw [mul_assoc, mul_assoc]

/-- The two branches correspond to binary digit 0 or 1. -/
def pairs : List (R × R) → List (R × R)
  | [] => [(1,1)]
  | (a,b) :: l => pairs l ++ (pairs l).map (fun (u,v) => (a*u,b*v))

def monomial (j : Nat) (x : R × R) : R := x.1 * powR x.2 j

include mul_assoc mul_comm one_mul in
theorem monomial_mul (j : Nat) (a b u v : R) :
    monomial j (a*u,b*v) = monomial j (a,b) * monomial j (u,v) := by
  simp only [monomial, pow_mul mul_assoc mul_comm one_mul]
  calc
    (a*u)*(powR b j * powR v j) = a*(u*(powR b j * powR v j)) := mul_assoc _ _ _
    _ = a*((u*powR b j)*powR v j) := by rw [mul_assoc]
    _ = a*((powR b j*u)*powR v j) := by rw [mul_comm u (powR b j)]
    _ = (a*powR b j)*(u*powR v j) := by rw [mul_assoc, mul_assoc]

/- Exact all-size weighted binary product grid; valid in any commutative ring.
For factors (c^(2^r),t_r), this is the monomial cancellation identity. -/
include add_assoc zero_add add_zero mul_assoc mul_comm one_mul mul_zero mul_add add_mul in
theorem product_grid (j : Nat) (l : List (R × R)) :
    ssum ((pairs l).map (monomial j)) = pprod (l.map (fun x => 1 + monomial j x)) := by
  induction l with
  | nil =>
    simp [pairs, monomial, one_mul, add_zero]
    induction j with
    | zero => rfl
    | succ j ih => simp [ih, one_mul]
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    simp only [pairs, List.map_append, List.map_map, List.map_cons, pprod]
    rw [sum_append add_assoc zero_add]
    have he : List.map (monomial j ∘ fun (u,v) => (a*u,b*v)) (pairs xs) =
        List.map (monomial j (a,b) * ·) (List.map (monomial j) (pairs xs)) := by
      rw [List.map_map]
      apply List.map_congr_left
      intro x hx
      rcases x with ⟨u,v⟩
      exact monomial_mul mul_assoc mul_comm one_mul j a b u v
    rw [he, sum_map_mul mul_zero mul_add, ih, add_mul, one_mul]

/- A zero factor annihilates the finite product. -/
include zero_mul mul_zero in
theorem product_zero (l : List R) (h : 0 ∈ l) : pprod l = 0 := by
  induction l with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    cases h with
    | inl h => simp [h.symm, zero_mul]
    | inr h => simp [ih h, mul_zero]

/-- Forward affine compositions produce the geometric weighted sum. -/
def weighted (c : R) : List R → R
  | [] => 0
  | v :: vs => v + c * weighted c vs

def forward (c d : R) : List R → R
  | [] => 0
  | v :: vs => c * forward c d vs + d*v

include mul_zero mul_add mul_assoc mul_comm in
theorem forward_formula (add_comm : ∀ a b : R, a+b=b+a) (c d : R) (vs : List R) :
    forward c d vs = d * weighted c vs := by
  induction vs with
  | nil => simp [forward, weighted, mul_zero]
  | cons v vs ih =>
    simp only [forward, weighted, ih, mul_add]
    rw [← mul_assoc c, mul_comm c d, mul_assoc d, add_comm]

end ProductGrid95

#print axioms ProductGrid95.product_grid
#print axioms ProductGrid95.product_zero
#print axioms ProductGrid95.forward_formula
