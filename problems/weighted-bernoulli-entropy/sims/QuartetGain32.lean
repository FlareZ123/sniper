import Std.Tactic

namespace QuartetGain32

-- Homogeneous degree 12: the exponent of the first variable is determined
-- by the other three. Radix 13 separates the monomials, and each coefficient
-- of either nonnegative polynomial is < 2^30 (evaluate at all ones).
def radix : Nat := 2^30
def u0 : Nat := 1
def u1 : Nat := 1 + radix
def u2 : Nat := u1 + radix^13
def u3 : Nat := u2 + radix^169

def S (a b c d : Nat) : Nat := a^4+b^4+c^4+d^4
def g (a b c d : Nat) : Nat := a*b*c*d
def E (a b c d : Nat) : Nat :=
  a^6*b^6+a^6*c^6+a^6*d^6+b^6*c^6+b^6*d^6+c^6*d^6
def lhs (a b c d : Nat) : Nat := 2*(S a b c d)^3+6*S a b c d*(g a b c d)^2
def rhs (a b c d : Nat) : Nat := 6*(S a b c d)^2*g a b c d+2*(g a b c d)^3+9*E a b c d

theorem no_carry : lhs 1 2 3 4 < radix ∧ rhs 1 2 3 4 < radix := by decide

def atCoeff (P b c d : Nat) : Nat := (P >>> (30*(b+13*c+169*d))) % radix

def goodDegree (L R d : Nat) : Bool :=
  (List.range (13-d)).all fun c =>
    (List.range (13-d-c)).all fun b => atCoeff R b c d <= atCoeff L b c d

def test (L R : Nat) : Bool := (List.range 13).all (goodDegree L R)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem coefficients : test (lhs u0 u1 u2 u3) (rhs u0 u1 u2 u3) = true := by decide

theorem negative_coefficient : 2^80 < 3^36*5^10 := by decide

#print axioms no_carry
#print axioms coefficients
#print axioms negative_coefficient

end QuartetGain32
