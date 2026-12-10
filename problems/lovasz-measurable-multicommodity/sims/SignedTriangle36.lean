import Std

namespace SignedTriangle36

/-- Signed directed triangle costs; positivity and symmetry are not assumed. -/
def Triangle {V : Type} (d : V → V → Rat) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y z, d x z ≤ d x y + d y z)

def potential {V : Type} (g : V → Rat) (x y : V) : Rat := g x - g y

theorem potential_triangle {V : Type} (g : V → Rat) : Triangle (potential g) := by
  refine ⟨?_, ?_⟩
  · intro x; unfold potential; grind
  · intro x y z; unfold potential; grind

theorem max_triangle {V : Type} {a b : V → V → Rat}
    (ha : Triangle a) (hb : Triangle b) : Triangle (fun x y => max (a x y) (b x y)) := by
  refine ⟨?_, ?_⟩
  · intro x; dsimp; rw [ha.1 x, hb.1 x]; grind
  · intro x y z; have h1 := ha.2 x y z; have h2 := hb.2 x y z; grind

def finitePotential {V : Type} (g : V → Rat) (gs : List (V → Rat)) (x y : V) : Rat :=
  gs.foldr (fun f acc => max (potential f x y) acc) (potential g x y)

theorem finitePotential_triangle {V : Type} (g : V → Rat) (gs : List (V → Rat)) :
    Triangle (finitePotential g gs) := by
  induction gs with
  | nil => exact potential_triangle g
  | cons f fs ih => exact max_triangle (potential_triangle f) ih

theorem reverse_nonneg {V : Type} {d : V → V → Rat} (h : Triangle d) (x y : V) :
    0 ≤ d x y + d y x := by
  have ht := h.2 x y x
  rw [h.1 x] at ht
  exact ht

theorem reverse_cap {V : Type} {d w : V → V → Rat} (h : Triangle d)
    (hc : ∀ x y, d x y ≤ w x y) (x y : V) : -w y x ≤ d x y := by
  have h1 := reverse_nonneg h x y
  have h2 := hc y x
  grind

theorem symmetric_cap {V : Type} {d w : V → V → Rat} (h : Triangle d)
    (hc : ∀ x y, d x y ≤ w x y) (hs : ∀ x y, w x y = w y x) (x y : V) :
    -w x y ≤ d x y ∧ d x y ≤ w x y := by
  have h1 := reverse_cap h hc x y
  rw [← hs x y] at h1
  exact ⟨h1,hc x y⟩

theorem scale_triangle {V : Type} {d : V → V → Rat} (h : Triangle d)
    (r : Rat) (hr : 0 ≤ r) : Triangle (fun x y => r*d x y) := by
  refine ⟨?_, ?_⟩
  · intro x; dsimp; rw [h.1 x]; grind
  · intro x y z
    have ht := Rat.mul_le_mul_of_nonneg_left (h.2 x y z) hr
    rw [Rat.mul_add] at ht
    exact ht

theorem add_triangle {V : Type} {a b : V → V → Rat} (ha : Triangle a) (hb : Triangle b) :
    Triangle (fun x y => a x y+b x y) := by
  refine ⟨?_, ?_⟩
  · intro x; dsimp; rw [ha.1 x,hb.1 x]; grind
  · intro x y z; have h1 := ha.2 x y z; have h2 := hb.2 x y z; grind

