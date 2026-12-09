import Std
set_option linter.unusedSimpArgs false

namespace CyclicUpperTail100
abbrev Counts := Nat → Nat

def Valid (C : Counts) : Prop :=
  C 0 = 0 ∧ ∀ x, C x ≤ C (x+1) ∧ C (x+1) ≤ C x + 1

def update (C : Counts) (g : Nat) : Counts := fun x =>
  if x ≤ g then C x - 1
  else if x = g+1 then C g
  else C (x-2)+1

def dom (C D : Counts) : Prop := ∀ x, D x ≤ C x

def agree (p : Nat) (C D : Counts) : Prop :=
  ∀ x, min p (C x) = min p (D x)

def isB (C : Counts) (g : Nat) : Bool := decide (0 < C g)

theorem valid_mono (C : Counts) (h : Valid C) {x y : Nat} (hxy : x ≤ y) :
    C x ≤ C y := by
  induction y with
  | zero =>
    have he : x = 0 := by omega
    subst x
    exact Nat.le_refl _
  | succ y ih =>
    by_cases he : x = y+1
    · subst x; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega)) (h.2 y).1

theorem update_valid (C : Counts) (g : Nat) (h : Valid C) : Valid (update C g) := by
  constructor
  · simp [update, h.1]
  · intro x
    by_cases hlt : x < g
    · have h1 : x ≤ g := by omega
      have h2 : x+1 ≤ g := by omega
      simp [update, h1, h2]
      have hx := h.2 x
      omega
    · by_cases he : x = g
      · subst x
        have h1 : g ≤ g := Nat.le_refl _
        have h2 : ¬ g+1 ≤ g := by omega
        simp [update, h1, h2] <;> omega
      · by_cases he1 : x = g+1
        · subst x
          have h1 : ¬ g+1 ≤ g := by omega
          have h2 : ¬ g+1+1 ≤ g := by omega
          have h3 : ¬ g+1+1 = g+1 := by omega
          have h4 : g+1+1-2 = g := by omega
          simp [update, h1, h2, h3, h4] <;> omega
        · have h1 : ¬ x ≤ g := by omega
          have h2 : ¬ x+1 ≤ g := by omega
          have h3 : ¬ x+1 = g+1 := by omega
          have h4 : x+1-2 = (x-2)+1 := by omega
          simp [update, h1, h2, he, he1, h3, h4]
          have hx := h.2 (x-2)
          omega

theorem update_dom (C D : Counts) (g : Nat) (h : dom C D) :
    dom (update C g) (update D g) := by
  intro x
  unfold update
  split
  · have := h x; omega
  · split
    · exact h g
    · have := h (x-2); omega

theorem gap_adjacent (C : Counts) (g : Nat) (h : Valid C) :
    dom (update C g) (update C (g+1)) := by
  intro x
  by_cases h0 : x ≤ g
  · have h1 : x ≤ g+1 := by omega
    simp [update, h0, h1]
  · by_cases h1 : x = g+1
    · subst x
      have hg := (h.2 g).2
      simp [update, h0] <;> omega
    · by_cases h2 : x = g+2
      · subst x
        have hg := (h.2 g).2
        have h3 : ¬ g+2 ≤ g+1 := by omega
        have h4 : g+2 = g+1+1 := by omega
        simp [update, h0, h1, h3, h4] <;> omega
      · have h3 : ¬ x ≤ g+1 := by omega
        have h4 : ¬ x = g+1+1 := by omega
        simp [update, h0, h1, h3, h4]

theorem gap_dom (C : Counts) (h : Valid C) {a b : Nat} (hab : a ≤ b) :
    dom (update C a) (update C b) := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    intro x; exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; intro x; exact Nat.le_refl _
    · intro x; exact Nat.le_trans (gap_adjacent C b h x) (ih (by omega) x)

-- Truncating the cumulative counts at p records exactly the first p highs.
theorem agree_zero (C D : Counts) : agree 0 C D := by
  intro x; simp

theorem agree_positive (C D : Counts) {p g : Nat} (h : agree p C D) (hp : 0 < p) :
    (0 < C g) ↔ (0 < D g) := by
  have hg := h g
  omega

theorem agree_up (C D : Counts) (g p : Nat) (hc : Valid C) (hd : Valid D)
    (h : agree p C D) (hzC : C g = 0) (hzD : D g = 0) :
    agree (p+1) (update C g) (update D g) := by
  intro x
  unfold update
  split
  · rename_i hx
    have hC := valid_mono C hc hx
    have hD := valid_mono D hd hx
    omega
  · split
    · simp [hzC, hzD]
    · have he := h (x-2)
      omega

