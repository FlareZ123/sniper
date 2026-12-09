import Std

namespace SignedGridMallows63

-- Labels are in position order; equal labels preserve value order exactly
-- when their cell is increasing. The pair is an inversion otherwise.
def before (positive : Nat → Bool) (a b : Nat) : Prop :=
  a < b ∨ (a = b ∧ positive a = true)

theorem strict_threshold (positive : Nat → Bool) (a b t : Nat)
    (ha : a ≤ t) (hb : t < b) : before positive a b := by
  exact Or.inl (by omega)

theorem weak_threshold (positive : Nat → Bool) (a b t : Nat)
    (ha : a ≤ t) (hb : t ≤ b) (hp : positive t = true) :
    before positive a b := by
  by_cases hab : a < b
  · exact Or.inl hab
  · have hat : a = t := by omega
    have hbt : b = t := by omega
    subst a; subst b
    exact Or.inr ⟨rfl,hp⟩

theorem before_forces_label_order (positive : Nat → Bool) (a b : Nat)
    (h : before positive a b) : a ≤ b := by
  rcases h with h | ⟨h,_⟩ <;> omega

theorem endpoint_obstruction_left (positive : Nat → Bool) (a : Nat)
    (hp : positive 0 = true) : before positive 0 a := by
  by_cases h : a = 0
  · subst a; exact Or.inr ⟨rfl,hp⟩
  · exact Or.inl (by omega)

theorem endpoint_obstruction_right (positive : Nat → Bool) (a d : Nat)
    (ha : a ≤ d) (hp : positive d = true) : before positive a d := by
  exact weak_threshold positive a d d ha (by omega) hp

-- Every full-row atom needs a point in every label. Two ordered intervals
-- cannot both meet every label if labels along positions are nondecreasing.
theorem two_saturated_atoms_impossible (label : Nat → Nat) (d : Nat)
    (hd : 1 < d) (hmono : ∀ i j, i ≤ j → label i ≤ label j)
    (i j : Nat) (hij : i < j) (hi : label i = d-1)
    (hj : label j = 0) : False := by
  have h := hmono i j (by omega)
  omega

-- After subtracting the common affine term, scale inverse temperature by
-- the positive energy step. Consecutive phase score differences are x-(i+1).
def score (x : Int) : Nat → Int
  | 0 => 0
  | i+1 => score x i + x - ((i : Int) + 1)

theorem score_succ (x : Int) (i : Nat) :
    score x (i+1) - score x i = x - ((i : Int) + 1) := by
  simp only [score]
  omega

theorem score_increasing (x : Int) (i j : Nat)
    (hij : i ≤ j) (hx : (j : Int) ≤ x) : score x i ≤ score x j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Int.le_refl _
  | succ j ih =>
    by_cases h : i = j+1
    · subst i
      exact Int.le_refl _
    · have h1 : i ≤ j := by omega
      have h2 : (j : Int) ≤ x := by omega
      have h3 := ih h1 h2
      have h4 := score_succ x j
      omega

theorem score_decreasing (x : Int) (i j : Nat)
    (hij : i ≤ j) (hx : x ≤ (i : Int) + 1) : score x j ≤ score x i := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Int.le_refl _
  | succ j ih =>
    by_cases h : i = j+1
    · subst i
      exact Int.le_refl _
    · have h1 : i ≤ j := by omega
      have h2 := ih h1
      have h3 := score_succ x j
      omega

theorem crossing_pair_maximal (i j : Nat) :
    score ((i : Int) + 1) j ≤ score ((i : Int) + 1) i := by
  by_cases h : j ≤ i
  · exact score_increasing _ j i h (by omega)
  · exact score_decreasing _ i j (by omega) (by omega)

theorem crossing_pair_tied (i : Nat) :
    score ((i : Int)+1) (i+1) = score ((i : Int)+1) i := by
  have h := score_succ ((i : Int)+1) i
  omega

-- At the multiway crossing all affine energies agree, with exactly one
-- intercept unit and one scaled slope unit separating adjacent branches.
theorem multicritical_tie (J i : Int) : J-i+1*i = J := by omega

#print axioms strict_threshold
#print axioms weak_threshold
#print axioms before_forces_label_order
#print axioms endpoint_obstruction_left
#print axioms endpoint_obstruction_right
#print axioms two_saturated_atoms_impossible
#print axioms score_succ
#print axioms score_increasing
#print axioms score_decreasing
#print axioms crossing_pair_maximal
#print axioms crossing_pair_tied
#print axioms multicritical_tie

end SignedGridMallows63
