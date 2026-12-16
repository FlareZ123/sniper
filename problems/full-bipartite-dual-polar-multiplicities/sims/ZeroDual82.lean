import Std
namespace ZeroDual82
set_option maxHeartbeats 1000000

def trace2inc (q E t : Int) : Int := ((E-1)*q*q*t)^2-2*((q*q*t-1)*(1+E*q*t))
def trace4inc (q E t : Int) : Int :=
  let a := (E-1)*q*q*t
  let c := (E-1)*q*t
  let b := (q*q*t-1)*(1+E*q*t)
  let d := (q*t-1)*(1+E*t)
  a^4-4*b*(a*a+c*c+a*c)+2*b*b+4*d*b

theorem inc22 (u : Int) (hu : 0 ≤ u) : trace2inc 2 2 (u+1) < 0 := by
  have h : trace2inc 2 2 (u+1) = -(16*u^2+32*u+14) := by unfold trace2inc; grind
  have h0 : 0 ≤ u^2 := Int.pow_nonneg hu
  grind

theorem inc42 (u : Int) (hu : 0 ≤ u) : trace2inc 4 2 (u+1) < 0 := by
  have h : trace2inc 4 2 (u+1) = -(16*u+14) := by unfold trace2inc; grind
  grind

theorem inc24 (u : Int) (hu : 0 ≤ u) : trace4inc 2 4 (u+1) < 0 := by
  have h : trace4inc 2 4 (u+1) = -(8448*u^4+30656*u^3+40496*u^2+22776*u+4482) := by unfold trace4inc; grind
  have h2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have h3 : 0 ≤ u^3 := Int.pow_nonneg hu
  have h4 : 0 ≤ u^4 := Int.pow_nonneg hu
  grind

theorem inc33 (u : Int) (hu : 0 ≤ u) : trace4inc 3 3 (u+1) < 0 := by
  have h : trace4inc 3 3 (u+1) = -(30618*u^4+122472*u^3+182520*u^2+120096*u+29424) := by unfold trace4inc; grind
  have h2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have h3 : 0 ≤ u^3 := Int.pow_nonneg hu
  have h4 : 0 ≤ u^4 := Int.pow_nonneg hu
  grind

#print axioms inc22
#print axioms inc42
#print axioms inc24
#print axioms inc33

