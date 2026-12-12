import Std
set_option maxHeartbeats 0
namespace BellGap34

-- Rational arithmetic for the real part of (1 - (a+ib))^(-2).
-- The absolute real and imaginary parts are each <= 1/10.
theorem near_complex_gate (a b : Rat) (ha : -1/10 ≤ a) (ha' : a ≤ 1/10)
    (hb : -1/10 ≤ b) (hb' : b ≤ 1/10) :
    let x := 1-a
    let n := x*x-b*b
    let d := x*x+b*b
    0 < d ∧ d*d < 2*n := by
  dsimp
  have xlo : 9/10 ≤ 1-a := by grind
  have xhi : 1-a ≤ 11/10 := by grind
  have xlo' := Rat.mul_nonneg (show 0 ≤ (1-a)-9/10 by grind) (show 0 ≤ (1-a)+9/10 by grind)
  have xhi' := Rat.mul_nonneg (show 0 ≤ 11/10-(1-a) by grind) (show 0 ≤ 11/10+(1-a) by grind)
  have bhi := Rat.mul_nonneg (show 0 ≤ 1/10-b by grind) (show 0 ≤ 1/10+b by grind)
  have blo : 0 ≤ b*b := by
    by_cases h : 0 ≤ b
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -b := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have nxlo : 81/100 ≤ (1-a)*(1-a) := by grind
  have nxhi : (1-a)*(1-a) ≤ 121/100 := by grind
  have nbhi : b*b ≤ 1/100 := by grind
  have dlo : 81/100 ≤ (1-a)*(1-a)+b*b := by grind
  have dhi : (1-a)*(1-a)+b*b ≤ 122/100 := by grind
  have dd := Rat.mul_nonneg
    (show 0 ≤ 122/100-((1-a)*(1-a)+b*b) by grind)
    (show 0 ≤ 122/100+((1-a)*(1-a)+b*b) by grind)
  constructor <;> grind

-- Division-free identity for an arbitrary first-order differential operator
-- L = a D + b, at a root Q=L F, with log derivative mass S.
theorem quadratic_at_linear_root (a b da db F Fp Fpp S c : Rat)
    (hF : F ≠ 0) (hq : a*Fp+b*F=0)
    (hlog : Fpp*F-Fp*Fp = -(F*F)*S) :
    a*(a*Fpp+(da+b)*Fp+db*F)+c*F = (c-a*a*S+a*db-da*b)*F := by
  have h1 : a*Fp = -b*F := by grind
  have h2 : (a*Fp)*(a*Fp) = (-b*F)*(-b*F) := by rw [h1]
  have h3 : (a*a*Fpp-b*b*F+a*a*S*F)*F=0 := by grind
  have h4 : a*a*Fpp-b*b*F+a*a*S*F=0 := by grind
  grind

theorem bell_specialization (x : Rat) : x*1-1*x = 0 := by grind

theorem euler_specialization (x : Rat) : (x*(1+x))*1-(1+2*x)*x = -(x*x) := by grind

-- For x in (-1,0), the combined endpoint weights are at least 1/2.
theorem endpoint_weight (x : Rat) : 1/2 ≤ (1+x)*(1+x)+x*x := by
  have h : 0 ≤ (2*x+1)*(2*x+1) := by
    by_cases h : 0 ≤ 2*x+1
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(2*x+1) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- Sum of contributions from J and J-1 roots near the two endpoints.
theorem euler_endpoint_gate (x J c : Rat) (hJ : 1 < J) (hc : 4*c < J-1) :
    c < (J/2)*(1+x)*(1+x)+((J-1)/2)*x*x := by
  have h := endpoint_weight x
  have hp := Rat.mul_nonneg (show 0 ≤ (J-1)/2 by grind)
    (show 0 ≤ (1+x)*(1+x)+x*x-1/2 by grind)
  have hx : 0 ≤ (1+x)*(1+x) := by
    by_cases h : 0 ≤ 1+x
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(1+x) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- Root-budget arithmetic, accounting for the two endpoint disks.
theorem bell_linear_budget (d J : Nat) (h : J < d) : (d-J-1)+2=d+1-J := by omega
theorem bell_quadratic_budget (d J : Nat) (h : J < d) : ((d+1-J)-1)+2=d+2-J := by omega
theorem euler_linear_budget (d J : Nat) (hJ : 0 < J) (h : 2*J < d+1) : (d-(2*J-1)-1)+2=d+1-(2*J-1) := by omega
theorem euler_quadratic_budget (d J : Nat) (hJ : 0 < J) (h : 2*J < d+1) : (d+1-(2*J-1)-1)+2=d+2-(2*J-1) := by omega

-- Finite gap telescoping for an arbitrary strictly increasing index chain.
def gapSum : Nat → List Nat → Nat
  | _, [] => 0
  | a, b::bs => (b-a)+gapSum b bs

def IncreasingFrom : Nat → List Nat → Prop
  | _, [] => True
  | a, b::bs => a < b ∧ IncreasingFrom b bs

def chainEnd : Nat → List Nat → Nat
  | a, [] => a
  | _, b::bs => chainEnd b bs

theorem chainEnd_ge (a : Nat) (bs : List Nat) (h : IncreasingFrom a bs) : a ≤ chainEnd a bs := by
  induction bs generalizing a with
  | nil => simp [chainEnd]
  | cons b bs ih =>
    simp [IncreasingFrom] at h
    simp [chainEnd]
    have hb := ih b h.2
    omega

theorem gap_telescopes (a : Nat) (bs : List Nat) (h : IncreasingFrom a bs) : a+gapSum a bs=chainEnd a bs := by
  induction bs generalizing a with
  | nil => simp [gapSum,chainEnd]
  | cons b bs ih =>
    simp [IncreasingFrom] at h
    simp [gapSum,chainEnd]
    have hb := ih b h.2
    omega

#print axioms near_complex_gate
#print axioms quadratic_at_linear_root
#print axioms bell_specialization
#print axioms euler_specialization
#print axioms endpoint_weight
#print axioms euler_endpoint_gate
#print axioms bell_linear_budget
#print axioms bell_quadratic_budget
#print axioms euler_linear_budget
#print axioms euler_quadratic_budget
#print axioms gap_telescopes
end BellGap34
