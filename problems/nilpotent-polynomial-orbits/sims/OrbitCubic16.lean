import OrbitPeriod16

namespace OrbitPeriod16

/- A four-step first-hit family for powers of 3, disproving the naive
   "divisors plus 2" extrapolation.  Entire arithmetic progression. -/
def cubic (r c : Int) : P :=
  let z := sub (.c r) .x
  let quad := .mul (.mul (.c (-5)) z) (sub z (.c 1))
  let cub := .mul (.mul (.mul (.c c) z) (sub z (.c 1))) (sub z (.c 3))
  sub (.c r) (.add (.add (.add (.c 1) (.mul (.c 2) z)) quad) cub)

theorem ev_cubic (r c x : Int) : ev (cubic r c) (r-x) =
    r-(1+2*x-5*x*(x-1)+c*x*(x-1)*(x-3)) := by
  simp [cubic, ev, ev_sub]
  grind

theorem cubic_four (r c : Int) (_hr : 3<r) (hc : r = -2805 - 14352*c) :
    First (cubic r c) r 4 := by
  let p := cubic r c
  have h0 : ev p r=r-1 := by
    have H := ev_cubic r c 0
    simpa [p] using H
  have h1 : ev p (r-1)=r-3 := by
    have H := ev_cubic r c 1
    change ev p (r-1) = _ at H
    omega
  have h2 : ev p (r-3)=r+23 := by
    have H := ev_cubic r c 3
    change ev p (r-3) = _ at H
    omega
  have h3 : ev p (r+23)=0 := by
    have H := ev_cubic r c (-23)
    have he : r-(-23)=r+23 := by omega
    rw [he] at H
    change ev p (r+23) = _ at H
    omega
  have hi1 : orbit p r 1=r-1 := h0
  have hi2 : orbit p r 2=r-3 := by rw [orbit,hi1,h1]
  have hi3 : orbit p r 3=r+23 := by rw [orbit,hi2,h2]
  have hi4 : orbit p r 4=0 := by rw [orbit,hi3,h3]
  refine ⟨by decide,hi4,?_⟩
  intro i hi
  have he : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  rcases he with h|h|h|h
  · subst i; simp [orbit]; omega
  · rw [h,hi1]; omega
  · rw [h,hi2]; omega
  · rw [h,hi3]; omega

theorem power_mod_period (t : Nat) : (3:Nat)^(132*t)%4784=1 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Nat.mul_succ,Nat.pow_add,Nat.mul_mod,ih]

theorem power_mod_55 (t : Nat) : (3:Nat)^(55+132*t)%4784=1979 := by
  rw [Nat.pow_add,Nat.mul_mod,power_mod_period]

theorem power_mod_55_large (t : Nat) : (3:Nat)^(55+132*t)%14352=11547 := by
  let n : Nat := (3:Nat)^(55+132*t)
  have h := power_mod_55 t
  have h3 : 3∣n := by
    dsimp [n]
    have he : 55+132*t=(54+132*t)+1 := by omega
    rw [he,Nat.pow_succ]
    exact Nat.dvd_mul_left 3 _
  have h4 : n%4784=1979 := h
  have h5 : n=4784*(n/4784)+1979 := by omega
  have h6 : n%3=0 := Nat.mod_eq_zero_of_dvd h3
  omega

theorem cubic_congruence (r : Nat) (hr : 3<r) (hm : r%14352=11547) :
    ∃ p : P, First p (r:Int) 4 := by
  let c : Int := -((r:Int)+2805)/14352
  have h : (r:Int)=-2805-14352*c := by
    dsimp [c]
    omega
  exact ⟨cubic r c,cubic_four r c (by omega) h⟩

theorem three_power_four (t : Nat) :
    ∃ p : P, First p ((3:Int)^(55+132*t)) 4 := by
  let n : Nat := (3:Nat)^(55+132*t)
  have hr : 3<n := by
    have H : (9:Nat)≤n := Nat.pow_le_pow_right (by decide : 0<(3:Nat)) (by omega : 2≤55+132*t)
    omega
  have H := cubic_congruence n hr (power_mod_55_large t)
  simpa [n] using H

theorem three_power_four_not_divisor (t : Nat) :
    (∃ p : P, First p ((3:Int)^(55+132*t)) 4) ∧ ¬4∣(3:Nat)^(55+132*t) := by
  refine ⟨three_power_four t,?_⟩
  have h : ∀ n : Nat, (3:Nat)^n%2=1 := by
    intro n
    induction n with
    | zero => decide
    | succ n ih => rw [Nat.pow_succ,Nat.mul_mod,ih]
  intro hd
  have h2 : 2∣(3:Nat)^(55+132*t) := Nat.dvd_trans (by decide : 2∣4) hd
  have hm := Nat.mod_eq_zero_of_dvd h2
  have hn := h (55+132*t)
  omega

#print axioms cubic_four
#print axioms cubic_congruence
#print axioms three_power_four_not_divisor
end OrbitPeriod16
