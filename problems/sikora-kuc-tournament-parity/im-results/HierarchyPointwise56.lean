import Std

namespace HierarchyPointwise56

/-- Integer-scaled pair averaging of two identical affine factors. -/
theorem identical_gap (A h x y : Int) :
    (2*A+h*(x+y))^2 - 4*(A+h*x)*(A+h*y) = h^2*(x-y)^2 := by
  grind

/-- Integer-scaled pair averaging of the symmetrized mixed affine product. -/
theorem mixed_gap (A B h k x y : Int) :
    (2*A+h*(x+y))*(2*B+k*(x+y)) -
      2*((A+h*x)*(B+k*y)+(A+h*y)*(B+k*x)) = h*k*(x-y)^2 := by
  grind

/-- A symmetric multi-affine polynomial in two coordinates has the form
    C+D(x+y)+E xy. Averaging cannot reduce it when E is nonnegative. -/
theorem quadratic_smoothing (C D E x y : Int) (hE : 0 ≤ E) :
    4*C+4*D*(x+y)+E*(x+y)^2 ≥ 4*(C+D*(x+y)+E*x*y) := by
  have hs : 0 ≤ (x-y)^2 := by
    by_cases hz : 0 ≤ x-y
    · exact Int.pow_nonneg hz
    · have hp : 0 ≤ -(x-y) := by omega
      have h := Int.pow_nonneg (m := 2) hp
      have he : (-(x-y))^2 = (x-y)^2 := by grind
      rwa [he] at h
  have h : 0 ≤ E*(x-y)^2 := Int.mul_nonneg hE hs
  grind

/-- Absolute value, on Int, for an explicit scaled bound. -/
def iabs (a : Int) : Int := if 0 ≤ a then a else -a

theorem point_penalty (a x L : Int) (_hL : 0 ≤ L) (hx : -L ≤ x ∧ x ≤ L) :
    a*x ≤ L*iabs a := by
  unfold iabs
  split
  · rename_i ha
    have hh := Int.mul_le_mul_of_nonneg_left hx.2 ha
    grind
  · rename_i ha
    have hn : 0 ≤ -a := by omega
    have hnx : -x ≤ L := by omega
    have hh := Int.mul_le_mul_of_nonneg_left hnx hn
    grind

/-- Shift all slopes by the same reference. The reference contribution vanishes
    when the deviations sum to zero. This is the exact sum inequality used
    before applying AM-GM to the positive factors. -/
theorem reference_identity (xs : List (Int × Int)) (a : Int) :
    (xs.map (fun p => p.1*p.2)).sum =
      (xs.map (fun p => (p.1-a)*p.2)).sum + a*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons]
    grind

theorem list_penalty (xs : List (Int × Int)) (a L : Int) (hL : 0 ≤ L)
    (hx : ∀ p ∈ xs, -L ≤ p.2 ∧ p.2 ≤ L) :
    (xs.map (fun p => (p.1-a)*p.2)).sum ≤
      L*(xs.map (fun p => iabs (p.1-a))).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := hx p (by simp)
    have ht : ∀ p ∈ ps, -L ≤ p.2 ∧ p.2 ≤ L := by
      intro p hm
      exact hx p (by simp [hm])
    have hh := point_penalty (p.1-a) p.2 L hL hp
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons]
    rw [Int.mul_add]
    omega

theorem zero_sum_penalty (xs : List (Int × Int)) (a L : Int) (hL : 0 ≤ L)
    (hx : ∀ p ∈ xs, -L ≤ p.2 ∧ p.2 ≤ L)
    (hz : (xs.map Prod.snd).sum = 0) :
    (xs.map (fun p => p.1*p.2)).sum ≤
      L*(xs.map (fun p => iabs (p.1-a))).sum := by
  rw [reference_identity xs a, hz, Int.mul_zero, Int.add_zero]
  exact list_penalty xs a L hL hx

#print axioms identical_gap
#print axioms mixed_gap
#print axioms quadratic_smoothing
#print axioms point_penalty
#print axioms reference_identity
#print axioms zero_sum_penalty

end HierarchyPointwise56
