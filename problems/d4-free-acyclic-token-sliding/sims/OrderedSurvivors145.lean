import RegionReview145

namespace RegionReview145

universe u
variable {V : Type u} (arc : V → V → Prop) (good : List V → Prop)
variable (hered : ∀ {a b : List V}, a.Sublist b → good b → good a)

-- Any t surviving labels may be retained from a fixed-size pure path.
-- This is stronger than deciding reachability separately at every size.
include hered in
theorem pure_subpath_of_length {A B : List V}
    (h : Path (Slide arc good) A B) (t : Nat) (ht : t ≤ B.length) :
    ∃ D E : List V, D.Sublist A ∧ E.Sublist B ∧ D.length=t ∧
      E.length=t ∧ Path (Slide arc good) D E := by
  let E := B.take t
  have sub : E.Sublist B := List.take_sublist _ _
  have he : E.length=t := by simp [E, Nat.min_eq_left ht]
  have mixed : Path (Mixed arc good) A B := h.mono (fun _ _ h => Mixed.slide h)
  obtain ⟨D,hd,hpath⟩ := restrict_path arc good hered mixed sub
  exact ⟨D,E,hd,sub,(pure_length arc good hpath).trans he,he,hpath⟩

-- The numerical survivor lower bound is exactly the departure/arrival
-- matching constraint. Increasing a feasible survivor count cannot repair
-- a local reachability failure at the minimum.
theorem min_survivors (a b : Nat) (surplus : Nat) (h : b ≤ a+surplus) :
    b-surplus ≤ a ∧ b-surplus ≤ b ∧ b-(b-surplus) ≤ surplus ∧
    ∀ r : Nat, r≤b → b-r≤surplus → b-surplus≤r := by
  refine ⟨by omega,by omega,by omega,?_⟩
  intro r hr hs
  omega

#print axioms pure_subpath_of_length
#print axioms min_survivors
end RegionReview145