theorem agree_down (C D : Counts) (g p : Nat) (h : agree p C D) :
    agree (p-1) (update C g) (update D g) := by
  intro x
  unfold update
  split
  · have he := h x; omega
  · split
    · have he := h g; omega
    · have he := h (x-2); omega

def signs (C : Counts) : List Nat → List Bool
  | [] => []
  | g :: gs => isB C g :: signs (update C g) gs

def Safe : Nat → List Bool → Prop
  | _, [] => True
  | p, b :: bs => if b then 0 < p ∧ Safe (p-1) bs else Safe (p+1) bs

theorem suffix_preservation (gs : List Nat) (C D : Counts) (p : Nat)
    (hc : Valid C) (hd : Valid D) (hm : dom C D) (he : agree p C D)
    (hs : Safe p (signs C gs)) : signs C gs = signs D gs := by
  induction gs generalizing C D p with
  | nil => rfl
  | cons g gs ih =>
    have hc' := update_valid C g hc
    have hd' := update_valid D g hd
    have hm' := update_dom C D g hm
    by_cases hz : C g = 0
    · have hd0 : D g = 0 := by have := hm g; omega
      have hbc : isB C g = false := by simp [isB, hz]
      have hbd : isB D g = false := by simp [isB, hd0]
      simp only [signs, hbc, Safe, Bool.false_eq_true, ite_false] at hs
      simp only [signs, hbc, hbd]
      exact congrArg (List.cons false) (ih _ _ _ hc' hd' hm' (agree_up C D g p hc hd he hz hd0) hs)
    · have hbc : isB C g = true := by simp [isB]; omega
      simp only [signs, hbc, Safe, ite_true] at hs
      have hD : 0 < D g := (agree_positive C D he hs.1).mp (by omega)
      have hbd : isB D g = true := by simp [isB, hD]
      simp only [signs, hbc, hbd]
      exact congrArg (List.cons true) (ih _ _ _ hc' hd' hm' (agree_down C D g p he) hs.2)

theorem safe_toggle (gs : List Nat) (C : Counts) {a b : Nat} (hc : Valid C)
    (hab : a ≤ b) (ha : isB C a = false) (hb : isB C b = true)
    (hs : Safe 0 (signs (update C a) gs)) :
    signs C (a :: gs) = false :: signs (update C a) gs ∧
    signs C (b :: gs) = true :: signs (update C a) gs := by
  constructor
  · simp [signs, ha]
  · simp only [signs, hb]
    exact congrArg (List.cons true) ((suffix_preservation gs _ _ 0
      (update_valid C a hc) (update_valid C b hc) (gap_dom C hc hab)
      (agree_zero _ _) hs).symm)

-- A parent's 2m+1 gaps, h A choices and 2m+1-h B choices.
theorem gap_ratio (m h K : Nat) (hm : K ≤ m) (hh : h ≤ m+1) :
    K*h ≤ (K+1)*(2*m+1-h) := by
  have h1 : m ≤ 2*m+1-h := by omega
  have h2 : K*h ≤ K*(m+1) := Nat.mul_le_mul_left K hh
  have h3 : K*(m+1) ≤ (K+1)*m := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    omega
  exact Nat.le_trans h2 (Nat.le_trans h3 (Nat.mul_le_mul_left (K+1) h1))

-- Exact scalar consequence of the weighted cyclic row/column identity.
theorem sufficient_strict (n j K : Nat) (hK : 0 < K) (hj : j+1 ≤ K*K)
    (hn : 2*j+2*K+2 ≤ n) :
    (K+1)*(j+1) < K*(n-K-j) := by
  have h1 : j+K+2 ≤ n-K-j := by omega
  have h2 : K*(j+K+2) ≤ K*(n-K-j) := Nat.mul_le_mul_left K h1
  simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul] at h2 ⊢
  omega

-- The elementary source weight identity for cyclic blocks.
theorem source_weights (sizes : List Nat) :
    (sizes.map (fun x => x+1)).sum = sizes.sum + sizes.length := by
  induction sizes with
  | nil => rfl
  | cons x xs ih => simp [ih]; omega

#print axioms valid_mono
#print axioms update_valid
#print axioms update_dom
#print axioms gap_adjacent
#print axioms gap_dom
#print axioms agree_zero
#print axioms agree_positive
#print axioms agree_up
#print axioms agree_down
#print axioms suffix_preservation
#print axioms safe_toggle
#print axioms gap_ratio
#print axioms sufficient_strict
#print axioms source_weights
end CyclicUpperTail100
