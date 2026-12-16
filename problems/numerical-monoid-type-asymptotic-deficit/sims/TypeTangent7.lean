import Std
namespace TypeTangent7

/-- The normalized tangent defect, multiplied by e*u. Here e=n+1,
    the evaluation point is v^e, and the tangent point is u^e. -/
def defect (u v : Int) (n : Nat) : Int :=
  u^(n+1)+(n:Int)*v^(n+1)-((n:Int)+1)*u*v^n

theorem defect_zero (u v : Int) : defect u v 0=0 := by
  simp [defect,Int.pow_one]

theorem defect_succ (u v : Int) (n : Nat) :
    defect u v (n+1) = u*defect u v n+((n:Int)+1)*v^n*(u-v)^2 := by
  simp only [defect,Int.natCast_succ,Int.pow_succ]
  grind

theorem defect_nonneg (u v : Int) (hu : 0≤u) (hv : 0≤v) (n : Nat) : 0≤defect u v n := by
  induction n with
  | zero => rw [defect_zero]; omega
  | succ n ih =>
    rw [defect_succ]
    have h1 := Int.mul_nonneg hu ih
    have h2 : 0≤v^n := Int.pow_nonneg hv
    have h3 := Int.mul_nonneg (a:=(n:Int)+1) (b:=v^n) (by omega) h2
    have h4 : 0≤(u-v)^2 := by
      rw [show (2:Nat)=1+1 by decide,Int.pow_succ,Int.pow_one]
      by_cases h : 0≤u-v
      · exact Int.mul_nonneg h h
      · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))
    exact Int.add_nonneg h1 (Int.mul_nonneg h3 h4)

theorem defect_pos (u v : Int) (hu : 0≤u) (hv : 0<v) (hneq : u≠v) (n : Nat) :
    0<defect u v (n+1) := by
  rw [defect_succ]
  have h1 := Int.mul_nonneg hu (defect_nonneg u v hu (by omega) n)
  have h2 : 0<v^n := Int.pow_pos hv
  have h3 := Int.mul_pos (a:=(n:Int)+1) (b:=v^n) (by omega) h2
  have h4 : 0<(u-v)^2 := by
    rw [show (2:Nat)=1+1 by decide,Int.pow_succ,Int.pow_one]
    rcases Int.lt_or_gt_of_ne (show u-v≠0 by omega) with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  have h5 := Int.mul_pos h3 h4
  omega

/-- Scaled integer power gap: the stationary tangent is the unique root
    of the increasing gap (v+c)^e-v^e. -/
def gap (c v e : Nat) : Nat := (v+c)^e-v^e

theorem gap_succ (c v e : Nat) : gap c v (e+1) = (v+c)*gap c v e+c*v^e := by
  have h := Nat.pow_le_pow_left (show v≤v+c by omega) e
  have hsum := Nat.sub_add_cancel h
  unfold gap at *
  rw [Nat.pow_succ,Nat.pow_succ]
  have hmul := congrArg (fun x : Nat => (v+c)*x) hsum
  simp only [Nat.mul_add] at hmul
  grind

theorem gap_one (c v : Nat) : gap c v 1=c := by simp [gap]

theorem gap_pos (c v e : Nat) (hc : 0<c) (he : 0<e) : 0<gap c v e := by
  unfold gap
  have h := Nat.pow_lt_pow_left (a:=v) (b:=v+c) (n:=e) (by omega) (by omega)
  omega

theorem gap_mono (c v w e : Nat) (hvw : v≤w) : gap c v e≤gap c w e := by
  induction e with
  | zero => simp [gap]
  | succ e ih =>
    rw [gap_succ,gap_succ]
    have h1 := Nat.mul_le_mul (show v+c≤w+c by omega) ih
    have h2 := Nat.mul_le_mul_left c (Nat.pow_le_pow_left hvw e)
    exact Nat.add_le_add h1 h2

theorem gap_strict (c v w e : Nat) (hc : 0<c) (hvw : v<w) (he : 2≤e) : gap c v e<gap c w e := by
  cases e with
  | zero => omega
  | succ e =>
    rw [gap_succ,gap_succ]
    have h1 := Nat.mul_le_mul (show v+c≤w+c by omega) (gap_mono c v w e (by omega))
    have h2 := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left hvw (n:=e) (by omega)) hc
    exact Nat.add_lt_add_of_le_of_lt h1 h2

/-- Root lies strictly above unit scale, for any rational 0<c<1
    represented by numerator c and unit denominator U. -/
theorem unit_below_stationary (c U e : Nat) (hc : 0<c) (hcu : c<U) (he : 0<e) :
    gap c (U-c) e < U^e := by
  unfold gap
  have h1 : U-c+c=U := by omega
  rw [h1]
  have h2 : 0<(U-c)^e := Nat.pow_pos (by omega)
  have h3 := Nat.pow_lt_pow_left (a:=U-c) (b:=U) (n:=e) (by omega) (by omega)
  omega

#print axioms defect_nonneg
#print axioms defect_pos
#print axioms gap_succ
#print axioms gap_strict
#print axioms unit_below_stationary
end TypeTangent7
