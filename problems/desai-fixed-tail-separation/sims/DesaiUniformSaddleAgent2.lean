import Std

/- Arithmetic cores. Uniform Laplace expansion and number-theoretic
   denominator argument are supplied in the written proof. -/
namespace DesaiUniformSaddleAgent2

-- The coefficient of the logarithmic ratio obtained from the moving
-- saddle agrees with the exact beta coefficient (fourfold scaling).
theorem first_log_coeff (j a K : Int) :
    j*(3*j+1-2*a-4*K) = -2*j*a-4*j*K+3*j*j+j := by grind

-- Coefficient of x^2 in g/f, minus the square of the x coefficient.
theorem root_second_coeff (g1 g2 f1 f2 : Int) :
    (g2-g1*f1+f1*f1-f2)-(g1-f1)^2 = g2+g1*f1-g1*g1-f2 := by grind

-- First correction simplification using 4*w2 = 4*ell2+9*K^2.
-- g1-f1 without J/H, scaled by 108.
theorem center_simplification (e K w24 ell24 : Int)
    (h : w24=ell24+9*K*K) :
    -72*K*K-108*K-72*(e+4)+8*w24+90
       -(27*e*e-153*e+18-108*K*e-36*K)
    = -27*e*e+108*K*e+81*e-72*K+8*ell24-216 := by grind

-- Exact identity certifying the clearing factor 54 A^2 for the base
-- center when e=2s, U=A*K, V=4*A^2*ell2, p=2^(e+1).
theorem center_grid (A U V s p : Int) :
    18*A*p*(A*(2*s+1)+2*U)-54*A*A*s*s+108*A*U*s
       +81*A*A*s-36*A*U+4*V-108*A*A
    = 18*A*A*p*(2*s+1)+36*A*p*U-54*A*A*s*s
       +108*A*U*s+81*A*A*s-36*A*U+4*V-108*A*A := by grind

-- Additive residue after subtracting the limiting repeated-block shift.
-- All rational factors have been cleared by a fixed denominator.
theorem repeated_residue (J0 k m j K0 e a b : Int)
    (hz : 2*k*a=b*j) :
    b*(J0+m*j)-a*(e+1+2*(K0+m*k))
    = b*J0-a*(e+1+2*K0) := by grind

-- Odd homogeneous length obstruction: a common divisor of A=2B+1
-- and M=B-1 must divide 3.
theorem odd_shared_dvd (B d : Int) (h1 : d ∣ (2*B+1)) (h2 : d ∣ (B-1)) :
    d ∣ (3:Int) := by
  have h := Int.dvd_sub h1 (Int.dvd_mul_of_dvd_right (b := 2) h2)
  have he : 2*B+1-2*(B-1)=3 := by omega
  simpa [he] using h

-- Numerator bracket reduces to -3(l-1) modulo M=B-1.
theorem odd_numerator (B l : Int) :
    (3*l+1)-(3*l-1)*2*B = -3*(l-1)-2*(3*l-1)*(B-1) := by grind

-- The exponential bound used for all odd l >= 15 advances by 2.
theorem exponential_induction (l : Nat) (hl : 15 ≤ l)
    (h : 3*l*(l-1)^2 < 2^(l-1)-1) :
    3*(l+2)*(l+1)^2 < 2^(l+1)-1 := by
  have hpos : 1 ≤ l := by omega
  have hp : l+1=(l-1)+2 := by omega
  have hpow : 2^(l+1) = 4*2^(l-1) := by rw [hp, Nat.pow_add]; omega
  have hsmall : 3*(l+2)*(l+1)^2 ≤ 4*(3*l*(l-1)^2) := by
    have h1 : l+2 ≤ 2*l := by omega
    have h2 : (l+1)^2 ≤ 2*(l-1)^2 := by
      have he : l+1 = (l-1)+2 := by omega
      have ht : 14 ≤ l-1 := by omega
      have h5 : 5 ≤ l-1 := by omega
      have hm := Nat.mul_le_mul_right (l-1) h5
      have h4 : 4 ≤ l-1 := by omega
      rw [he]
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      grind
    have hh := Nat.mul_le_mul h1 h2
    grind
  omega

end DesaiUniformSaddleAgent2
#print axioms DesaiUniformSaddleAgent2.first_log_coeff
#print axioms DesaiUniformSaddleAgent2.root_second_coeff
#print axioms DesaiUniformSaddleAgent2.center_simplification
#print axioms DesaiUniformSaddleAgent2.center_grid
#print axioms DesaiUniformSaddleAgent2.repeated_residue
#print axioms DesaiUniformSaddleAgent2.odd_shared_dvd
#print axioms DesaiUniformSaddleAgent2.odd_numerator
#print axioms DesaiUniformSaddleAgent2.exponential_induction
