import Std

namespace NonshortEar93

def earCoord (a b L i : Int) : Int := min (a+i) (b+L-i)
def thresholdLo (L lo : Int) : Int := (L+lo+1)/2
def chosenMark (L lo : Int) : Int := max 1 (min (L-1) (thresholdLo L lo))

-- Integral ear lengths and metric distance D are sufficient, even in the
-- endpoint-clamping cases. The new landmark lies on both endpoint geodesics.
theorem mark_bounds (L D lo hi : Int) (hL : 2 ≤ L)
    (hDL : D ≤ L) (hl : -D ≤ lo) (hh : hi ≤ D) (hne : lo < hi) :
    let k := chosenMark L lo
    1 ≤ k ∧ k ≤ L-1 ∧ L-D ≤ 2*k ∧ 2*k ≤ L+D ∧
      (L+lo)/2 ≤ k ∧ k ≤ (L+hi+1)/2 := by
  simp only [chosenMark, thresholdLo]
  omega

-- Extremal old-mark contrast is flat only on the two endpoint plateaus.
def contrast (L lo hi i : Int) : Int :=
  min i (L-i+lo) - min i (L-i+hi)

theorem contrast_eq_plateau (L lo hi i j : Int) (hne : lo < hi)
    (hij : i < j) (heq : contrast L lo hi i = contrast L lo hi j) :
    2*j ≤ L+lo ∨ L+hi ≤ 2*i := by
  unfold contrast at heq
  omega

theorem left_plateau (a b L i lo : Int) (hlo : lo ≤ b-a)
    (hi : 2*i ≤ L+lo) : earCoord a b L i = a+i := by
  unfold earCoord
  omega

theorem right_plateau (a b L i hi : Int) (hhi : b-a ≤ hi)
    (h : L+hi ≤ 2*i) : earCoord a b L i = b+L-i := by
  unfold earCoord
  omega

-- At a mixed point each of the two exit formulas is attained by an extremal
-- old landmark (ties permitted).
theorem mixed_left (a b L i hi : Int) (hdelta : b-a = hi)
    (h : 2*i ≤ L+hi) : earCoord a b L i = a+i := by
  unfold earCoord
  omega

theorem mixed_right (a b L i lo : Int) (hdelta : b-a = lo)
    (h : L+lo ≤ 2*i) : earCoord a b L i = b+L-i := by
  unfold earCoord
  omega

-- A hypothetical common offset from an old vertex y must be at least
-- i-d(u,y) and L-i-d(v,y). The new marker is strictly closer than that
-- offset would predict, because both x and k are interior.
theorem mixed_new_mark_strict (L i k du dv offset : Int)
    (hi : 0 < i) (hiL : i < L) (hk : 0 < k) (hkL : k < L)
    (hu : i-du ≤ offset) (hv : L-i-dv ≤ offset) :
    max (k-i) (i-k) < min (k+du) (L-k+dv) + offset := by
  omega

-- Distances from the new mark to each endpoint have the direct-path values.
theorem endpoint_geodesic (L D k : Int) (hl : L-D ≤ 2*k)
    (hh : 2*k ≤ L+D) :
    earCoord 0 D L k = k ∧ earCoord D 0 L k = L-k := by
  unfold earCoord
  omega

-- On the plateau towards u, the ear segment to k is itself geodesic:
-- the direct path upper bound and the triangle inequality lower bound agree.
theorem left_segment (L D i k dz : Int) (hupper : dz ≤ k-i)
    (hlower : k ≤ dz + earCoord 0 D L i) : dz = k-i := by
  unfold earCoord at hlower
  omega

theorem right_segment (L D i k dz : Int) (hupper : dz ≤ i-k)
    (hlower : L-k ≤ dz + earCoord D 0 L i) : dz = i-k := by
  unfold earCoord at hlower
  omega

theorem left_plateau_diff (i j k : Int) (hij : i < j) :
    (k-i)-(k-j) ≠ i-j := by omega

theorem right_plateau_diff (i j k : Int) (hij : i < j) :
    (i-k)-(j-k) ≠ (0-i)-(0-j) := by omega

theorem left_position_bound (L lo j k : Int) (h : 2*j ≤ L+lo)
    (hk : (L+lo)/2 ≤ k) : j ≤ k := by omega

theorem right_position_bound (L hi i k : Int) (h : L+hi ≤ 2*i)
    (hk : k ≤ (L+hi+1)/2) : k ≤ i := by omega

-- If the complete old distance code of a new point is a translated
-- copy of u's code, old double resolution forces y=u.
theorem translated_old_injective {V S : Type} (d : V → S → Int)
    (hdrs : ∀ x y : V, (∃ z : Int, ∀ s : S, d x s - d y s = z) → x = y)
    (u y : V) (i offset : Int)
    (h : ∀ s : S, d u s + i - d y s = offset) : u = y := by
  apply hdrs
  exact ⟨offset-i, fun s => by have h' := h s; omega⟩

#print axioms mark_bounds
#print axioms contrast_eq_plateau
#print axioms left_plateau
#print axioms right_plateau
#print axioms mixed_left
#print axioms mixed_right
#print axioms mixed_new_mark_strict
#print axioms endpoint_geodesic
#print axioms left_segment
#print axioms right_segment
#print axioms left_plateau_diff
#print axioms right_plateau_diff
#print axioms left_position_bound
#print axioms right_position_bound
#print axioms translated_old_injective

end NonshortEar93
