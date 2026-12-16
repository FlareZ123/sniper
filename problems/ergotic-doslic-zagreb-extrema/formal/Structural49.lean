import Std
namespace Structural49

def iabs (z : Int) : Int := if 0 ≤ z then z else -z

def base (r k s : Int) : Int :=
  k*(r-k)*(r+2-k)+s*(r-s)+(k-s)*(r-(k-s))+2*k*(r-k)

def actualScore (r k s e0 e3 j0 j1 j2 j3 : Int) : Int :=
  let q := r-k
  let M := r+2
  let m := j0+j1+j2+j3
  let d0 := 1+e0+s+q*j0
  let d1 := 2+k+q*j1
  let d2 := 2+k+q*j2
  let d3 := 1+e3+k-s+q*j3
  k*q*iabs (M-k-m)+s*iabs (M-d0)+k*iabs (M-d1)+k*iabs (M-d2)+(k-s)*iabs (M-d3)+
  q*(j0*iabs (d0-k-m)+j1*iabs (d1-k-m)+j2*iabs (d2-k-m)+j3*iabs (d3-k-m))+
  iabs (d0-d1)+iabs (d1-d2)+iabs (d2-d3)+e0*(d0-1)+e3*(d3-1)

def poly (r k s m A B C E : Int) : Int :=
  base r k s + m*(r-k)*(r-3*k)+A*r+B*k+C*s+E

theorem table_00_0000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 0 0 0 = poly r k s 0 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0001 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 0 0 1 = poly r k s 1 1 1 (-2) 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 0 1 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0011 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 0 1 1 = poly r k s 2 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 1 0 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0101 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 1 0 1 = poly r k s 2 2 0 (-2) 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 1 1 0 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_0111 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 0 1 1 1 = poly r k s 3 (-3) 5 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_1000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 1 0 0 0 = poly r k s 1 1 (-1) 2 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_1010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 1 0 1 0 = poly r k s 2 2 (-2) 2 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_1100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 1 1 0 0 = poly r k s 2 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_00_1110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 0 1 1 1 0 = poly r k s 3 (-3) 5 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 0 0 0 = poly r k s 0 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0001 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 0 0 1 = poly r k s 1 3 (-1) (-2) 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 0 1 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0011 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 0 1 1 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 1 0 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0101 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 1 0 1 = poly r k s 2 4 (-2) (-2) 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 1 1 0 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_0111 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 0 1 1 1 = poly r k s 3 (-1) 3 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_1000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 1 0 0 0 = poly r k s 1 1 (-1) 2 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_1010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 1 0 1 0 = poly r k s 2 2 (-2) 2 0 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_1100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 1 1 0 0 = poly r k s 2 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_01_1110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 0 1 1 1 1 0 = poly r k s 3 (-3) 5 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 0 0 0 = poly r k s 0 0 2 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0001 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 0 0 1 = poly r k s 1 3 (-1) (-2) 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 0 1 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0011 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 0 1 1 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 1 0 0 = poly r k s 1 3 (-1) 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0101 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 1 0 1 = poly r k s 2 4 (-2) (-2) 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 1 1 0 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_0111 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 0 1 1 1 = poly r k s 3 (-1) 3 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_1000 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 1 0 0 0 = poly r k s 1 3 (-3) 2 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_1010 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 1 0 1 0 = poly r k s 2 4 (-4) 2 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_1100 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 1 1 0 0 = poly r k s 2 2 0 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

theorem table_11_1110 (r k s : Int) (_hs : 1 ≤ s) (_hsk : s < k) (_hr : 2*k+4 ≤ r) :
  actualScore r k s 1 1 1 1 1 0 = poly r k s 3 (-1) 3 0 2 := by
  simp (disch := omega) [actualScore, iabs, poly, base]
  <;> grind

-- Exact expansion in u=3k-r and v=2s-k (all integral, no division).
theorem centered (r k s m A B C E : Int) :
  let u := 3*k-r
  let v := 2*s-k
  54*poly r k s m A B C E = 8*r*r*r+63*r*r +
    r*(-6*u*u+36*(1-m)*u+54*A+18*B+9*C)+
    2*u*u*u+(18*m-27)*u*u+(18*B+9*C)*u-27*v*v+27*C*v+54*E := by
  simp [poly, base]
  grind

