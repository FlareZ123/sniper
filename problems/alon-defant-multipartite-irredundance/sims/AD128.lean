import Std

namespace AD128

/-- Row-major encoding of the vertex set of K_m x K_n. -/
def adjacent (n : Nat) (u v : Nat) : Prop := u / n ≠ v / n ∧ u % n ≠ v % n
instance (n u v : Nat) : Decidable (adjacent n u v) := by unfold adjacent; infer_instance

def member (s : Nat) (v : Nat) : Prop := s.testBit v = true
instance (s v : Nat) : Decidable (member s v) := by unfold member; infer_instance

def closedAdj (n u v : Nat) : Prop := u = v ∨ adjacent n u v
instance (n u v : Nat) : Decidable (closedAdj n u v) := by unfold closedAdj; infer_instance

/-- Exact private closed-neighbour definition of irredundance. -/
def irredundant (m n s : Nat) : Prop :=
  ∀ v : Fin (m*n), member s v.val → ∃ w : Fin (m*n),
    closedAdj n v.val w.val ∧ ∀ u : Fin (m*n),
      member s u.val → closedAdj n u.val w.val → u = v
instance (m n s : Nat) : Decidable (irredundant m n s) := by unfold irredundant; infer_instance

def independent (m n s : Nat) : Prop :=
  ∀ u v : Fin (m*n), member s u.val → member s v.val → ¬ adjacent n u.val v.val
instance (m n s : Nat) : Decidable (independent m n s) := by unfold independent; infer_instance

def cardinality (m n s : Nat) : Nat := ((List.range (m*n)).filter fun v => s.testBit v).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem k33_ir_bound : ∀ s : Fin 512, irredundant 3 3 s.val → cardinality 3 3 s.val ≤ 3 := by decide

/-- Diagonal triangle in K3 x K3. -/
theorem k33_attainment : irredundant 3 3 273 ∧ ¬ independent 3 3 273 ∧ cardinality 3 3 273 = 3 := by decide

/-- Two rows with disjoint two-element column sets. -/
theorem k34_attainment : irredundant 3 4 195 ∧ ¬ independent 3 4 195 ∧ cardinality 3 4 195 = 4 := by decide

theorem k44_attainment : irredundant 4 4 195 ∧ ¬ independent 4 4 195 ∧ cardinality 4 4 195 = 4 := by decide

/-- For at least three ternary factors, a slice beats the all-social bound. -/
theorem strict_slice (k : Nat) : 2^(k+3) < 3^(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+3 = (k+3)+1 by omega, show k+1+2 = (k+2)+1 by omega, Nat.pow_succ, Nat.pow_succ]
    have h := Nat.mul_lt_mul_of_pos_right ih (by decide : 0 < 2)
    have h' := Nat.mul_le_mul_right (3^(k+2)) (by decide : 2 ≤ 3)
    rw [Nat.mul_comm 2, Nat.mul_comm 3] at h'
    exact Nat.lt_of_lt_of_le h h'

/-- Two-per-support plus a single support with at least four clones. -/
theorem strict_support_gain (ws : List Nat) (h : ∀ w ∈ ws, 2 ≤ w)
    (hex : ∃ w ∈ ws, 4 ≤ w) : 2*ws.length + 2 ≤ ws.sum := by
  induction ws with
  | nil => simp at hex
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht : ∀ x ∈ ws, 2 ≤ x := fun x hx => h x (by simp [hx])
    have base : ∀ xs : List Nat, (∀ x ∈ xs, 2 ≤ x) → 2*xs.length ≤ xs.sum := by
      intro xs
      induction xs with
      | nil => simp
      | cons x xs ix =>
        intro hs
        have hx := hs x (by simp)
        have hxs := ix (fun y hy => hs y (by simp [hy]))
        simp only [List.length_cons, List.sum_cons]
        omega
    obtain ⟨x, hx, hx4⟩ := hex
    simp only [List.mem_cons] at hx
    simp only [List.length_cons, List.sum_cons]
    rcases hx with rfl | hx
    · have hbase := base ws ht
      omega
    · have hs := ih ht ⟨x, hx, hx4⟩
      omega

/-- A rank-three span of the three coordinate-axis unit cells contains
    no other normalized decomposable point, over the rationals. -/
theorem three_axis_span (x y z : Rat) (hxy : x*y = 0) (hxz : x*z = 0)
    (hyz : y*z = 0) (hs : x+y+z = 1) :
    (x=1 ∧ y=0 ∧ z=0) ∨ (x=0 ∧ y=1 ∧ z=0) ∨ (x=0 ∧ y=0 ∧ z=1) := by
  rcases Rat.mul_eq_zero.mp hxy with hx | hy
  · rcases Rat.mul_eq_zero.mp hyz with hy | hz
    · right; right
      simp_all [Rat.add_zero, Rat.zero_add]
    · right; left
      simp_all [Rat.add_zero, Rat.zero_add]
  · rcases Rat.mul_eq_zero.mp hxz with hx | hz
    · right; right
      simp_all [Rat.add_zero, Rat.zero_add]
    · left
      simp_all [Rat.add_zero]

/-- The arithmetic consequence of the evaluation-code support bound. -/
theorem code_deficit (D r h M : Nat) (hr : 1 ≤ r) (hd : r+h=D)
    (hm : D+h-1 ≤ M) : 2*h ≤ M := by omega

theorem code_strict (D r h M : Nat) (hr : 2 ≤ r) (hd : r+h=D)
    (hm : D+h-1 ≤ M) : 2*h < M := by omega

/-- At least four unused axis cells when each alphabet has >=3 labels. -/
theorem three_axes_gain (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    4 ≤ 1 + (a-1)+(b-1)+(c-1)-3 := by omega

#print axioms k33_ir_bound
#print axioms k33_attainment
#print axioms k34_attainment
#print axioms k44_attainment
#print axioms strict_slice
#print axioms strict_support_gain
#print axioms three_axis_span
#print axioms code_deficit
#print axioms code_strict
#print axioms three_axes_gain
end AD128
