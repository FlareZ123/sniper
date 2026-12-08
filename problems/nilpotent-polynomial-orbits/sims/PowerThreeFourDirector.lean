import Std

namespace PowerThreeFourDirector

def rep (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1 + a * rep a n

def off (a k : Int) : Int := 1 + a*(a-1)*k

def terminal (a k c : Int) : Int :=
  let b := off a k
  1 + (a-1)*b + (k-1)*b*(b-1) + c*b*(b-1)*(b-a)

theorem rep_factor (a : Int) (n : Nat) : (a-1)*rep a n = a^n-1 := by
  induction n with
  | zero => simp [rep]
  | succ n ih =>
    rw [rep, Int.pow_succ]
    grind

theorem newton_factor (a k c : Int) :
    terminal a k c - 1 = (a-1)*off a k *
      (1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)) := by
  simp [terminal, off]
  grind

theorem rep_newton (a k c : Int) (t : Nat) (ha : a ≠ 1)
    (h : terminal a k c = a^t) :
    rep a t = off a k * (1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1)) := by
  apply Int.eq_of_mul_eq_mul_left (a := a-1)
  · omega
  · have h1 := rep_factor a t
    have h2 := newton_factor a k c
    rw [h] at h2
    grind

theorem adjacent_factor (a k c : Int) (t : Nat) (ha : a ≠ 1) (ha0 : a ≠ 0)
    (h : terminal a k c = a^(t+1)) :
    rep a t = k*(a*k-1)*(1+(a-1)*(k-1+c*off a k)) := by
  have h1 := rep_newton a k c (t+1) ha h
  rw [rep] at h1
  apply Int.eq_of_mul_eq_mul_left ha0
  unfold off at *
  grind

theorem rep_parity (a : Int) (t : Nat) (ha : a % 2 = 1) :
    rep a t % 2 = (t : Int) % 2 := by
  induction t with
  | zero => simp [rep]
  | succ t ih =>
    rw [rep, Int.add_emod, Int.mul_emod, ha, ih]
    omega

theorem quotient_odd (a k c : Int) (t : Nat) (ha : a % 2 = 1) (hne : a ≠ 1)
    (h : terminal a k c = a^t) : t % 2 = 1 := by
  have h1 := rep_newton a k c t hne h
  have hp := rep_parity a t ha
  have hq : (a-1)%2 = 0 := by omega
  have hB : off a k % 2 = 1 := by
    unfold off
    rw [Int.add_emod, Int.mul_emod, Int.mul_emod a (a-1) 2, ha, hq]
    simp
  have hkk : (k*(k-1))%2 = 0 := by
    rw [Int.mul_emod]
    by_cases hk : k%2 = 0
    · simp [hk]
    · have hk1 : k%2 = 1 := by omega
      have hk2 : (k-1)%2 = 0 := by omega
      simp [hk1, hk2]
  have hP : (a*k*(k-1))%2=0 := by
    rw [show a*k*(k-1)=a*(k*(k-1)) by grind, Int.mul_emod, hkk]
    simp
  have hC : (c*(a-1)*a*k*(a*k-1))%2=0 := by
    rw [show c*(a-1)*a*k*(a*k-1)=(a-1)*(c*a*k*(a*k-1)) by grind, Int.mul_emod, hq]
    simp
  have hn : (off a k * (1+a*k*(k-1)+c*(a-1)*a*k*(a*k-1))) % 2 = 1 := by
    rw [Int.mul_emod, hB, Int.add_emod, Int.add_emod 1 (a*k*(k-1)) 2, hP, hC]
    decide
  rw [h1, hn] at hp
  omega

