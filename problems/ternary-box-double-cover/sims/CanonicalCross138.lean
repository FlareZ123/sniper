import Std

namespace CanonicalCross138

/-- The support relation of two active ternary coordinates. -/
def Cross (R : Fin 3 → Fin 3 → Prop) (a b : Fin 3) : Prop :=
  ∀ i j, R i j → i = a ∨ j = b

theorem third : ∀ a b : Fin 3, ∃ c : Fin 3, c ≠ a ∧ c ≠ b := by decide

/-- A cross containing a relation with full row and column support is unique. -/
theorem cross_unique (R : Fin 3 → Fin 3 → Prop)
    (rows : ∀ i, ∃ j, R i j) (cols : ∀ j, ∃ i, R i j)
    (a b a' b' : Fin 3) (h : Cross R a b) (h' : Cross R a' b') :
    a = a' ∧ b = b' := by
  obtain ⟨i, hi, hi'⟩ := third a a'
  obtain ⟨j, hij⟩ := rows i
  have hb : j = b := (h i j hij).resolve_left hi
  have hb' : j = b' := (h' i j hij).resolve_left hi'
  obtain ⟨j₀, hj₀, hj₀'⟩ := third b b'
  obtain ⟨i₀, hi₀j₀⟩ := cols j₀
  have ha : i₀ = a := (h i₀ j₀ hi₀j₀).resolve_right hj₀
  have ha' : i₀ = a' := (h' i₀ j₀ hi₀j₀).resolve_right hj₀'
  exact ⟨ha.symm.trans ha', hb.symm.trans hb'⟩

/-- The directional port pair is encoded uniquely by the word-set support. -/
theorem directional_unique {W I J : Type} (x : W → I → Fin 3)
    (y : W → J → Fin 3) (rows : ∀ i a, ∃ w, x w i = a)
    (cols : ∀ j b, ∃ w, y w j = b) (i₀ : I) (j₀ : J)
    (p p' : I → Fin 3) (q q' : J → Fin 3)
    (h : ∀ w, x w = p ∨ y w = q)
    (h' : ∀ w, x w = p' ∨ y w = q') : p = p' ∧ q = q' := by
  have aux (i : I) (j : J) : p i = p' i ∧ q j = q' j := by
    apply cross_unique (fun a b => ∃ w, x w i = a ∧ y w j = b)
    · intro a
      obtain ⟨w, hw⟩ := rows i a
      exact ⟨y w j, w, hw, rfl⟩
    · intro b
      obtain ⟨w, hw⟩ := cols j b
      exact ⟨x w i, w, rfl, hw⟩
    · intro a b hab
      obtain ⟨w, ha, hb⟩ := hab
      rcases h w with hp | hq
      · exact Or.inl (ha.symm.trans (congrFun hp i))
      · exact Or.inr (hb.symm.trans (congrFun hq j))
    · intro a b hab
      obtain ⟨w, ha, hb⟩ := hab
      rcases h' w with hp | hq
      · exact Or.inl (ha.symm.trans (congrFun hp i))
      · exact Or.inr (hb.symm.trans (congrFun hq j))
  exact ⟨funext (fun i => (aux i j₀).1), funext (fun j => (aux i₀ j).2)⟩

/-- Adjacent block directions are complementary on the surviving words. -/
theorem complementary_iff {W U V : Type} (x : W → U) (y : W → V)
    (p : U) (q : V) (cover : ∀ w, x w = p ∨ y w = q) :
    (¬ ∃ w, x w = p ∧ y w = q) ↔ (∀ w, x w = p ↔ y w ≠ q) := by
  constructor
  · intro hn w
    constructor
    · intro hx hy
      exact hn ⟨w, hx, hy⟩
    · intro hy
      exact (cover w).resolve_right hy
  · intro h hn
    obtain ⟨w, hx, hy⟩ := hn
    exact (h w).1 hx hy

#print axioms third
#print axioms cross_unique
#print axioms directional_unique
#print axioms complementary_iff
end CanonicalCross138
