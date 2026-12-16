import Lean

namespace PrimeProfile55

-- The two Cramer numerators and the residual of an affine area fit.
def det2 (u v U V : Int) := u*V-U*v
def numA (w v W V : Int) := w*V-W*v
def numB (u w U W : Int) := u*W-U*w

theorem residual_mod_first (u v U V x y h j k c d : Int) :
  det2 u v U V * (c*x+d*h) -
    numA (c*u+d*j) v (c*U+d*k) V * x -
    numB u (c*u+d*j) U (c*U+d*k) * y =
  d * (det2 u v U V*h - numA j v k V*x - numB u j U k*y) := by
  unfold det2 numA numB
  grind

theorem residual_mod_second (u v U V x y h j k c d : Int) :
  det2 u v U V * (c*y+d*h) -
    numA (c*v+d*j) v (c*V+d*k) V * x -
    numB u (c*v+d*j) U (c*V+d*k) * y =
  d * (det2 u v U V*h - numA j v k V*x - numB u j U k*y) := by
  unfold det2 numA numB
  grind

theorem cramer_mod_first (u v U V c j k n : Int) :
    numA (c*u+n*j) v (c*U+n*k) V = c*det2 u v U V+n*numA j v k V ∧
    numB u (c*u+n*j) U (c*U+n*k) = n*numB u j U k := by
  unfold det2 numA numB
  grind

theorem cramer_mod_second (u v U V c j k m : Int) :
    numA (c*v+m*j) v (c*V+m*k) V = m*numA j v k V ∧
    numB u (c*v+m*j) U (c*V+m*k) = c*det2 u v U V+m*numB u j U k := by
  unfold det2 numA numB
  grind

theorem quotient_relation (D m n k l : Int) :
    D*(D*n-l*m)+l*(D*m-k*n)=(D*D-k*l)*n := by grind

theorem ratio_relation (D m n k l : Int) (h : k*l=D*D) :
    k*(D*n-l*m) = -D*(D*m-k*n) := by grind

-- x,y below may be numerator deviations r*K-6*n^2 and r*L-6*m^2.
-- Cleared version of the exact mismatch identity used for the positive q.
theorem mismatch_identity (D k a m n x y r q : Int)
    (ha : a=D*m-k*n)
    (hq : r*D*k*q=a*(k*m*x-D*n*y)) :
    a*k*(m*m*x-n*n*y)=m*r*D*k*q+n*a*a*y := by grind

-- Both the real square bound and its absorption can be written over Nat.
theorem absorb_square (M a X Delta r D : Nat) (ha : 0 < a)
    (gate : 2*r*M*Delta^2 ≤ a^2*X^2)
    (raw : M*a^2*X^2*Delta^2 ≤ r*M^2*Delta^4+4*D^2*r*a^4) :
    M*X^2*Delta^2 ≤ 8*D^2*r*a^2 := by
  have h1 := Nat.mul_le_mul_right (M*Delta^2) gate
  have h2 : 2*(r*M^2*Delta^4) ≤ M*a^2*X^2*Delta^2 := by grind
  have h3 : M*a^2*X^2*Delta^2 ≤ 2*(4*D^2*r*a^4) := by
    omega
  have h3' : M*a^2*X^2*Delta^2 ≤ 8*D^2*r*a^4 := by grind
  have h4 : a^2*(M*X^2*Delta^2) ≤ a^2*(8*D^2*r*a^2) := by grind
  have hp : 0 < a^2 := Nat.pow_pos ha
  exact Nat.le_of_mul_le_mul_left h4 hp

-- Terminal contradiction: no rank-two area profile with all these gates.
theorem rank_two_terminal (M a X Delta r D : Nat)
    (ha : 0<a) (hd : 0<Delta)
    (cramer : X*a ≤ 2*D*r*M)
    (rough : X*a ≤ 8*D^3*r^2)
    (refined : M*X^2*Delta^2 ≤ 8*D^2*r*a^2) :
    X^4 ≤ 128*D^6*r^4 := by
  have h1 := Nat.mul_le_mul_right (X^2*Delta^2) cramer
  have h2 := Nat.mul_le_mul_left (2*D*r) refined
  have h3 : X^3*a*Delta^2 ≤ 16*D^3*r^2*a^2 := by grind
  have h4 : a*(X^3*Delta^2) ≤ a*(16*D^3*r^2*a) := by grind
  have h5 := Nat.le_of_mul_le_mul_left h4 ha
  have h6 := Nat.mul_le_mul_left (16*D^3*r^2) rough
  have h7 := Nat.mul_le_mul_right X h5
  have h8 : X^4*Delta^2 ≤ 128*D^6*r^4 := by grind
  have h9 : 1 ≤ Delta^2 := Nat.pow_pos hd
  have h10 := Nat.mul_le_mul_left (X^4) h9
  grind

#print axioms residual_mod_first
#print axioms residual_mod_second
#print axioms cramer_mod_first
#print axioms cramer_mod_second
#print axioms quotient_relation
#print axioms ratio_relation
#print axioms mismatch_identity
#print axioms absorb_square
#print axioms rank_two_terminal

end PrimeProfile55
