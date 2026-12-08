import Std

namespace TIAugmentation

variable {V : Type}
abbrev Relation (V : Type) := V → V → Prop
def Independent (E : Relation V) (I : V → Prop) : Prop :=
  ∀ x y, I x → I y → ¬ E x y
def Dominates (E : Relation V) (I : V → Prop) : Prop :=
  ∀ x, ¬ I x → ∃ y, I y ∧ E x y
def Defect (E : Relation V) (I : V → Prop) (x : V) : Prop :=
  ¬ I x ∧ ∀ y, E x y → I y
def TotalComplement (E : Relation V) (I : V → Prop) : Prop :=
  ∀ x, ∃ y, ¬ I y ∧ E x y

theorem defects_independent (E : Relation V) (I : V → Prop) :
    Independent E (Defect E I) := by
  intro x y hx hy h
  exact hy.1 (hx.2 y h)

theorem disjoint_defects (E : Relation V) (I J : V → Prop)
    (h : ∀ x, Defect E I x → J x) :
    ∀ x, Defect E I x → ¬ Defect E J x := by
  intro x hx hx'
  exact hx'.1 (h x hx)

theorem protected_edge (E : Relation V) (I : V → Prop)
    {x y : V} (h : E x y) (hy : ¬ I y) : ¬ Defect E I x := by
  intro d
  exact hy (d.2 y h)

-- Once missing red-red edges cover all defects, the original independent
-- set and its complement meet all TI constraints in the augmented relation.
theorem repair (E F : Relation V) (I : V → Prop)
    (ind : Independent E I) (dom : Dominates E I)
    (nonisolated : ∀ x, ∃ y, E x y)
    (insideRed : ∀ x y, F x y → ¬ I x ∧ ¬ I y)
    (cover : ∀ x, Defect E I x → ∃ y, F x y) :
    Independent (fun x y => E x y ∨ F x y) I ∧
    Dominates (fun x y => E x y ∨ F x y) I ∧
    TotalComplement (fun x y => E x y ∨ F x y) I := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro x y hx hy edge
    rcases edge with edge | edge
    · exact ind x y hx hy edge
    · exact (insideRed x y edge).1 hx
  · intro x hx
    obtain ⟨y, hy, edge⟩ := dom x hx
    exact ⟨y, hy, Or.inl edge⟩
  · intro x
    by_cases h : ∃ y, ¬ I y ∧ E x y
    · obtain ⟨y, hy, e⟩ := h
      exact ⟨y, hy, Or.inl e⟩
    · have allBlue : ∀ y, E x y → I y := by
        intro y e
        by_cases hy : I y
        · exact hy
        · exact False.elim (h ⟨y, hy, e⟩)
      have red : ¬ I x := by
        intro hx
        obtain ⟨y, e⟩ := nonisolated x
        exact ind x y hx (allBlue y e) e
      obtain ⟨y, e⟩ := cover x ⟨red, allBlue⟩
      exact ⟨y, (insideRed x y e).2, Or.inr e⟩

theorem paired_bound (n i b : Nat) (left : b ≤ i) (right : i + b ≤ n) :
    (b+1)/2 ≤ (n+2)/4 := by omega

theorem remaining_bipartite (n k i b w : Nat)
    (size : i+b+w=n) (short : n ≤ 4*k+3)
    (large : 2*k < b) (maximum : b ≤ i) (components : w ≠ 1) :
    w=0 ∧ b=2*k+1 ∧ i≤2*k+2 := by omega

theorem two_choices (n k a b : Nat) (sumBound : a+b+2 ≤ n)
    (short : n ≤ 4*k+3) : (a+1)/2 ≤ k ∨ (b+1)/2 ≤ k := by omega

theorem cubic (n i b : Nat) (domEdges : n+2*b ≤ 4*i)
    (bound : 8*i ≤ 3*n) : (b+1)/2 ≤ (3*n)/8 - n/4 := by
  have h₁ : i ≤ 3*n/8 := (Nat.le_div_iff_mul_le (by decide : 0 < 8)).2 (by omega)
  have h₂ : (b+1)/2 + n/4 ≤ i := by omega
  omega

end TIAugmentation
