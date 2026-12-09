import Std

namespace AURankOneSum87

abbrev Vec (F : Type) := Fin 3 → F
abbrev Mat (F : Type) := Fin 3 → Fin 3 → F

def RankOne {F : Type} [Field F] (M : Mat F) : Prop :=
  ∃ u v : Vec F, ∀ i j, M i j = u i * v j

def IndependentPair {F : Type} [Field F] (u v : Vec F) : Prop :=
  ∃ i j, u i * v j - u j * v i ≠ 0

-- If both tensor factors change projective direction, the sum of two
-- rank-one 3x3 matrices has a nonzero 2x2 minor and cannot have rank one.
theorem sum_not_rank_one
    {F : Type} [Field F]
    (u u' v v' : Vec F)
    (hu : IndependentPair u u')
    (hv : IndependentPair v v') :
    ¬ RankOne (fun i j => u i * v j + u' i * v' j) := by
  intro h
  rcases h with ⟨a, b, hab⟩
  rcases hu with ⟨i, j, hij⟩
  rcases hv with ⟨k, l, hkl⟩
  have hzero :
      (u i * v k + u' i * v' k) * (u j * v l + u' j * v' l) -
      (u i * v l + u' i * v' l) * (u j * v k + u' j * v' k) = 0 := by
    rw [hab i k, hab j l, hab i l, hab j k]
    ring
  have hfactor :
      (u i * v k + u' i * v' k) * (u j * v l + u' j * v' l) -
      (u i * v l + u' i * v' l) * (u j * v k + u' j * v' k) =
      (u i * u' j - u j * u' i) * (v k * v' l - v l * v' k) := by
    ring
  rw [hfactor] at hzero
  exact (mul_ne_zero hij hkl) hzero

-- Equivalent pairwise alternative used in the reducible-head argument.
theorem rank_one_sum_forces_dependent_factor
    {F : Type} [Field F]
    (u u' v v' : Vec F)
    (h : RankOne (fun i j => u i * v j + u' i * v' j)) :
    ¬ IndependentPair u u' ∨ ¬ IndependentPair v v' := by
  by_contra hn
  have hu : IndependentPair u u' := by
    by_contra hnot
    exact hn (Or.inl hnot)
  have hv : IndependentPair v v' := by
    by_contra hnot
    exact hn (Or.inr hnot)
  exact sum_not_rank_one u u' v v' hu hv h

#print axioms sum_not_rank_one
#print axioms rank_one_sum_forces_dependent_factor

end AURankOneSum87
