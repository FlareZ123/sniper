import Std

namespace Roldan42

-- All geometrical normal-coordinate monotonicity hypotheses are explicit.
theorem uv_no_repeat (xp xq zp zq : Int)
    (hu : (xq ≤ xp ∧ zp < zq) ∨ (xp ≤ xq ∧ zq < zp))
    (hv : (xq < xp ∧ zq ≤ zp) ∨ (xp < xq ∧ zp ≤ zq)) : False := by
  omega

theorem uw_no_repeat (xp xq yp yq : Int)
    (hu : (xq < xp ∧ yp < yq) ∨ (xp < xq ∧ yq < yp))
    (hw : (xq ≤ xp ∧ yq ≤ yp) ∨ (xp ≤ xq ∧ yp ≤ yq)) : False := by
  omega

theorem vw_no_repeat (xp xq yp yq : Int)
    (hv : (xq < xp ∧ yp ≤ yq) ∨ (xp < xq ∧ yq ≤ yp))
    (hw : (xq ≤ xp ∧ yq < yp) ∨ (xp ≤ xq ∧ yp < yq)) : False := by
  omega

-- The three parallelogram bands and the fixed-width area spacing.
theorem band_gap (a b M N A d : Nat) (ha : a ≤ M) (hb : b ≤ N)
    (hmax : M*N ≤ A+d) (hmin : A ≤ a*b) :
    (M-a)*N ≤ d ∧ (N-b)*M ≤ d := by
  have h1 := Nat.mul_le_mul_left a hb
  have h2 := Nat.mul_le_mul_right b ha
  have h3 : b*M = M*b := Nat.mul_comm b M
  have h4 : N*M = M*N := Nat.mul_comm N M
  rw [Nat.sub_mul, Nat.sub_mul, h3, h4]
  omega

theorem fixed_width_spacing (a b w A d : Nat) (hw : 0 < w)
    (_hab : a ≤ b) (h1 : A ≤ a*w) (h2 : b*w ≤ A+d) : b-a ≤ d := by
  have hg : (b-a)*w ≤ d := by rw [Nat.sub_mul]; omega
  exact Nat.le_trans (Nat.le_mul_of_pos_right (b-a) hw) hg

-- If the entire area defect is D in triangular units, central half-areas
-- differ by at most floor(D/2), even when noncentral tiles have odd areas.
theorem half_area_band (a b D : Nat) (h : a ≤ b) (hd : 2*b ≤ 2*a+D) :
    b-a ≤ D/2 := by omega

theorem pair_sum (a b c : Int) :
    3*(a*b+a*c+b*c) ≤ (a+b+c)*(a+b+c) := by
  have h1 := Int.sq_nonneg (a-b)
  have h2 := Int.sq_nonneg (a-c)
  have h3 := Int.sq_nonneg (b-c)
  simp [Int.pow_succ, Int.mul_sub, Int.mul_comm] at h1 h2 h3
  simp [Int.add_mul, Int.mul_add, Int.mul_comm]
  omega

-- Sharp ledger: pair crossings, two endpoints per track, and the bound P0.
theorem exact_ledger (r S P M P0 E : Nat)
    (hpair : 9*(r-S) ≤ M*M+6*P)
    (hend : 2*M ≤ 2*P+3*S+6+E) (hp : P ≤ P0) :
    36*(r-S) ≤ (2*P0+3*S+6+E)*(2*P0+3*S+6+E)+24*P0 := by
  have hM : 2*M ≤ 2*P0+3*S+6+E := by omega
  have hs := Nat.mul_self_le_mul_self hM
  have hsq : (2*M)*(2*M) = 4*(M*M) := by
    calc
      (2*M)*(2*M) = 2*(M*(2*M)) := by rw [Nat.mul_assoc]
      _ = 2*(2*(M*M)) := by rw [Nat.mul_left_comm M 2 M]
      _ = 4*(M*M) := by omega
  rw [hsq] at hs
  omega

-- q = floor(D/2)+1, U = number of noncentral tiles plus T-junctions.
theorem coarse_endpoint_bound (q U P M S T : Nat) (hq : 1 ≤ q)
    (hu : U = S+T)
    (hp : P ≤ 3*q*q+(3*T+6*S)*q)
    (hm : 2*M ≤ 2*P+3*S+6+(3*T+6*S)) :
    M ≤ 11*q*(q+U) := by
  have hE : 3*T+6*S ≤ 6*U := by omega
  have hEQ := Nat.mul_le_mul_right q hE
  have hqU : U ≤ q*U := by
    have h := Nat.mul_le_mul_right U hq
    simpa using h
  have hqq : 1 ≤ q*q := Nat.mul_le_mul hq hq
  rw [Nat.mul_assoc 3 q q] at hp
  rw [Nat.mul_assoc 6 U q, Nat.mul_comm U q] at hEQ
  rw [Nat.mul_assoc 11 q (q+U), Nat.mul_add, Nat.mul_add]
  omega

theorem coarse_piece_bound (r S U W M : Nat)
    (hr : S ≤ r) (hs : S ≤ U) (hu : U ≤ W) (hw : 1 ≤ W)
    (hm : M ≤ 11*W) (hp : 3*(r-S) ≤ M*M) :
    r ≤ 42*(W*W) := by
  have hS : S ≤ W*W := by
    have h := Nat.mul_le_mul_right W hw
    simp at h
    omega
  have hM := Nat.mul_self_le_mul_self hm
  have hsq : (11*W)*(11*W) = 121*(W*W) := by
    calc
      (11*W)*(11*W) = 11*(W*(11*W)) := by rw [Nat.mul_assoc]
      _ = 11*(11*(W*W)) := by rw [Nat.mul_left_comm W 11 W]
      _ = 121*(W*W) := by omega
  rw [hsq] at hM
  omega

#print axioms uv_no_repeat
#print axioms uw_no_repeat
#print axioms vw_no_repeat
#print axioms band_gap
#print axioms fixed_width_spacing
#print axioms half_area_band
#print axioms pair_sum
#print axioms exact_ledger
#print axioms coarse_endpoint_bound
#print axioms coarse_piece_bound
end Roldan42
