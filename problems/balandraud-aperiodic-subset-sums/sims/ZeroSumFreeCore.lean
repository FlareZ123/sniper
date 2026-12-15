import Std

namespace BGGHZeroSumFreeCore

def bggHK (m : Nat) : Nat := (m+1)*(m+1)/4

theorem kneser_threshold_iff (m k d : Nat) (hd : d ≤ m) :
    k ≤ d*d/2 + (m-d) + 1 ↔ 2*k + 2*d ≤ d*d + 2*m + 2 := by
  have hdiv : d*d/2 + (m-d) + 1 = (d*d + 2*((m-d)+1))/2 := by
    rw [Nat.add_mul_div_left (d*d) ((m-d)+1) (by decide : 0 < 2)]
    omega
  rw [hdiv, Nat.le_div_iff_mul_le (by decide : 0 < 2)]
  omega

theorem square_shift (d : Nat) (hd : 1 ≤ d) :
    d*d = (d-1)*(d-1) + 2*d - 1 := by
  cases d with
  | zero => omega
  | succ n =>
      have hsq : (n+1)*(n+1) = n*n + 2*n + 1 := by
        calc
          (n+1)*(n+1) = n*(n+1) + 1*(n+1) := by rw [Nat.add_mul]
          _ = n*n + n + n + 1 := by
            rw [Nat.mul_add]
            simp [Nat.add_assoc]
          _ = n*n + 2*n + 1 := by
            rw [Nat.two_mul]
            simp [Nat.add_assoc]
      simp
      omega

theorem threshold_square_iff (m k d : Nat) (hd : 1 ≤ d) (hq : 2*m+1 ≤ 2*k) :
    (2*k + 2*d ≤ d*d + 2*m + 2) ↔
    (2*k - 2*m - 1 ≤ (d-1)*(d-1)) := by
  have hsq := square_shift d hd
  omega

theorem target_threshold_from_square (m k d : Nat)
    (hd : 1 ≤ d) (hdm : d ≤ m) (hq : 2*m+1 ≤ 2*k)
    (hroot : 2*k - 2*m - 1 ≤ (d-1)*(d-1)) :
    k ≤ d*d/2 + (m-d) + 1 := by
  exact (kneser_threshold_iff m k d hdm).2
    ((threshold_square_iff m k d hd hq).2 hroot)

theorem bggH_K_lower (m : Nat) (hm : 4 ≤ m) :
    m+1 ≤ bggHK m := by
  have hm' : 4 ≤ m+1 := by omega
  have hmul : (m+1)*4 ≤ (m+1)*(m+1) := Nat.mul_le_mul_left (m+1) hm'
  dsimp [bggHK]
  rw [Nat.le_div_iff_mul_le (by decide : 0 < 4)]
  exact hmul

theorem bggH_target_threshold_from_square (m d : Nat)
    (hm : 4 ≤ m) (hd : 1 ≤ d) (hdm : d ≤ m)
    (hroot : 2*bggHK m - 2*m - 1 ≤ (d-1)*(d-1)) :
    bggHK m ≤ d*d/2 + (m-d) + 1 := by
  have hk := bggH_K_lower m hm
  have hq : 2*m+1 ≤ 2*bggHK m := by omega
  exact target_threshold_from_square m (bggHK m) d hd hdm hq hroot

theorem disjoint_witness_classification (m d t : Nat)
    (hm : m = d + t) (hdisj : 2*t ≤ d)
    (hbelow : d < (2*(m+1)+2)/3) :
    (m = 3*t ∧ d = 2*t) ∨ (m = 3*t+1 ∧ d = 2*t+1) := by
  omega

#print axioms target_threshold_from_square
#print axioms bggH_target_threshold_from_square
#print axioms bggH_K_lower


-- The minimum-counterexample complement bound uses F(n)=floor((n+1)^2/4)+1.
def minimal_target (n : Nat) : Nat := ((n+1)*(n+1))/4 + 1

theorem minimal_target_upper (n : Nat) :
    4 * minimal_target n ≤ (n+1)*(n+1) + 4 := by
  dsimp [minimal_target]
  have h := Nat.div_mul_le_self ((n+1)*(n+1)) 4
  omega

theorem minimal_target_lower (n : Nat) :
    (n+1)*(n+1) + 1 ≤ 4 * minimal_target n := by
  dsimp [minimal_target]
  have h := Nat.div_mul_le_self ((n+1)*(n+1)) 4
  have h2 := Nat.mod_lt ((n+1)*(n+1)) (by omega : 4 > 0)
  omega

