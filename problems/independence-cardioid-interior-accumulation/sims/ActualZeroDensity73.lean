import Std

set_option warningAsError true

namespace ActualZeroDensity73

/-- The deletion recurrence at a leaf: if the zero tree's smaller
    forest has nonzero partition A, its cavity numerator B satisfies
    A+B+lambda*A=0, hence B/A=-1-lambda. -/
theorem leaf_cavity (A B lam : Rat) (_hA : A != 0)
    (hzero : A + B + lam * A = 0) : B = (-1-lam)*A := by
  grind

/-- R(z)=-1/(1+z), represented by its projective matrix. -/
structure Mat where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  deriving DecidableEq, Repr

def mul (m n : Mat) : Mat :=
  ⟨m.a*n.a + m.b*n.c, m.a*n.b + m.b*n.d,
   m.c*n.a + m.d*n.c, m.c*n.b + m.d*n.d⟩

def smul (s : Rat) (m : Mat) : Mat := ⟨s*m.a,s*m.b,s*m.c,s*m.d⟩
def ident : Mat := ⟨1,0,0,1⟩
def r : Mat := ⟨0,-1,1,1⟩
def m (A : Rat) : Mat := ⟨0,A,1,1⟩
def scale (A : Rat) : Mat := ⟨A,0,0,1⟩

theorem r2 : mul r r = ⟨-1,-1,1,0⟩ := by simp [mul,r] <;> grind

theorem r3 : mul (mul r r) r = smul (-1) ident := by simp [mul,r,smul,ident] <;> grind

/-- M_A composed with R squared is projectively scaling by -A. -/
theorem scale_via_r (A : Rat) :
    mul (m A) (mul r r) = smul (-1) (scale (-A)) := by
  simp [mul,m,r,smul,scale] <;> grind

/-- If c=R^2(w), then (1+c)w=-1. This is the denominator-cleared
    identity, applied only to finite nonzero w. -/
theorem coefficient_from_r2 (c w : Rat) (h : c*w = -(1+w)) :
    (1+c)*w = -1 := by grind

/-- The leaf cavity coefficient of the induced R map is exactly -1. -/
theorem cavity_coefficient (b lam : Rat) (h : b = -1-lam) :
    -(1+b) = lam := by grind

/-- Nonzero determinant of a one-hole tree map is preserved along
    the path from the variable leaf to the root. -/
def det (m : Mat) : Rat := m.a*m.d-m.b*m.c

theorem det_mul (u v : Mat) : det (mul u v) = det u * det v := by
  simp [det,mul]
  grind

theorem det_m (A : Rat) : det (m A) = -A := by simp [det,m] <;> grind

/-- R composed with any one-hole map is nonconstant when the map
    has nonzero determinant. -/
theorem nonconstant_after_r (h : Mat) (hh : det h != 0) :
    det (mul r h) != 0 := by
  rw [det_mul]
  have hr : det r = 1 := by simp [r,det] <;> grind
  simpa [hr] using hh

/-- Coefficient equality used to turn closure values into dilations. -/
theorem scaling_factor (lam A c w : Rat)
    (h1 : A*(1+c)=lam) (h2 : (1+c)*w = -1) :
    -A = lam*w := by grind

/-- At the cavity value b=-1-lambda, the map lambda R(b) is one. -/
theorem unit_at_cavity (b lam w : Rat)
    (h1 : b=-1-lam) (h2 : w*(1+b) = -1) :
    lam*w = 1 := by grind

/-- The translation approximation M_A^2(z)=(1+z)/(1+(1+z)/A)
    uses this projective matrix identity. -/
theorem translation_matrix (A : Rat) :
    mul (m A) (m A) = ⟨A,A,1,A+1⟩ := by
  simp [mul,m] <;> grind

#print axioms leaf_cavity
#print axioms r2
#print axioms r3
#print axioms scale_via_r
#print axioms coefficient_from_r2
#print axioms cavity_coefficient
#print axioms det_mul
#print axioms det_m
#print axioms nonconstant_after_r
#print axioms scaling_factor
#print axioms unit_at_cavity
#print axioms translation_matrix

end ActualZeroDensity73
