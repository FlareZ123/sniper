import Std

namespace DualPolarPF3

def det3 (a b c d e f g h i : Int) : Int :=
  a*e*i + b*f*g + c*d*h - b*d*i - a*f*h - c*e*g

theorem minor3_strong (a b c d e f g h i : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hf : 0 ≤ f)
    (hg : 0 ≤ g) (hi : 0 ≤ i)
    (h1 : 2*b*d ≤ a*e) (h2 : 2*f*h ≤ e*i) (h3 : e*g ≤ d*h) :
    0 ≤ det3 a b c d e f g h i := by
  have p := Int.mul_le_mul_of_nonneg_right h1 hi
  have q := Int.mul_le_mul_of_nonneg_left h2 ha
  have r := Int.mul_le_mul_of_nonneg_left h3 hc
  have s := Int.mul_nonneg (Int.mul_nonneg hb hf) hg
  simp [det3]
  grind

theorem minor3_gap (a b c d e f g h i : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hf : 0 ≤ f)
    (hg : 0 ≤ g) (hi : 0 ≤ i)
    (h1 : 5*b*d ≤ 3*a*e) (h2 : 25*f*h ≤ 9*e*i)
    (h3 : e*g ≤ d*h) (hm : 0 ≤ a*e*i) :
    0 ≤ det3 a b c d e f g h i := by
  have p := Int.mul_le_mul_of_nonneg_right h1 hi
  have q := Int.mul_le_mul_of_nonneg_left h2 ha
  have r := Int.mul_le_mul_of_nonneg_left h3 hc
  have s := Int.mul_nonneg (Int.mul_nonneg hb hf) hg
  simp [det3]
  grind

def edge2 (q E : Int) := (E-1)^2*q + E*(q-1)
def edgeH (q E v : Int) : Int :=
  let a := E-1
  let g := 1+q*v
  let f2 := edge2 q E
  (q+1)*(q*q+q+1)*(a*a*g*g - 2*g + v)
    - 2*f2*g*v*(q*q+q+1)
    + (q*f2+E*(q*q-1))*v*(v-1)

theorem edgeH_22 (v : Int) : edgeH 2 2 v = -7*(v+3)*(2*v+1) := by
  simp [edgeH, edge2]; grind

theorem edgeH_32 (v : Int) : edgeH 3 2 v = -41*v*v-167*v-52 := by
  simp [edgeH, edge2]; grind

theorem edgeH_42 (v : Int) : edgeH 4 2 v = 35*(2*v*v-11*v-3) := by
  simp [edgeH, edge2]; grind

theorem edgeH_52 (v : Int) : edgeH 5 2 v = 733*v*v-733*v-186 := by
  simp [edgeH, edge2]; grind

theorem obstruction22 (v : Int) (hv : 1 ≤ v) : edgeH 2 2 v < 0 := by
  rw [edgeH_22]
  have hp := Int.mul_pos (a := v+3) (b := 2*v+1) (by omega) (by omega)
  grind

theorem obstruction32 (v : Int) (hv : 1 ≤ v) : edgeH 3 2 v < 0 := by
  rw [edgeH_32]
  have hp := Int.mul_nonneg (a := v) (b := v) (by omega) (by omega)
  grind

theorem edge42pos (v : Int) (hv : 21 ≤ v) : 0 < edgeH 4 2 v := by
  rw [edgeH_42]
  have hp := Int.mul_nonneg (a := v-21) (b := 2*v+31) (by omega) (by omega)
  grind

theorem edge42neg : edgeH 4 2 1 < 0 ∧ edgeH 4 2 5 < 0 := by decide

theorem edge52neg : edgeH 5 2 1 < 0 := by decide

theorem edge_curvature_identity (q E v : Int) :
    (E-1)^2*(1+q*v)*(q+1)-2*(q+1+edge2 q E*v) =
    ((E-1)^2-2)*(q+1)+(q-1)*(q*(E-1)^2-2*E)*v := by
  simp [edge2]; grind

