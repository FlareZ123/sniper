import Lean

/-! Exact rational-algebra core of the canonical symmetric-graph normal form.
The manuscript proves the real-analytic inverse theorem, coefficient criterion,
and uniform positivity. This file checks the algebraic identities and the
necessary/sufficient involution criterion for maps of the rational unit interval.
It does not identify rational maps with analytic real probability generating functions. -/
namespace MinimaxQ1Agent114

abbrev InUnit (x : Rat) : Prop := 0 ≤ x ∧ x ≤ 1

def complement (x : Rat) : Rat := 1-x

def midpoint (G : Rat → Rat) (x : Rat) : Rat := (x+G x)/2

def reflect (G : Rat → Rat) (x : Rat) : Rat := 1-G x

def canonical (psi : Rat → Rat) (t : Rat) : Rat := t+psi (t*(1-t))

def graphResidual (psi : Rat → Rat) (x y : Rat) : Rat :=
  x+y-1-2*psi ((1-(x-y)^2)/4)

theorem complement_unit (x : Rat) (hx : InUnit x) : InUnit (complement x) := by
  unfold complement InUnit at *
  grind

theorem midpoint_unit (G : Rat → Rat) (x : Rat) (hx : InUnit x)
    (hg : InUnit (G x)) : InUnit (midpoint G x) := by
  unfold midpoint InUnit at *
  grind

theorem reflect_unit (G : Rat → Rat) (x : Rat) (hg : InUnit (G x)) :
    InUnit (reflect G x) := complement_unit (G x) hg

theorem forward_midpoint (G : Rat → Rat) (x : Rat)
    (hi : reflect G (reflect G x) = x) :
    midpoint G (reflect G x) = complement (midpoint G x) := by
  unfold midpoint complement reflect at *
  grind

theorem converse_midpoint (G : Rat → Rat) (x : Rat)
    (h : midpoint G (reflect G x) = complement (midpoint G x)) :
    reflect G (reflect G x) = x := by
  unfold midpoint complement reflect at *
  grind

theorem involution_iff_midpoint (G : Rat → Rat) (x : Rat) :
    reflect G (reflect G x) = x ↔
    midpoint G (reflect G x) = complement (midpoint G x) :=
  ⟨forward_midpoint G x, converse_midpoint G x⟩

-- If U is an inverse of the midpoint coordinate, the involution gives a
-- symmetric displacement U(t)-t on the unit interval.
theorem inverse_displacement_symmetry (G U : Rat → Rat)
    (hG : ∀ x, InUnit x → InUnit (G x))
    (hU : ∀ t, InUnit t → InUnit (U t))
    (hHU : ∀ t, InUnit t → midpoint G (U t) = t)
    (hUH : ∀ x, InUnit x → U (midpoint G x) = x)
    (hR : ∀ x, InUnit x → reflect G (reflect G x) = x)
    (t : Rat) (ht : InUnit t) : U (1-t)-(1-t) = U t-t := by
  have hu := hU t ht
  have hr := reflect_unit G (U t) (hG (U t) hu)
  have hm := forward_midpoint G (U t) (hR (U t) hu)
  rw [hHU t ht] at hm
  have h := hUH (reflect G (U t)) hr
  rw [hm] at h
  unfold complement reflect midpoint at *
  have h2 := hHU t ht
  unfold midpoint at h2
  grind

theorem quadratic_coordinate_symmetric (t : Rat) :
    t*(1-t) = (1-t)*(1-(1-t)) := by grind

theorem canonical_symmetry (psi : Rat → Rat) (t : Rat) :
    canonical psi (1-t) = 1-2*t+canonical psi t := by
  unfold canonical
  rw [← quadratic_coordinate_symmetric t]
  grind

theorem canonical_endpoints (psi : Rat → Rat) (h : psi 0 = 0) :
    canonical psi 0 = 0 ∧ canonical psi 1 = 1 := by
  unfold canonical
  have h0 : (0 : Rat)*(1-0)=0 := by grind
  have h1 : (1 : Rat)*(1-1)=0 := by grind
  rw [h0,h1,h]
  grind

-- From an inverse H of a canonical U, the reconstructed G=2H-id has
-- R(x)=U(1-H(x)); this is the exact conjugacy giving involutivity.
theorem canonical_conjugacy (psi H : Rat → Rat) (x : Rat)
    (h : canonical psi (H x) = x) :
    reflect (fun y => 2*H y-y) x = canonical psi (1-H x) := by
  rw [canonical_symmetry, h]
  unfold reflect
  grind

theorem canonical_involutive (psi H : Rat → Rat)
    (hU : ∀ t, InUnit t → InUnit (canonical psi t))
    (hH : ∀ x, InUnit x → InUnit (H x))
    (hUH : ∀ x, InUnit x → canonical psi (H x) = x)
    (hHU : ∀ t, InUnit t → H (canonical psi t) = t)
    (x : Rat) (hx : InUnit x) :
    reflect (fun y => 2*H y-y) (reflect (fun y => 2*H y-y) x) = x := by
  have ht := hH x hx
  have hc : InUnit (1-H x) := complement_unit (H x) ht
  have hr := canonical_conjugacy psi H x (hUH x hx)
  have hy : InUnit (reflect (fun y => 2*H y-y) x) := by
    rw [hr]
    exact hU _ hc
  rw [canonical_conjugacy psi H _ (hUH _ hy), hr, hHU _ hc]
  have h : 1-(1-H x)=H x := by grind
  rw [h,hUH x hx]

