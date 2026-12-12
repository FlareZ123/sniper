import Std

/-! Algebraic and finite counting core for the horizontal-tangency index theorem.
    Local holomorphic normal forms, degree additivity, Jensen and the contour
    weak-type estimate are analytic parts of the accompanying prose proof. -/
namespace LaguerreIndex65

-- At Re f = 0, write f = i v and f'/f = p + i q.
-- q < 0 forces Re f' and Im f to have the same strict sign.
theorem negative_q_same_sign (q v ux : Rat) (hq : q < 0)
    (hv : v != 0) (h : ux = -(q*v)) : 0 < v*ux := by
  by_cases hp : 0 < v
  · have hnq : 0 < -q := by grind
    have hs := Rat.mul_pos hnq hp
    have hu : 0 < ux := by grind
    exact Rat.mul_pos hp hu
  · have hnv : 0 < -v := by grind
    have hnq : 0 < -q := by grind
    have hs := Rat.mul_pos hnq hnv
    have hu : 0 < -ux := by grind
    have hm := Rat.mul_pos hnv hu
    grind

-- The interpolation used to compare the boundary winding of f and W.
theorem positive_segment (v w t : Rat) (hv : 0 < v) (hw : 0 < w)
    (ht0 : 0 <= t) (ht1 : t <= 1) : 0 < (1-t)*v+t*w := by
  by_cases ht : t = 0
  · rw [ht]
    grind
  · have ht' : 0 < t := by grind
    have h1 : 0 <= 1-t := by grind
    have h2 := Rat.mul_nonneg h1 (show 0 <= v by grind)
    have h3 := Rat.mul_pos ht' hw
    grind

theorem same_sign_segment (v w t : Rat) (hvw : 0 < v*w)
    (ht0 : 0 <= t) (ht1 : t <= 1) : (1-t)*v+t*w != 0 := by
  by_cases hv : 0 < v
  · have hw : 0 < w := by
      by_cases hw : 0 < w
      · exact hw
      · have hneg : 0 <= -w := by grind
        have hh := Rat.mul_nonneg (show 0 <= v by grind) hneg
        grind
    have h := positive_segment v w t hv hw ht0 ht1
    grind
  · have hvne : v != 0 := by
      by_cases hz : v = 0
      · rw [hz] at hvw
        grind
      · grind
    have hnv : 0 < -v := by grind
    have hnw : 0 < -w := by
      by_cases hw : 0 < -w
      · exact hw
      · have hnon : 0 <= w := by grind
        have hh := Rat.mul_nonneg (show 0 <= -v by grind) hnon
        grind
    have h := positive_segment (-v) (-w) t hnv hnw ht0 ht1
    grind

-- At a simple real-part zero, x-increasing crossing is clockwise.
theorem clockwise_crossing (u ux uxx : Rat) (hu : u = 0) (hn : ux != 0) :
    u*uxx - ux^2 < 0 := by
  rw [hu]
  by_cases hp : 0 < ux
  · have h := Rat.mul_pos hp hp
    grind
  · have hn' : 0 < -ux := by grind
    have h := Rat.mul_pos hn' hn'
    grind

-- Normal form: m transversal nodal arcs on both sides, or m-1 and
-- one tangent arc giving 0,1,2 intersections. Each local degree is -1,0,1.
theorem local_degree_bound (common below above index : Int)
    (hb0 : 0 <= below) (hb2 : below <= 2)
    (ha0 : 0 <= above) (ha2 : above <= 2)
    (h : 2*index = (common+above)-(common+below)) :
    -1 <= index ∧ index <= 1 := by omega

theorem even_minimum_degree (common index : Int)
    (h : 2*index = (common+2)-(common+0)) : index = 1 := by omega

theorem even_maximum_degree (common index : Int)
    (h : 2*index = (common+0)-(common+2)) : index = -1 := by omega

theorem unchanged_degree (common index : Int)
    (h : 2*index = common-common) : index = 0 := by omega

-- A sum of local degrees cannot exceed the number of distinct critical points.
theorem sum_degree_le_length (xs : List Int) (h : ∀ i ∈ xs, i <= 1) :
    xs.sum <= (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ i ∈ xs, i <= 1 := by
      intro i hi
      exact h i (by simp [hi])
    have hh := ih ht
    simp only [List.sum_cons, List.length_cons]
    omega

theorem critical_count_bound (xs : List Int) (nonreal error : Int)
    (h : ∀ i ∈ xs, i <= 1) (balance : nonreal = 2*xs.sum+error) :
    nonreal <= 2*(xs.length : Int)+error := by
  have hh := sum_degree_le_length xs h
  omega

theorem finite_cluster_bound (xs : List Int) (upperRoots : Int)
    (h : ∀ i ∈ xs, i <= 1) (balance : upperRoots = xs.sum) :
    upperRoots <= (xs.length : Int) := by
  have hh := sum_degree_le_length xs h
  omega

#print axioms negative_q_same_sign
#print axioms positive_segment
#print axioms same_sign_segment
#print axioms clockwise_crossing
#print axioms local_degree_bound
#print axioms even_minimum_degree
#print axioms even_maximum_degree
#print axioms unchanged_degree
#print axioms sum_degree_le_length
#print axioms critical_count_bound
#print axioms finite_cluster_bound
end LaguerreIndex65
