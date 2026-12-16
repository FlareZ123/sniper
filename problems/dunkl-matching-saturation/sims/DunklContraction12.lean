import Std

namespace DunklContraction12

variable {V : Type}

/-- The edge xy can be extended to disjoint edges from the two split endpoints. -/
def Good (A B : V → Prop) (x y : V) : Prop :=
  ∃ a b : V, A a ∧ B b ∧ a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y ∧ a ≠ b

/-- Complete trichotomy for failure of two distinct representatives after removing xy. -/
theorem badEdgeTrichotomy (A B : V → Prop) (x y : V)
    (h : ¬ Good A B x y) :
    (∀ a, A a → a = x ∨ a = y) ∨
    (∀ b, B b → b = x ∨ b = y) ∨
    (∃ z, A z ∧ B z ∧ z ≠ x ∧ z ≠ y ∧
      (∀ a, A a → a = x ∨ a = y ∨ a = z) ∧
      (∀ b, B b → b = x ∨ b = y ∨ b = z)) := by
  classical
  by_cases ha : ∃ a, A a ∧ a ≠ x ∧ a ≠ y
  · by_cases hb : ∃ b, B b ∧ b ≠ x ∧ b ≠ y
    · obtain ⟨a, hAa, hax, hay⟩ := ha
      obtain ⟨b, hBb, hbx, hby⟩ := hb
      have hab : a = b := by
        by_cases hn : a = b
        · exact hn
        · exact False.elim (h ⟨a,b,hAa,hBb,hax,hay,hbx,hby,hn⟩)
      subst b
      right; right
      refine ⟨a,hAa,hBb,hax,hay,?_,?_⟩
      · intro c hc
        by_cases hx : c = x
        · exact Or.inl hx
        by_cases hy : c = y
        · exact Or.inr (Or.inl hy)
        right; right
        by_cases hn : c = a
        · exact hn
        · exact False.elim (h ⟨c,a,hc,hBb,hx,hy,hax,hay,hn⟩)
      · intro c hc
        by_cases hx : c = x
        · exact Or.inl hx
        by_cases hy : c = y
        · exact Or.inr (Or.inl hy)
        right; right
        by_cases hn : c = a
        · exact hn
        · exact False.elim (h ⟨a,c,hAa,hc,hax,hay,hx,hy,Ne.symm hn⟩)
    · right; left
      intro b hB
      by_cases hx : b = x
      · exact Or.inl hx
      by_cases hy : b = y
      · exact Or.inr hy
      exact False.elim (hb ⟨b,hB,hx,hy⟩)
  · left
    intro a hA
    by_cases hx : a = x
    · exact Or.inl hx
    by_cases hy : a = y
    · exact Or.inr hy
    exact False.elim (ha ⟨a,hA,hx,hy⟩)

/-- Four distinct elements cannot all lie in a fixed triple. -/
theorem fourNotTriple (a b c d x y z : V)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (ha : a = x ∨ a = y ∨ a = z)
    (hb : b = x ∨ b = y ∨ b = z)
    (hc : c = x ∨ c = y ∨ c = z)
    (hd : d = x ∨ d = y ∨ d = z) : False := by
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;>
    rcases hc with hc|hc|hc <;> rcases hd with hd|hd|hd <;> simp_all

/-- If the union contains four distinct vertices, a bad edge covers one entire side. -/
theorem badEdgeLargeUnion (A B : V → Prop) (x y a b c d : V)
    (h : ¬ Good A B x y)
    (ha : A a ∨ B a) (hb : A b ∨ B b) (hc : A c ∨ B c) (hd : A d ∨ B d)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    (∀ u, A u → u = x ∨ u = y) ∨ (∀ u, B u → u = x ∨ u = y) := by
  rcases badEdgeTrichotomy A B x y h with hA|hB|⟨z,_,_,_,_,hA,hB⟩
  · exact Or.inl hA
  · exact Or.inr hB
  · exact False.elim (fourNotTriple a b c d x y z hab hac had hbc hbd hcd
      (ha.elim (hA a) (hB a)) (hb.elim (hA b) (hB b))
      (hc.elim (hA c) (hB c)) (hd.elim (hA d) (hB d)))

#print axioms badEdgeTrichotomy
#print axioms fourNotTriple
#print axioms badEdgeLargeUnion
end DunklContraction12