theorem edge_curvature_E (q E v : Int) (hq : 2 ≤ q) (hE : 3 ≤ E) (hv : 1 ≤ v) :
    2*(q+1+edge2 q E*v) ≤ (E-1)^2*(1+q*v)*(q+1) := by
  have hsq := Int.mul_nonneg (a := E-3) (b := E+1) (by omega) (by omega)
  have h1 : 0 ≤ (E-1)^2-2 := by grind
  have h2a := Int.mul_nonneg (a := E-2) (b := E-3) (by omega) (by omega)
  have h2b := Int.mul_nonneg (a := q-2) (b := (E-1)^2) (by omega) (by grind)
  have h2 : 0 ≤ q*(E-1)^2-2*E := by grind
  have p := Int.mul_nonneg h1 (show 0 ≤ q+1 by omega)
  have r := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ q-1 by omega) h2) (show 0 ≤ v by omega)
  have eq := edge_curvature_identity q E v
  grind

theorem edge_curvature_q (q v : Int) (hq : 6 ≤ q) (hv : 1 ≤ v) :
    2*(q+1+edge2 q 2*v) ≤ (1+q*v)*(q+1) := by
  have p := Int.mul_nonneg (a := q-1) (b := q-4) (by omega) (by omega)
  have r := Int.mul_nonneg p (show 0 ≤ v-1 by omega)
  have s := Int.mul_nonneg (a := q-6) (b := q) (by omega) (by omega)
  simp [edge2] at *
  grind

theorem edge_curvature_52 (v : Int) (hv : 6 ≤ v) :
    2*(6+edge2 5 2*v) ≤ (1+5*v)*6 := by
  simp [edge2]; omega

theorem edge_curvature_42 (v : Int) (hv : 1 ≤ v) :
    5*(5+edge2 4 2*v) ≤ 3*(1+4*v)*5 := by
  simp [edge2]; omega

-- Exact constants used in the analytic interior estimates.
theorem constants :
    (2 : Int)*1440256 < 3108755 ∧
    (2 : Int)*5104000 < 12987481 ∧
    (2 : Int)*50400^2 < 72293^2 ∧
    (2 : Int)*10098 < 30355 ∧
    (2 : Int)*990432 < 2675101 ∧
    (2 : Int)*76^2 < 143^2 ∧
    (2 : Int)*60^2 < 91^2 := by decide

-- The q=2 normalized B recurrence needs two explicit polynomial inequalities.
-- These are the numerators after clearing positive denominators.
theorem bpoly_small (s t : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1/4)
    (ht : 0 ≤ t) (ht1 : t ≤ 1/2) :
    4*s*s*t*t - 12*s*s*t + 4*s*s + 2*s*t + 2*s - 1 ≤ 0 := by
  have p := Rat.mul_le_mul_of_nonneg_right hs1 hs
  have q := Rat.mul_le_mul_of_nonneg_left hs1 (show (0 : Rat) ≤ 1/4 by decide +kernel)
  have r := Rat.mul_le_mul_of_nonneg_right ht1 hs
  have u := Rat.mul_nonneg hs hs
  have w := Rat.mul_nonneg u ht
  have z := Rat.mul_le_mul_of_nonneg_left ht1 w
  grind

theorem bpoly_third (t : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1/8) :
    2304*t^4 - 3936*t^3 + 500*t^2 + 810*t - 207 < 0 := by
  have p := Rat.mul_nonneg ht ht
  have q := Rat.mul_nonneg p ht
  have t2a := Rat.mul_le_mul_of_nonneg_right ht1 ht
  have t2b := Rat.mul_le_mul_of_nonneg_left ht1 (show (0 : Rat) ≤ 1/8 by decide +kernel)
  have t2 : t*t ≤ 1/64 := by grind
  have t4a := Rat.mul_le_mul_of_nonneg_right t2 p
  have t4b := Rat.mul_le_mul_of_nonneg_left t2 (show (0 : Rat) ≤ 1/64 by decide +kernel)
  grind

#print axioms minor3_strong
#print axioms minor3_gap
#print axioms edgeH_22
#print axioms edgeH_32
#print axioms edgeH_42
#print axioms edgeH_52
#print axioms obstruction22
#print axioms obstruction32
#print axioms edge42pos
#print axioms edge42neg
#print axioms edge52neg
#print axioms edge_curvature_identity
#print axioms edge_curvature_E
#print axioms edge_curvature_q
#print axioms edge_curvature_52
#print axioms edge_curvature_42
#print axioms constants
#print axioms bpoly_small
#print axioms bpoly_third
end DualPolarPF3
