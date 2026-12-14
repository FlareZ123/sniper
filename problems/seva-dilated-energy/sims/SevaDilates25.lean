import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace SevaDilates25

-- All polynomials are multiplied by 3m^2. The target comparison is
-- between the residue construction and the usual single interval.
def intervalNum (m : Int) : Int := 3*m-1
def residueNum (m : Int) : Int :=
  intervalNum m*(m^3+(m-1)^3) +
  (m-1)*(6*m^3+3*m^2-1) +
  (m-1)^2*(2*m^3+6*m)

def gain (m : Int) : Int := 2*m^4-14*m^3+24*m^2-9*m-1

theorem residue_gap_identity (m : Int) :
  residueNum m - intervalNum m*(2*m-1)^3 = (m-1)*gain m := by
  simp only [residueNum, intervalNum, gain]
  grind

theorem gain_shift (x : Int) :
  gain (x+5) = 2*x^4+26*x^3+114*x^2+181*x+54 := by
  simp only [gain]
  grind

theorem gain_positive (m : Int) (hm : 5 ≤ m) : 0 < gain m := by
  have h : 0 ≤ m - 5 := by omega
  have h2 : 0 ≤ (m-5)^2 := Int.pow_nonneg h
  have h3 : 0 ≤ (m-5)^3 := Int.pow_nonneg h
  have h4 : 0 ≤ (m-5)^4 := Int.pow_nonneg h
  have he : m-5+5=m := by omega
  have hg := gain_shift (m-5)
  rw [he] at hg
  omega

theorem residue_beats_interval (m : Int) (hm : 5 ≤ m) :
    residueNum m > intervalNum m*(2*m-1)^3 := by
  have h1 : 0 < m-1 := by omega
  have h2 := Int.mul_pos h1 (gain_positive m hm)
  have h3 := residue_gap_identity m
  omega

-- Algebraic bridge for the asymmetric residue split: first pair is
-- reduced modulo m*q, second pair modulo q. The carry is an integer.
theorem residue_carry_iff (m q u1 u2 u3 u4 r1 r2 r3 r4 : Int) :
    (m*q*u1+r1) - (m*q*u2+r2) = m*((q*u3+r3)-(q*u4+r4)) ↔
    r1-r2-m*(r3-r4) = m*q*(u3-u4-u1+u2) := by
  grind

-- A shift of both lifted first-pair residues by q changes neither
-- the residue equation nor the quotient parent indices.
theorem paired_lift (m q r1 r2 r3 r4 k : Int) :
    (r1+k*q)-(r2+k*q)-m*(r3-r4)=r1-r2-m*(r3-r4) := by
  grind

-- The exact numerator of the long-residue construction simplifies.
theorem residue_num_expanded (m : Int) :
    residueNum m = 2*m^5+8*m^4-6*m^3-3*m^2-m+2 := by
  simp only [residueNum, intervalNum]
  grind

#print axioms residue_carry_iff
#print axioms paired_lift
#print axioms residue_num_expanded
#print axioms residue_gap_identity
#print axioms gain_shift
#print axioms gain_positive
#print axioms residue_beats_interval
end SevaDilates25
