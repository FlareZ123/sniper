import Std

namespace ClosedTriple108

structure Family (V : Type) where
  edge : V → V → V → Prop
  distinct : ∀ a b c, edge a b c → a ≠ b ∧ a ≠ c ∧ b ≠ c
  swap12 : ∀ a b c, edge a b c → edge b a c
  swap23 : ∀ a b c, edge a b c → edge a c b
  propagate : ∀ a b c d, edge a b c → d ≠ a → d ≠ b → d ≠ c →
    edge d b c ∨ edge a d c ∨ edge a b d

theorem meets_vertex {V : Type} (C : Family V)
    (hne : ∃ a b c, C.edge a b c) (x : V) : ∃ a b, C.edge x a b := by
  obtain ⟨a,b,c,h⟩ := hne
  by_cases ha : x = a
  · subst x; exact ⟨b,c,h⟩
  by_cases hb : x = b
  · subst x; exact ⟨a,c,C.swap12 a b c h⟩
  by_cases hc : x = c
  · subst x
    exact ⟨a,b,C.swap12 a c b (C.swap23 a b c h)⟩
  rcases C.propagate a b c x h ha hb hc with h1 | h2 | h3
  · exact ⟨b,c,h1⟩
  · exact ⟨a,c,C.swap12 a x c h2⟩
  · exact ⟨a,b,C.swap12 a x b (C.swap23 a b x h3)⟩

theorem no_separated_closed {V : Type} (B C : Family V)
    (sep : ∀ a b c d, B.edge a b c → C.edge a b d → False)
    (hb : ∃ a b c, B.edge a b c) (hc : ∃ a b c, C.edge a b c) : False := by
  obtain ⟨a,b,c,abc⟩ := hb
  obtain ⟨d,e,ade⟩ := meets_vertex C hc a
  obtain ⟨hab,hac,hbc⟩ := B.distinct a b c abc
  obtain ⟨had,hae,hde⟩ := C.distinct a d e ade
  have adb : d ≠ b := by
    intro h; subst d; exact sep a b c e abc ade
  have adc : d ≠ c := by
    intro h; subst d; exact sep a c b e (B.swap23 a b c abc) ade
  have aeb : e ≠ b := by
    intro h; subst e
    exact sep a b c d abc (C.swap23 a d b ade)
  have aec : e ≠ c := by
    intro h; subst e
    exact sep a c b d (B.swap23 a b c abc) (C.swap23 a d c ade)
  have bde : C.edge b d e := by
    rcases C.propagate a d e b ade (Ne.symm hab) (Ne.symm adb) (Ne.symm aeb) with h | h | h
    · exact h
    · exact False.elim (sep a b c e abc h)
    · exact False.elim (sep a b c d abc (C.swap23 a d b h))
  have cde : C.edge c d e := by
    rcases C.propagate a d e c ade (Ne.symm hac) (Ne.symm adc) (Ne.symm aec) with h | h | h
    · exact h
    · exact False.elim (sep a c b e (B.swap23 a b c abc) h)
    · exact False.elim (sep a c b d (B.swap23 a b c abc) (C.swap23 a d c h))
  rcases B.propagate a b c d abc (Ne.symm had) adb adc with h | h | h
  · exact sep b d c e (B.swap12 d b c h) bde
  · exact sep a d c e h ade
  · exact sep a d b e (B.swap23 a b d h) ade

end ClosedTriple108

#print axioms ClosedTriple108.meets_vertex
#print axioms ClosedTriple108.no_separated_closed
