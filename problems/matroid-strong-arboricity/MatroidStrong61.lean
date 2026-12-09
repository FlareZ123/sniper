import Std

/-! Formal circuit semantics of the simple-matroid strong-arboricity argument.
The finite Hall matching and degeneracy-coloring steps are supplied by the
analytic proof.  This file checks the logical connection to arbitrary broken
circuits, without representing matroid circuits as ordered broken circuits. -/
namespace MatroidStrong61

universe u v w
variable {E : Type u} {P : Type v} {Q : Type w}

def Independent (C : List E → Prop) (I : E → Prop) : Prop :=
  ∀ L, C L → ¬ (∀ x ∈ L, I x)

def Strong (C : List E → Prop) (color : E → P) : Prop :=
  ∀ L, C L → ∀ e ∈ L, ∀ c : P, ∃ x ∈ L, x ≠ e ∧ color x ≠ c

def BrokenIn (C : List E → Prop) (I : E → Prop) (e : E) (L : List E) : Prop :=
  C L ∧ e ∈ L ∧ ∀ x ∈ L, x ≠ e → I x

-- Weak circuit elimination, on distinct underlying sets rather than lists.
def Elimination (C : List E → Prop) : Prop :=
  ∀ L K, C L → C K →
    (∃ x, ¬ (x ∈ L ↔ x ∈ K)) →
    ∀ e, e ∈ L → e ∈ K →
    ∃ F, C F ∧ ∀ x ∈ F, (x ∈ L ∨ x ∈ K) ∧ x ≠ e

-- Circuits of a simple matroid have at least three distinct elements.
def Simple (C : List E → Prop) : Prop :=
  ∀ L, C L → ∀ e ∈ L, ∃ a ∈ L, ∃ b ∈ L, a ≠ e ∧ b ≠ e ∧ a ≠ b

theorem missing_outside {C : List E → Prop} {I : E → Prop}
    (hI : Independent C I) {e : E} {L : List E}
    (h : BrokenIn C I e L) : ¬ I e := by
  intro he
  apply hI L h.1
  intro x hx
  by_cases hxe : x = e
  · simpa [hxe] using he
  · exact h.2.2 x hx hxe

-- Every broken circuit contained in an independent set is a unique
-- fundamental support for its missing element (in underlying-set sense).
theorem broken_unique {C : List E → Prop} {I : E → Prop}
    (hel : Elimination C) (hI : Independent C I) {e : E} {L K : List E}
    (hL : BrokenIn C I e L) (hK : BrokenIn C I e K) :
    ∀ x, x ∈ L ↔ x ∈ K := by
  classical
  intro x
  apply Classical.byContradiction
  intro hn
  obtain ⟨F, hF, hsub⟩ := hel L K hL.1 hK.1 ⟨x, hn⟩ e hL.2.1 hK.2.1
  apply hI F hF
  intro y hy
  obtain ⟨hyu, hye⟩ := hsub y hy
  rcases hyu with hyL | hyK
  · exact hL.2.2 y hyL hye
  · exact hK.2.2 y hyK hye

-- Choose any one circuit per (independent part, missing element).
noncomputable def selected {C : List E → Prop} (part : E → P)
    (i : P) (e : E) (h : ∃ L, BrokenIn C (fun x => part x = i) e L) : List E :=
  Classical.choose h

theorem selected_spec {C : List E → Prop} (part : E → P)
    (i : P) (e : E) (h : ∃ L, BrokenIn C (fun x => part x = i) e L) :
    BrokenIn C (fun x => part x = i) e (selected part i e h) :=
  Classical.choose_spec h

-- Define exactly the certificate provided by coloring the auxiliary graph:
-- for each selected fundamental support, at least one pair has two shades.
def SeparatedSupports (C : List E → Prop) (part : E → P) (shade : E → Q) : Prop :=
  ∀ i e (h : ∃ L, BrokenIn C (fun x => part x = i) e L),
    ∃ a ∈ selected part i e h, ∃ b ∈ selected part i e h,
      a ≠ e ∧ b ≠ e ∧ shade a ≠ shade b