theorem graph_parameter_coordinate (x y : Rat) :
    ((1+x-y)/2)*(1-(1+x-y)/2) = (1-(x-y)^2)/4 := by grind

theorem graph_parameter_difference (psi : Rat → Rat) (t : Rat) :
    canonical psi t - canonical psi (1-t) = 2*t-1 := by
  rw [canonical_symmetry]
  grind

theorem graph_parameter_sum (psi : Rat → Rat) (t : Rat) :
    canonical psi t + canonical psi (1-t) = 1+2*psi (t*(1-t)) := by
  rw [canonical_symmetry]
  unfold canonical
  grind

theorem graph_parameter_sound (psi : Rat → Rat) (t : Rat) :
    graphResidual psi (canonical psi t) (canonical psi (1-t)) = 0 := by
  unfold graphResidual
  rw [graph_parameter_sum,graph_parameter_difference]
  have h : (1-(2*t-1)^2)/4 = t*(1-t) := by grind
  rw [h]
  grind

theorem graph_parameter_complete (psi : Rat → Rat) (x y : Rat)
    (h : graphResidual psi x y = 0) :
    x = canonical psi ((1+x-y)/2) ∧
    y = canonical psi (1-(1+x-y)/2) := by
  unfold graphResidual at h
  unfold canonical
  rw [graph_parameter_coordinate, ← quadratic_coordinate_symmetric]
  grind

theorem graph_iff_param (psi : Rat → Rat) (x y : Rat) :
    graphResidual psi x y = 0 ↔
    ∃ t : Rat, x = canonical psi t ∧ y = canonical psi (1-t) := by
  constructor
  · intro h
    exact ⟨(1+x-y)/2, graph_parameter_complete psi x y h⟩
  · rintro ⟨t, rfl,rfl⟩
    exact graph_parameter_sound psi t

theorem graph_parameter_unit (x y : Rat) (hx : InUnit x) (hy : InUnit y) :
    InUnit ((1+x-y)/2) := by
  unfold InUnit at *
  grind

theorem graph_iff_param_unit (psi : Rat → Rat) (x y : Rat)
    (hx : InUnit x) (hy : InUnit y) : graphResidual psi x y = 0 ↔
    ∃ t : Rat, InUnit t ∧ x = canonical psi t ∧ y = canonical psi (1-t) := by
  constructor
  · intro h
    exact ⟨(1+x-y)/2,graph_parameter_unit x y hx hy,graph_parameter_complete psi x y h⟩
  · rintro ⟨t,_,rfl,rfl⟩
    exact graph_parameter_sound psi t

-- Uniqueness of the parameter and graph value, conditional on injectivity of U.
theorem graph_unique (psi : Rat → Rat)
    (hinj : ∀ s t, InUnit s → InUnit t → canonical psi s = canonical psi t → s=t)
    (x y z : Rat) (hx : InUnit x) (hy : InUnit y) (hz : InUnit z)
    (hxy : graphResidual psi x y = 0) (hxz : graphResidual psi x z = 0) : y=z := by
  obtain ⟨s,hs,hxs,hys⟩ := (graph_iff_param_unit psi x y hx hy).1 hxy
  obtain ⟨t,ht,hxt,hzt⟩ := (graph_iff_param_unit psi x z hx hz).1 hxz
  have hst := hinj s t hs ht (hxs.symm.trans hxt)
  rw [hys,hzt,hst]

-- Least linear coefficient p1 and the canonical linear parameter c.
theorem linear_parameter (p : Rat) (hp : 0 ≤ p) :
    (1-(1-p)/(1+p))/(1+(1-p)/(1+p)) = p := by
  have h : 1+p ≠ 0 := by grind
  grind

theorem linear_parameter_range (p : Rat) (hp : InUnit p) :
    InUnit ((1-p)/(1+p)) := by
  unfold InUnit at *
  have hp0 : 0 < 1+p := by grind
  have hi : 0 < (1+p)⁻¹ := Rat.inv_pos.mpr hp0
  have h0 : 0 ≤ 1-p := by grind
  have hi0 : 0 ≤ (1+p)⁻¹ := by grind
  have hn := Rat.mul_nonneg h0 hi0
  have hle : 1-p ≤ 1+p := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hle hi0
  rw [Rat.mul_inv_cancel _ (by grind : (1+p) ≠ 0)] at hmul
  exact ⟨hn,hmul⟩

#print axioms complement_unit
#print axioms midpoint_unit
#print axioms involution_iff_midpoint
#print axioms inverse_displacement_symmetry
#print axioms canonical_symmetry
#print axioms canonical_endpoints
#print axioms canonical_conjugacy
#print axioms canonical_involutive
#print axioms graph_parameter_coordinate
#print axioms graph_parameter_difference
#print axioms graph_parameter_sum
#print axioms graph_parameter_sound
#print axioms graph_parameter_complete
#print axioms graph_iff_param
#print axioms graph_parameter_unit
#print axioms graph_iff_param_unit
#print axioms graph_unique
#print axioms linear_parameter
#print axioms linear_parameter_range
end MinimaxQ1Agent114
