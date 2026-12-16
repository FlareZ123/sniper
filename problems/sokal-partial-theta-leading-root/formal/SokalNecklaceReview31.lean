import Std

/-! Independent exact integer kernels for Sokal 1.4--1.6. The infinite
formal-series identities, primitive-necklace orbit decomposition and complex
analysis are proved in prose, not assumed as axioms in this file. -/
namespace SokalNecklaceReview31
set_option exponentiation.threshold 512

def choose4 (j : Nat) : Nat := [1,4,6,4,1][j]?.getD 0

def correctionNumerator (n : Nat) : Nat :=
  ((List.range (n+1)).map fun d =>
    if d < 2 then 0 else
      ((List.range 5).map fun j =>
        if (n-j)%d==0 then choose4 j * ((n-j)/d+1) * 2^((n-j)/d) else 0).sum).sum

-- Multiplying R_n by (n+1)2^n, for 5 <= n <= 19.
theorem correction_finite :
  (List.range 15).all (fun k => correctionNumerator (k+5) < (k+6)*2^(k+5)) = true := by decide

-- Upper bound 16(n-1)2^{-ceil(n/2)} < 1 on each parity.
theorem correction_even (k : Nat) : 16*(19+2*k) < 2^(10+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hb : 32 ≤ 16*(19+2*k) := by omega
    have he : 10+(k+1) = (10+k)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

theorem correction_odd (k : Nat) : 16*(20+2*k) < 2^(11+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hb : 32 ≤ 16*(20+2*k) := by omega
    have he : 11+(k+1) = (11+k)+1 := by omega
    rw [he, Nat.pow_succ]
    omega

-- Cleared low-degree lower bounds after substituting N=k+4. These are
-- the worst e_2,e_3 choices in A12's n=2,3,4 coefficient formulas.
theorem low_two (k : Int) (hk : k ≥ 0) :
    (k+4)*(2*(k+4)-7)>0 := by
  have h1 : k+4>0 := by omega
  have h2 : 2*(k+4)-7>0 := by omega
  exact Int.mul_pos h1 h2

theorem low_three_expansion (k : Int) :
    4*(k+4)*((k+4)^2-3*(k+4)+5)-2*(k+4)
      = 4*k^3+36*k^2+114*k+136 := by grind

theorem low_four_expansion (k : Int) :
    4*(k+4)*((k+4)^3-2*(k+4)^2+5*(k+4)-4)-3*(k+4)^2-42*(k+4)
      = 4*k^4+56*k^3+305*k^2+718*k+552 := by grind

-- Positivity of 1.5 second differences from the twofold injection.
theorem injection_convex (a b c : Nat) (_h : 2*a≤b) (h' : 2*b≤c) :
    2*b+a ≤ c+a := by omega

theorem strict_convex (a b c : Nat) (h' : 2*b≤c) (ha : a>0) :
    2*b < c+a := by omega

-- Cross-multiplied uniform tail inequality: 10^-12 U B^500 > 500,
-- U=97968/10^6 and B=108000/97968. A12's constant is strict.
theorem tail_margin : 500 * 10^18 * 97968^499 < (108000:Nat)^500 := by decide

theorem tail_ratio : (97968:Nat) < 108000 := by decide

-- Jacobi triple-product root separation at exactly A12's radius, not
-- A114's smaller circle: bound 2091128416456534/11920928955078125
-- exceeds the negative-index sum 20/217.
theorem jacobi_separation :
    (2091128416456534:Nat)*217 > 20*11920928955078125 := by decide

-- A31 uniform all-offset Hankel positivity, linear-in-order shift.
-- q/eta = 775/873 and the sixth power is less than one half.
theorem hankel_ratio : 2*(775:Nat)^6 < 873^6 := by decide

theorem successor_le_two_pow (m : Nat) : m+1 ≤ 2^m := by
  induction m with
  | zero => decide
  | succ m ih => rw [Nat.pow_succ]; omega

-- Here the minor order is k=m+1. The perturbation coefficient is
-- C_k=12000*480^(2m); 2k C_k < 2^(15+19m).
theorem hankel_majorant (m : Nat) :
    2*(m+1)*(12000*480^(2*m)) < 2^(15+19*m) := by
  have h1 := successor_le_two_pow m
  have h2 : (480:Nat)^(2*m) ≤ 2^(18*m) := by
    rw [Nat.pow_mul, Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) m
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := Nat.mul_le_mul_left 24000 h3
  have he : (2:Nat)^m*2^(18*m)=2^(19*m) := by
    rw [← Nat.pow_add]; congr 1; omega
  rw [he] at h4
  have hs : 24000*2^(19*m) < 2^15*2^(19*m) :=
    Nat.mul_lt_mul_of_pos_right (by decide) (Nat.pow_pos (by decide))
  rw [← Nat.pow_add] at hs
  have hf : 2*(m+1)*(12000*480^(2*m)) = 24000*((m+1)*480^(2*m)) := by grind
  rw [hf]
  exact Nat.lt_of_le_of_lt h4 hs

-- Exact constants: s<=.32 for u>=.97 and rho<=.31,
-- and sqrt(1-u)/4 > 1/60 when u<=.995.
theorem hankel_density_domain : 31*25 < 97*8 := by decide

theorem hankel_density_lower : (200:Nat) < 225 := by decide

theorem not_unshifted_TP3 :
    (1:Int)*(4*21-9^2)-2*(2*21-4*9)+4*(2*9-4^2) = -1 := by decide

#print axioms correction_finite
#print axioms correction_even
#print axioms correction_odd
#print axioms low_two
#print axioms low_three_expansion
#print axioms low_four_expansion
#print axioms injection_convex
#print axioms strict_convex
#print axioms tail_margin
#print axioms tail_ratio
#print axioms jacobi_separation
#print axioms hankel_ratio
#print axioms successor_le_two_pow
#print axioms hankel_majorant
#print axioms hankel_density_domain
#print axioms hankel_density_lower
#print axioms not_unshifted_TP3
end SokalNecklaceReview31