theorem tie_identity (r k s : Int) :
  poly r k s 2 4 (-2) (-2) 2 = poly r (k-1) s 3 (-1) 3 0 2 := by
  simp [poly, base]
  grind

-- Integers 6 times the optimized coefficient of r, before the common
-- rounding correction -e^2/9. Indexed in lexicographic J order.
def thirdCoeff (m A B C : Int) : Int := 6*(1-m)*(1-m)+6*A+2*B+C

def coeff00 : List Int := [thirdCoeff 0 0 2 0, thirdCoeff 1 1 1 (-2), thirdCoeff 1 3 (-1) 0, thirdCoeff 2 0 2 0, thirdCoeff 1 3 (-1) 0, thirdCoeff 2 2 0 (-2), thirdCoeff 2 2 0 0, thirdCoeff 3 (-3) 5 0, thirdCoeff 1 1 (-1) 2, thirdCoeff 2 2 (-2) 2, thirdCoeff 2 0 2 0, thirdCoeff 3 (-3) 5 0]
theorem coeff00_exact : coeff00 = [10, 6, 16, 10, 16, 16, 18, 16, 6, 16, 10, 16] := by decide

def coeff01 : List Int := [thirdCoeff 0 0 2 0, thirdCoeff 1 3 (-1) (-2), thirdCoeff 1 3 (-1) 0, thirdCoeff 2 2 0 0, thirdCoeff 1 3 (-1) 0, thirdCoeff 2 4 (-2) (-2), thirdCoeff 2 2 0 0, thirdCoeff 3 (-1) 3 0, thirdCoeff 1 1 (-1) 2, thirdCoeff 2 2 (-2) 2, thirdCoeff 2 0 2 0, thirdCoeff 3 (-3) 5 0]
theorem coeff01_exact : coeff01 = [10, 14, 16, 18, 16, 24, 18, 24, 6, 16, 10, 16] := by decide

def coeff11 : List Int := [thirdCoeff 0 0 2 0, thirdCoeff 1 3 (-1) (-2), thirdCoeff 1 3 (-1) 0, thirdCoeff 2 2 0 0, thirdCoeff 1 3 (-1) 0, thirdCoeff 2 4 (-2) (-2), thirdCoeff 2 2 0 0, thirdCoeff 3 (-1) 3 0, thirdCoeff 1 3 (-3) 2, thirdCoeff 2 4 (-4) 2, thirdCoeff 2 2 0 0, thirdCoeff 3 (-1) 3 0]
theorem coeff11_exact : coeff11 = [10, 14, 16, 18, 16, 24, 18, 24, 14, 24, 18, 24] := by decide

#print axioms table_00_0000
#print axioms table_00_0001
#print axioms table_00_0010
#print axioms table_00_0011
#print axioms table_00_0100
#print axioms table_00_0101
#print axioms table_00_0110
#print axioms table_00_0111
#print axioms table_00_1000
#print axioms table_00_1010
#print axioms table_00_1100
#print axioms table_00_1110
#print axioms table_01_0000
#print axioms table_01_0001
#print axioms table_01_0010
#print axioms table_01_0011
#print axioms table_01_0100
#print axioms table_01_0101
#print axioms table_01_0110
#print axioms table_01_0111
#print axioms table_01_1000
#print axioms table_01_1010
#print axioms table_01_1100
#print axioms table_01_1110
#print axioms table_11_0000
#print axioms table_11_0001
#print axioms table_11_0010
#print axioms table_11_0011
#print axioms table_11_0100
#print axioms table_11_0101
#print axioms table_11_0110
#print axioms table_11_0111
#print axioms table_11_1000
#print axioms table_11_1010
#print axioms table_11_1100
#print axioms table_11_1110
#print axioms centered
#print axioms tie_identity
#print axioms coeff00_exact
#print axioms coeff01_exact
#print axioms coeff11_exact
end Structural49
