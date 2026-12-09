import Lean

namespace NarhoopSimpleAgent85

/-- The order on Nat is reversed; all inequalities below are numerical. -/
structure ReverseNatNarhoop where
  mul : Nat → Nat → Nat
  div : Nat → Nat → Nat
  resid : ∀ a b c, c ≤ mul a b ↔ div c b ≤ a
  orderLaw : ∀ a b, b ≤ a ↔ mul (div a b) b = a ∧ a = mul (div b a) a

namespace ReverseNatNarhoop
variable (A : ReverseNatNarhoop)

def cap (a b : Nat) := A.mul (A.div a b) b

theorem cap_eq_max (a b : Nat) : A.cap a b = max a b := by
  rcases Nat.le_total a b with h | h
  · have H := (A.orderLaw b a).mp h
    unfold cap
    omega
  · have H := (A.orderLaw a b).mp h
    unfold cap
    omega

theorem div_zero (b : Nat) : A.div 0 b = 0 := by
  have h := (A.resid 0 b 0).mp (Nat.zero_le _)
  omega

theorem zero_mul (b : Nat) : A.mul 0 b = b := by
  have h := A.cap_eq_max 0 b
  unfold cap at h
  rw [A.div_zero] at h
  simpa using h

theorem div_diag (b : Nat) : A.div b b = 0 := by
  have h : b ≤ A.mul 0 b := by rw [A.zero_mul]; exact Nat.le_refl _
  have := (A.resid 0 b b).mp h
  omega

