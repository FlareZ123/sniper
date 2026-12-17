import Std

namespace SmallPort25

variable {V : Type}

-- A tournament orientation: no loops and exactly one arc on distinct vertices.
def Tournament (arc : V → V → Prop) : Prop :=
  (∀ a, ¬ arc a a) ∧ ∀ a b, a ≠ b → (arc a b ∧ ¬ arc b a) ∨ (arc b a ∧ ¬ arc a b)

-- The three distinct vertices induce no directed cycle in either direction.
def TripleOK (arc : V → V → Prop) (a b c : V) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ a ∧
  ¬ (arc a b ∧ arc b c ∧ arc c a) ∧
  ¬ (arc b a ∧ arc a c ∧ arc c b)

theorem triple_rotate {arc : V → V → Prop} {a b c : V}
    (h : TripleOK arc a b c) : TripleOK arc b c a := by
  rcases h with ⟨hab, hbc, hca, h1, h2⟩
  exact ⟨hbc, hca, hab, (fun ⟨x,y,z⟩ => h1 ⟨z,x,y⟩),
    (fun ⟨x,y,z⟩ => h2 ⟨y,z,x⟩)⟩

theorem triple_swap {arc : V → V → Prop} {a b c : V}
    (h : TripleOK arc a b c) : TripleOK arc b a c := by
  rcases h with ⟨hab, hbc, hca, h1, h2⟩
  exact ⟨Ne.symm hab, Ne.symm hca, Ne.symm hbc, h2, h1⟩

theorem outside_forces_cycle {arc : V → V → Prop} (ht : Tournament arc)
    {u v x : V} (huv : arc u v) (hx : x ≠ u ∧ x ≠ v)
    (hno : ¬ TripleOK arc u v x) : arc v x ∧ arc x u := by
  have huvne : u ≠ v := by
    intro h; subst v; exact ht.1 u huv
  have hnvu : ¬ arc v u := by
    rcases ht.2 u v huvne with h | h
    · exact h.2
    · exact False.elim (h.2 huv)
  rcases ht.2 v x (Ne.symm hx.2) with hvx | hvx <;>
    rcases ht.2 x u hx.1 with hxu | hxu
  · exact ⟨hvx.1, hxu.1⟩
  all_goals
    exfalso
    apply hno
    refine ⟨huvne, Ne.symm hx.2, hx.1, ?_, fun h => hnvu h.1⟩
    intro h
    first | exact hvx.2 h.2.1 | exact hxu.2 h.2.2

theorem outside_pair_exists {arc : V → V → Prop} {u v : V}
    (hex : ∃ a b c, TripleOK arc a b c)
    (hno : ∀ x, ¬ TripleOK arc u v x) :
    ∃ x y, x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v ∧ x ≠ y := by
  classical
  rcases hex with ⟨a,b,c,habc⟩
  have hab := habc.1
  have hbc := habc.2.1
  have hca := habc.2.2.1
  by_cases hn : ∃ x y, x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v ∧ x ≠ y
  · exact hn
  exfalso
  -- If two members of a,b,c are outside {u,v}, that is already the witness.
  have h1 : a ≠ u → a ≠ v → b ≠ u → b ≠ v → False := by
    intro h1 h2 h3 h4
    exact hn ⟨a,b,h1,h2,h3,h4,hab⟩
  have h2 : a ≠ u → a ≠ v → c ≠ u → c ≠ v → False := by
    intro h1 h2 h3 h4
    exact hn ⟨a,c,h1,h2,h3,h4,Ne.symm hca⟩
  have h3 : b ≠ u → b ≠ v → c ≠ u → c ≠ v → False := by
    intro h1 h2 h3 h4
    exact hn ⟨b,c,h1,h2,h3,h4,hbc⟩
  -- There must be a triple containing both u and v, impossible by hno.
  by_cases hau : a = u
  · subst a
    by_cases hbv : b = v
    · subst b; exact hno c habc
    · by_cases hcv : c = v
      · subst c
        exact hno b (triple_rotate (triple_swap habc))
      · exact h3 (Ne.symm hab) hbv hca hcv
  · by_cases hav : a = v
    · subst a
      by_cases hbu : b = u
      · subst b; exact hno c (triple_swap habc)
      · by_cases hcu : c = u
        · subst c; exact hno b (triple_rotate (triple_rotate habc))
        · exact h3 hbu (Ne.symm hab) hcu hca
    · by_cases hbu : b = u
      · subst b
        by_cases hcv : c = v
        · subst c; exact hno a (triple_rotate habc)
        · exact h2 hau hav (Ne.symm hbc) hcv
      · by_cases hbv : b = v
        · subst b
          by_cases hcu : c = u
          · subst c; exact hno a (triple_swap (triple_rotate habc))
          · exact h2 hau hav hcu (Ne.symm hbc)
        · exact h1 hau hav hbu hbv

-- Either the pair is already extendible, or one legal forward slide makes it so.
theorem small_pair_port {arc : V → V → Prop} (ht : Tournament arc)
    {u v : V} (huv : arc u v) (hex : ∃ a b c, TripleOK arc a b c) :
    (∃ x, TripleOK arc u v x) ∨
    ∃ x y, x ≠ u ∧ x ≠ v ∧ arc v x ∧ TripleOK arc u x y := by
  classical
  by_cases h : ∃ x, TripleOK arc u v x
  · exact Or.inl h
  · have hno : ∀ x, ¬ TripleOK arc u v x := fun x hx => h ⟨x,hx⟩
    obtain ⟨x,y,hxu,hxv,hyu,hyv,hxy⟩ := outside_pair_exists hex hno
    have hx := outside_forces_cycle ht huv ⟨hxu,hxv⟩ (hno x)
    have hy := outside_forces_cycle ht huv ⟨hyu,hyv⟩ (hno y)
    have hnux : ¬ arc u x := by
      rcases ht.2 x u hxu with hh | hh
      · exact hh.2
      · exact False.elim (hh.2 hx.2)
    have hnuy : ¬ arc u y := by
      rcases ht.2 y u hyu with hh | hh
      · exact hh.2
      · exact False.elim (hh.2 hy.2)
    exact Or.inr ⟨x,y,hxu,hxv,hx.1,Ne.symm hxu,hxy,hyu,
      (fun hh => hnux hh.1), (fun hh => hnuy hh.2.1)⟩

#print axioms small_pair_port
end SmallPort25
