import Std

namespace ScherbakLinearCutoff39

-- Exact numerator of 1-f_i, where L=b-a.
theorem deficiency_identity (a b h i : Int) :
    (b-i)*(h+(b-a)+1+i)-(a-i)*(h+1+i) = (b-a)*(h+b+1) := by grind

-- Cleared loss of the unscaled adjacent binomial coefficient ratio.
theorem base_loss_identity (b h j : Int) :
    b*(h+j+1)-(b-j)*h = b*(j+1)+j*h := by grind

-- For j>=2, (1/240)^j <= 1/(400*j).
theorem decay (j : Nat) (hj : 2 ≤ j) : 400*j ≤ 240^j := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 400*(2+(k+1)) ≤ 240*(400*(2+k)) := by omega
    have hm := Nat.mul_le_mul_left 240 (ih (by omega))
    rw [show 2+(k+1) = (2+k)+1 by omega, Nat.pow_succ]
    rw [Nat.mul_comm (240^(2+k)) 240]
    omega

-- Prefix sum of ratio losses is <17/32, for j<=J and J>=16.
theorem prefix_budget (J k : Rat) (hJ : 16 ≤ J) (hk : 0 ≤ k)
    (hle : k ≤ J-1) : 16*k*(k+3) < 17*J*J := by
  have h1 : 0 ≤ (J-1-k)*(J+k+2) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ J*(J-16) := Rat.mul_nonneg (by grind) (by grind)
  have he : (J-1-k)*(J+k+2) = (J-1)*(J+2)-k*(k+3) := by grind
  have hf : 17*J*J-16*(J-1)*(J+2) = J*(J-16)+32 := by grind
  grind

-- Adjacent ratio constants on the positive-loss interval.
theorem base_quarter : (261:Nat)*8 < 9*256 := by decide
theorem base_half : (265:Nat)*8 < 9*256 := by decide
theorem scaled_quarter : (64:Nat)*6 > 5*6+5*64 := by decide
theorem scaled_half : (4:Nat)*64*5 > 9*5+2*9*64 := by decide
theorem corrected_half : (2:Nat)*100*8 > 5*8+3*5*100 := by decide

-- Each positive loss is >=45/(256 J) times u_0. Pair averaging
-- makes at least 3J/16 pairs, with multiplicity at most two.
theorem paired_mass : (45:Nat)*3*16384 = 135*256*64 := by decide
-- Total negative loss bound; strict margin.
theorem negative_mass : (256:Nat)*240*(239+256)*16384 < 135*255*239*256*239 := by decide

-- Small-J lane (a>=11,b>=240a).
theorem small_J : (300+2640:Nat)*256 <2640*300 := by decide
theorem small_radius : (601:Nat)*241 <302*2*240 := by decide
theorem small_beta : (360600:Nat)*72<47*240*240*11 := by decide

-- Large-J tail quotient and final contradiction.
theorem tail_prefix : (15:Nat)*(2*64-3)*5 > 3*16*3*64 := by decide
theorem sqrt_two : (7:Nat)^2 < 2*5^2 := by decide
theorem tail_ratio : (3:Nat)*7+129*5*5 <155*3*7 := by decide
theorem large_beta : (155:Nat)*72<47*240 := by decide

-- Uniform linear index window after both new cutoffs.
theorem linear_window (a b c : Nat) (hb : b < 240*a)
    (hc : c < 5*(a+b-1)) : c < 1205*a := by omega

#print axioms deficiency_identity
#print axioms base_loss_identity
#print axioms decay
#print axioms prefix_budget
#print axioms base_quarter
#print axioms base_half
#print axioms scaled_quarter
#print axioms scaled_half
#print axioms corrected_half
#print axioms paired_mass
#print axioms negative_mass
#print axioms small_J
#print axioms small_radius
#print axioms small_beta
#print axioms tail_prefix
#print axioms sqrt_two
#print axioms tail_ratio
#print axioms large_beta
#print axioms linear_window
end ScherbakLinearCutoff39
