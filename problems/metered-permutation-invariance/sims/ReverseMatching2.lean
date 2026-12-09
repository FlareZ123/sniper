import Std

namespace ReverseMatching

def Add (A : Nat → Prop) (a : Nat) : Nat → Prop := fun z => A z ∨ z = a
def Remove (A : Nat → Prop) (a : Nat) : Nat → Prop := fun z => A z ∧ z ≠ a

def Match (A B : Nat → Prop) (f : Nat → Nat) : Prop :=
  (∀ a, A a → B (f a) ∧ a ≤ f a) ∧
  (∀ a b, A a → A b → f a = f b → a = b)

/-- The extension never sends an old B match to a smaller A site.
    The new B site y is assigned to x if x ≤ y, otherwise to y itself. -/
theorem extend_match (A B : Nat → Prop) (f : Nat → Nat) (x y : Nat)
    (hf : Match A B f) (hx : ¬ A x) (hy : ¬ B y)
    (hseg : ∀ z, y ≤ z → z < x → A z) :
    ∃ g : Nat → Nat, Match (Add A x) (Add B y) g ∧
      (∀ a b, A a → Add A x b → g b = f a → a ≤ b) ∧
      (∀ a, A a → ∃ b, Add A x b ∧ g b = f a) ∧
      (∀ b, Add A x b → g b = y ∨ ∃ a, A a ∧ f a = g b) ∧
      g (if x ≤ y then x else y) = y := by
  have aux : ∀ d : Nat, ∀ (A B : Nat → Prop) (f : Nat → Nat) (y : Nat),
      x-y = d → Match A B f → (¬ A x) → (¬ B y) →
      (∀ z, y ≤ z → z < x → A z) →
      ∃ g : Nat → Nat, Match (Add A x) (Add B y) g ∧
        (∀ a b, A a → Add A x b → g b = f a → a ≤ b) ∧
        (∀ a, A a → ∃ b, Add A x b ∧ g b = f a) ∧
      (∀ b, Add A x b → g b = y ∨ ∃ a, A a ∧ f a = g b) ∧
      g (if x ≤ y then x else y) = y := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro A B f y hd hf hx hy hseg
      by_cases hxy : x ≤ y
      · let g : Nat → Nat := fun a => if a = x then y else f a
        refine ⟨g, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
        · intro a ha
          rcases ha with ha | rfl
          · have hax : a ≠ x := fun he => hx (he ▸ ha)
            have h := hf.1 a ha
            simp only [g, ite_eq_right hax]
            exact ⟨Or.inl h.1, h.2⟩
          · simp only [g, ite_eq_left rfl]
            exact ⟨Or.inr rfl, hxy⟩
        · intro a b ha hb he
          by_cases hax : a = x <;> by_cases hbx : b = x
          · omega
          · have hb' : B (f b) := (hf.1 b (hb.resolve_right hbx)).1
            simp only [g, ite_eq_left hax, ite_eq_right hbx] at he
            exact False.elim (hy (he ▸ hb'))
          · have ha' : B (f a) := (hf.1 a (ha.resolve_right hax)).1
            simp only [g, ite_eq_right hax, ite_eq_left hbx] at he
            exact False.elim (hy (he ▸ ha'))
          · simp only [g, ite_eq_right hax, ite_eq_right hbx] at he
            exact hf.2 a b (ha.resolve_right hax) (hb.resolve_right hbx) he
        · intro a b ha hb he
          by_cases hbx : b = x
          · simp only [g, ite_eq_left hbx] at he
            exact False.elim (hy (he ▸ (hf.1 a ha).1))
          · simp only [g, ite_eq_right hbx] at he
            have := hf.2 b a (hb.resolve_right hbx) ha he
            omega
        · intro a ha
          have hax : a ≠ x := fun he => hx (he ▸ ha)
          exact ⟨a, Or.inl ha, by simp [g, hax]⟩
        · intro b hb
          by_cases hbx : b = x
          · left; simp [g,hbx]
          · right; exact ⟨b,hb.resolve_right hbx,by simp [g,hbx]⟩
        · simp [g, hxy]
      · have hyA : A y := hseg y (Nat.le_refl _) (by omega)
        let z := f y
        have hzB : B z := (hf.1 y hyA).1
        have hyz : y < z := by
          have h := (hf.1 y hyA).2
          have hn : z ≠ y := fun he => hy (he ▸ hzB)
          dsimp [z] at *
          omega
        have hred : x-z < d := by omega
        have hsmall : Match (Remove A y) (Remove B z) f := by
          refine ⟨?_, ?_⟩
          · intro a ha
            have h := hf.1 a ha.1
            refine ⟨⟨h.1, ?_⟩, h.2⟩
            intro he
            exact ha.2 (hf.2 a y ha.1 hyA he)
          · intro a b ha hb he
            exact hf.2 a b ha.1 hb.1 he
        have hx' : ¬ Remove A y x := fun h => hx h.1
        have hz' : ¬ Remove B z z := fun h => h.2 rfl
        have hs' : ∀ w, z ≤ w → w < x → Remove A y w := by
          intro w hw hxw
          exact ⟨hseg w (by omega) hxw, by omega⟩
        obtain ⟨g, hg, hm, hkeep, hcover, hn⟩ := ih (x-z) hred (Remove A y) (Remove B z) f z rfl hsmall hx' hz' hs'
        let G : Nat → Nat := fun a => if a = y then y else g a
        have dom : ∀ a, Add A x a → a ≠ y → Add (Remove A y) x a := by
          intro a ha hn
          rcases ha with ha | ha
          · exact Or.inl ⟨ha, hn⟩
          · exact Or.inr ha
        have cod : ∀ a, Add (Remove B z) z a → B a := by
          intro a ha
          rcases ha with ha | rfl
          · exact ha.1
          · exact hzB
        refine ⟨G, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
        · intro a ha
          by_cases hay : a = y
          · subst a
            simp only [G, ite_eq_left rfl]
            exact ⟨Or.inr rfl, Nat.le_refl _⟩
          · simp only [G, ite_eq_right hay]
            have h := hg.1 a (dom a ha hay)
            exact ⟨Or.inl (cod _ h.1), h.2⟩
        · intro a b ha hb he
          by_cases hay : a = y <;> by_cases hby : b = y
          · omega
          · simp only [G, ite_eq_left hay, ite_eq_right hby] at he
            exact False.elim (hy (he ▸ cod _ (hg.1 b (dom b hb hby)).1))
          · simp only [G, ite_eq_right hay, ite_eq_left hby] at he
            exact False.elim (hy (he ▸ cod _ (hg.1 a (dom a ha hay)).1))
          · simp only [G, ite_eq_right hay, ite_eq_right hby] at he
            exact hg.2 a b (dom a ha hay) (dom b hb hby) he
        · intro a b ha hb he
          have hby : b ≠ y := by
            intro hh
            simp only [G, ite_eq_left hh] at he
            exact hy (he ▸ (hf.1 a ha).1)
          simp only [G, ite_eq_right hby] at he
          by_cases hay : a = y
          · subst a
            let c := if x ≤ z then x else z
            have hc : Add (Remove A y) x c := by
              dsimp [c]
              split
              · exact Or.inr rfl
              · exact Or.inl ⟨hseg z (by omega) (by omega), by omega⟩
            have hbc : b = c := hg.2 b c (dom b hb hby) hc (he.trans hn.symm)
            have hcy : y < c := by dsimp [c]; split <;> omega
            omega
          · exact hm a b ⟨ha,hay⟩ (dom b hb hby) he
        · intro a ha
          by_cases hay : a = y
          · subst a
            let c := if x ≤ z then x else z
            have hc : Add (Remove A y) x c := by
              dsimp [c]
              split
              · exact Or.inr rfl
              · exact Or.inl ⟨hseg z (by omega) (by omega), by omega⟩
            have hcy : c ≠ y := by dsimp [c]; split <;> omega
            have hc' : Add A x c := by
              rcases hc with h | h
              · exact Or.inl h.1
              · exact Or.inr h
            exact ⟨c,hc',by simpa [G,hcy,c] using hn⟩
          · obtain ⟨b,hb,he⟩ := hkeep a ⟨ha,hay⟩
            have hby : b ≠ y := by
              rcases hb with h | h
              · exact h.2
              · omega
            have hb' : Add A x b := by
              rcases hb with h | h
              · exact Or.inl h.1
              · exact Or.inr h
            exact ⟨b,hb',by simpa [G,hby] using he⟩
        · intro b hb
          by_cases hby : b = y
          · left; simp [G,hby]
          · right
            rcases hcover b (dom b hb hby) with h | ⟨a,ha,he⟩
            · exact ⟨y,hyA,by simpa [G,hby,z] using h.symm⟩
            · exact ⟨a,ha.1,by simpa [G,hby] using he⟩
        · simp [G, hxy]
  exact aux (x-y) A B f y rfl hf hx hy hseg

/-- A newly introduced B token can only be placed tightly on an older A
    blocker or on the new A car. Old token moves have nondecreasing sites. -/
theorem first_free_success (A B : Nat → Prop) (f : Nat → Nat) (x y n : Nat)
    (hf : Match A B f) (hx : ¬ A x) (hy : ¬ B y)
    (hseg : ∀ z, y ≤ z → z < x → A z)
    (hbound : ∀ b, B b → b ≤ n) (hyb : y ≤ n) : x ≤ n := by
  obtain ⟨g, hg, _, _, _, _⟩ := extend_match A B f x y hf hx hy hseg
  obtain ⟨hmem, hle⟩ := hg.1 x (Or.inr rfl)
  rcases hmem with hmem | he
  · exact Nat.le_trans hle (hbound _ hmem)
  · omega

/-- A transfer path can advance past its birth time by at most t for
    each subsequent label later than that birth. -/
theorem time_step (j t i k h : Nat) (hi : i ≤ j+t*h) (hk : k ≤ i+t) :
    k ≤ j+t*(h + if j < k then 1 else 0) := by
  by_cases hj : j < k
  · simp [hj, Nat.mul_add]
    omega
  · simp [hj]
    omega

/-- An expired token still matched to a live small-meter car charges
    floor(s/t) later labels and at least that much site displacement. -/
theorem expiry_charge (t s j k i x y h d : Nat) (ht : 0 < t)
    (hexp : j+s < k) (hlive : k ≤ i+t) (htime : i ≤ j+t*h)
    (hmove : h ≤ d) (hsite : x+d ≤ y) :
    s/t ≤ h ∧ s/t ≤ y-x := by
  have hs : s < t*(h+1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hr : s/t < h+1 := (Nat.div_lt_iff_lt_mul ht).2 (by simpa [Nat.mul_comm] using hs)
  omega

/-- The disjoint labels counted by a lost match are its prior blockers,
    birth, later transfer recipients, and expiry arrival. -/
theorem component_charge (r prior later q n x y : Nat)
    (hp : r ≤ prior) (hl : r ≤ later) (hq : prior+later+2 ≤ q)
    (hx : 1 ≤ x) (hd : x+r ≤ y) (hy : y ≤ n) :
    2*r+2 ≤ q ∧ r+1 ≤ n := by omega

#print axioms extend_match
#print axioms first_free_success
#print axioms time_step
#print axioms expiry_charge
#print axioms component_charge

end ReverseMatching
