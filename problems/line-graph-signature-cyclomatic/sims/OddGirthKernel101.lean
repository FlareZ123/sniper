import Std

namespace LineGraphOddGirth101

-- The denominator of the spectral minorant is 192.
def p (x : Rat) : Rat := x^5 - 14*x^3 + 12*x^2 + 13*x - 12

theorem factor_p (x : Rat) :
    p x = (x-1)^2 * (x+1) * (x-3) * (x+4) := by
  unfold p
  grind

theorem factor_complement (x : Rat) :
    192-p x = (x+3)*(32+(x+3)*((-x-1)^3+9*(-x-1)^2+28*(-x-1)+32)) := by
  unfold p
  grind

theorem p_nonpos (x : Rat) (hl : -1 <= x) (hu : x <= 3) : p x <= 0 := by
  have h1 : 0 <= (x-1)^2 := by
    rcases (Rat.le_total (a := 1) (b := x)) with h | h
    · exact Rat.pow_nonneg (by grind) 
    · have h' : 0 <= 1-x := by grind
      have h'' : 0 <= (1-x)^2 := Rat.pow_nonneg h'
      grind
  have h2 : 0 <= x+1 := by grind
  have h3 : 0 <= 3-x := by grind
  have h4 : 0 <= x+4 := by grind
  have hp := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg h1 h2) h3) h4
  have hf := factor_p x
  grind

theorem p_le_192 (x : Rat) (hl : -3 <= x) (hu : x <= -1) : p x <= 192 := by
  have hy : 0 <= x+3 := by grind
  have hz : 0 <= -x-1 := by grind
  have h2 : 0 <= (-x-1)^2 := Rat.pow_nonneg hz
  have h3 : 0 <= (-x-1)^3 := Rat.pow_nonneg hz
  have h9 := Rat.mul_nonneg (a := 9) (by decide : (0:Rat) <= 9) h2
  have h28 := Rat.mul_nonneg (a := 28) (by decide : (0:Rat) <= 28) hz
  have hpoly : 0 <= (-x-1)^3+9*(-x-1)^2+28*(-x-1)+32 := by grind
  have hprod := Rat.mul_nonneg hy hpoly
  have hinner : 0 <= 32+(x+3)*((-x-1)^3+9*(-x-1)^2+28*(-x-1)+32) := by grind
  have hout := Rat.mul_nonneg hy hinner
  have hf := factor_complement x
  grind

def negBelow (x : Rat) : Rat := if x < -1 then 1 else 0

theorem spectral_minorant (x : Rat) (hl : -3 <= x) (hu : x <= 3) :
    p x <= 192 * negBelow x := by
  unfold negBelow
  split
  · rename_i h
    have hb : x <= -1 := by grind
    have hp := p_le_192 x hl hb
    grind
  · rename_i h
    have hb : -1 <= x := by grind
    have hp := p_nonpos x hb hu
    grind

-- Exact finite sum aggregation. Real extension of the pointwise certificate
-- follows by density/continuity; the spectral theorem is not imported.
def moment (j : Nat) (xs : List Rat) : Rat := (xs.map (fun x => x^j)).sum

