import Std

namespace MinimalGeneratorReach

universe u
variable {V : Type u}
abbrev Sub (S T : V → Prop) : Prop := ∀ x, S x → T x
abbrev Rule (V : Type u) := (V → Prop) → V → Prop

def Closed (R : Rule V) (C : V → Prop) : Prop :=
  ∀ A v, R A v → Sub A C → C v

def Generates (R : Rule V) (S : V → Prop) : Prop :=
  ∀ C, Closed R C → Sub S C → ∀ x, C x

def Minimal (R : Rule V) (S : V → Prop) : Prop :=
  Generates R S ∧ ∀ U, Generates R U → Sub U S → Sub S U

def Replace (S : V → Prop) (v : V) (A : V → Prop) : V → Prop :=
  fun x => (S x ∧ x ≠ v) ∨ A x

theorem replace_generates {R : Rule V} {S A : V → Prop} {v : V}
    (hS : Generates R S) (hR : R A v) : Generates R (Replace S v A) := by
  classical
  intro C hC hsub
  apply hS C hC
  intro x hx
  by_cases e : x = v
  · subst x
    exact hC A v hR (fun y hy => hsub y (Or.inr hy))
  · exact hsub x (Or.inl ⟨hx, e⟩)

def Step (R : Rule V) (minimize : (V → Prop) → (V → Prop))
    (S U : V → Prop) : Prop :=
  ∃ v A, S v ∧ R A v ∧ U = minimize (Replace S v A)

inductive Walk (R : Rule V) (minimize : (V → Prop) → (V → Prop)) :
    Nat → (V → Prop) → (V → Prop) → Prop where
  | refl (S) : Walk R minimize 0 S S
  | cons {S U T l} : Step R minimize S U → Walk R minimize l U T →
      Walk R minimize (l+1) S T

/-- Target seeds have rank zero; other vertices have distinct positive ranks,
    and each positive-rank vertex has a rule with strictly earlier premise.
    From any minimal generator bounded by rank b, the graph of replacements
    through any fixed correct minimizer has a walk of length <= b to the target. -/
theorem reach (R : Rule V) (minimize : (V → Prop) → (V → Prop))
    (hmin : ∀ S, Generates R S → Minimal R (minimize S) ∧ Sub (minimize S) S)
    (T : V → Prop) (hT : Minimal R T) (rank : V → Nat)
    (hzero : ∀ x, rank x = 0 ↔ T x)
    (hinj : ∀ x y, 0 < rank x → rank x = rank y → x = y)
    (hprev : ∀ v, 0 < rank v → ∃ A, R A v ∧ ∀ x, A x → rank x < rank v)
    (b : Nat) (S : V → Prop) (hS : Minimal R S)
    (hbound : ∀ x, S x → rank x ≤ b) :
    ∃ l, l ≤ b ∧ Walk R minimize l S T := by
  classical
  induction b generalizing S with
  | zero =>
    have hST : Sub S T := by
      intro x hx
      exact (hzero x).mp (Nat.eq_zero_of_le_zero (hbound x hx))
    have hTS : Sub T S := hT.2 S hS.1 hST
    have heq : S = T := by
      funext x
      exact propext ⟨hST x, hTS x⟩
    subst S
    exact ⟨0, Nat.le_refl _, Walk.refl T⟩
  | succ b ih =>
    by_cases h : ∃ v, S v ∧ rank v = b+1
    · obtain ⟨v,hv,hrv⟩ := h
      have hp : 0 < rank v := by omega
      obtain ⟨A,hR,hA⟩ := hprev v hp
      let U := minimize (Replace S v A)
      have hg : Generates R (Replace S v A) := replace_generates hS.1 hR
      obtain ⟨hU,hsub⟩ := hmin (Replace S v A) hg
      have huBound : ∀ x, U x → rank x ≤ b := by
        intro x hx
        rcases hsub x hx with hs | ha
        · have hb := hbound x hs.1
          by_cases hle : rank x ≤ b
          · exact hle
          · have he : rank x = rank v := by omega
            have hxp : 0 < rank x := by omega
            exact False.elim (hs.2 (hinj x v hxp he))
        · have hh := hA x ha
          omega
      obtain ⟨l,hl,hw⟩ := ih U hU huBound
      exact ⟨l+1, by omega, Walk.cons ⟨v,A,hv,hR,rfl⟩ hw⟩
    · have hsmall : ∀ x, S x → rank x ≤ b := by
        intro x hx
        have hb := hbound x hx
        have hne : rank x ≠ b+1 := fun e => h ⟨x,hx,e⟩
        omega
      obtain ⟨l,hl,hw⟩ := ih S hS hsmall
      exact ⟨l, by omega, hw⟩

#print axioms replace_generates
#print axioms reach
end MinimalGeneratorReach
