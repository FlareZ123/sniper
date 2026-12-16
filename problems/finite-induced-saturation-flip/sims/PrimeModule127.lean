import Std
universe u v
namespace PrimeModule127
variable {Alpha : Type u} {Beta : Type v}
def IsModule (G : Alpha → Alpha → Prop) (M : Alpha → Prop) : Prop :=
  ∀ x, ¬ M x → ∀ a b, M a → M b → (G x a ↔ G x b)
def IsPrime (H : Beta → Beta → Prop) : Prop :=
  ∀ S : Beta → Prop, IsModule H S →
    (∀ x, ¬ S x) ∨ (∃ z, ∀ x, S x ↔ x = z) ∨ (∀ x, S x)
def InducedEmbedding (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) : Prop :=
  Function.Injective f ∧ ∀ x y, (H x y ↔ G (f x) (f y))
theorem pullback_module
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) (M : Alpha → Prop)
    (hEmb : InducedEmbedding H G f) (hM : IsModule G M) :
    IsModule H (fun x => M (f x)) := by
  intro x hx a b ha hb
  exact Iff.trans (hEmb.2 x a)
    (Iff.trans (hM (f x) hx (f a) (f b) ha hb) (hEmb.2 x b).symm)
theorem prime_copy_contained_in_module
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) (M : Alpha → Prop)
    (hPrime : IsPrime H) (hEmb : InducedEmbedding H G f)
    (hM : IsModule G M)
    {i j : Beta} (hij : i ≠ j) (hi : M (f i)) (hj : M (f j)) :
    ∀ x, M (f x) := by
  have hpull : IsModule H (fun x => M (f x)) :=
    pullback_module H G f M hEmb hM
  have hfull := hPrime (fun x => M (f x)) hpull
  rcases hfull with hempty | hsingle | huni
  · exact False.elim (hempty i hi)
  · rcases hsingle with ⟨z, hz⟩
    have hzi : i = z := (hz i).mp hi
    have hzj : j = z := (hz j).mp hj
    exact False.elim (hij (hzi.trans hzj.symm))
  · exact huni
