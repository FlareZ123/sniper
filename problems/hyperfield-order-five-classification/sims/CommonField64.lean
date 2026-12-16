import Std

/-! Abstract angular-component augmentation bridge. `F` and `K` describe
NONZERO elements of the field and the residue field respectively; `none` is
zero. `sumF x` represents 1+x. The hypotheses are exactly the elementary
valued-field facts proved in the accompanying manuscript, including lifts of
all residues with prescribed value sign and cancellation with arbitrary output.
The theorem proves both inclusions in the normalized quotient row. -/
namespace CommonField64

structure AngularData (F K : Type) where
  ac : F → K
  valueSign : F → Ordering
  oneK : K
  negOneK : K
  sumF : F → Option F
  sumK : K → Option K
  lift : ∀ (k : K) (s : Ordering), ∃ x : F, ac x = k ∧ valueSign x = s
  positive : ∀ x : F, valueSign x = .gt →
    ∃ y : F, sumF x = some y ∧ ac y = oneK
  negative : ∀ x : F, valueSign x = .lt →
    ∃ y : F, sumF x = some y ∧ ac y = ac x
  zero_noncan : ∀ x : F, valueSign x = .eq → ∀ k : K, sumK (ac x) = some k →
    ∃ y : F, sumF x = some y ∧ ac y = k
  zero_rule : ∀ k : K, sumK k = none ↔ k = negOneK
  cancel_nonzero : ∀ k : K, ∃ x y : F,
    ac x = negOneK ∧ sumF x = some y ∧ ac y = k
  cancel_zero : ∃ x : F, ac x = negOneK ∧ sumF x = none

variable {F K L : Type}

def oldOut (D : AngularData F K) (χ : K → L) (b : L) (c : Option L) : Prop :=
  ∃ k : K, χ k = b ∧ (D.sumK k).map χ = c

def newOut (D : AngularData F K) (χ : K → L) (b : L) (c : Option L) : Prop :=
  ∃ x : F, χ (D.ac x) = b ∧ (D.sumF x).map (fun y => χ (D.ac y)) = c

theorem exact_augmentation (D : AngularData F K) (χ : K → L)
    (surj : ∀ b : L, ∃ k : K, χ k = b) (b : L) (c : Option L) :
    newOut D χ b c ↔
    b = χ D.negOneK ∨ c = some (χ D.oneK) ∨ c = some b ∨ oldOut D χ b c := by
  constructor
  · intro h
    obtain ⟨x,hb,hc⟩ := h
    cases hv : D.valueSign x with
    | lt =>
      obtain ⟨y,hy,ha⟩ := D.negative x hv
      right; right; left
      simpa [hy,ha,hb] using hc.symm
    | gt =>
      obtain ⟨y,hy,ha⟩ := D.positive x hv
      right; left
      simpa [hy,ha] using hc.symm
    | eq =>
      cases hs : D.sumK (D.ac x) with
      | none =>
        left
        exact hb.symm.trans (congrArg χ ((D.zero_rule _).mp hs))
      | some k =>
        obtain ⟨y,hy,ha⟩ := D.zero_noncan x hv k hs
        right; right; right
        exact ⟨D.ac x,hb,by simpa [hs,hy,ha] using hc⟩
  · intro h
    rcases h with he | hone | hb | ho
    · cases c with
      | none =>
        obtain ⟨x,hx,hs⟩ := D.cancel_zero
        exact ⟨x,by rw [hx,he],by simp [hs]⟩
      | some c =>
        obtain ⟨k,hk⟩ := surj c
        obtain ⟨x,y,hx,hy,ha⟩ := D.cancel_nonzero k
        exact ⟨x,by rw [hx,he],by simp [hy,ha,hk]⟩
    · obtain ⟨k,hk⟩ := surj b
      obtain ⟨x,hx,hv⟩ := D.lift k .gt
      obtain ⟨y,hy,ha⟩ := D.positive x hv
      exact ⟨x,by rw [hx,hk],by simp [hy,ha,hone]⟩
    · obtain ⟨k,hk⟩ := surj b
      obtain ⟨x,hx,hv⟩ := D.lift k .lt
      obtain ⟨y,hy,ha⟩ := D.negative x hv
      exact ⟨x,by rw [hx,hk],by simp [hy,ha,hx,hk,hb]⟩
    · obtain ⟨k,hk,hs⟩ := ho
      cases hsk : D.sumK k with
      | none =>
        have he : k = D.negOneK := (D.zero_rule k).mp hsk
        obtain ⟨x,hx,hy⟩ := D.cancel_zero
        exact ⟨x,by rw [hx,← he,hk],by simpa [hsk,hy] using hs⟩
      | some j =>
        obtain ⟨x,hx,hv⟩ := D.lift k .eq
        obtain ⟨y,hy,ha⟩ := D.zero_noncan x hv j (by rw [hx,hsk])
        exact ⟨x,by rw [hx,hk],by simpa [hy,ha,hsk] using hs⟩

-- If the residue quotient already has full opposite row and contains both
-- endpoints in every row, angular-component extension preserves its table.
theorem already_augmented (D : AngularData F K) (χ : K → L)
    (surj : ∀ b : L, ∃ k : K, χ k = b)
    (opp : ∀ c, oldOut D χ (χ D.negOneK) c)
    (end1 : ∀ b, oldOut D χ b (some (χ D.oneK)))
    (end2 : ∀ b, oldOut D χ b (some b)) (b : L) (c : Option L) :
    newOut D χ b c ↔ oldOut D χ b c := by
  rw [exact_augmentation D χ surj]
  constructor
  · intro h
    rcases h with h | h | h | h
    · rw [h]; exact opp c
    · rw [h]; exact end1 b
    · rw [h]; exact end2 b
    · exact h
  · intro h; exact Or.inr (Or.inr (Or.inr h))

#print axioms exact_augmentation
#print axioms already_augmented
end CommonField64
