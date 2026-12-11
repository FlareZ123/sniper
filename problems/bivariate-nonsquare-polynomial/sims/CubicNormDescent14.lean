import Std

/-! Exact algebra for the cubic norm descent. The CRT, Chebotarev,
    local approximation, norm interpretation and real asymptotics are analytic. -/
namespace Sniper.Agent14.CubicNorm

structure Vec where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def mul (k : Int) (v : Vec) : Vec := ⟨k*v.x, k*v.y⟩
def norm (D : Int) (v : Vec) : Int := v.x*v.x - D*v.y*v.y
def bil (D : Int) (v w : Vec) : Int := v.x*w.x - D*v.y*w.y
def det (v w : Vec) : Int := v.x*w.y - w.x*v.y

def cubic (a b c t : Int) : Int := t*t*t + a*t*t + b*t + c

def coeff0 (D a c : Int) (v0 v1 v2 : Vec) : Int :=
  norm D v0 - 2*c*bil D v1 v2 + a*c*norm D v2
def coeff1 (D a b c : Int) (v0 v1 v2 : Vec) : Int :=
  2*bil D v0 v1 - 2*b*bil D v1 v2 + (a*b-c)*norm D v2
def coeff2 (D a b : Int) (v0 v1 v2 : Vec) : Int :=
  norm D v1 + 2*bil D v0 v2 - 2*a*bil D v1 v2 + (a*a-b)*norm D v2

theorem compatibility (D a b c k : Int) (v0 v2 : Vec) :
    coeff1 D a b c v0 (mul k v2) v2 - k*coeff2 D a b v0 (mul k v2) v2 =
      -norm D v2 * cubic a b c (k-a) := by
  simp [coeff1, coeff2, norm, bil, mul, cubic]
  grind

def rhs2 (D a b : Int) (v1 v2 : Vec) : Int :=
  -(norm D v1 - 2*a*bil D v1 v2 + (a*a-b)*norm D v2)
def rhs1 (D a b c M : Int) (v1 v2 : Vec) : Int :=
  -M*M + 2*b*bil D v1 v2 - (a*b-c)*norm D v2

theorem rhs_compatibility (D a b c M k : Int) (v2 : Vec) :
    rhs1 D a b c M (mul k v2) v2 - k*rhs2 D a b (mul k v2) v2 =
      norm D v2 * cubic a b c (k-a) - M*M := by
  simp [rhs1, rhs2, norm, bil, mul, cubic]
  grind

def numX (v1 v2 : Vec) (r1 r2 : Int) : Int := v2.y*r1-v1.y*r2
def numY (v1 v2 : Vec) (r1 r2 : Int) : Int := v2.x*r1-v1.x*r2

theorem cramer2 (D : Int) (v1 v2 : Vec) (r1 r2 : Int) :
    D*(numX v1 v2 r1 r2)*v2.x - D*(numY v1 v2 r1 r2)*v2.y =
      D*(det v1 v2)*r2 := by
  simp [numX, numY, det]
  grind

theorem cramer1 (D : Int) (v1 v2 : Vec) (r1 r2 : Int) :
    D*(numX v1 v2 r1 r2)*v1.x - D*(numY v1 v2 r1 r2)*v1.y =
      D*(det v1 v2)*r1 := by
  simp [numX, numY, det]
  grind

theorem degenerate_numX (k r1 r2 : Int) (v2 : Vec) :
    numX (mul k v2) v2 r1 r2 = v2.y*(r1-k*r2) := by
  simp [numX, mul]
  grind

theorem degenerate_numY (k r1 r2 : Int) (v2 : Vec) :
    numY (mul k v2) v2 r1 r2 = v2.x*(r1-k*r2) := by
  simp [numY, mul]
  grind

theorem orth_norm (D : Int) (v : Vec) :
    bil D ⟨D*v.y,v.x⟩ v = 0 ∧ norm D ⟨D*v.y,v.x⟩ = -D*norm D v := by
  simp [bil, norm]
  grind

theorem determinant_stable (k : Int) (w v : Vec) :
    det ⟨w.x+k*v.x,w.y+k*v.y⟩ v = det w v := by
  simp [det]
  grind

theorem discriminant_in_shift (a b : Int) :
    (18*a*b-4*a*a*a)^2 + 108*(a*a*b*b-4*b*b*b) = 16*(a*a-3*b)^3 := by
  grind

#print axioms compatibility
#print axioms rhs_compatibility
#print axioms cramer1
#print axioms cramer2
#print axioms degenerate_numX
#print axioms degenerate_numY
#print axioms orth_norm
#print axioms determinant_stable
#print axioms discriminant_in_shift
end Sniper.Agent14.CubicNorm