-- Central semantic theorem: disjoint palettes and separated fundamental
-- supports exclude every monochromatic C\\{e}, not just some chosen order.
theorem strong_of_separated {C : List E → Prop} (part : E → P) (shade : E → Q)
    (hel : Elimination C) (hI : ∀ i, Independent C (fun x => part x = i))
    (hsep : SeparatedSupports C part shade) :
    Strong C (fun x => (part x, shade x)) := by
  classical
  intro L hL e he c
  apply Classical.byContradiction
  intro hn
  have hm : ∀ x ∈ L, x ≠ e → (part x, shade x) = c := by
    intro x hx hxe
    apply Classical.byContradiction
    intro hc
    exact hn ⟨x, hx, hxe, hc⟩
  have hb : BrokenIn C (fun x => part x = c.1) e L :=
    ⟨hL, he, fun x hx hxe => congrArg Prod.fst (hm x hx hxe)⟩
  let h : ∃ K, BrokenIn C (fun x => part x = c.1) e K := ⟨L, hb⟩
  obtain ⟨a, ha, b, hb', hae, hbe, hab⟩ := hsep c.1 e h
  have hu := broken_unique hel (hI c.1) (selected_spec part c.1 e h) hb
  have ha' := congrArg Prod.snd (hm a ((hu a).mp ha) hae)
  have hb'' := congrArg Prod.snd (hm b ((hu b).mp hb') hbe)
  exact hab (ha'.trans hb''.symm)

-- Simplicity is precisely what ensures a genuine pair can be selected.
theorem simple_pair {C : List E → Prop} (hs : Simple C)
    {part : E → P} {i : P} {e : E}
    (h : ∃ L, BrokenIn C (fun x => part x = i) e L) :
    ∃ a ∈ selected part i e h, ∃ b ∈ selected part i e h,
      a ≠ e ∧ b ≠ e ∧ a ≠ b ∧ part a = i ∧ part b = i := by
  have hC := selected_spec part i e h
  obtain ⟨a, ha, b, hb, hae, hbe, hab⟩ := hs _ hC.1 e hC.2.1
  exact ⟨a, ha, b, hb, hae, hbe, hab, hC.2.2 a ha hae, hC.2.2 b hb hbe⟩

-- Equivalent independent-flat condition expressed only in circuit language.
def Closed (C : List E → Prop) (I : E → Prop) : Prop :=
  ∀ e L, BrokenIn C I e L → I e

theorem strong_iff_independent_closed {C : List E → Prop} (color : E → P)
    (hne : ∀ L, C L → ∃ e, e ∈ L) :
    Strong C color ↔ ∀ i, Independent C (fun x => color x = i) ∧
      Closed C (fun x => color x = i) := by
  constructor
  · intro h i
    constructor
    · intro L hL hmono
      obtain ⟨e, he⟩ := hne L hL
      obtain ⟨x, hx, _, hxi⟩ := h L hL e he i
      exact hxi (hmono x hx)
    · intro e L hb
      obtain ⟨x, hx, hxe, hxi⟩ := h L hb.1 e hb.2.1 i
      exact False.elim (hxi (hb.2.2 x hx hxe))
  · intro h L hL e he i
    classical
    apply Classical.byContradiction
    intro hn
    have hb : BrokenIn C (fun x => color x = i) e L := by
      refine ⟨hL, he, ?_⟩
      intro x hx hxe
      apply Classical.byContradiction
      intro hxi
      exact hn ⟨x, hx, hxe, hxi⟩
    exact missing_outside (h i).1 hb ((h i).2 e L hb)

-- Literal nonsimple counterexample: any two-element circuit leaves a
-- monochromatic singleton on deleting one of its elements.
theorem parallel_obstruction {C : List E → Prop} {a b : E}
    (hC : C [a, b]) (color : E → P) : ¬ Strong C color := by
  intro h
  obtain ⟨x, hx, hxa, hxb⟩ := h [a,b] hC a (by simp) (color b)
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hx
  rcases hx with h | h
  · exact hxa h
  · exact hxb (congrArg color h)

-- Empty matroid and free matroids are covered by the same definition.
theorem free_strong {C : List E → Prop} (h : ∀ L, ¬ C L) (color : E → P) :
    Strong C color := by
  intro L hL
  exact False.elim (h L hL)

-- Encoding the product palette as a single Fin k(2k-1) is injective.
def palette (k : Nat) (i : Fin k) (j : Fin (2*k-1)) : Fin (k*(2*k-1)) :=
  ⟨i.val * (2*k-1) + j.val, by
    have h1 : i.val + 1 ≤ k := i.isLt
    have h2 := Nat.mul_le_mul_right (2*k-1) h1
    rw [Nat.add_mul, Nat.one_mul] at h2
    omega⟩

theorem palette_injective {k : Nat} {i i' : Fin k} {j j' : Fin (2*k-1)}
    (h : palette k i j = palette k i' j') : i = i' ∧ j = j' := by
  have hv := congrArg Fin.val h
  change i.val*(2*k-1)+j.val = i'.val*(2*k-1)+j'.val at hv
  have hi : i.val = i'.val := by
    apply Classical.byContradiction
    intro hn
    rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
    · have hle : i.val + 1 ≤ i'.val := hlt
      have hm := Nat.mul_le_mul_right (2*k-1) hle
      rw [Nat.add_mul, Nat.one_mul] at hm
      have hj := j.isLt
      omega
    · have hle : i'.val + 1 ≤ i.val := hgt
      have hm := Nat.mul_le_mul_right (2*k-1) hle
      rw [Nat.add_mul, Nat.one_mul] at hm
      have hj := j'.isLt
      omega
  have hj : j.val = j'.val := by rw [hi] at hv; omega
  exact ⟨Fin.ext hi, Fin.ext hj⟩

theorem finite_palette {C : List E → Prop} {k : Nat} (part : E → Fin k)
    (shade : E → Fin (2*k-1)) (hel : Elimination C)
    (hI : ∀ i, Independent C (fun x => part x = i))
    (hsep : SeparatedSupports C part shade) :
    ∃ color : E → Fin (k*(2*k-1)), Strong C color := by
  refine ⟨fun x => palette k (part x) (shade x), ?_⟩
  have h := strong_of_separated part shade hel hI hsep
  intro L hL e he c
  classical
  apply Classical.byContradiction
  intro hn
  have hm : ∀ x ∈ L, x ≠ e → palette k (part x) (shade x) = c := by
    intro x hx hxe
    apply Classical.byContradiction
    intro hc
    exact hn ⟨x, hx, hxe, hc⟩
  have hLne : ∃ x ∈ L, x ≠ e := by
    obtain ⟨x, hx, hxe, _⟩ := h L hL e he (part e, shade e)
    exact ⟨x, hx, hxe⟩
  obtain ⟨x, hx, hxe⟩ := hLne
  obtain ⟨y, hy, hye, hneq⟩ := h L hL e he (part x, shade x)
  have hp := palette_injective ((hm y hy hye).trans (hm x hx hxe).symm)
  exact hneq (Prod.ext hp.1 hp.2)

#print axioms missing_outside
#print axioms broken_unique
#print axioms simple_pair
#print axioms strong_of_separated
#print axioms strong_iff_independent_closed
#print axioms parallel_obstruction
#print axioms free_strong
#print axioms palette_injective
#print axioms finite_palette
end MatroidStrong61