-- The normalized quotient-three condition cannot hold, even over arbitrary odd a.
theorem ratio_three_no_large_k (a k l : Int) (ha : 3 ≤ a.natAbs)
    (h : a+1 = k*(a*k-1)*l) : k.natAbs ≤ 1 := by
  have hal : a+1 ≠ 0 := by
    intro h0
    have : a = -1 := by omega
    subst a
    omega
  have hl : 1 ≤ l.natAbs := by
    by_cases hn : 1 ≤ l.natAbs
    · exact hn
    · have hz : l = 0 := Int.natAbs_eq_zero.mp (by omega)
      simp [hz] at h
      exact False.elim (hal h)
  have h1 := congrArg Int.natAbs h
  rw [Int.natAbs_mul, Int.natAbs_mul] at h1
  have h2 := Int.natAbs_add_le a 1
  have h3 := Int.natAbs_add_le (a*k-1) 1
  have he : a*k-1+1 = a*k := by omega
  rw [he, Int.natAbs_mul] at h3
  simp at h2 h3
  by_cases hn : k.natAbs ≤ 1
  · exact hn
  · have hk : 2 ≤ k.natAbs := by omega
    have h4 : 2*a.natAbs ≤ a.natAbs*k.natAbs := by
      simpa [Nat.mul_comm] using Nat.mul_le_mul_right a.natAbs hk
    have h5 : 2*(a*k-1).natAbs ≤ k.natAbs*(a*k-1).natAbs := Nat.mul_le_mul_right _ hk
    have h6 : k.natAbs*(a*k-1).natAbs ≤ k.natAbs*(a*k-1).natAbs*l.natAbs := by
      simpa using Nat.mul_le_mul_left (k.natAbs*(a*k-1).natAbs) hl
    omega

theorem unit_pos_bound (a : Int) (ha : 3 ≤ a.natAbs) (hb : (off a 1).natAbs ≤ 2) : False := by
  unfold off at hb
  have hA : a ≥ 3 ∨ a ≤ -3 := by omega
  rcases hA with hA|hA
  · have hprod : 6 ≤ a*(a-1) := by
      have h' := Int.mul_le_mul_of_nonneg_right (show 3 ≤ a by omega) (show 0 ≤ a-1 by omega)
      omega
    omega
  · have hprod : 12 ≤ a*(a-1) := by
      have h' := Int.mul_le_mul_of_nonneg_right (show 3 ≤ -a by omega) (show 0 ≤ 1-a by omega)
      have he : (-a)*(1-a)=a*(a-1) := by grind
      rw [he] at h'
      omega
    omega

theorem unit_neg_bound (a : Int) (ha : 3 ≤ a.natAbs) (hb : (off a (-1)).natAbs ≤ 2) : False := by
  unfold off at hb
  have hA : a ≥ 3 ∨ a ≤ -3 := by omega
  rcases hA with hA|hA
  · have hprod : 6 ≤ a*(a-1) := by
      have h' := Int.mul_le_mul_of_nonneg_right (show 3 ≤ a by omega) (show 0 ≤ a-1 by omega)
      omega
    omega
  · have hprod : 12 ≤ a*(a-1) := by
      have h' := Int.mul_le_mul_of_nonneg_right (show 3 ≤ -a by omega) (show 0 ≤ 1-a by omega)
      have he : (-a)*(1-a)=a*(a-1) := by grind
      rw [he] at h'
      omega
    have hpos : 0 ≤ -(1 + a*(a-1)*(-1)) := by omega
    have hb' : (↑(1+a*(a-1)*(-1)).natAbs : Int) ≤ 2 := by exact_mod_cast hb
    rw [← Int.natAbs_neg] at hb'
    rw [Int.natAbs_of_nonneg hpos] at hb'
    omega

theorem unit_pos_no (a : Int) (ha : 3 ≤ a.natAbs) :
    ¬ off a 1 ∣ 1+a+a*a := by
  intro h
  have hdiff : off a 1 ∣ 2*a := by
    have h' := Int.dvd_sub h (Int.dvd_refl (off a 1))
    have he : 1+a+a*a-off a 1 = 2*a := by unfold off; grind
    rw [he] at h'
    exact h'
  have h2 : off a 1 ∣ 2 := by
    have hm : off a 1 ∣ (a-1)*(2*a) := by
      exact Int.dvd_trans hdiff (Int.dvd_mul_left _ _)
    have hn : off a 1 ∣ 2*off a 1 := Int.dvd_mul_left _ _
    have h' := Int.dvd_sub hn hm
    have he : 2*off a 1-(a-1)*(2*a) = 2 := by unfold off; grind
    rw [he] at h'
    exact h'
  have hb : (off a 1).natAbs ≤ 2 := by
    exact Nat.le_of_dvd (by decide) (Int.natAbs_dvd_natAbs.mpr h2)
  exact unit_pos_bound a ha hb

