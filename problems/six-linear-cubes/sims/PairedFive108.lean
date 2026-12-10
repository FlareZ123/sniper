import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace PairedFive108

def discA (m r : Int) : Int :=
  (m+1)*(r-m)*((m+1)^3 - (2*m-1)^2 + (r-m)*(r+m)^2)

def discB (m r : Int) : Int :=
  2*m*(m+1)*(m-1+r)*((m+1)^3+(m-1+r)*(m-1-r)^2)

def approx (m r : Int) : Int :=
  1024*m^3+256*m^2*r-544*m*r^2+1024*m*r+1024*m+136*r^3+256*r^2+815*r-2880

def remPoly (n r : Int) : Int :=
  -47744*r^8 + (39680*n-417792)*r^7 + (245760*n-1340896)*r^6 +
  (8936448-126464*n)*r^5 + (-79360*n^2+49152*n-9715056)*r^4 +
  (-491520*n^2+2223008*n-5552640)*r^3 +
  (174208*n^2-9563136*n+7293015)*r^2 +
  (39680*n^3+368640*n^2+7130112*n+42249600)*r +
  245760*n^3-1048576*n^2+8847360*n-74649600

/-- The discriminant for the first possible matching. -/
theorem discA_factor (m r : Int) :
  discA m r = (m+1)*(r-m)*(7*m - m^2 - m^2*r + m*r^2 + r^3) := by
  simp [discA]
  grind

/-- Exact square-root truncation. No square-root estimates are assumed. -/
theorem discB_truncation (m r : Int) :
  9*(512^2*discB m r-(approx m r)^2) = remPoly (6*m+r^3) r := by
  simp [discB, approx, remPoly]
  grind

def pFactor (n r : Int) : Int := r^3-n-6

def qFactor (n r : Int) : Int := r^3+6*r-n

def rFactor (n r : Int) : Int :=
  r^7+r^6+6*r^5-2*n*r^4+(6-2*n)*r^3-6*n*r^2+n^2*r+n^2-42*n

def badFactor (n : Int) : Int := n^3-10*n^2-13*n-14

/-- Factorization of the first matching on the fixed-target curve. -/
theorem discA_product (m r : Int) :
  1296*discA m r = pFactor (6*m+r^3) r * qFactor (6*m+r^3) r *
    rFactor (6*m+r^3) r := by
  simp [discA, pFactor, qFactor, rFactor]
  grind

/-- Polynomial reduction modulo the cubic factor. -/
theorem rFactor_remainder (n r : Int) :
  rFactor n r - 36*(r^2+r-n+2) =
    pFactor n r * (r^4+r^3+6*r^2+(6-n)*r+12-n) := by
  simp [rFactor, pFactor]
  grind

theorem elimination (n r : Int) :
  (n-1)*r-(2*n+4) = pFactor n r - (r-1)*(r^2+r-n+2) := by
  simp [pFactor]
  grind

theorem badFactor_identity (n : Int) :
  (2*n+4)^2+(n-1)*(2*n+4)-(n-2)*(n-1)^2 = -badFactor n := by
  simp [badFactor]
  grind

#print axioms discA_factor
#print axioms discB_truncation
#print axioms discA_product
#print axioms rFactor_remainder
#print axioms elimination
#print axioms badFactor_identity

end PairedFive108