theorem flip_copy_localization
    (H : Beta → Beta → Prop) (G G' : Alpha → Alpha → Prop)
    (f : Beta → Alpha) (M : Alpha → Prop)
    (hPrime : IsPrime H) (hEmb : InducedEmbedding H G' f)
    (hM : IsModule G M)
    (hOutside : ∀ x, ¬ M x → ∀ y, M y → (G' x y ↔ G x y))
    {i j : Beta} (hij : i ≠ j) (hi : M (f i)) (hj : M (f j)) :
    ∀ x, M (f x) := by
  have hM' : IsModule G' M := by
    intro x hx a b ha hb
    exact Iff.trans (hOutside x hx a ha)
      (Iff.trans (hM x hx a b ha hb) (hOutside x hx b hb).symm)
  exact prime_copy_contained_in_module H G' f M hPrime hEmb hM' hij hi hj
noncomputable def Toggle (G : Alpha → Alpha → Prop) (a b : Alpha) : Alpha → Alpha → Prop :=
  by classical exact fun x y =>
    if (x = a ∧ y = b) ∨ (x = b ∧ y = a) then ¬ G x y else G x y
theorem toggle_outside_module
    (G : Alpha → Alpha → Prop) (M : Alpha → Prop)
    {a b : Alpha} (ha : M a) (hb : M b)
    (x : Alpha) (hx : ¬ M x) (y : Alpha) :
    (Toggle G a b x y ↔ G x y) := by
  have hnot : ¬ ((x = a ∧ y = b) ∨ (x = b ∧ y = a)) := by
    rintro (⟨rfl, _⟩ | ⟨rfl, _⟩)
    · exact hx ha
    · exact hx hb
  simp [Toggle, hnot]
theorem toggle_prime_copy_localization
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) (M : Alpha → Prop)
    {a b : Alpha} (hPrime : IsPrime H) (hEmb : InducedEmbedding H (Toggle G a b) f)
    (hM : IsModule G M)
    (ha : M a) (hb : M b)
    {i j : Beta} (hij : i ≠ j) (hi : f i = a) (hj : f j = b) :
    ∀ x, M (f x) := by
  apply flip_copy_localization H G (Toggle G a b) f M hPrime hEmb hM
  · intro x hx y _hy
    exact toggle_outside_module G M ha hb x hx y
  · exact hij
  · simpa [hi] using ha
  · simpa [hj] using hb

/-- In a stable-side homogeneous pair, two vertices on one side of an
induced prime target must be distinguished by a selected vertex on the other
side. External vertices cannot distinguish them by homogeneity, and vertices
on their own stable side cannot distinguish them either. -/
theorem homogeneous_pair_separates_prime_copy
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) (A B : Alpha → Prop)
    (hPrime : IsPrime H) (hEmb : InducedEmbedding H G f)
    (hSymH : ∀ x y, H x y ↔ H y x)
    (hAStable : ∀ x y, A x → A y → x ≠ y → ¬ G x y)
    (hUniformA : ∀ z, ¬ A z → ¬ B z → ∀ x y, A x → A y →
      (G x z ↔ G y z))
    {i j : Beta} (hij : i ≠ j) (hi : A (f i)) (hj : A (f j))
    (hThird : ∃ k, k ≠ i ∧ k ≠ j) :
    ∃ k, B (f k) ∧ ¬ (H i k ↔ H j k) := by
  classical
  by_cases hExists : ∃ k, B (f k) ∧ ¬ (H i k ↔ H j k)
  · exact hExists
  · have hNo' : ∀ k, B (f k) → (H i k ↔ H j k) := by
      intro k hk
      by_cases hEq : H i k ↔ H j k
      · exact hEq
      · exact False.elim (hExists ⟨k, hk, hEq⟩)
    have hPair : IsModule H (fun x => x = i ∨ x = j) := by
      intro x hx a b ha hb
      have hEq : H x i ↔ H x j := by
        by_cases hAx : A (f x)
        · have hxi : x ≠ i := by intro h; exact hx (Or.inl h)
          have hxj : x ≠ j := by intro h; exact hx (Or.inr h)
          have hfxi : f x ≠ f i := fun h => hxi (hEmb.1 h)
          have hfxj : f x ≠ f j := fun h => hxj (hEmb.1 h)
          have hnoti : ¬ G (f x) (f i) := hAStable (f x) (f i) hAx hi hfxi
          have hnotj : ¬ G (f x) (f j) := hAStable (f x) (f j) hAx hj hfxj
          have hHi : ¬ H x i := fun h => hnoti ((hEmb.2 x i).mp h)
          have hHj : ¬ H x j := fun h => hnotj ((hEmb.2 x j).mp h)
          constructor
          · intro h; exact False.elim (hHi h)
          · intro h; exact False.elim (hHj h)
        · by_cases hBx : B (f x)
          · exact (hSymH x i).trans ((hNo' x hBx).trans (hSymH x j).symm)
          · have hUniform := hUniformA (f x) hAx hBx (f i) (f j) hi hj
            exact (hSymH x i).trans ((hEmb.2 i x).trans
              (hUniform.trans ((hEmb.2 j x).symm.trans (hSymH x j).symm)))
      rcases ha with hai | haj <;> rcases hb with hbi | hbj
      · subst a; subst b; exact Iff.rfl
      · subst a; subst b; exact hEq
      · subst a; subst b; exact hEq.symm
      · subst a; subst b; exact Iff.rfl
    have hPrimeCase := hPrime (fun x => x = i ∨ x = j) hPair
    rcases hPrimeCase with hempty | hsingle | huni
    · exact False.elim (hempty i (Or.inl rfl))
    · rcases hsingle with ⟨z, hz⟩
      have hzi : i = z := (hz i).mp (Or.inl rfl)
      have hzj : j = z := (hz j).mp (Or.inr rfl)
      exact False.elim (hij (hzi.trans hzj.symm))
    · rcases hThird with ⟨k, hki, hkj⟩
      have hk := huni k
      rcases hk with h | h
      · exact False.elim (hki h)
      · exact False.elim (hkj h)

#print axioms PrimeModule127.homogeneous_pair_separates_prime_copy

end PrimeModule127
#print axioms PrimeModule127.pullback_module
#print axioms PrimeModule127.prime_copy_contained_in_module
#print axioms PrimeModule127.toggle_outside_module
#print axioms PrimeModule127.toggle_prime_copy_localization
