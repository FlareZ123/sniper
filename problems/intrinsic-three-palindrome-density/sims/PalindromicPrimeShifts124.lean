import Std

namespace PalindromicPrimeShifts124

def det (q a m n h k : Int) : Int := q * (n*h-m*k)-a*m*n

def phaseNum (q a m n h k : Int) : Int :=
  q*h*(m*m-1)*n*n*n-q*k*(n*n-1)*m*m*m-a*m*m*m*n*n*n

/-- Exact numerator after putting the two perturbed rational phases over a common denominator. -/
theorem phase_numerator (q a m n h k : Int) :
    phaseNum q a m n h k = det q a m n h k*m*m*n*n-q*h*n*n*n+q*k*m*m*m := by
  unfold phaseNum det
  grind

/-- A common factor of the bases divides the rational-center determinant. -/
theorem common_divides_det (q a g u v h k : Int) :
    g ∣ det q a (g*u) (g*v) h k := by
  refine ⟨q*(v*h-u*k)-a*g*u*v, ?_⟩
  unfold det
  grind

/-- Dividing out the common factor leaves exactly the stated normalized equation. -/
theorem reduced_det {q a g u v h k l : Int} (hg : g ≠ 0)
    (H : det q a (g*u) (g*v) h k = g*l) :
    q*(v*h-u*k)-a*g*u*v=l := by
  have heq : g*(q*(v*h-u*k)-a*g*u*v)=g*l := by
    unfold det at H
    grind
  exact Int.eq_of_mul_eq_mul_left hg heq

/-- The nonzero determinant case is a modular hyperbola. -/
theorem modular_hyperbola {q a g u v h k l : Int}
    (H : q*(v*h-u*k)-a*g*u*v=l) : u ∣ q*v*h-l := by
  refine ⟨q*k+a*g*v, ?_⟩
  grind

/-- In the zero determinant case, a Bezout witness makes the leading rational
    center have denominator dividing g*q. -/
theorem zero_det_denominator {q a g u v h k s t : Int}
    (H : q*(v*h-u*k)-a*g*u*v=0)
    (B : v*s+u*t=1) : u ∣ q*h := by
  obtain ⟨j, hj⟩ := modular_hyperbola H
  refine ⟨s*j+t*q*h, ?_⟩
  grind

/-- Reduce the congruence by the gcd of q and u before inverting q*v. -/
theorem divide_modulus {d Q U v h L : Int} (hd : d ≠ 0)
    (H : d*U ∣ (d*Q)*v*h-d*L) : U ∣ Q*v*h-L := by
  obtain ⟨j, hj⟩ := H
  refine ⟨j, ?_⟩
  apply Int.eq_of_mul_eq_mul_left hd
  grind

/-- Inverse substitution is valid for arbitrary integer representatives. -/
theorem inverse_substitution {U Q v h L b : Int}
    (H : U ∣ Q*v*h-L) (B : U ∣ Q*v*b-1) : U ∣ h-L*b := by
  obtain ⟨i, hi⟩ := H
  obtain ⟨j, hj⟩ := B
  refine ⟨b*i-h*j, ?_⟩
  grind

#print axioms phase_numerator
#print axioms common_divides_det
#print axioms reduced_det
#print axioms modular_hyperbola
#print axioms zero_det_denominator
#print axioms divide_modulus
#print axioms inverse_substitution

end PalindromicPrimeShifts124
