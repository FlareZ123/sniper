import Std

-- Scalar margin after clearing the two positive denominators, m = n+18.
theorem axis_margin (n : Nat) :
    40 * (2*n+2) * (n+17) ≥ 70 * (n+16) := by
  have h : 40 * (2*n+2) * (n+17) =
      70 * (n+16) + (80*n*n + 1370*n + 240) := by grind
  omega

-- Denominator-free Cramer's rule identities.
theorem cramer_first (a b c d u v : Int) :
    a * (u*d-v*b) + b * (a*v-c*u) = u * (a*d-b*c) := by grind

theorem cramer_second (a b c d u v : Int) :
    c * (u*d-v*b) + d * (a*v-c*u) = v * (a*d-b*c) := by grind

def choose2 (n : Nat) : Nat := n * (n-1) / 2
def bigE (m : Nat) : Int := (81 * (100000 * (m-3))^4 : Nat)

-- Multiply the invariant coefficient system by h=2^n and use Cramer's
-- integer numerators. The last inequality clears all positive denominators
-- in |c-c0|+|d-d0| <= 1/200.
def verify (m n : Nat) : Bool := Id.run do
  let h : Int := (2^n : Nat)
  let r : Int := (m-1 : Nat)
  let s : Int := (m-2 : Nat)
  let a11 := (h+1)*24*r
  let a12 : Int := 8*(choose2 (m-1) : Int)
  let a21 : Int := 288
  let a22 := (h+1)*24*s + 96*s
  let u := -(h+1)*1680-120*r*40
  let v := -(h+1)*720*40-8*(choose2 (m-2) : Int)*bigE m
  let det := a11*a22-a12*a21
  let cn := u*a22-v*a12
  let dn := a11*v-a21*u
  return decide (0 < det ∧ a11*cn+a12*dn = u*det ∧ a21*cn+a22*dn = v*det ∧
     200*(s*(cn*r+70*det).natAbs+r*(dn*s+1200*det).natAbs) ≤ det*r*s)

theorem check18 : verify 18 98 = true := by decide
theorem check19 : verify 19 98 = true := by decide
theorem check25 : verify 25 101 = true := by decide

#print axioms axis_margin
#print axioms cramer_first
#print axioms cramer_second
#print axioms check18
#print axioms check19
#print axioms check25