theorem convex_triangle {V : Type} {a b : V → V → Rat} (ha : Triangle a) (hb : Triangle b)
    (t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Triangle (fun x y => t*a x y+(1-t)*b x y) := by
  exact add_triangle (scale_triangle ha t ht0) (scale_triangle hb (1-t) (by grind))

theorem gauge_triangle {V : Type} {d : V → V → Rat} (hd : Triangle d) (h : V → Rat) :
    Triangle (fun x y => d x y + h x - h y) := by
  refine ⟨?_, ?_⟩
  · intro x; dsimp; rw [hd.1 x]; grind
  · intro x y z; have ht := hd.2 x y z; grind

theorem basepoint_gauge_nonneg {V : Type} {d : V → V → Rat} (hd : Triangle d) (o x y : V) :
    0 ≤ d x y + d o x - d o y := by
  have ht := hd.2 o x y
  grind

/-- Signed triangle makes the supremum of the positive costs dominate absolute costs. -/
theorem upper_is_twosided {V : Type} {d : V → V → Rat} (hd : Triangle d)
    (R : Rat) (hr : ∀ x y, d x y ≤ R) (x y : V) : -R ≤ d x y ∧ d x y ≤ R := by
  exact ⟨reverse_cap hd (w := fun _ _ => R) hr x y,hr x y⟩

/-- The dual capacity correction for asymmetric weights. -/
theorem clipped_cap (a w : Rat) (ha : a ≤ w) (hw : 0 ≤ w) :
    a ≤ max a (-w) ∧ -w ≤ max a (-w) ∧ max a (-w) ≤ w := by grind

/-- Add nonnegative load: cost of excess cancels any benefit from a <= w. -/
theorem support_add (a w p e : Rat) (ha : a ≤ w) (hp : 0 ≤ p) (he : 0 ≤ e) :
    a*(p+e)-w*e ≤ max a (-w)*p := by
  have h1 : a*p ≤ max a (-w)*p := Rat.mul_le_mul_of_nonneg_right (by grind) hp
  have h2 : a*e ≤ w*e := Rat.mul_le_mul_of_nonneg_right ha he
  rw [Rat.mul_add]
  grind

/-- Remove nonnegative load: the best possible capacity term is max(a,-w). -/
theorem support_remove (a w p e : Rat) (he : 0 ≤ e) (hep : e ≤ p) :
    a*(p-e)-w*e ≤ max a (-w)*p := by
  have h1 : a*(p-e) ≤ max a (-w)*(p-e) :=
    Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
  have h2 : (-w)*e ≤ max a (-w)*e := Rat.mul_le_mul_of_nonneg_right (by grind) he
  have h3 : max a (-w)*(p-e) + max a (-w)*e = max a (-w)*p := by
    rw [← Rat.mul_add]; grind
  have h4 : (-w)*e = -(w*e) := by grind
  grind

/-- Choosing either all capacity or zero attains the pointwise support bound. -/
theorem support_exact (a w p : Rat) (hp : 0 ≤ p) :
    max (a*p) ((-w)*p) = max a (-w)*p := by
  by_cases h : a ≤ -w
  · have hm := Rat.mul_le_mul_of_nonneg_right h hp
    grind
  · have hh : -w ≤ a := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hh hp
    grind

theorem clip_convex (a b c t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    max (t*a+(1-t)*b) c ≤ t*max a c+(1-t)*max b c := by
  have h2 : 0 ≤ 1-t := by grind
  have h3 : t*a ≤ t*max a c := Rat.mul_le_mul_of_nonneg_left (by grind) ht0
  have h4 : (1-t)*b ≤ (1-t)*max b c := Rat.mul_le_mul_of_nonneg_left (by grind) h2
  have h5 : t*c ≤ t*max a c := Rat.mul_le_mul_of_nonneg_left (by grind) ht0
  have h6 : (1-t)*c ≤ (1-t)*max b c := Rat.mul_le_mul_of_nonneg_left (by grind) h2
  have h7 : t*c+(1-t)*c = c := by rw [← Rat.add_mul]; grind
  grind

theorem clip_regularization (a w e : Rat) (he : 0 ≤ e) :
    max a (-w) ≤ max a (-(w+e))+e := by grind

/-- The derivative-at-zero overload bound: no analytic limit is asserted. -/
theorem penalty_overload_bound (C C0 O D lam : Rat) (hl : 0 < lam)
    (hc : C0 ≤ C) (h : C+lam*O ≤ C0+lam*D) : O ≤ D := by
  have hm : lam*O ≤ lam*D := by grind
  rw [Rat.mul_comm lam O, Rat.mul_comm lam D] at hm
  exact Rat.le_of_mul_le_mul_right hm hl

/-- Exact support of scalar affine penalty at a minimizing point gives a supergradient. -/
theorem penalty_supergradient (C O s t Fs Ft : Rat)
    (hs : Fs = C+s*O) (ht : Ft ≤ C+t*O) : Ft ≤ Fs+(t-s)*O := by
  have h : (t-s)*O = t*O-s*O := by grind
  rw [h]
  grind

/-- Signed triangle is enough for the finite-path endpoint bound. -/
def pathCost {V : Type} (d : V → V → Rat) (x : V) : List V → Rat
  | [] => 0
  | y :: ys => d x y+pathCost d y ys

def endpoint {V : Type} (x : V) : List V → V
  | [] => x
  | y :: ys => endpoint y ys

theorem path_bound {V : Type} {d : V → V → Rat} (h : Triangle d) (x : V) (ys : List V) :
    d x (endpoint x ys) ≤ pathCost d x ys := by
  induction ys generalizing x with
  | nil => simp [endpoint,pathCost,h.1 x]
  | cons y ys ih =>
    have ht := h.2 x y (endpoint y ys)
    have hp := ih y
    simp only [endpoint,pathCost]; grind

#print axioms potential_triangle
#print axioms max_triangle
#print axioms finitePotential_triangle
#print axioms reverse_nonneg
#print axioms reverse_cap
#print axioms symmetric_cap
#print axioms scale_triangle
#print axioms add_triangle
#print axioms convex_triangle
#print axioms gauge_triangle
#print axioms basepoint_gauge_nonneg
#print axioms upper_is_twosided
#print axioms clipped_cap
#print axioms support_add
#print axioms support_remove
#print axioms support_exact
#print axioms clip_convex
#print axioms clip_regularization
#print axioms penalty_overload_bound
#print axioms penalty_supergradient
#print axioms path_bound
end SignedTriangle36
