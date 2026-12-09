import Std

namespace UniversalAnchor63
open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R]

-- Coefficient lists are in increasing order.
def ev : List R → R → R
  | [], _ => 0
  | c :: cs, u => c + u * ev cs u

def dd : List R → R → R → R
  | [], _, _ => 0
  | _ :: cs, u, v => ev cs u + v * dd cs u v

def ddd : List R → R → R → R → R
  | [], _, _, _ => 0
  | _ :: cs, u, v, w => dd cs u v + w * ddd cs u v w

-- Coefficients of T ↦ Δf(x,T), including a harmless terminal zero.
def anchored : List R → R → List R
  | [], _ => []
  | _ :: cs, x => ev cs x :: anchored cs x

theorem anchored_eval (f : List R) (x u : R) :
    ev (anchored f x) u = dd f x u := by
  induction f with
  | nil => rfl
  | cons c cs ih => simp [anchored, ev, dd, ih]

theorem anchored_dd (f : List R) (x u v : R) :
    dd (anchored f x) u v = ddd f x u v := by
  induction f with
  | nil => rfl
  | cons c cs ih => simp [anchored, dd, ddd, anchored_eval, ih]

theorem dd_factor (f : List R) (u v : R) :
    (v-u) * dd f u v = ev f v - ev f u := by
  induction f with
  | nil => simp [dd, ev]; grind
  | cons c cs ih =>
    simp only [dd, ev]
    calc
      _ = (v-u)*ev cs u+v*((v-u)*dd cs u v) := by grind
      _ = _ := by rw [ih]; grind

theorem ddd_left (f : List R) (u v w : R) :
    (v-u)*ddd f u v w = dd f v w - dd f u w := by
  induction f with
  | nil => simp [ddd,dd]; grind
  | cons c cs ih =>
    simp only [ddd,dd]
    calc
      _ = (v-u)*dd cs u v+w*((v-u)*ddd cs u v w) := by grind
      _ = _ := by rw [dd_factor,ih]; grind

-- Exact factors after an independent-side anchor is chosen.
theorem anchor_vertex (f : List R) (x a : R) (hx : ev f x = 0) :
    ev f (x+a) = a * ev (anchored f x) (x+a) := by
  rw [anchored_eval]
  have h := dd_factor f x (x+a)
  grind

theorem anchor_edge (f : List R) (x a b : R) (hxb : dd f x b = 0) :
    dd f (x+a) b = a * dd (anchored f x) (x+a) b := by
  rw [anchored_dd]
  have h := ddd_left f x (x+a) b
  grind

-- In the 1-subdivision degree maximization, a connected selected
-- edge component of k>=4 vertices cannot improve on F=empty at r>=3.
theorem large_component_gain (r k e P : Int)
    (hr : 3 ≤ r) (hk : 4 ≤ k) (hP : 0 ≤ P)
    (hdeg : 2*e ≤ r*k + P) : e ≤ (r-1)*(k-1)+P := by
  have h0 : 0 ≤ (r-2)*(k-4) := Int.mul_nonneg (by omega) (by omega)
  have h1 : (r-2)*(k-4) = (r-2)*k-4*(r-2) := by grind
  have h2 : (r-1)*(k-1) = r*k-r-k+1 := by grind
  have h3 : (r-2)*k = r*k-2*k := by grind
  omega

theorem small_component_gain (r k e P : Int)
    (hr : 3 ≤ r) (hk : k = 2 ∨ k = 3) (hP : 0 ≤ P)
    (h2 : k = 2 → e ≤ 1) (h3 : k = 3 → e ≤ 3) :
    e ≤ (r-1)*(k-1)+P := by
  rcases hk with h | h <;> subst k <;> simp at * <;> grind

-- If Δ<=r-1, the first nonempty edge set contributes deficit >=r-2.
theorem large_component_deficit (r k e : Int)
    (hr : 3 ≤ r) (hk : 4 ≤ k) (hdeg : 2*e ≤ (r-1)*k) :
    r-2 ≤ (r-1)*(k-1)-e := by
  have h0 : 0 ≤ (r-1)*(k-4) := Int.mul_nonneg (by omega) (by omega)
  have h1 : (r-1)*(k-4) = (r-1)*k-4*(r-1) := by grind
  have h2 : (r-1)*(k-1) = (r-1)*k-(r-1) := by grind
  omega

theorem small_component_deficit (r k e : Int)
    (hr : 3 ≤ r) (hk : k = 2 ∨ k = 3)
    (h2 : k = 2 → e ≤ 1) (h3 : k = 3 → e ≤ 3) :
    r-2 ≤ (r-1)*(k-1)-e := by
  rcases hk with h | h <;> subst k <;> simp at * <;> grind

-- For r=2 a positive gain forces P=0 and an entire degree-two cycle.
theorem quadratic_gain (k e P : Int) (hP : 0 ≤ P)
    (hdeg : 2*e ≤ 2*k+P) : e-(k-1)-P ≤ 1 := by omega

theorem quadratic_positive_gain (k e P : Int) (hP : 0 ≤ P)
    (hdeg : 2*e ≤ 2*k+P) (hpos : 0 < e-(k-1)-P) :
    P = 0 ∧ e = k := by omega

-- The degree shift from the untruncated (r+1)-polynomial graph ring to
-- the r-polynomial full-support cone term is exactly rank(F).
theorem full_support_shift (r e v a k : Int) :
    v+e + (r-3)*e + a+(r-1)*k - ((r-2)*e+a+r*k) = v-k := by grind

-- The D summand degree expressed as a signed vertex sum.
theorem D_degree_identity (r u E0 E1 E2 a k : Int) :
    u+r*E0+(r-1)*E1+(r-2)*E2+a+(r-1)*k =
    r*(E0+E1+E2)+(r*u-E1-2*E2)+a-(r-1)*(u-k) := by grind

#print axioms anchored_eval
#print axioms anchored_dd
#print axioms anchor_vertex
#print axioms anchor_edge
#print axioms large_component_gain
#print axioms small_component_gain
#print axioms large_component_deficit
#print axioms small_component_deficit
#print axioms quadratic_gain
#print axioms quadratic_positive_gain
#print axioms full_support_shift
#print axioms D_degree_identity
end UniversalAnchor63
