import Std

namespace DesaiCommonMassAgent50

theorem powMono (u v : Rat) (hu : 0 ≤ v) (hv : v ≤ u) (k : Nat) : v^k ≤ u^k := by
  have h0 : 0 ≤ u := Rat.le_trans hu hv
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih hu)
      (Rat.mul_le_mul_of_nonneg_left hv (Rat.pow_nonneg h0))

theorem comparisonCubic (t : Rat) (ht : 0 ≤ t) (hhalf : t ≤ 1/2) :
    3*t^2+2*t^3 ≤ 1 := by
  have h2 := powMono (1/2) t ht hhalf 2
  have h3 := powMono (1/2) t ht hhalf 3
  simp [Rat.pow_succ] at h2 h3
  grind

-- Exact cleared log-derivative comparison for F3(t) on the low interval.
theorem slopeComparison (t : Rat) (ht : 0 ≤ t) (hhalf : t ≤ 1/2) :
    3*t^2*(1+t) ≤ 1+t^3 := by
  have h := comparisonCubic t ht hhalf
  grind

theorem powBound (a : Rat) (ha : 0 ≤ a) (h1 : a ≤ 1) (k : Nat) : a^k ≤ 1 := by
  have h : (1:Rat)^k=1 := by
    induction k with
    | zero => rfl
    | succ k ih => rw [Rat.pow_succ, ih, Rat.mul_one]
  rw [← h]
  exact powMono 1 a ha h1 k

theorem powerDecrease (a : Rat) (ha : 0 ≤ a) (h1 : a ≤ 1)
    (m n : Nat) (hmn : m ≤ n) : a^n ≤ a^m := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hmn
  rw [hk]
  clear hk hmn n
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.add_succ, Rat.pow_succ]
    have hp := Rat.pow_nonneg (n:=m+k) ha
    have hmul := Rat.mul_le_mul_of_nonneg_left h1 hp
    rw [Rat.mul_one] at hmul
    exact Rat.le_trans hmul ih

theorem tailBounds (n : Nat) (hn : 8 ≤ n) :
    (1575/2 : Rat)*(8/27)^n < 1/8 ∧ 112*(32/81 : Rat)^n < 1/8 := by
  have h1 := powerDecrease (8/27) (by grind) (by grind) 8 n hn
  have h2 := powerDecrease (32/81) (by grind) (by grind) 8 n hn
  have h1' := Rat.mul_le_mul_of_nonneg_left h1 (show (0:Rat) ≤ 1575/2 by grind)
  have h2' := Rat.mul_le_mul_of_nonneg_left h2 (show (0:Rat) ≤ 112 by grind)
  have h3 : (1575/2:Rat)*(8/27)^8<1/8 := by simp [Rat.pow_succ]; grind
  have h4 : 112*(32/81:Rat)^8<1/8 := by simp [Rat.pow_succ]; grind
  constructor <;> grind

theorem finalBudget : (3/8:Rat)+1/16+1/4+9/208+1/8 = 89/104 ∧ (89/104:Rat)<1 := by constructor <;> grind

theorem noCancellation (a b c d : Rat) (m : Nat) (hm : 1 ≤ m)
    (ha : a ≤ 3/8) (hb : b ≤ 1/16) (hc : c ≤ 1/4+9/208) (hd : d ≤ 1/8) :
    a+b+c+d < (m:Rat) := by
  have hnat : (1:Rat) ≤ (m:Rat) := by exact_mod_cast hm
  have h := finalBudget.2
  grind

-- Low residual masses, exact polynomial differences.
def cycle (l : Nat) (y : Rat) : Rat := ((1+y)/2)^l-(-1)^l*((1-y)/2)^l

theorem smallSixOdd (y : Rat) : cycle 6 y - (cycle 2 y)^3 = 3*y*(1-y^2)^2/16 := by
  simp [cycle, Rat.pow_succ]
  grind

theorem smallSixEven (y : Rat) : (cycle 3 y)^2-cycle 2 y*cycle 4 y = (1-y^2)^2/16 := by
  simp [cycle, Rat.pow_succ]
  grind

theorem smallSeven (y : Rat) : cycle 7 y-(cycle 2 y)^2*cycle 3 y=(1-y^2)^2*(1+7*y^2)/64 := by
  simp [cycle, Rat.pow_succ]
  grind

end DesaiCommonMassAgent50

#print axioms DesaiCommonMassAgent50.slopeComparison
#print axioms DesaiCommonMassAgent50.tailBounds
#print axioms DesaiCommonMassAgent50.noCancellation
#print axioms DesaiCommonMassAgent50.smallSixOdd
#print axioms DesaiCommonMassAgent50.smallSixEven
#print axioms DesaiCommonMassAgent50.smallSeven
