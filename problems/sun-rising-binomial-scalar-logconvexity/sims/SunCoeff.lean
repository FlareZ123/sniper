import Std
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000
namespace SunCoeff150

def F (m : Nat) (n u d : Rat) : Rat :=
  n^m*(((n+u-d)*(n+u-d+1))^m+((n+u+d)*(n+u+d+1))^m)
  -2*(n+1)^m*((n+u-d)*(n+u+d))^m

def D1 (m : Nat) (n u d : Rat) : Rat :=
  ((n+u-d)*(u+d))^m*(2*d-1)-((u-d)*(n+u+d))^m*(2*d+1)

def D3 (m : Nat) (n u d : Rat) : Rat :=
  ((n+u-d)*(u+d))^m*(2*d-1)*((2*d-1)^2-1)
  -((u-d)*(n+u+d))^m*(2*d+1)*((2*d+1)^2-1)

def L2 (n u : Rat) : Rat := 2*n^2+2*n*u+2*n+u

def L3 (n u : Rat) : Rat :=
  3*n^4+6*n^3*u+6*n^3+3*n^2*u^2+9*n^2*u+3*n^2+3*n*u^2+3*n*u+u^2

theorem quadratic_identity (n u d : Rat) :
  u*F 2 n u d-L2 n u*D1 2 n u d =
  4*n*d^2*((n+u)*((n-2*u)*(n+u)+n-u)+(4*n^2+4*n*u+5*n+2*u+1)*d^2) := by
  unfold F L2 D1
  grind

theorem quadratic_nonnegative (n u d : Rat) (hu : 0 ≤ u) (hn : 2*u ≤ n) (hd0 : 0 ≤ d) :
  0 ≤ u*F 2 n u d-L2 n u*D1 2 n u d := by
  rw [quadratic_identity]
  have hn0 : 0 ≤ n := by grind
  have h1 : 0 ≤ n+u := by grind
  have h2 : 0 ≤ n-2*u := by grind
  have h3 : 0 ≤ n-u := by grind
  have h4 : 0 ≤ (n-2*u)*(n+u) := Rat.mul_nonneg h2 h1
  have h5 : 0 ≤ (n-2*u)*(n+u)+n-u := by grind
  have h6 := Rat.mul_nonneg h1 h5
  have h7 : 0 ≤ n^2 := by exact Rat.pow_nonneg hn0
  have h8 : 0 ≤ n*u := Rat.mul_nonneg hn0 hu
  have h9 : 0 ≤ 4*n^2+4*n*u+5*n+2*u+1 := by grind
  have hd : 0 ≤ d^2 := Rat.pow_nonneg hd0
  have h10 := Rat.mul_nonneg h9 hd
  have h11 : 0 ≤ (n+u)*((n-2*u)*(n+u)+n-u)+(4*n^2+4*n*u+5*n+2*u+1)*d^2 := by grind
  exact Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 ≤ 4*n) hd) h11

#print axioms quadratic_nonnegative
end SunCoeff150
