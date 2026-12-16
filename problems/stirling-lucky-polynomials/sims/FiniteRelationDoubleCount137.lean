import Std
/-! Finite directed double counting for finite lists. -/
namespace FiniteRelationDoubleCount137
def indicator (b : Bool) : Nat := if b then 1 else 0
def outSum (A : List α) (B : List β) (R : α → β → Bool) : Nat :=
  (A.map fun a => B.countP (R a)).sum
def inSum (A : List α) (B : List β) (R : α → β → Bool) : Nat :=
  (B.map fun b => A.countP (fun a => R a b)).sum
theorem sum_indicator_eq_countP (B : List β) (p : β → Bool) :
    (B.map fun b => indicator (p b)).sum = B.countP p := by
  induction B with
  | nil => simp [indicator]
  | cons b bs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, List.countP_cons]
    simp [indicator, Nat.add_comm]
theorem sum_map_add (B : List β) (f g : β → Nat) :
    (B.map fun b => f b + g b).sum = (B.map f).sum + (B.map g).sum := by
  induction B with
  | nil => simp
  | cons b bs ih => simp [List.map_cons, List.sum_cons, ih, Nat.add_assoc, Nat.add_left_comm]
theorem sum_map_zero (B : List β) : (B.map fun _ => 0).sum = 0 := by
  induction B with
  | nil => simp
  | cons b bs ih => simp [List.map_cons, List.sum_cons, ih]
theorem double_count (A : List α) (B : List β) (R : α → β → Bool) :
    outSum A B R = inSum A B R := by
  induction A with
  | nil => simp [outSum, inSum, sum_map_zero]
  | cons a as ih =>
    change B.countP (R a) + outSum as B R = inSum (a::as) B R
    unfold inSum
    simp only [List.countP_cons]
    rw [sum_map_add]
    have h := sum_indicator_eq_countP B (fun b => R a b)
    rw [ih]
    change B.countP (R a) + inSum as B R =
      inSum as B R + (B.map fun b => indicator (R a b)).sum
    have h' : (B.map fun b => indicator (R a b)).sum = B.countP (R a) := by
      simpa using h
    rw [h']
    omega
theorem sum_lower (A : List α) (f : α → Nat) (L : Nat)
    (h : ∀ a, a ∈ A → L ≤ f a) : L * A.length ≤ (A.map f).sum := by
  induction A with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ x, x ∈ as → L ≤ f x := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [Nat.mul_add]
    omega
theorem sum_upper (A : List α) (f : α → Nat) (U : Nat)
    (h : ∀ a, a ∈ A → f a ≤ U) : (A.map f).sum ≤ A.length * U := by
  induction A with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ x, x ∈ as → f x ≤ U := by
      intro x hx
      exact h x (by simp [hx])
    have hs := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [Nat.add_mul]
    omega
theorem bounded_double_count (A : List α) (B : List β) (R : α → β → Bool)
    (L U : Nat)
    (hout : ∀ a, a ∈ A → L ≤ B.countP (R a))
    (hin : ∀ b, b ∈ B → A.countP (fun a => R a b) ≤ U) :
    L * A.length ≤ U * B.length := by
  have hdouble := double_count A B R
  have hlow := sum_lower A (fun a => B.countP (R a)) L hout
  have hupp := sum_upper B (fun b => A.countP (fun a => R a b)) U hin
  unfold outSum at hlow
  unfold inSum at hupp
  unfold outSum at hdouble
  unfold inSum at hdouble
  calc
    L * A.length ≤ (A.map fun a => B.countP (R a)).sum := hlow
    _ = (B.map fun b => A.countP (fun a => R a b)).sum := hdouble
    _ ≤ B.length * U := hupp
    _ = U * B.length := Nat.mul_comm _ _
#print axioms double_count
#print axioms bounded_double_count
end FiniteRelationDoubleCount137
