import Std

namespace GoldenMark107

-- A newly admitted common neighbor after deleting one member of a set
-- cannot be newly admitted after deleting a different member.
def AllAdj {A B : Type} (adj : A → B → Prop) (s : A → Prop) (b : B) : Prop :=
  ∀ a, s a → adj a b

def Gain {A B : Type} (adj : A → B → Prop) (s : A → Prop) (p : A) (b : B) : Prop :=
  AllAdj adj (fun a => s a ∧ a ≠ p) b ∧ ¬ AllAdj adj s b

theorem gain_disjoint {A B : Type} (adj : A → B → Prop) (s : A → Prop)
    (p q : A) (b : B) (hpq : p ≠ q) :
    ¬ (Gain adj s p b ∧ Gain adj s q b) := by
  intro h
  apply h.1.2
  intro a ha
  by_cases hap : a = p
  · apply h.2.1 a
    exact ⟨ha, fun haq => hpq (hap.symm.trans haq)⟩
  · exact h.1.1 a ⟨ha, hap⟩

-- If each of count gains costs at least h-k and the gains are disjoint,
-- the integer threshold capacity is floor((r-k)/(h-k)).
theorem threshold_budget (r k h count : Nat) (hk : k < h)
    (hbudget : count * (h-k) ≤ r-k) : count ≤ (r-k)/(h-k) := by
  exact (Nat.le_div_iff_mul_le (by omega : 0 < h-k)).2 hbudget

-- Finite double-counting, for any lists and any integer-valued relation.
theorem sum_map_add {A : Type} (xs : List A) (f g : A → Int) :
    (xs.map (fun a => f a + g a)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem rectangle_double_count {A B : Type} (xs : List A) (ys : List B)
    (f : A → B → Int) :
    (xs.map (fun a => (ys.map (f a)).sum)).sum =
      (ys.map (fun b => (xs.map (fun a => f a b)).sum)).sum := by
  induction xs with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction ys with
    | nil => simp
    | cons b ys ih => simp [ih.symm]
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [sum_map_add]

structure BoxTerm where
  coeff : Int
  lo : Int
  x : Int
  hi : Int

def boxActual (t : BoxTerm) : Int := t.coeff * t.x

def boxUpper (t : BoxTerm) : Int :=
  if 0 ≤ t.coeff then t.coeff * t.hi else t.coeff * t.lo

theorem box_scalar (t : BoxTerm) (hl : t.lo ≤ t.x) (hu : t.x ≤ t.hi) :
    boxActual t ≤ boxUpper t := by
  unfold boxActual boxUpper
  split
  next hc => exact Int.mul_le_mul_of_nonneg_left hu hc
  next hc => exact Int.mul_le_mul_of_nonpos_left (by omega) hl

theorem box_sum (ts : List BoxTerm)
    (h : ∀ t ∈ ts, t.lo ≤ t.x ∧ t.x ≤ t.hi) :
    (ts.map boxActual).sum ≤ (ts.map boxUpper).sum := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hr := ih (fun s hs => h s (by simp [hs]))
    have he := box_scalar t ht.1 ht.2
    simp only [List.map_cons, List.sum_cons]
    omega

structure RowTerm where
  multiplier : Int
  lhs : Int
  rhs : Int
  equality : Bool

def rowActual (t : RowTerm) : Int := t.multiplier * t.lhs

def rowUpper (t : RowTerm) : Int := t.multiplier * t.rhs

def RowValid (t : RowTerm) : Prop :=
  if t.equality then t.lhs = t.rhs else 0 ≤ t.multiplier ∧ t.lhs ≤ t.rhs

theorem row_scalar (t : RowTerm) (h : RowValid t) : rowActual t ≤ rowUpper t := by
  unfold RowValid at h
  unfold rowActual rowUpper
  split at h
  next => rw [h]; exact Int.le_refl _
  next => exact Int.mul_le_mul_of_nonneg_left h.2 h.1

theorem row_sum (ts : List RowTerm) (h : ∀ t ∈ ts, RowValid t) :
    (ts.map rowActual).sum ≤ (ts.map rowUpper).sum := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have ht := row_scalar t (h t (by simp))
    have hr := ih (fun s hs => h s (by simp [hs]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- General exact box-dual bound. The linear identity is the checked
-- expansion of D*d*x into y*A*x + (D*d-y*A)*x.
theorem integer_dual_bound (rows : List RowTerm) (box : List BoxTerm)
    (D target : Int) (hrows : ∀ t ∈ rows, RowValid t)
    (hbox : ∀ t ∈ box, t.lo ≤ t.x ∧ t.x ≤ t.hi)
    (identity : D*target = (rows.map rowActual).sum + (box.map boxActual).sum) :
    D*target ≤ (rows.map rowUpper).sum + (box.map boxUpper).sum := by
  rw [identity]
  have hr := row_sum rows hrows
  have hb := box_sum box hbox
  omega

theorem integer_dual_contradiction (rows : List RowTerm) (box : List BoxTerm)
    (hrows : ∀ t ∈ rows, RowValid t)
    (hbox : ∀ t ∈ box, t.lo ≤ t.x ∧ t.x ≤ t.hi)
    (identity : 0 = (rows.map rowActual).sum + (box.map boxActual).sum)
    (negative : (rows.map rowUpper).sum + (box.map boxUpper).sum < 0) : False := by
  have h := integer_dual_bound rows box 1 0 hrows hbox (by simpa using identity)
  omega

-- The integer second-moment supporting line is exact:
-- d^2 >= (2k+1)d-k(k+1), for every pair of integers.
theorem square_tangent (d k : Int) : (2*k+1)*d-k*(k+1) ≤ d*d := by
  have h : 0 ≤ (d-k)*(d-k-1) := by
    by_cases hdk : d-k ≤ 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hdk (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have he : (d-k)*(d-k-1) = d*d - (2*k+1)*d + k*(k+1) := by
    simp [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add]
    rw [Int.mul_comm k d, Int.two_mul]
    simp only [Int.add_mul, Int.mul_comm k d]
    omega
  rw [he] at h
  omega

-- Recurrence for multiplying residue coordinates by x modulo
-- x^4+3*x^2+1; the corresponding polynomial identity is checked
-- at an arbitrary integer x (no root hypothesis is needed).
theorem quartic_step (a b c d x : Int) :
    x*(a+b*x+c*x*x+d*x*x*x) -
      (-d+a*x+(b-3*d)*x*x+c*x*x*x) = d*(x*x*x*x+3*x*x+1) := by
  simp [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_assoc,
    Int.mul_comm, Int.mul_left_comm]
  omega

#print axioms gain_disjoint
#print axioms threshold_budget
#print axioms rectangle_double_count
#print axioms box_sum
#print axioms row_sum
#print axioms integer_dual_bound
#print axioms integer_dual_contradiction
#print axioms square_tangent
#print axioms quartic_step
end GoldenMark107