theorem unit_neg_no (a : Int) (ha : 3 ≤ a.natAbs) :
    ¬ off a (-1) ∣ 1+a+a*a := by
  intro h
  have hdiff : off a (-1) ∣ 2*(a+1) := by
    have h' := Int.dvd_add h (Int.dvd_refl (off a (-1)))
    have he : 1+a+a*a+off a (-1) = 2*(a+1) := by unfold off; grind
    rw [he] at h'
    exact h'
  have h2 : off a (-1) ∣ -2 := by
    have hm : off a (-1) ∣ (2-a)*(2*(a+1)) :=
      Int.dvd_trans hdiff (Int.dvd_mul_left _ _)
    have hn : off a (-1) ∣ 2*off a (-1) := Int.dvd_mul_left _ _
    have h' := Int.dvd_sub hn hm
    have he : 2*off a (-1)-(2-a)*(2*(a+1)) = -2 := by unfold off; grind
    rw [he] at h'
    exact h'
  have hb : (off a (-1)).natAbs ≤ 2 := by
    exact Nat.le_of_dvd (by decide) (Int.natAbs_dvd_natAbs.mpr h2)
  exact unit_neg_bound a ha hb

theorem ratio_three_impossible (a k c : Int) (ha : 3 ≤ a.natAbs) (hk : k ≠ 0) :
    terminal a k c ≠ a^3 := by
  intro h
  have ha1 : a ≠ 1 := by omega
  have ha0 : a ≠ 0 := by omega
  have h1 := adjacent_factor a k c 2 ha1 ha0 h
  have h2 := rep_newton a k c 3 ha1 h
  have he : rep a 2 = a+1 := by simp [rep]; omega
  rw [he] at h1
  have hab := ratio_three_no_large_k a k _ ha h1
  have hka : k.natAbs = 1 := by
    have := Int.natAbs_pos.mpr hk
    omega
  have hkd := Int.natAbs_eq_iff.mp hka
  have he3 : rep a 3 = 1+a+a*a := by simp [rep]; grind
  rw [he3] at h2
  have hd : off a k ∣ 1+a+a*a := ⟨_, h2⟩
  rcases hkd with hk1|hk1
  · subst k
    exact unit_pos_no a ha hd
  · subst k
    exact unit_neg_no a ha hd

-- Uses only the residue consequences of the prime-factor argument stated in the paper.
theorem exceptional_sign_impossible (k : Int) (hk : k ≠ 0)
    (bpos : 0 < off 3 k → off 3 k % 4 = 1)
    (bneg : off 3 k < 0 → off 3 k % 4 = 3)
    (dpos : 0 < 3*k-1 → (3*k-1)%2=1 → (3*k-1)%3=1)
    (dneg : 3*k-1 < 0 → (3*k-1)%2=0 → (1-3*k)%3=2) : False := by
  unfold off at bpos bneg
  by_cases h : k > 0
  · have hb := bpos (by omega)
    have hd := dpos (by omega) (by omega)
    omega
  · have hb := bneg (by omega)
    have hd := dneg (by omega) (by omega)
    omega

#print axioms rep_factor
#print axioms newton_factor
#print axioms rep_newton
#print axioms adjacent_factor
#print axioms quotient_odd
#print axioms ratio_three_impossible
#print axioms exceptional_sign_impossible

theorem even_witness : terminal 9 (-1) (-6120783218391142413232521484) = 9^35 := by
  decide

set_option exponentiation.threshold 1000 in
set_option maxRecDepth 4096 in
theorem even_period : (9 : Int)^560 % 45440 = 1 := by
  decide

theorem even_initial_residue : (9 : Int)^35 % 408960 = (-10791 : Int) % 408960 := by
  decide

#print axioms even_witness
#print axioms even_period
#print axioms even_initial_residue

end PowerThreeFourDirector