theorem sum_minorant (xs : List Rat)
    (h : ∀ x ∈ xs, -3 <= x ∧ x <= 3) :
    (xs.map p).sum <= 192 * (xs.map negBelow).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp := spectral_minorant x hx.1 hx.2
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_polynomial (xs : List Rat) :
    (xs.map p).sum = moment 5 xs - 14*moment 3 xs + 12*moment 2 xs +
      13*moment 1 xs - 12* (xs.length : Rat) := by
  induction xs with
  | nil => simp [moment]; grind
  | cons x xs ih =>
    simp only [moment, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [ih]
    rw [show p x = x^5 - 14*x^3 + 12*x^2 + 13*x - 12 from rfl]
    grind

theorem moment_bound (xs : List Rat)
    (h : ∀ x ∈ xs, -3 <= x ∧ x <= 3)
    (h1 : moment 1 xs = 0) (h3 : moment 3 xs = 0) (h5 : moment 5 xs = 0) :
    moment 2 xs - (xs.length : Rat) <= 16*(xs.map negBelow).sum := by
  have hp := sum_minorant xs h
  rw [sum_polynomial, h1, h3, h5] at hp
  grind

-- Graph-to-inertia interface: N unmarked, unaffected vertices, kU marked
-- unaffected vertices, kV other marks, r independent singular constraints.
-- v vertices removed by the singular constraints; d their boundary deficit.
theorem singular_extension (b v r d kU kV : Nat) (sU sW : Int)
    (_hv : v <= b) (_hr : r <= v) (hvr : v <= 2*r)
    (hd : d + 2*r <= 3*v)
    (hU : 8*sU <= 6*((b: Int)-v) + d + 5*kU)
    (hW : sW <= sU + ((v: Int)-r)) :
    2*(b: Int)+3*kU+8*kV <= 8*((b: Int)+kU+kV-sW) := by
  omega

-- General quantitative variant: signed fifth-minus-third trace correction.
theorem singular_trace_extension (b v r d kU kV : Nat) (sU sW q : Int)
    (_hv : v <= b) (_hr : r <= v) (hvr : v <= 2*r)
    (hd : d + 2*r <= 3*v)
    (hU : 96*sU + q <= 72*((b: Int)-v) + 12*d + 60*kU)
    (hW : sW <= sU + ((v: Int)-r)) :
    24*(b: Int)+36*kU+96*kV+q <= 96*((b: Int)+kU+kV-sW) := by
  omega

-- Induced-matching proof, using exact combinatorial and inertia interfaces.
-- ell = matching size, r = nonzero boundary rows, z = zero boundary rows.
-- The graph count is 3*n <= 2*ell+6*(r+z)+d, and n<=6*ell.
-- Isotropic extension yields 4*D >= 4*ell+2*z+r.
theorem induced_matching_defect (n ell r z d D : Nat)
    (hn : n <= 6*ell)
    (hc : 3*n <= 2*ell+6*(r+z)+d)
    (hD : 4*ell+2*z+r <= 4*D) :
    3*n <= 12*D+d := by
  by_cases h : 2*ell <= r <;> omega

-- The rank and independent-zero-row counts imply the isotropic bound.
theorem isotropic_count (ell r z t q D : Nat)
    (ht : z <= 2*t) (hq : r <= 4*q)
    (hD : ell+t+q <= D) :
    4*ell+2*z+r <= 4*D := by
  omega

-- Boundary count from the degree sums on matching endpoints U, boundary R,
-- and independent remainder W. f counts edges inside R.
theorem boundary_count (ell r w e f g dU dR dW : Nat)
    (hU : 2*ell+e+dU = 6*ell)
    (hR : e+2*f+g+dR = 3*r)
    (hW : g+dW = 3*w) :
    3*(2*ell+r+w) <= 2*ell+6*r+dU+dR+dW := by
  omega

-- Marked-vertex deletion costs at most three incident edges per mark.
theorem marked_defect (m mU n k : Nat) (sU s : Int)
    (hm : m <= mU+3*k)
    (hU : (mU:Int) <= 6*((n:Int)-k-sU))
    (hS : s <= sU+k) :
    (m:Int)+3*k <= 6*((n:Int)+k-s) := by
  omega

-- All simple cubic kernels, including arbitrary singular equal/opposite edges.
-- mU = regular edges with both endpoints outside singular support.
-- The degree identity is 2*mU+d=3*(b-v), with boundary d.
theorem all_simple_cubic (b v r d mU kU kV : Nat) (sU sW : Int)
    (hv : v <= b) (hvr : v <= 2*r)
    (hd : d+2*r <= 3*v)
    (hm : 2*mU+d+3*v = 3*b)
    (hU : (mU:Int)+3*kU <= 6*((b:Int)-v+kU-sU))
    (hW : sW <= sU+((v:Int)-r)) :
    3*(b:Int)+2*r+6*kU+12*kV <= 12*((b:Int)+kU+kV-sW) := by
  omega

-- Local bilinear check for an unweighted edge difference with sign s.
theorem edge_difference_zero (s : Rat) (h : s*s=1) :
    1-2*s*s+s*s=0 := by grind

-- A zero boundary row of a signed edge is precisely a balanced triangle
-- (when it sees both endpoints): the two exterior signs satisfy b=s*a.
theorem balanced_triangle (s a b : Rat) (hs : s*s=1) (ha : a*a=1)
    (h : a-s*b=0) : s*a*b=1 := by grind

#print axioms factor_p
#print axioms factor_complement
#print axioms spectral_minorant
#print axioms moment_bound
#print axioms singular_extension
#print axioms singular_trace_extension
#print axioms induced_matching_defect
#print axioms isotropic_count
#print axioms boundary_count
#print axioms marked_defect
#print axioms all_simple_cubic
#print axioms edge_difference_zero
#print axioms balanced_triangle
end LineGraphOddGirth101