-- Squared gap sufficient condition for all real roots.
def gap (q E : Int) : Int := (E-1)^2*(q-1)^2-4*q*(E+1)
theorem gap44 (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < gap (4+u) (4+v) := by
  have h : gap (4+u) (4+v) = u^2*v^2 + 6*u^2*v + 9*u^2 + 6*u*v^2 + 32*u*v + 34*u + 9*v^2 + 38*v + 1 := by unfold gap; grind
  have hu2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have hv2 : 0 ≤ v^2 := Int.pow_nonneg hv
  have huv : 0 ≤ u*v := Int.mul_nonneg hu hv
  have hu2v : 0 ≤ u^2*v := Int.mul_nonneg hu2 hv
  have huv2 : 0 ≤ u*v^2 := Int.mul_nonneg hu hv2
  have hu2v2 : 0 ≤ u^2*v^2 := Int.mul_nonneg hu2 hv2
  grind
theorem gap39 (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < gap (3+u) (9+v) := by
  have h : gap (3+u) (9+v) = u^2*v^2 + 16*u^2*v + 64*u^2 + 4*u*v^2 + 60*u*v + 216*u + 4*v^2 + 52*v + 136 := by unfold gap; grind
  have hu2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have hv2 : 0 ≤ v^2 := Int.pow_nonneg hv
  have huv : 0 ≤ u*v := Int.mul_nonneg hu hv
  have hu2v : 0 ≤ u^2*v := Int.mul_nonneg hu2 hv
  have huv2 : 0 ≤ u*v^2 := Int.mul_nonneg hu hv2
  have hu2v2 : 0 ≤ u^2*v^2 := Int.mul_nonneg hu2 hv2
  grind
theorem gap93 (u v : Int) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < gap (9+u) (3+v) := by
  have h : gap (9+u) (3+v) = u^2*v^2 + 4*u^2*v + 4*u^2 + 16*u*v^2 + 60*u*v + 48*u + 64*v^2 + 220*v + 112 := by unfold gap; grind
  have hu2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have hv2 : 0 ≤ v^2 := Int.pow_nonneg hv
  have huv : 0 ≤ u*v := Int.mul_nonneg hu hv
  have hu2v : 0 ≤ u^2*v := Int.mul_nonneg hu2 hv
  have huv2 : 0 ≤ u*v^2 := Int.mul_nonneg hu hv2
  have hu2v2 : 0 ≤ u^2*v^2 := Int.mul_nonneg hu2 hv2
  grind

-- Evaluate the centered rank recurrence at x=-2, E=2.
def U (q : Int) : Nat → Int
  | 0 => 1
  | 1 => -1
  | n+2 => (q^(n+1)-2)*U q (n+1)+(q^(n+1)-1)*(1+2*q^n)*U q n
theorem circle2 (u : Int) (hu : 0 ≤ u) : 0 < U (2+u) 2 := by
  have h : U (2+u) 2 = 2*u + 3 := by simp only [U]; grind
  grind
theorem circle3 (u : Int) (hu : 0 ≤ u) : U (2+u) 3 < 0 := by
  have h : U (2+u) 3 = -(2*u^2 + 10*u + 9) := by simp only [U]; grind
  have h2 : 0 ≤ u^2 := Int.pow_nonneg hu
  grind
theorem circle4 (u : Int) (hu : 0 ≤ u) : 0 < U (2+u) 4 := by
  have h : U (2+u) 4 = 4*u^6 + 44*u^5 + 200*u^4 + 478*u^3 + 634*u^2 + 450*u + 135 := by simp only [U]; grind
  have h2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have h3 : 0 ≤ u^3 := Int.pow_nonneg hu
  have h4 : 0 ≤ u^4 := Int.pow_nonneg hu
  have h5 : 0 ≤ u^5 := Int.pow_nonneg hu
  have h6 : 0 ≤ u^6 := Int.pow_nonneg hu
  grind
theorem circle5 (u : Int) (hu : 0 ≤ u) : 0 < U (3+u) 5 := by
  have h : U (3+u) 5 = 4*u^10 + 112*u^9 + 1400*u^8 + 10276*u^7 + 48968*u^6 + 157944*u^5 + 348158*u^4 + 515722*u^3 + 488348*u^2 + 264484*u + 61255 := by simp only [U]; grind
  have h2 : 0 ≤ u^2 := Int.pow_nonneg hu
  have h3 : 0 ≤ u^3 := Int.pow_nonneg hu
  have h4 : 0 ≤ u^4 := Int.pow_nonneg hu
  have h5 : 0 ≤ u^5 := Int.pow_nonneg hu
  have h6 : 0 ≤ u^6 := Int.pow_nonneg hu
  have h7 : 0 ≤ u^7 := Int.pow_nonneg hu
  have h8 : 0 ≤ u^8 := Int.pow_nonneg hu
  have h9 : 0 ≤ u^9 := Int.pow_nonneg hu
  have h10 : 0 ≤ u^10 := Int.pow_nonneg hu
  grind

theorem circleTwo : U 2 5 = -405 ∧ U 2 6 = 125955 ∧ U 2 7 = 6150735 := by decide
-- Consecutive positive values propagate, and (2,1) is the lowest coefficients case.
theorem positiveStep (q : Int) (hq : 2 ≤ q) (n : Nat)
    (h0 : 0 < U q n) (h1 : 0 < U q (n+1)) : 0 < U q (n+2) := by
  have hp : 1 ≤ q^n := by
    have hh : 0 < q^n := Int.pow_pos (by omega)
    omega
  have hp2 : 2 ≤ q^(n+1) := by
    rw [Int.pow_succ]
    have hh := Int.mul_le_mul_of_nonneg_right hp (show 0 ≤ q by omega)
    omega
  have hterm : 0 ≤ (q^(n+1)-2)*U q (n+1) := Int.mul_nonneg (by omega) (by omega)
  have hterm2 : 0 < (q^(n+1)-1)*(1+2*q^n)*U q n := Int.mul_pos (Int.mul_pos (by omega) (by omega)) h0
  rw [U]
  omega

#print axioms gap44
#print axioms gap39
#print axioms gap93
#print axioms circle2
#print axioms circle3
#print axioms circle4
#print axioms circle5
#print axioms circleTwo
#print axioms positiveStep
end ZeroDual82
