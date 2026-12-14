import Std

namespace Agent8FiniteDual

-- A factor at a hyperplane type is either 1+(p-1)u or 1-u.
-- Split the old sum Z into the kernel contribution S and its complement.
theorem update (p Z S u : Int) :
    (1+(p-1)*u)*S+(1-u)*(Z-S) = (1-u)*Z+p*u*S := by
  grind

-- With a critical step and the next critical denominator, V,V' are
-- the positive integer quotients of the two totals by p^(b+1).
theorem repeat_expand (p u w V V' : Int) :
    (1+(p-1)*u)*(w*V'-(1-u)*V)+V =
      w*V'-(p-2)*u*V+(p-1)*u*u*V+(p-1)*u*w*V' := by
  grind

theorem repeat_ratio (p u w V V' : Int)
    (h : w*V'=(p-2)*u*V) :
    w*V'-(1-u)*V=((p-1)*u-1)*V := by
  grind

theorem ratio_cross (p u V : Int) (hp : 0 < p) (_hu : 0 < u)
    (hV : 0 < V) :
    p*(((p-1)*u-1)*V) < (p-1)*(p*u*V) := by
  have h : 0 < p*V := Int.mul_pos hp hV
  grind

-- Numerical margins: the proof uses epsilon <= 1/1024, so the
-- weaker 63/64 fast inequalities suffice for these large margins.
theorem next_valuation_strict (W b W' b' v v' : Int)
    (hW : 16 ≤ W) (hb : b ≤ W) (hW' : W'=W+b) (hV : v ≤ W)
    (hB : 63*W ≤ 64*b) (hB' : 63*W' ≤ 64*b')
    (hV' : b' ≤ v') : v < v' ∧ b < b' := by
  omega

theorem first_modulus_margin (W b W' b' v' : Int)
    (hW : 16 ≤ W) (hb : b ≤ W) (hW' : W'=W+b)
    (hB' : 63*W' ≤ 64*b') (hV' : b' ≤ v') :
    3*W < 4*(v'-b-1) := by
  omega

theorem second_modulus_margin (W b W' b' M : Int)
    (hW : 16 ≤ W) (hW' : W'=W+b)
    (hB : 63*W ≤ 64*b) (hB' : 63*W' ≤ 64*b')
    (hM : 62*W' - 64 ≤ 64*M) :
    3*W < 2*M ∧ 3*W < 2*b' := by
  omega

theorem exponent_comparison (W b W' b' v v' s s' : Int)
    (hW' : W'=W+b) (hv : v=b+1+s) (hv' : v'=b'+1+s')
    (hV : v ≤ W) (hV' : v' ≤ W') :
    b+s ≤ W-1 ∧ b'-b+s' ≤ W-1 := by
  omega

theorem final_modulus_margin (W M E b : Int)
    (hM : 3*W < 2*M) (hE : E ≤ W-1)
    (hb : 63*W ≤ 64*b) (hW : 16 ≤ W) :
    W < 2*(M-E) ∧ W < 2*b := by
  omega

-- If the sum of all nonzero Fourier coset magnitudes is at most
-- C/(8p), positivity forces the kernel-sum/total ratio > (p-1)/p.
theorem dominance_cross (p C R S Z : Int)
    (hp : 3 ≤ p) (hC : 0 < C) (hR : 0 ≤ R)
    (hsmall : 8*p*R ≤ C) (hS : C-R ≤ S) (hZ : Z ≤ C+R) :
    (p-1)*Z < p*S := by
  have hp0 : 0 ≤ p := by omega
  have ha0 : 0 ≤ p-1 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hS hp0
  have h2 := Int.mul_le_mul_of_nonneg_left hZ ha0
  have hpr : 0 ≤ p*R := Int.mul_nonneg hp0 hR
  grind

#print axioms update
#print axioms repeat_expand
#print axioms repeat_ratio
#print axioms ratio_cross
#print axioms next_valuation_strict
#print axioms first_modulus_margin
#print axioms second_modulus_margin
#print axioms exponent_comparison
#print axioms final_modulus_margin
#print axioms dominance_cross
end Agent8FiniteDual
