import Lean

namespace FiniteCollapse5

/-- A monotone suffix rank, bounded below by the global minimum, stays at
    that minimum after its first exact hit. -/
theorem suffix_rank_stabilizes (m k : Nat) (r : Nat → Nat)
    (hlower : ∀ j, m ≤ r j)
    (hmon : ∀ i j, i ≤ j → r j ≤ r i)
    (hhit : r k = m) : ∀ j, k ≤ j → r j = m := by
  intro j hj
  have h1 := hlower j
  have h2 := hmon k j hj
  omega

/-- An included finite-dimensional range of the same rank has the same
    dimension. The abstract range equality then follows from antisymmetry
    and strict dimension growth on a proper inclusion. -/
theorem nested_equal_dim {S : Type} (leS : S → S → Prop) (d : S → Nat)
    (hstrict : ∀ u v, leS u v → u ≠ v → d u < d v)
    (u v : S) (hle : leS u v) (hd : d u = d v) : u = v := by
  apply Classical.byContradiction
  intro hn
  have h := hstrict u v hle hn
  omega

/-- Nonnegative scalar quadratic forms inherit the null directions of an
    upper dominating form, as used in the operator-order rank argument. -/
theorem dominated_zero (a b c : Rat) (ha : 0 ≤ a) (h : a ≤ c*b)
    (hb : b = 0) : a = 0 := by
  grind

private theorem psd_aux (b c t : Rat) (hc : 0 ≤ c)
    (ht : t*(c+1) = -b) (hnon : 0 ≤ 2*b*t+c*t*t) : b = 0 := by
  by_cases hz : t = 0
  · grind
  · have hpos : 0 < t*t := by
      by_cases hp : 0 < t
      · exact Rat.mul_pos hp hp
      · have hn : 0 < -t := by grind
        have hs := Rat.mul_pos hn hn
        grind
    have hc2 : 0 < c+2 := by grind
    have hprod := Rat.mul_pos hc2 hpos
    have he : 2*b*t+c*t*t = -(c+2)*(t*t) := by grind
    grind

/-- For a positive semidefinite bilinear form, a null direction has zero
    cross term with every other direction. This algebraic version is over
    rational scalars; the real argument is identical. -/
theorem psd_zero_cross (b c : Rat) (hc : 0 ≤ c)
    (h : ∀ t : Rat, 0 ≤ 2*b*t+c*t*t) : b = 0 := by
  have hcne : c+1 ≠ 0 := by grind
  let t := -b / (c+1)
  have ht : t*(c+1) = -b := by
    dsimp [t]
    grind
  exact psd_aux b c t hc ht (h t)

/-- Tight averaging bounds the mass of states entirely supported in a
    proper subspace. At a proper subspace of dimension d<s, that bound is
    at most (s-1)/s and is separated from one. The cleared inequality is
    sufficient for the finite-support stopping argument. -/
theorem proper_subspace_gap (s d : Nat) (h : d < s) : d ≤ s-1 := by omega

theorem strict_probability_gap (m s d : Rat)
    (hd : d ≤ s-1) (hm : s*m ≤ d) : s*(1-m) ≥ 1 := by
  grind

end FiniteCollapse5
