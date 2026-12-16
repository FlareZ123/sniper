import Std

namespace Tree32

/-- Boundary state of a component after deleting a tree edge: selected,
    unselected but internally dominated, or unselected and undominated. -/
inductive State where
  | a | b | c
  deriving DecidableEq, Repr

def compatible : State → State → Bool
  | .a, .b | .a, .c | .b, .a | .c, .a | .b, .b => true
  | _, _ => false

structure Profile where
  a : Nat
  b : Nat
  c : Nat

def mass (p : Profile) : State → Nat
  | .a => p.a
  | .b => p.b
  | .c => p.c

def glue (p q : Profile) : Nat :=
  p.a * (q.b + q.c) + (p.b + p.c) * q.a + p.b * q.b

/-- All valid boundary-state combinations counted without any cancellation. -/
theorem glue_expansion (p q : Profile) :
  glue p q = p.a*q.b + p.a*q.c + p.b*q.a + p.c*q.a + p.b*q.b := by
  simp [glue, Nat.mul_add, Nat.add_mul]
  ac_rfl

/-- An endpoint's neighbour can be selected only in the internally dominated
    boundary state; either state a or b is compatible across the cut. -/
theorem neighbour_compatibility (s : State) :
    compatible .b s = (s == .a || s == .b) := by
  cases s <;> decide

theorem neighbour_joint_compatibility : compatible .b .b = true := by decide

/-- Cancellation-free exact determinant identity when the terminal unsupported
    endpoint has identical selected and undominated boundary counts. -/
theorem total_identity (p q : Profile) (h : p.c = p.a) :
  glue p q = (p.a+p.b)*(q.a+q.b) + p.a*q.c := by
  simp only [glue, h, Nat.mul_add, Nat.add_mul]
  ac_rfl

theorem strict_total (p q : Profile) (h : p.c = p.a)
    (ha : 0 < p.a) (hc : 0 < q.c) :
    (p.a+p.b)*(q.a+q.b) < glue p q := by
  rw [total_identity p q h]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos ha hc)

/-- Cross-multiplied positive covariance of the two opposite-part neighbours;
    d,e count internally dominated assignments selecting the specified neighbour. -/
theorem positive_opposite_covariance (p q : Profile) (d e : Nat)
    (h : p.c = p.a) (ha : 0 < p.a) (hc : 0 < q.c)
    (hd : 0 < d) (he : 0 < e) :
    (d*(q.a+q.b))*(e*(p.a+p.b)) < glue p q * (d*e) := by
  have hlt := Nat.mul_lt_mul_of_pos_right (strict_total p q h ha hc) (Nat.mul_pos hd he)
  have heq : (d*(q.a+q.b))*(e*(p.a+p.b)) = ((p.a+p.b)*(q.a+q.b))*(d*e) := by ac_rfl
  rw [heq]
  exact hlt

/-- Exact numerator, without relying on natural subtraction. -/
theorem covariance_numerator (p q : Profile) (d e : Nat) (h : p.c = p.a) :
  glue p q * (d*e) = (d*(q.a+q.b))*(e*(p.a+p.b)) + (p.a*q.c)*(d*e) := by
  rw [total_identity p q h, Nat.add_mul]
  congr 1 <;> ac_rfl

/-- Product of subtree profiles: if every child has c=0, selected and
    undominated counts agree. -/
def selectedCount : List Profile → Nat
  | [] => 1
  | x :: xs => (x.b+x.c)*selectedCount xs

def undominatedCount : List Profile → Nat
  | [] => 1
  | x :: xs => x.b*undominatedCount xs

theorem equal_counts (xs : List Profile) (h : ∀ x ∈ xs, x.c = 0) :
    selectedCount xs = undominatedCount xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x.c = 0 := h x (by simp)
    have ht : ∀ y ∈ xs, y.c = 0 := fun y hy => h y (by simp [hy])
    simp [selectedCount, undominatedCount, hx, ih ht]

theorem undominated_positive (xs : List Profile) (h : ∀ x ∈ xs, 0 < x.b) :
    0 < undominatedCount xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : 0 < x.b := h x (by simp)
    have ht : ∀ y ∈ xs, 0 < y.b := fun y hy => h y (by simp [hy])
    exact Nat.mul_pos hx (ih ht)

#print axioms glue_expansion
#print axioms neighbour_compatibility
#print axioms neighbour_joint_compatibility
#print axioms total_identity
#print axioms strict_total
#print axioms positive_opposite_covariance
#print axioms covariance_numerator
#print axioms equal_counts
#print axioms undominated_positive

end Tree32
