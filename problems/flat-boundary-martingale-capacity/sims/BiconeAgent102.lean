import Lean
import Std

namespace BiconeAgent102

def pos (x : Rat) : Rat := max x 0

def phi (p b x : Rat) : Rat := pos (p*x+b) + pos (p*x-b)

-- The elementary two-sided hinge identity driving the ordering argument.
theorem pos_cases (x : Rat) : pos x = if 0 <= x then x else 0 := by
  simp [pos, Rat.max_def]
  split <;> grind

theorem phi_identity (p b x : Rat) (hb : 0 <= b) :
    phi p b x = 2*pos (p*x) + pos (b - max (p*x) (-(p*x))) := by
  simp only [phi, pos_cases, Rat.max_def]
  split <;> split <;> split <;> split <;> grind

-- Cross-multiplied monotonicity on the positive half-axis; the
-- negative half-axis follows by replacing p with -p and x by -x.
theorem positive_order (p b x y : Rat) (hb : 0 <= b) (hx : 0 < x)
    (hxy : x <= y) : phi p b y * x <= phi p b x * y := by
  have hy : 0 < y := by grind
  have hby : 0 <= b*(y-x) := Rat.mul_nonneg hb (by grind)
  by_cases hp : 0 <= p
  · have hpx : 0 <= p*x := Rat.mul_nonneg hp (by grind)
    have hpy : 0 <= p*y := Rat.mul_nonneg hp (by grind)
    have hmon : 0 <= p*(y-x) := Rat.mul_nonneg hp (by grind)
    have hxplus : 0 <= p*x+b := by grind
    have hyplus : 0 <= p*y+b := by grind
    by_cases hxb : 0 <= p*x-b
    · have hyb : 0 <= p*y-b := by grind
      simp [phi,pos_cases,hxplus,hyplus,hxb,hyb]
      <;> grind
    · by_cases hyb : 0 <= p*y-b
      · have h : 0 <= y*(b-p*x) := Rat.mul_nonneg (by grind) (by grind)
        simp [phi,pos_cases,hxplus,hyplus,hxb,hyb]
        <;> grind
      · simp [phi,pos_cases,hxplus,hyplus,hxb,hyb]
        <;> grind
  · have hpx : p*x <= 0 := by
      have := Rat.mul_nonneg (a := -p) (b := x) (by grind) (by grind)
      grind
    have hpy : p*y <= 0 := by
      have := Rat.mul_nonneg (a := -p) (b := y) (by grind) (by grind)
      grind
    have hmon : 0 <= (-p)*(y-x) := Rat.mul_nonneg (by grind) (by grind)
    have hxm : p*x-b <= 0 := by grind
    have hym : p*y-b <= 0 := by grind
    have zero_pos (z : Rat) (hz : z <= 0) : pos z = 0 := by
      simp [pos_cases]
      grind
    rw [phi,phi,zero_pos _ hxm,zero_pos _ hym]
    by_cases hyb : 0 <= p*y+b
    · have hxb : 0 <= p*x+b := by grind
      simp [pos_cases,hxb,hyb] <;> grind
    · by_cases hxb : 0 <= p*x+b
      · have h : 0 <= (p*x+b)*y := Rat.mul_nonneg hxb (by grind)
        simp [pos_cases,hxb,hyb] <;> grind
      · simp [pos_cases,hxb,hyb] <;> grind

-- A two-class weighted average is monotone in the favored side weight.
-- Cross-multiplied form avoids zero-denominator conventions.
theorem favored_right (hL hR L R L0 R0 : Rat)
    (hh : hL <= hR) (hw : L0*R <= L*R0) :
    (hL*L+hR*R)*(L0+R0) <= (hL*L0+hR*R0)*(L+R) := by
  have h : 0 <= (hR-hL)*(L*R0-L0*R) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem favored_left (hL hR L R L0 R0 : Rat)
    (hh : hR <= hL) (hw : L*R0 <= L0*R) :
    (hL*L+hR*R)*(L0+R0) <= (hL*L0+hR*R0)*(L+R) := by
  have h : 0 <= (hL-hR)*(L0*R-L*R0) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- The outside-anchor likelihood ratio decreases: the two linear factors
-- appearing in its positive integral power satisfy this cross inequality.
theorem likelihood_factor (A B x y : Rat) (hab : 0 <= A+B) (hxy : x <= y) :
    (y+B)*(x-A) <= (x+B)*(y-A) := by
  have h : 0 <= (A+B)*(y-x) := Rat.mul_nonneg hab (by grind)
  grind

theorem centered_phase_factor (A B m : Rat) :
  (A^2+1)*(A+(m+1)*B)^2-(B^2+1)*(B+(m+1)*A)^2 =
  (A-B)*(A+B)*(A^2+B^2+2*(m+1)*A*B-m*(m+2)) := by grind

-- For dimension three (m=2), the positive axial hinge integrals with
-- the cut radius u and their polynomial derivatives.
def i1 (u : Rat) : Rat := 1/3-u/2+u^3/6

def i2 (u : Rat) : Rat := 1/4-u/3+u^4/12

def num (A B u : Rat) : Rat :=
    (A^2*i2 u+B*(A*(1-u)/3+B/12))/2

def den (A B sA sB u : Rat) : Rat :=
    sA*A^2*i1 u+sB*B*(A*(1-u)/2+B/6)

def massNum (A B u : Rat) : Rat := A*(1-u^3)+B

def massDen (A B sA sB u : Rat) : Rat := 3*(sA*A*(1-u^2)+sB*B)

theorem endpoint_num (A B : Rat) : num A B 1 = B^2/24 := by simp [num,i2]; grind

theorem endpoint_den (A B sA sB : Rat) : den A B sA sB 1 = sB*B^2/6 := by simp [den,i1]; grind

def a : Rat := 399/40

def b : Rat := 40/399

def sa : Rat := 401/399

def sb : Rat := 401/40

theorem rational_geometry : a^2*sa^2=a^2+1 ∧ b^2*sb^2=b^2+1 := by
  simp [a,b,sa,sb]; grind

theorem example_witness : num a b (1/2) = 439056344017/97813094400 ∧
    den a b sa sb (1/2) = 6328332979/489065472 := by
  simp [num,den,i1,i2,a,b,sa,sb]; grind

theorem example_phase : 2*4 < a^2+b^2+6*a*b ∧ b<a := by
  simp [a,b]; grind

def stationarity (u : Rat) : Rat :=
  num a b u * massDen a b sa sb u - den a b sa sb u * massNum a b u

theorem root_interval : 0 < stationarity (514/1000) ∧ stationarity (516/1000) < 0 := by
  simp [stationarity,num,den,massNum,massDen,i1,i2,a,b,sa,sb]; grind

theorem example_witness_bound :
    (3468/10000 : Rat)*den a b sa sb (1/2) < num a b (1/2) := by
  simp [num,den,i1,i2,a,b,sa,sb]; grind

#print axioms phi_identity
#print axioms positive_order
#print axioms favored_right
#print axioms favored_left
#print axioms likelihood_factor
#print axioms centered_phase_factor
#print axioms endpoint_num
#print axioms endpoint_den
#print axioms rational_geometry
#print axioms example_witness
#print axioms example_phase
#print axioms root_interval
#print axioms example_witness_bound

end BiconeAgent102
