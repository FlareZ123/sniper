import Std

namespace ConePartialTwoAgent63
open Lean.Grind
attribute [local instance] Semiring.natCast
variable {R : Type} [CommRing R]

-- Coefficient lists are in increasing order; no monicity is needed here.
def ev : List R → R → R
  | [], _ => 0
  | c :: cs, u => c + u * ev cs u

def dd : List R → R → R → R
  | [], _, _ => 0
  | _ :: cs, u, v => ev cs u + v * dd cs u v

def ddd : List R → R → R → R → R
  | [], _, _, _ => 0
  | _ :: cs, u, v, w => dd cs u v + w * ddd cs u v w

theorem dd_factor (f : List R) (u v : R) :
    (v-u) * dd f u v = ev f v - ev f u := by
  induction f with
  | nil => simp [dd, ev]; grind
  | cons c cs ih =>
    simp only [dd, ev]
    calc
      _ = (v-u)*ev cs u+v*((v-u)*dd cs u v) := by grind
      _ = _ := by rw [ih]; grind

theorem dd_alt (c : R) (cs : List R) (u v : R) :
    dd (c::cs) u v = ev cs v + u*dd cs u v := by
  have h := dd_factor cs u v
  simp only [dd]
  grind

theorem dd_symm (f : List R) (u v : R) : dd f u v = dd f v u := by
  induction f with
  | nil => rfl
  | cons c cs ih =>
    rw [dd_alt c cs u v, ih]
    rfl

theorem ddd_right (f : List R) (u v w : R) :
    (w-v)*ddd f u v w = dd f u w - dd f u v := by
  induction f with
  | nil => simp [ddd,dd]; grind
  | cons c cs ih =>
    simp only [ddd,dd]
    calc
      _ = (w-v)*dd cs u v+w*((w-v)*ddd cs u v w) := by grind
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

-- The entire second-edge relation is stable under the middle variable.
theorem path_eigen (f : List R) (u v w : R)
    (hu : ev f u=0) (hv : ev f v=0) (huw : dd f u w=0) :
    w*((v-u)*ddd f u v w) = v*((v-u)*ddd f u v w) := by
  have h1 := ddd_right f u v w
  have h2 := dd_factor f u v
  calc
    _ = v*((v-u)*ddd f u v w)+(v-u)*((w-v)*ddd f u v w) := by grind
    _ = _ := by rw [h1]; grind

-- Generic support separation.  If p = p0 + X*q, the original edge
-- divided difference of X*p is p(a)+p(b)-p0+ab*dd(q,a,b).
theorem support_edge (p0 : R) (q : List R) (a b : R) :
    dd (0::p0::q) a b = ev (p0::q) a + ev (p0::q) b - p0 + a*b*dd q a b := by
  rw [dd]
  rw [dd_alt p0 q a b]
  simp only [ev]
  grind

-- The crucial hub-top annihilation: the lower-order edge equation
-- p0*dd(p,a,b)=0 follows from the literal spoke and rim equations.
theorem top_relation (p0 : R) (q : List R) (a b : R)
    (hp : ev (p0::q) a=0)
    (he : a*b*dd q a b=p0) :
    p0*dd (p0::q) a b=0 := by
  simp only [ev] at hp
  simp only [dd]
  calc
    _ = p0*ev q a + (a*b*dd q a b)*(b*dd q a b) := by rw [he]; grind
    _ = p0*ev q a + (a*ev q a)*0 + (a*b*dd q a b)*(b*dd q a b) := by grind
    _ = 0 := by
      -- Use p0*eval q a = ab*dd q * eval q a = -p0*b*dd q.
      have h : p0*ev q a = (a*ev q a)*(b*dd q a b) := by rw [← he]; grind
      rw [h,he]
      grind

#print axioms dd_factor
#print axioms dd_symm
#print axioms ddd_right
#print axioms ddd_left
#print axioms path_eigen
#print axioms support_edge
#print axioms top_relation
end ConePartialTwoAgent63
