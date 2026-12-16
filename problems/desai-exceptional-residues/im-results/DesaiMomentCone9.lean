import Lean

/-! Algebraic identities for the exact bounded-part moment conductor.
Convexity, Caratheodory and the finite boundary argument are proved in the manuscript. -/
namespace DesaiMomentCone9
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def H12 (x : Int) := x*(x-1)*(x-2)*(x+7)
def P12 (a b c x : Int) :=
  let A := a+b+c
  let B := a*b+a*c+b*c
  let C := a*b*c
  (A*(A+4)-B-19)*x*x+(14-B*(A+4)+C)*x+C*(A+4)

theorem interpolation (a b c x : Int) :
  H12 x-P12 a b c x = (x-a)*(x-b)*(x-c)*(x+a+b+c+4) := by
  unfold H12 P12
  grind

theorem lower_gap (i x : Int) (hi : 1 ≤ i) (hx : 0 ≤ x) :
    0 ≤ H12 x - P12 0 i (i+1) x := by
  rw [interpolation]
  have t : 0 ≤ (x-i)*(x-(i+1)) := by
    by_cases h : x ≤ i
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have e : (x-0)*(x-i)*(x-(i+1)) = x*((x-i)*(x-(i+1))) := by grind
  rw [e]
  exact Int.mul_nonneg (Int.mul_nonneg hx t) (by omega)

theorem upper_gap (K i x : Int) (hi : 0 ≤ i) (hx : 0 ≤ x) (hK : x ≤ K) :
    H12 x - P12 i (i+1) K x ≤ 0 := by
  rw [interpolation]
  have t : 0 ≤ (x-i)*(x-(i+1)) := by
    by_cases h : x ≤ i
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  exact Int.mul_nonpos_of_nonpos_of_nonneg
    (Int.mul_nonpos_of_nonneg_of_nonpos t (by omega)) (by omega)

-- Integral correction from a remainder with moments (s,n,m,h).
def C0 (s n m u v : Int) := s-n+m-u-3*v
def C1 (n m u v : Int) := n-2*m+3*u+8*v
def C2 (m u v : Int) := m-3*u-6*v

theorem correction (s n m h u v : Int) (hv : 5*u+22*v=h) :
  C0 s n m u v + C1 n m u v + C2 m u v + u + v = s ∧
  C1 n m u v + 2*C2 m u v + 3*u + 4*v = n ∧
  C2 m u v + 3*u + 6*v = m ∧ 5*u+22*v=h := by
  unfold C0 C1 C2
  omega

theorem correction_bounds (s n m h u v r0 r2 : Int)
    (hv : 5*u+22*v=h) (h0 : 0 ≤ h) (v0 : 0 ≤ v) (v4 : v ≤ 4)
    (p0 : -5*r0 ≤ 5*s-5*n+5*m-h)
    (p1 : 0 ≤ 5*n-10*m+3*h)
    (p2 : -5*r2 ≤ 5*m-3*h) :
  0 ≤ r0 + C0 s n m u v ∧ 0 ≤ 20+C1 n m u v ∧
  0 ≤ r2+C2 m u v ∧ 0 ≤ 17+u ∧ 0 ≤ v := by
  unfold C0 C1 C2
  omega

-- The three polynomials controlling reserve negativity.
theorem reserve0 (x : Int) :
    H12 x-60+60*x-30*x*(x-1) = (x-3)*(x-2)*(x-1)*(x+10) := by
  unfold H12
  grind

theorem reserve1 (x : Int) :
    20*x-20*x*(x-1)+H12 x = x*(x-3)*(x-2)*(x+9) := by
  unfold H12
  grind

theorem reserve2 (x : Int) :
    H12 x-10*x*(x-1) = x*(x-3)*(x-1)*(x+8) := by
  unfold H12
  grind

#print axioms interpolation
#print axioms lower_gap
#print axioms upper_gap
#print axioms correction
#print axioms correction_bounds
#print axioms reserve0
#print axioms reserve1
#print axioms reserve2
end DesaiMomentCone9
