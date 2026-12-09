import Std

set_option linter.unusedSimpArgs false

namespace FrobeniusFiltration43

/-- Multiplication by the truncated coordinate on a free module, in its coefficient basis. -/
def shift {A : Type} [OfNat A 0] {n : Nat} (v : Fin n → A) (i : Fin n) : A :=
  if h : 0 < i.val then v ⟨i.val - 1, by omega⟩ else 0

/-- Multiplication by the (n-1)st power of the truncated coordinate. -/
def cap {A : Type} [OfNat A 0] {n : Nat} (hn : 0 < n)
    (v : Fin n → A) (i : Fin n) : A :=
  if i.val + 1 = n then v ⟨0, hn⟩ else 0

def iterShift {A : Type} [OfNat A 0] {n : Nat} : Nat → (Fin n → A) → (Fin n → A)
  | 0, v => v
  | k+1, v => shift (iterShift k v)

theorem iterShift_apply {A : Type} [OfNat A 0] {n : Nat} (k : Nat)
    (v : Fin n → A) (i : Fin n) :
    iterShift k v i = if h : k ≤ i.val then v ⟨i.val - k, by omega⟩ else 0 := by
  induction k generalizing i with
  | zero => simp [iterShift]
  | succ k ih =>
    simp only [iterShift, shift]
    split <;> rename_i h
    · rw [ih]
      split <;> rename_i h'
      · simp only [Fin.val_mk] at h'
        rw [dite_eq_left (by omega : k+1 ≤ i.val)]
        congr 1
        apply Fin.ext
        simp only [Fin.val_mk]
        omega
      · simp only [Fin.val_mk] at h'
        rw [dite_eq_right (by omega : ¬ k+1 ≤ i.val)]
    · rw [dite_eq_right (by omega : ¬ k+1 ≤ i.val)]

theorem cap_eq_iterShift {A : Type} [OfNat A 0] {n : Nat} (hn : 0 < n)
    (v : Fin n → A) : cap hn v = iterShift (n-1) v := by
  funext i
  rw [iterShift_apply]
  unfold cap
  split <;> rename_i h
  · rw [dite_eq_left (by omega : n-1 ≤ i.val)]
    congr 1
    apply Fin.ext
    simp only [Fin.val_mk]
    omega
  · rw [dite_eq_right (by omega : ¬ n-1 ≤ i.val)]

theorem shift_nilpotent {A : Type} [OfNat A 0] {n : Nat} (v : Fin n → A) :
    iterShift n v = fun _ => 0 := by
  funext i
  rw [iterShift_apply, dite_eq_right (by omega : ¬ n ≤ i.val)]

/-- Exactness of the alternating coordinate and top-power complex. -/
theorem ker_shift_iff_image_cap {A : Type} [OfNat A 0] {n : Nat} (hn : 0 < n)
    (v : Fin n → A) : (∀ i, shift v i = 0) ↔ ∃ w, v = cap hn w := by
  constructor
  · intro h
    refine ⟨fun _ => v ⟨n-1, by omega⟩, ?_⟩
    funext i
    unfold cap
    split <;> rename_i hi
    · congr 1
      apply Fin.ext
      simp only [Fin.val_mk]
      omega
    · have h' := h ⟨i.val+1, by omega⟩
      simpa [shift] using h'
  · rintro ⟨w, rfl⟩ i
    unfold shift cap
    split <;> rename_i hi
    · rw [ite_eq_right (by omega : ¬ i.val - 1 + 1 = n)]
    · rfl

theorem ker_cap_iff_image_shift {A : Type} [OfNat A 0] {n : Nat} (hn : 0 < n)
    (v : Fin n → A) : (∀ i, cap hn v i = 0) ↔ ∃ w, v = shift w := by
  constructor
  · intro h
    have h0 := h ⟨n-1, by omega⟩
    have hz : v ⟨0, hn⟩ = 0 := by
      simpa [cap, show n-1+1=n by omega] using h0
    refine ⟨fun i => if hi : i.val+1<n then v ⟨i.val+1,hi⟩ else 0, ?_⟩
    funext i
    unfold shift
    split <;> rename_i hi
    · change v i = (if h : i.val - 1 + 1 < n then v ⟨i.val - 1 + 1,h⟩ else 0)
      rw [dite_eq_left (by omega : i.val-1+1<n)]
      congr 1
      apply Fin.ext
      simp only [Fin.val_mk]
      omega
    · have he : i = ⟨0, hn⟩ := Fin.ext (by simp only [Fin.val_mk]; omega)
      rw [he, hz]
  · rintro ⟨w, rfl⟩ i
    simp [cap, shift]

/-- A list of elements, one for each successive annihilated filtration quotient,
    acts trivially. The predicates can vary with the stage. -/
def acts {R M : Type} (act : R → M → M) (as : List R) (x : M) : M :=
  as.foldl (fun x a => act a x) x

theorem filtration_product {R M : Type} (act : R → M → M) (F : Nat → M → Prop)
    (I : Nat → R → Prop) (z : M)
    (bottom : ∀ x, F 0 x → x = z)
    (step : ∀ k a x, I k a → F (k+1) x → F k (act a x))
    (as : List R) (x : M)
    (ha : ∀ i (hi : i < as.length), I (as.length-1-i) as[i])
    (hx : F as.length x) : acts act as x = z := by
  induction as generalizing x with
  | nil => exact bottom x hx
  | cons a as ih =>
    simp only [acts, List.foldl_cons]
    apply ih (act a x)
    · intro i hi
      have hh := ha (i+1) (by simp; omega)
      simp only [List.length_cons, List.getElem_cons_succ] at hh
      rw [show as.length + 1 - 1 - (i+1) = as.length - 1 - i by omega] at hh
      exact hh
    · apply step as.length a x
      · have hh := ha 0 (by simp)
        simpa using hh
      · exact hx

/-- Uniform annihilator variant. -/
theorem filtration_power {R M : Type} (act : R → M → M) (F : Nat → M → Prop)
    (I : R → Prop) (z : M)
    (bottom : ∀ x, F 0 x → x = z)
    (step : ∀ k a x, I a → F (k+1) x → F k (act a x))
    (as : List R) (x : M) (ha : ∀ a ∈ as, I a) (hx : F as.length x) :
    acts act as x = z := by
  apply filtration_product act F (fun _ => I) z bottom step as x
  · intro i hi
    exact ha _ (List.getElem_mem hi)
  · exact hx

/-- Horizontal-first degree bound after replacing one tensor factor by its homology. -/
theorem tensor_width (q r : Nat) (_hq : 0 < q) :
    q*r-r = (q-1)*r := by
  rw [Nat.sub_mul, Nat.one_mul]

/-- The diagonal differential preserves the strand index. -/
theorem diagonal_strand (q i : Nat) (b : Int) (hi : 0 < i) (_hq : 0 < q) :
    b + (q-1 : Nat) * (i : Int) =
      (b + (q-1 : Nat)) + (q-1 : Nat) * ((i-1 : Nat) : Int) := by
  have h : (i : Int) = ((i-1 : Nat) : Int) + 1 := by omega
  rw [h, Int.mul_add, Int.mul_one]
  omega

#print axioms iterShift_apply
#print axioms cap_eq_iterShift
#print axioms shift_nilpotent
#print axioms ker_shift_iff_image_cap
#print axioms ker_cap_iff_image_shift
#print axioms filtration_product
#print axioms filtration_power
#print axioms tensor_width
#print axioms diagonal_strand
end FrobeniusFiltration43