theorem core_product_difference (m d : Nat) (hd : d ≤ m) :
    d*(2*(m-d+1)+d) = 2*d*m - d*d + 2*d := by
  calc
    d*(2*(m-d+1)+d) = d*(2*(m-d)+2+d) := by congr 1 <;> omega
    _ = d*(2*(m-d)+2) + d*d := by rw [Nat.mul_add]
    _ = d*(2*(m-d)) + d*2 + d*d := by rw [Nat.mul_add]
    _ = 2*d*(m-d) + 2*d + d*d := by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = 2*d*m - 2*d*d + 2*d + d*d := by
      rw [Nat.mul_sub_left_distrib]
    _ = 2*d*m - d*d + 2*d := by
      have hd2 : d ≤ 2*d := by
        simpa using Nat.mul_le_mul_right d (by omega : 1 ≤ 2)
      have hdm : d*d ≤ 2*d*m := by
        calc d*d ≤ d*m := Nat.mul_le_mul_left d hd
          _ ≤ 2*d*m := Nat.mul_le_mul_right m hd2
      let A : Nat := 2*d*m
      let B : Nat := d*d
      have hC : (2*d)*d = 2*B := by simp [B, Nat.mul_assoc]
      have h2AB : 2*B ≤ A := by
        calc 2*B ≤ 2*(d*m) := Nat.mul_le_mul_left 2 (Nat.mul_le_mul_left d hd)
          _ = A := by simp [A, Nat.mul_assoc]
      change A - ((2*d)*d) + 2*d + B = A - B + 2*d
      rw [hC]
      omega

theorem square_difference (x y : Nat) :
    (x+y)*(x+y) - x*x = y*(2*x+y) := by
  calc
    (x+y)*(x+y) - x*x = (x*x + y*x + x*y + y*y) - x*x := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.add_assoc]
    _ = x*y + y*x + y*y := by omega
    _ = y*(2*x+y) := by
      rw [Nat.mul_add, Nat.two_mul, Nat.mul_add]
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc,
        Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem minimal_target_core_bound_strict (m d : Nat)
    (hd : d ≤ m) (h : 2*m+1 ≤ 3*d) (hd3 : 3 ≤ d) :
    minimal_target m - minimal_target (m-d) ≤ d*(d+1)/2 := by
  have hu := minimal_target_upper m
  have hl := minimal_target_lower (m-d)
  have hmd : m = (m-d)+d := by omega
  have hsq : (m+1)*(m+1) - (m-d+1)*(m-d+1) = d*(2*(m-d+1)+d) := by
    rw [hmd]
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using square_difference (m-d+1) d
  have hdiff : 4*(minimal_target m - minimal_target (m-d)) ≤ d*(2*(m-d+1)+d) + 3 := by
    omega
  have hmul : d*(2*m+1) ≤ d*(3*d) := Nat.mul_le_mul_left d h
  have hmul' : 2*d*m + d ≤ 3*d*d := by
    simpa [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hmul
  have h2 : 2*d*m + 3 ≤ 3*d*d := by omega
  have hexpand := core_product_difference m d hd
  have htarget : d*(2*(m-d+1)+d) + 3 ≤ 2*d*(d+1) := by
    rw [hexpand]
    have hdm : d*d ≤ 2*d*m := by
      calc d*d ≤ d*m := Nat.mul_le_mul_left d hd
        _ ≤ 2*d*m := Nat.mul_le_mul_right m (by simpa using Nat.mul_le_mul_right d (by omega : 1 ≤ 2))
    have htmp : 2*d*m + 3 - d*d ≤ 2*(d*d) := by
      apply Nat.sub_le_iff_le_add.mpr
      have h3 : 3*(d*d) = d*d + 2*(d*d) := by omega
      simpa [Nat.mul_assoc, h3, Nat.add_comm] using h2
    have heq : 2*d*m + 3 - d*d = 2*d*m - d*d + 3 := Nat.sub_add_comm hdm
    have htmp' : 2*d*m - d*d + 3 ≤ 2*(d*d) := by simpa [heq] using htmp
    calc
      2*d*m - d*d + 2*d + 3 = (2*d*m - d*d + 3) + 2*d := by omega
      _ ≤ 2*(d*d) + 2*d := Nat.add_le_add_right htmp' (2*d)
      _ = 2*d*(d+1) := by simp [Nat.mul_assoc, Nat.mul_add]
  have htarget' : d*(2*(m-d+1)+d) + 3 ≤ 2*(d*(d+1)) := by
    simpa [Nat.mul_assoc] using htarget
  have hfinal : 2*(minimal_target m - minimal_target (m-d)) ≤ d*(d+1) := by
    have hh : 4*(minimal_target m - minimal_target (m-d)) ≤ 2*(d*(d+1)) := Nat.le_trans hdiff htarget'
    omega
  exact (Nat.le_div_iff_mul_le (by omega : 0 < 2)).2 (by simpa [Nat.mul_comm] using hfinal)

#print axioms minimal_target_core_bound_strict


end BGGHZeroSumFreeCore
