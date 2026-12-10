import Std

/-! Arithmetic core of the balanced phase construction for the first
exceptional remainder. This file checks the all-parameter floor carry,
periodicity, recurrence and final flags. It is not a formalization of the
entire graph coloring argument. -/
namespace BalancedPhase111

abbrev B (r e j : Nat) : Nat := j * e / r

def step (r e j : Nat) : Int := (B r e (j+1) : Int) - B r e j

def flag (r e a l : Nat) : Int :=
  (B r e (a+l) : Int) - B r e a - B r e l

theorem floor_add (r e a l : Nat) (hr : 0 < r) :
    B r e (a+l) = B r e a + B r e l +
      (if r ≤ (a*e)%r + (l*e)%r then 1 else 0) := by
  simp only [B, Nat.add_mul]
  exact Nat.add_div hr

theorem flag_binary (r e a l : Nat) (hr : 0 < r) :
    flag r e a l = 0 ∨ flag r e a l = 1 := by
  have h := floor_add r e a l hr
  unfold flag
  split at h <;> omega

theorem step_binary (r e j : Nat) (hr : 0 < r) (he : e < r) :
    step r e j = 0 ∨ step r e j = 1 := by
  have h := flag_binary r e j 1 hr
  have hb : B r e 1 = 0 := by simp [B, Nat.div_eq_of_lt he]
  unfold step
  unfold flag at h
  rw [hb] at h
  omega

theorem flag_initial (r e a : Nat) (he : e < r) :
    flag r e a 1 = step r e a := by
  have hb : B r e 1 = 0 := by simp [B, Nat.div_eq_of_lt he]
  simp [flag, step, hb]

theorem flag_recurrence (r e a l : Nat) :
    flag r e a (l+1) = flag r e a l + step r e (a+l) - step r e l := by
  unfold flag step
  rw [Nat.add_assoc]
  omega

theorem B_period (r e a : Nat) (hr : 0 < r) : B r e (a+r) = B r e a + e := by
  unfold B
  rw [Nat.add_mul, Nat.add_mul_div_left _ _ hr]

theorem step_period (r e a : Nat) (hr : 0 < r) : step r e (a+r) = step r e a := by
  unfold step
  have h : a + r + 1 = (a+1)+r := by omega
  rw [h, B_period r e (a+1) hr, B_period r e a hr]
  omega

theorem B_final (r e : Nat) (he : 0 < e) (her : e < r) : B r e (r-1) = e-1 := by
  have hr : 0 < r := by omega
  apply (Nat.div_eq_iff hr).2
  have h1 : (r-1)*e + e = r*e := by
    have h : r-1+1=r := by omega
    calc
      (r-1)*e + e = (r-1+1)*e := by rw [Nat.add_mul, Nat.one_mul]
      _ = r*e := by rw [h]
  have h2 : (e-1)*r + r = r*e := by
    have h : e-1+1=e := by omega
    calc
      (e-1)*r+r = (e-1+1)*r := by rw [Nat.add_mul, Nat.one_mul]
      _ = e*r := by rw [h]
      _ = r*e := Nat.mul_comm e r
  omega

theorem final_flag (r e a : Nat) (he : 0 < e) (her : e < r) :
    flag r e a (r-1) = 1 - step r e (a+r-1) := by
  have hr : 0 < r := by omega
  have h1 := B_period r e a hr
  have h2 := B_final r e he her
  have h3 : a + (r-1) = a+r-1 := by omega
  have h4 : a+r-1+1 = a+r := by omega
  unfold flag step
  rw [h3, h4, h1, h2]
  omega

theorem zero_flags (r a l : Nat) : flag r 0 a l = 0 := by
  simp [flag, B]

theorem hole_bit (r e a l : Nat) (hr : 0 < r) :
    let v := 1 + step r e l - step r e (a+l) - flag r e a l
    v = 0 ∨ v = 1 := by
  dsimp
  have h := flag_recurrence r e a l
  have hb := flag_binary r e a (l+1) hr
  omega

def sumN (D : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN D n + D n

theorem sumN_constant (D : Nat → Int) (n : Nat) (c : Int)
    (h : ∀ i, i < n → D i = c) : sumN D n = (n : Int) * c := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    rw [sumN, ih (fun i hi => h i (by omega)), h n (by omega)]
    simp [Int.add_mul]

theorem sumN_sub (C N : Nat → Int) (m : Nat) :
    sumN (fun i => C i - N i) m = sumN C m - sumN N m := by
  induction m with
  | zero => simp [sumN]
  | succ m ih =>
    simp only [sumN, ih]
    omega

theorem visit_conservation (C N : Nat → Int) (m : Nat) (hm : 0 < m)
    (hstep : ∀ x, x < m → C (x+1) - C x = N (x+1) - N x)
    (htotal : sumN C m = sumN N m) : ∀ x, x < m → C x = N x := by
  have hconst : ∀ x, x ≤ m → C x - N x = C 0 - N 0 := by
    intro x
    induction x with
    | zero => simp
    | succ x ih =>
      intro hx
      have a := hstep x (by omega)
      have b := ih (by omega)
      omega
  have hsum := sumN_constant (fun i => C i - N i) m (C 0 - N 0)
    (fun i hi => hconst i (by omega))
  rw [sumN_sub, htotal, Int.sub_self] at hsum
  have hcast : (m : Int) ≠ 0 := by omega
  have hz : C 0 - N 0 = 0 := by
    exact (Int.mul_eq_zero.mp hsum.symm).resolve_left hcast
  intro x hx
  have hh := hconst x (by omega)
  omega

#print axioms floor_add
#print axioms flag_binary
#print axioms step_binary
#print axioms flag_initial
#print axioms flag_recurrence
#print axioms B_period
#print axioms step_period
#print axioms B_final
#print axioms final_flag
#print axioms zero_flags
#print axioms hole_bit
#print axioms visit_conservation
end BalancedPhase111
