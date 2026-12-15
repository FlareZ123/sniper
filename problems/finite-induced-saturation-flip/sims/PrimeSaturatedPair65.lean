import Std
universe u v
namespace PrimeSaturatedPair65
variable {Alpha : Type u} {Beta : Type v}

def IsModule (G : Alpha → Alpha → Prop) (M : Alpha → Prop) : Prop :=
  ∀ x, ¬ M x → ∀ a b, M a → M b → (G x a ↔ G x b)

def InducedEmbedding (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (f : Beta → Alpha) : Prop :=
  Function.Injective f ∧ ∀ x y, (H x y ↔ G (f x) (f y))

noncomputable def Toggle (G : Alpha → Alpha → Prop) (a b : Alpha) : Alpha → Alpha → Prop :=
  by classical exact fun x y =>
    if (x = a ∧ y = b) ∨ (x = b ∧ y = a) then ¬ G x y else G x y

def IsPrime (H : Beta → Beta → Prop) : Prop :=
  ∀ S : Beta → Prop, IsModule H S →
    (∀ x, ¬ S x) ∨ (∃ z, ∀ x, S x ↔ x = z) ∨ (∀ x, S x)

def NoTwoModule (H : Beta → Beta → Prop) : Prop :=
  ∀ (i j : Beta), i ≠ j → (∃ k, k ≠ i ∧ k ≠ j) →
    ¬ IsModule H (fun x => x = i ∨ x = j)

theorem prime_implies_no_two_module
    (H : Beta → Beta → Prop) (hPrime : IsPrime H) :
    NoTwoModule H := by
  intro i j hij hThird hPair
  have hCase := hPrime (fun x => x = i ∨ x = j) hPair
  rcases hCase with hempty | hsingle | hfull
  · exact hempty i (Or.inl rfl)
  · rcases hsingle with ⟨z, hz⟩
    have hzi : i = z := (hz i).mp (Or.inl rfl)
    have hzj : j = z := (hz j).mp (Or.inr rfl)
    exact hij (hzi.trans hzj.symm)
  · obtain ⟨k, hki, hkj⟩ := hThird
    have hk := hfull k
    rcases hk with h | h
    · exact hki h
    · exact hkj h

theorem toggle_away_from_pair
    (G : Alpha → Alpha → Prop) {a b x y : Alpha}
    (hxa : x ≠ a) (hxb : x ≠ b) :
    (Toggle G a b x y ↔ G x y) := by
  have hnot : ¬ ((x = a ∧ y = b) ∨ (x = b ∧ y = a)) := by
    rintro (⟨h, _⟩ | ⟨h, _⟩)
    · exact hxa h
    · exact hxb h
  simp [Toggle, hnot]

theorem saturated_type_one_rows_injective
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (A B : Alpha → Prop)
    (hPrime : IsPrime H)
    (hThree : ∀ (i j : Beta), i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    (hSymG : ∀ x y, G x y ↔ G y x)
    (hAStable : ∀ x y, A x → A y → x ≠ y → ¬ G x y)
    (hUniformA : ∀ z, ¬ A z → ¬ B z → ∀ x y, A x → A y →
      (G x z ↔ G y z))
    (hSat : ∀ a b, A a → A b → a ≠ b →
      ∃ f i j, InducedEmbedding H (Toggle G a b) f ∧ i ≠ j ∧ f i = a ∧ f j = b) :
    ∀ a b, A a → A b → a ≠ b →
      ∃ z, B z ∧ ¬ (G a z ↔ G b z) := by
  classical
  have hNoTwo : NoTwoModule H := prime_implies_no_two_module H hPrime
  intro a b ha hb hab
  obtain ⟨f, i, j, hEmb, hij, hfi, hfj⟩ := hSat a b ha hb hab
  by_cases hGoal : ∃ z, B z ∧ ¬ (G a z ↔ G b z)
  · exact hGoal
  · have hNoProfile : ∀ z, B z → (G a z ↔ G b z) := by
      intro z hz
      by_cases hEq : G a z ↔ G b z
      · exact hEq
      · exact False.elim (hGoal ⟨z, hz, hEq⟩)
    have hPair : IsModule H (fun x => x = i ∨ x = j) := by
      intro x hx u v hu hv
      have hxi : x ≠ i := by intro h; exact hx (Or.inl h)
      have hxj : x ≠ j := by intro h; exact hx (Or.inr h)
      have hfxa : f x ≠ a := by
        intro h; apply hxi; exact hEmb.1 (h.trans hfi.symm)
      have hfxb : f x ≠ b := by
        intro h; apply hxj; exact hEmb.1 (h.trans hfj.symm)
      have hRel : H x i ↔ H x j := by
        by_cases hAx : A (f x)
        · have hnotA : ¬ G (f x) a := by
            apply hAStable (f x) a hAx ha
            intro heq; apply hfxa; simpa [hfi] using heq
          have hnotB : ¬ G (f x) b := by
            apply hAStable (f x) b hAx hb
            intro heq; apply hfxb; simpa [hfj] using heq
          have hT1 : Toggle G a b (f x) a ↔ G (f x) a :=
            toggle_away_from_pair G hfxa hfxb
          have hT2 : Toggle G a b (f x) b ↔ G (f x) b :=
            toggle_away_from_pair G hfxa hfxb
          have hEmbxi : H x i ↔ Toggle G a b (f x) a := by simpa [hfi] using hEmb.2 x i
          have hEmbxj : H x j ↔ Toggle G a b (f x) b := by simpa [hfj] using hEmb.2 x j
          have hiFalse : ¬ H x i := fun h => hnotA (hT1.mp (hEmbxi.mp h))
          have hjFalse : ¬ H x j := fun h => hnotB (hT2.mp (hEmbxj.mp h))
          exact ⟨fun h => False.elim (hiFalse h), fun h => False.elim (hjFalse h)⟩
        · by_cases hBx : B (f x)
          · have hprof := hNoProfile (f x) hBx
            have hEq : G (f x) a ↔ G (f x) b :=
              (hSymG (f x) a).trans (hprof.trans (hSymG (f x) b).symm)
            have hT1 : Toggle G a b (f x) a ↔ G (f x) a :=
              toggle_away_from_pair G hfxa hfxb
            have hT2 : Toggle G a b (f x) b ↔ G (f x) b :=
              toggle_away_from_pair G hfxa hfxb
            have hEmbxi : H x i ↔ Toggle G a b (f x) a := by simpa [hfi] using hEmb.2 x i
            have hEmbxj : H x j ↔ Toggle G a b (f x) b := by simpa [hfj] using hEmb.2 x j
            exact hEmbxi.trans (hT1.trans (hEq.trans (hT2.symm.trans hEmbxj.symm)))
          · have hUniform := hUniformA (f x) hAx hBx a b ha hb
            have hT1 : Toggle G a b (f x) a ↔ G (f x) a :=
              toggle_away_from_pair G hfxa hfxb
            have hT2 : Toggle G a b (f x) b ↔ G (f x) b :=
              toggle_away_from_pair G hfxa hfxb
            have hEq : G (f x) a ↔ G (f x) b :=
              (hSymG (f x) a).trans (hUniform.trans (hSymG (f x) b).symm)
            have hEmbxi : H x i ↔ Toggle G a b (f x) a := by simpa [hfi] using hEmb.2 x i
            have hEmbxj : H x j ↔ Toggle G a b (f x) b := by simpa [hfj] using hEmb.2 x j
            exact hEmbxi.trans (hT1.trans (hEq.trans (hT2.symm.trans hEmbxj.symm)))
      rcases hu with hui | huj <;> rcases hv with hvi | hvj
      · subst u; subst v; exact Iff.rfl
      · subst u; subst v; exact hRel
      · subst u; subst v; exact hRel.symm
      · subst u; subst v; exact Iff.rfl
    exact False.elim (hNoTwo i j hij (hThree i j hij) hPair)

theorem left_profiles_injective
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (A B : Alpha → Prop)
    (hPrime : IsPrime H)
    (hThree : ∀ (i j : Beta), i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    (hSymG : ∀ x y, G x y ↔ G y x)
    (hAStable : ∀ x y, A x → A y → x ≠ y → ¬ G x y)
    (hUniformA : ∀ z, ¬ A z → ¬ B z → ∀ x y, A x → A y →
      (G x z ↔ G y z))
    (hSat : ∀ a b, A a → A b → a ≠ b →
      ∃ f i j, InducedEmbedding H (Toggle G a b) f ∧ i ≠ j ∧ f i = a ∧ f j = b) :
    Function.Injective (fun a : {x // A x} =>
      fun b : {y // B y} => G a.1 b.1) := by
  intro a b hab
  by_cases hEq : a = b
  · exact hEq
  · have hne : a.1 ≠ b.1 := by
      intro h
      apply hEq
      exact Subtype.ext h
    obtain ⟨z, hz, hDiff⟩ :=
      saturated_type_one_rows_injective H G A B hPrime hThree hSymG
        hAStable hUniformA hSat a.1 b.1 a.2 b.2 hne
    have hSame := congrFun hab ⟨z, hz⟩
    exact False.elim (hDiff (Iff.of_eq hSame))

theorem right_profiles_injective
    (H : Beta → Beta → Prop) (G : Alpha → Alpha → Prop)
    (A B : Alpha → Prop)
    (hPrime : IsPrime H)
    (hThree : ∀ (i j : Beta), i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    (hSymG : ∀ x y, G x y ↔ G y x)
    (hBStable : ∀ x y, B x → B y → x ≠ y → ¬ G x y)
    (hUniformB : ∀ z, ¬ B z → ¬ A z → ∀ x y, B x → B y →
      (G x z ↔ G y z))
    (hSatB : ∀ a b, B a → B b → a ≠ b →
      ∃ f i j, InducedEmbedding H (Toggle G a b) f ∧ i ≠ j ∧ f i = a ∧ f j = b) :
    Function.Injective (fun b : {y // B y} =>
      fun a : {x // A x} => G b.1 a.1) := by
  exact left_profiles_injective H G B A hPrime hThree hSymG
    hBStable hUniformB hSatB

#print axioms PrimeSaturatedPair65.saturated_type_one_rows_injective
#print axioms PrimeSaturatedPair65.left_profiles_injective
#print axioms PrimeSaturatedPair65.right_profiles_injective

end PrimeSaturatedPair65