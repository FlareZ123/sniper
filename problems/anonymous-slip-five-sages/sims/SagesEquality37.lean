import Std
namespace SagesEquality37

-- A permutation of color images lifts to a permutation of the underlying
-- views, even when many distinct views have the same color.
theorem map_perm_lift {α β : Type} (f : α → β) (xs ys : List α)
    (h : (xs.map f).Perm (ys.map f)) :
    ∃ zs : List α, zs.Perm ys ∧ zs.map f = xs.map f := by
  induction xs generalizing ys with
  | nil =>
    have he := h.symm.eq_nil
    have hy : ys = [] := by simpa using he
    subst ys
    exact ⟨[], List.Perm.refl [], rfl⟩
  | cons x xs ih =>
    have hm : f x ∈ ys.map f := h.mem_iff.mp (by simp)
    obtain ⟨y, hy, hfy⟩ := List.mem_map.mp hm
    obtain ⟨l,r,hr⟩ := List.mem_iff_append.mp hy
    subst ys
    have hp : (y :: (l ++ r)).Perm (l ++ y :: r) :=
      List.perm_cons_append_cons y (List.Perm.refl (l ++ r))
    have h' := h.trans (hp.map f).symm
    simp only [List.map_cons] at h'
    rw [hfy] at h'
    obtain ⟨zs, hz, hf⟩ := ih (l ++ r) h'.cons_inv
    refine ⟨y::zs, (hz.cons y).trans hp, ?_⟩
    simp [hfy, hf]

theorem hist_eq_iff_equal_bijection {α β : Type} [BEq β] [LawfulBEq β]
    (f : α → β) (xs ys : List α) :
    (∀ c : β, (xs.map f).count c = (ys.map f).count c) ↔
    ∃ zs : List α, zs.Perm ys ∧ zs.map f = xs.map f := by
  constructor
  · intro h
    exact map_perm_lift f xs ys (List.perm_iff_count.mpr h)
  · rintro ⟨zs, hz, he⟩
    intro c
    rw [← he]
    exact (hz.map f).count_eq c

-- Removing a shared multiset is exact for deciding histogram collision.
theorem cancel_shared {α β : Type} [BEq β] [LawfulBEq β]
    (f : α → β) (shared xs ys : List α) :
    (∀ c : β, ((shared ++ xs).map f).count c = ((shared ++ ys).map f).count c) ↔
    (∀ c : β, (xs.map f).count c = (ys.map f).count c) := by
  simp only [List.map_append, List.count_append, Nat.add_left_cancel_iff]

#print axioms map_perm_lift
#print axioms hist_eq_iff_equal_bijection
#print axioms cancel_shared
end SagesEquality37
