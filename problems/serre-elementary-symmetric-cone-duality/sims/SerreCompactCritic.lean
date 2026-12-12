import Std

namespace SerreCompactCritic

theorem escape_sum (k r : Rat) :
    (k+r-2)*(k-1)-r = (k+r-1)*(k-2) := by grind

theorem gap_factor (k r : Rat) :
    (k+r-2)*k*k-4*r*(k-1) = (k-2)*k*k+r*(k-2)*(k-2) := by grind

theorem strict_gap (k r : Rat) (hk : 3 <= k) (hr : 0 < r) :
    0 < (k+r-2)*k*k-4*r*(k-1) := by
  have h2 : 0 < k-2 := by grind
  have h0 : 0 < k := by grind
  have h3 := Rat.mul_pos (Rat.mul_pos h2 h0) h0
  have h4 := Rat.mul_pos (Rat.mul_pos hr h2) h2
  rw [gap_factor]
  grind

theorem boundary_coeff (k r : Rat) :
    k*r-(r-1)*(k-1) = k+r-1 := by grind

theorem quadratic_min (p q c K : Rat) (hq : 0 < q)
    (hK : 2*q*K = p) (hgap : 4*q*c < p*p) :
    c-p*K+q*K*K < 0 := by
  have hEq : 4*q*(c-p*K+q*K*K) = 4*q*c-p*p := by grind
  apply Classical.byContradiction
  intro hn
  have hnon : 0 <= c-p*K+q*K*K := by grind
  have hprod := Rat.mul_nonneg (show 0 <= 4*q by grind) hnon
  grind

-- Stationarity at two distinct shared coordinate pairs.
theorem stationarity_product (a b u v L M E F : Rat)
    (h : a ≠ b) (h1 : u-v = L*(b-a)*E)
    (h2 : a-b = M*(v-u)*F) : L*M*E*F = 1 := by
  have hn : a-b ≠ 0 := by grind
  have hprod : (a-b)*(L*M*E*F-1) = 0 := by grind
  grind

-- Exact two-copy discriminant identity, with A,B,C the
-- elementary coefficients of the vector after four deletions.
theorem repeated_block_identity (a b A B C : Rat) :
    (A+(a+b)*B+a*b*C)^2 - (A+2*b*B+b*b*C)*(A+2*a*B+a*a*C) =
      (a-b)^2*(B*B-A*C) := by grind

theorem repeated_block_strict (a b A B C : Rat)
    (hab : a ≠ b) (hdisc : 0 < B*B-A*C) :
    (A+2*b*B+b*b*C)*(A+2*a*B+a*a*C) < (A+(a+b)*B+a*b*C)^2 := by
  have hsq : 0 < (a-b)*(a-b) := by
    by_cases h : 0 < a-b
    · exact Rat.mul_pos h h
    · have hneg : 0 < b-a := by grind
      have hh := Rat.mul_pos hneg hneg
      grind
  have hp := Rat.mul_pos hsq hdisc
  have hid := repeated_block_identity a b A B C
  grind

-- Nonnegative quadratic second variation forces nonnegative determinant.
-- Use the test direction (h,j)=(1,-1/V), or its cleared version (V,-1).
theorem second_variation_det (U V : Rat) (hV : 0 < V)
    (h : 0 <= U*V*V-2*V+V) : 1 <= U*V := by
  apply Classical.byContradiction
  intro hn
  have hl : U*V < 1 := by grind
  have hp := Rat.mul_lt_mul_of_pos_left hl hV
  grind

-- Exact rational n=5,k=3 witness beating the escape threshold 5.
def S (u a : Rat) : Rat := u-1+3*a
def E2 (u a : Rat) : Rat := -u+3*(u-1)*a+3*a*a
def E3 (u a : Rat) : Rat := -3*u*a+3*(u-1)*a*a+a*a*a

theorem witness5 :
    0 < S 10 (107/100) ∧ 0 < E2 10 (107/100) ∧ 0 < E3 10 (107/100) ∧
    0 < S (75/32) (329/250) ∧ 0 < E2 (75/32) (329/250) ∧
    0 < E3 (75/32) (329/250) ∧
    -10-(75/32 : Rat)+3*(107/100)*(329/250)+(1/5)*S 10 (107/100)*S (75/32) (329/250)
      = 9606127/2000000 ∧ (9606127/2000000 : Rat) < 5 := by decide +kernel

#print axioms escape_sum
#print axioms gap_factor
#print axioms strict_gap
#print axioms boundary_coeff
#print axioms quadratic_min
#print axioms stationarity_product
#print axioms repeated_block_identity
#print axioms repeated_block_strict
#print axioms second_variation_det
#print axioms witness5
end SerreCompactCritic
