import OverlapPeel77

open RootMajorization77

namespace DerivativePeel77

-- A formal derivative on coefficient arrays.
def deriv (p : Coeffs) (n : Nat) : Rat := (n+1 : Nat) * p (n+1)

def diff (p q : Coeffs) (n : Nat) : Rat := p n - q n

def smul (c : Rat) (p : Coeffs) (n : Nat) : Rat := c * p n

theorem deriv_linear (a : Rat) (p : Coeffs) (n : Nat) :
    deriv (linear a p) n = linear a (deriv p) n + p n := by
  cases n with
  | zero => simp [deriv, linear] <;> grind
  | succ n => simp [deriv, linear] <;> grind

-- Product dominance for paired nonnegative roots, no sortedness assumption.
theorem product_mono (r : List (Rat × Rat))
    (h : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1) :
    CoeffLE (poly (r.map Prod.snd)) (poly (r.map Prod.fst)) := by
  induction r with
  | nil => intro n; exact Rat.le_refl
  | cons a r ih =>
    rcases a with ⟨v,q⟩
    have ha := h (v,q) (by simp)
    have hr : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1 := fun b hb => h b (by simp [hb])
    have hp : Nonneg (poly (r.map Prod.fst)) := by
      apply poly_nonneg
      intro b hb
      simp only [List.mem_map] at hb
      obtain ⟨a,ha',rfl⟩ := hb
      have := hr a ha'
      grind
    have hl := linear_mono q _ _ ha.1 (ih hr)
    intro n
    have hln := hl n
    have hm := Rat.mul_le_mul_of_nonneg_right ha.2 (hp n)
    cases n with
    | zero => simp [poly,linear] at *; grind
    | succ n => simp [poly,linear] at *; grind

-- Telescoping derivative comparison for arbitrary finite rational-root lists.
theorem derivative_domination (delta : Rat) (r : List (Rat × Rat))
    (hd : 0 ≤ delta) (h : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ a.1 - a.2 ≤ delta) :
    CoeffLE (diff (poly (r.map Prod.fst)) (poly (r.map Prod.snd)))
      (smul delta (deriv (poly (r.map Prod.fst)))) := by
  induction r with
  | nil =>
    intro n
    cases n <;> simp [poly, one, diff, smul, deriv] <;> grind
  | cons a r ih =>
    rcases a with ⟨v,q⟩
    have ha := h (v,q) (by simp)
    have hr : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ a.1-a.2 ≤ delta :=
      fun b hb => h b (by simp [hb])
    have hv : 0 ≤ v := by grind
    have hp : Nonneg (poly (r.map Prod.fst)) := by
      apply poly_nonneg
      intro b hb
      simp only [List.mem_map] at hb
      obtain ⟨a,ha',rfl⟩ := hb
      have := hr a ha'
      grind
    have hq : Nonneg (poly (r.map Prod.snd)) := by
      apply poly_nonneg
      intro b hb
      simp only [List.mem_map] at hb
      obtain ⟨a,ha',rfl⟩ := hb
      exact (hr a ha').1
    have hdom := product_mono r (fun a ha => ⟨(hr a ha).1, (hr a ha).2.1⟩)
    have hih := ih hr
    intro n
    have h1 := hih n
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 hv
    have h3 := Rat.mul_le_mul_of_nonneg_right ha.2.2 (hq n)
    have h4 := Rat.mul_le_mul_of_nonneg_left (hdom n) hd
    have h5 := deriv_linear v (poly (r.map Prod.fst)) n
    simp only [List.map_cons,poly,diff,smul]
    rw [h5]
    cases n with
    | zero => simp [linear,diff,smul] at *; grind
    | succ n =>
      have hn := hih n
      simp [linear,diff,smul] at *
      grind

end DerivativePeel77

#print axioms DerivativePeel77.derivative_domination
