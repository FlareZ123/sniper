import Std

namespace EnColMinimal27

theorem continuant_no_adjacent_zeros {F : Type} [Zero F] [One F] [Mul F] [Sub F]
    (one_ne_zero : (1 : F) ≠ 0)
    (mul_zero : ∀ a : F, a * 0 = 0)
    (sub_zero_cancel : ∀ a : F, 0 - a = 0 → a = 0)
    (no_zero_divisors : ∀ a b : F, a * b = 0 → a = 0 ∨ b = 0)
    (d a b : Nat → F) (initial : d 0 = 1)
    (nonzero : ∀ i, b i ≠ 0)
    (recurrence : ∀ i, d (i+2) = a i * d (i+1) - b i * d i) :
    ∀ i, ¬ (d i = 0 ∧ d (i+1) = 0) := by
  intro i
  induction i with
  | zero =>
    intro h
    exact one_ne_zero (initial.symm.trans h.1)
  | succ i ih =>
    intro h
    have e := recurrence i
    rw [h.1, h.2, mul_zero] at e
    have hb : b i * d i = 0 := sub_zero_cancel _ e.symm
    have hd := (no_zero_divisors _ _ hb).resolve_left (nonzero i)
    exact ih ⟨hd,h.1⟩

def J (k : Nat) (f : Nat → Rat) (i : Nat) : Rat :=
  if i < k then f (k-1-i) else 0

def Jshort (k : Nat) (f : Nat → Rat) (i : Nat) : Rat :=
  if i+1 < k then f (k-2-i) else 0

theorem J_sq (k i : Nat) (f : Nat → Rat) (hi : i < k) :
    J k (J k f) i = f i := by
  have h : k-1-i < k := by omega
  have he : k-1-(k-1-i)=i := by omega
  simp [J, hi, h, he]

theorem Jshort_sq (k i : Nat) (f : Nat → Rat) :
    Jshort k (Jshort k f) i = if i+1 < k then f i else 0 := by
  by_cases hi : i+1 < k
  · have h : k-2-i+1 < k := by omega
    have he : k-2-(k-2-i)=i := by omega
    simp [Jshort,hi,h,he]
  · simp [Jshort,hi]

theorem J_Jshort (k i : Nat) (f : Nat → Rat) (hi : i < k) :
    J k (Jshort k f) i = if 0 < i then f (i-1) else 0 := by
  by_cases h : 0 < i
  · have h' : (k-1-i)+1 < k := by omega
    have he : k-2-(k-1-i)=i-1 := by omega
    simp [J,Jshort,hi,h,h',he]
  · have h' : ¬ (k-1-i)+1 < k := by omega
    simp [J,Jshort,hi,h,h']

theorem Jshort_J (k i : Nat) (f : Nat → Rat) :
    Jshort k (J k f) i = if i+1 < k then f (i+1) else 0 := by
  by_cases hi : i+1 < k
  · have h : k-2-i < k := by omega
    have he : k-1-(k-2-i)=i+1 := by omega
    simp [Jshort,J,hi,h,he]
  · simp [Jshort,hi]

theorem rational_continuant (d a b : Nat → Rat)
    (initial : d 0 = 1) (nonzero : ∀ i, b i ≠ 0)
    (recurrence : ∀ i, d (i+2) = a i * d (i+1) - b i * d i) :
    ∀ i, ¬ (d i = 0 ∧ d (i+1) = 0) := by
  apply continuant_no_adjacent_zeros (by decide) Rat.mul_zero
  · intro a h
    grind
  · intro a b h
    exact Rat.mul_eq_zero.mp h
  · exact initial
  · exact nonzero
  · exact recurrence

#print axioms continuant_no_adjacent_zeros
#print axioms J_sq
#print axioms Jshort_sq
#print axioms J_Jshort
#print axioms Jshort_J
#print axioms rational_continuant

end EnColMinimal27
