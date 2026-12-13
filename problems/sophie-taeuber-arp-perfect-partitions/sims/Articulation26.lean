import Std

namespace RoldanArticulation26

-- Adjacent touched sides x=n, x+y=n force the corner (n,0)
-- to satisfy the two remaining y support inequalities.
theorem adjacent_corner (_n ay by_ y1 y2 : Int)
    (hy1 : ay <= y1) (hy1' : y1 <= 0)
    (hy2 : 0 <= y2) (hy2' : y2 <= by_) :
    ay <= 0 ∧ 0 <= by_ := by omega

-- Triangle through three alternating outer sides; unit-triangle area.
def T (n a b c : Int) : Int :=
    (-2*n+a)*(-n-a)-(n-b-a)*(c-n+a)

theorem alternate_triangle_identity (n a b c : Int) :
    n*(T n a b c-2*n*n)=(n-a)*(n-b)*(n-c)+a*b*c := by
  simp [T]; grind

theorem alternate_triangle_lower (n a b c : Int)
    (hn : 0 < n) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c)
    (ha' : a <= n) (hb' : b <= n) (hc' : c <= n) :
    2*n*n <= T n a b c := by
  have h1 := Int.mul_nonneg (Int.mul_nonneg (by omega : 0 <= n-a) (by omega : 0 <= n-b)) (by omega : 0 <= n-c)
  have h2 := Int.mul_nonneg (Int.mul_nonneg ha hb) hc
  have h3 := alternate_triangle_identity n a b c
  by_cases h : 2*n*n <= T n a b c
  · exact h
  · have h4 := Int.mul_neg_of_pos_of_neg hn (by omega : T n a b c-2*n*n < 0)
    omega

-- Cap geometry and exact integer gap between two distinct centered caps.
def C (n u : Int) : Int := 3*n*n-4*n*u+u*u

theorem cap_diff (n u v : Int) :
    C n u-C n v=(v-u)*(4*n-u-v) := by simp [C]; grind

theorem cap_spacing (n u v : Int)
    (_hn : 0 <= n) (hu : 0 <= u) (hv : v <= n) (huv : u < v) :
    2*n <= C n u-C n v := by
  have h1 : 1 <= v-u := by omega
  have h2 : 2*n <= 4*n-u-v := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= 4*n-u-v)
  have h4 : 1*(4*n-u-v)=4*n-u-v := by omega
  have h5 := cap_diff n u v
  omega

theorem central_cap_missing (n u : Int)
    (_hn : 0 <= n) (hu : 1 <= u) (hun : u <= n) :
    3*n <= 3*n*n-C n u := by
  have h1 : 3*n <= 4*n-u := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right hu (by omega : 0 <= 4*n-u)
  have h3 : 3*n*n-C n u=u*(4*n-u) := by simp [C]; grind
  omega

-- A full symmetric centered band and a band touching the center.
theorem centered_band (n t : Int) :
    6*n*n-2*C n t=8*n*t-2*t*t := by simp [C]; grind

theorem half_band (n t : Int) :
    6*n*n-C n 0-C n t=4*n*t-t*t := by simp [C]; grind

-- End clip triangles subtract a^2+b^2 from a one-sided full band.
theorem clipped_band (z w a b : Int) :
    w*(2*z-w)-a*a-b*b = z*z-(z-w)*(z-w)-a*a-b*b := by grind

-- A top or bottom notch attached to a side of width v adds a triangle
-- and a parallelogram of aggregate area g^2+2gv.
theorem attached_gap (v g : Int) :
    v*v+g*g+2*g*v=(v+g)*(v+g) := by grind

-- Integer residual j=0 in the virtual-band near-square identity forces
-- the square width to be controlled by the population times the defect.
theorem critical_gate (w r D B : Int)
    (hB : B <= 7*r*D) (he : 9*w*w=6*B) :
    3*w*w <= 14*r*D := by
  have h1 : 7*r*D = 7*(r*D) := by grind
  have h2 : 14*r*D = 14*(r*D) := by grind
  have h3 : 9*w*w = 9*(w*w) := by grind
  have h4 : 3*w*w = 3*(w*w) := by grind
  omega

#print axioms adjacent_corner
#print axioms alternate_triangle_identity
#print axioms alternate_triangle_lower
#print axioms cap_diff
#print axioms cap_spacing
#print axioms central_cap_missing
#print axioms centered_band
#print axioms half_band
#print axioms clipped_band
#print axioms attached_gap
#print axioms critical_gate
end RoldanArticulation26