theorem mul_mono (a a' b : Nat) (h : a ≤ a') : A.mul a b ≤ A.mul a' b := by
  have h1 := (A.resid a b (A.mul a b)).mp (Nat.le_refl _)
  exact (A.resid a' b (A.mul a b)).mpr (Nat.le_trans h1 h)

theorem mul_step (a b : Nat) : A.mul (a+1) b ≤ A.mul a b + 1 := by
  by_cases h : A.mul (a+1) b ≤ A.mul a b + 1
  · exact h
  let c := A.mul a b + 1
  have hb : b ≤ c := by
    have H := A.mul_mono 0 a b (Nat.zero_le a)
    rw [A.zero_mul] at H
    dsimp [c]
    omega
  have hf : A.mul (A.div c b) b = c := (A.orderLaw c b).mp hb |>.1
  by_cases ht : A.div c b ≤ a
  · have H := A.mul_mono (A.div c b) a b ht
    rw [hf] at H
    dsimp [c] at H
    omega
  · have H := A.mul_mono (a+1) (A.div c b) b (by omega)
    rw [hf] at H
    dsimp [c] at H
    omega

theorem div_pos_of_gt (a b : Nat) (h : b < a) : 0 < A.div a b := by
  by_cases hz : 0 < A.div a b
  · exact hz
  have he : A.div a b = 0 := by omega
  have hc := (A.orderLaw a b).mp (by omega) |>.1
  rw [he, A.zero_mul] at hc
  omega

theorem flat_implies_mul_bound (flat : A.mul 1 0 = 0) (n : Nat) : A.mul n 0 ≤ n - 1 := by
  induction n with
  | zero => rw [A.zero_mul]; omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with hz | hp
    · subst n; simpa using flat
    · have h := A.mul_step n 0
      omega

theorem flat_implies_div_growth (flat : A.mul 1 0 = 0) (n : Nat) (hn : 0 < n) : n < A.div n 0 := by
  by_cases h : n < A.div n 0
  · exact h
  have H := (A.resid n 0 n).mpr (by omega)
  have H' := A.flat_implies_mul_bound flat n
  omega

def LeftIdentity (e : Nat) : Prop := ∀ b, A.mul e b = b

theorem multiple_implies_flat {e : Nat} (h : A.LeftIdentity e) (hne : e ≠ 0) : A.mul 1 0 = 0 := by
  have he : A.mul e 0 = 0 := h 0
  have h1 := A.mul_mono 1 e 0 (by omega)
  omega

/-- Congruence of the two operations; no order compatibility assumed. -/
structure Congruence (A : ReverseNatNarhoop) where
  rel : Nat → Nat → Prop
  refl : ∀ a, rel a a
  symm : ∀ {a b}, rel a b → rel b a
  trans : ∀ {a b c}, rel a b → rel b c → rel a c
  mul_congr : ∀ {a a' b b'}, rel a a' → rel b b' → rel (A.mul a b) (A.mul a' b')
  div_congr : ∀ {a a' b b'}, rel a a' → rel b b' → rel (A.div a b) (A.div a' b')

variable {A}

theorem cap_congr (C : Congruence A) {a a' b b' : Nat}
    (ha : C.rel a a') (hb : C.rel b b') : C.rel (A.cap a b) (A.cap a' b') :=
  C.mul_congr (C.div_congr ha hb) hb

theorem kernel_down (C : Congruence A) {p q : Nat} (h : C.rel 0 p) (hq : q ≤ p) : C.rel 0 q := by
  have H := cap_congr C h (C.refl q)
  rw [A.cap_eq_max, A.cap_eq_max] at H
  have eq1 : max 0 q = q := by omega
  have eq2 : max p q = p := by omega
  rw [eq1, eq2] at H
  exact C.trans h (C.symm H)

theorem kernel_nontrivial (C : Congruence A) {a b : Nat} (h : C.rel a b) (hne : a ≠ b) : C.rel 0 1 := by
  rcases Nat.lt_or_gt_of_ne hne with hab | hba
  · have H := C.div_congr h (C.refl a)
    rw [A.div_diag] at H
    exact kernel_down C H (A.div_pos_of_gt b a hab)
  · have H := C.div_congr (C.symm h) (C.refl b)
    rw [A.div_diag] at H
    exact kernel_down C H (A.div_pos_of_gt a b hba)

theorem flat_implies_simple (A : ReverseNatNarhoop) (flat : A.mul 1 0 = 0) (C : Congruence A)
    (nontrivial : ∃ a b, C.rel a b ∧ a ≠ b) : ∀ a b, C.rel a b := by
  obtain ⟨x, y, hxy, hne⟩ := nontrivial
  have h1 := kernel_nontrivial C hxy hne
  have Hall : ∀ n : Nat, C.rel 0 n := by
    intro n
    induction n with
    | zero => exact C.refl 0
    | succ n ih =>
      rcases Nat.eq_zero_or_pos n with hn | hn
      · subst n; exact h1
      · have H := C.div_congr ih (C.refl 0)
        rw [A.div_diag] at H
        have hg := A.flat_implies_div_growth flat n hn
        exact kernel_down C H (by omega)
  exact fun a b => C.trans (C.symm (Hall a)) (Hall b)

theorem multiple_left_identities_imply_simple (A : ReverseNatNarhoop)
    (extra : ∃ e, A.LeftIdentity e ∧ e ≠ 0) (C : Congruence A)
    (nontrivial : ∃ a b, C.rel a b ∧ a ≠ b) : ∀ a b, C.rel a b := by
  obtain ⟨e, he, hn⟩ := extra
  exact flat_implies_simple A (A.multiple_implies_flat he hn) C nontrivial

/-- Independent exact realization of the literal original on an infinite type. -/
def model (k : Nat) : ReverseNatNarhoop where
  mul a b := b + (a - k)
  div a b := if a > b then k + (a - b) else 0
  resid a b c := by split <;> omega
  orderLaw a b := by
    by_cases h : a > b <;> by_cases h' : b > a <;> simp [h, h'] <;> omega

theorem model_identity_iff (k e : Nat) : (model k).LeftIdentity e ↔ e ≤ k := by
  constructor
  · intro h
    have h0 := h 0
    change 0 + (e-k) = 0 at h0
    omega
  · intro h b
    change b + (e-k) = b
    omega

theorem original : ∃ A : ReverseNatNarhoop, ∃ e f : Nat,
    A.LeftIdentity e ∧ A.LeftIdentity f ∧ e ≠ f ∧ (∀ a, A.div a a = e) := by
  refine ⟨model 1, 0, 1, (model_identity_iff 1 0).mpr (by omega),
    (model_identity_iff 1 1).mpr (by omega), by omega, ?_⟩
  exact (model 1).div_diag

theorem every_model_simple (k : Nat) (hk : k > 0) (C : Congruence (model k))
    (nontrivial : ∃ a b, C.rel a b ∧ a ≠ b) : ∀ a b, C.rel a b := by
  exact multiple_left_identities_imply_simple (model k)
    ⟨1, (model_identity_iff k 1).mpr (by omega), by omega⟩ C nontrivial

end ReverseNatNarhoop
end NarhoopSimpleAgent85

#print axioms NarhoopSimpleAgent85.ReverseNatNarhoop.original
#print axioms NarhoopSimpleAgent85.ReverseNatNarhoop.multiple_left_identities_imply_simple
#print axioms NarhoopSimpleAgent85.ReverseNatNarhoop.every_model_simple
