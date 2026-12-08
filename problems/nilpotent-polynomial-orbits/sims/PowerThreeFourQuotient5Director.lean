import PowerThreeFourDirector

namespace PowerThreeFourDirector

theorem no_quadratic (a k : Int) (n : Nat) (ha : a % 3 = 0)
    (hne : a ≠ 0) (h : terminal a k 0 = a^(n+2)) : False := by
  have ha1 : a ≠ 1 := by omega
  have h1 := adjacent_factor a k 0 (n+1) ha1 hne h
  simp [rep] at h1
  have he : k*k-2*k-1 = a*(rep a n - k*(k*(2-k)-(k-1)+a*k*(k-1))) := by grind
  have hm : (k*k-2*k-1)%3 = 0 := by
    rw [he, Int.mul_emod, ha]
    simp
  rw [Int.sub_emod (k*k-2*k) 1 3, Int.sub_emod (k*k) (2*k) 3, Int.mul_emod k k 3, Int.mul_emod 2 k 3] at hm
  have hk : k%3=0 ∨ k%3=1 ∨ k%3=2 := by omega
  rcases hk with h0|h1'|h2'
  · simp [h0] at hm
  · simp [h1'] at hm
  · simp [h2'] at hm

theorem quotient_five_large (a k c : Int) (ha : a % 3 = 0)
    (haAbs : 9 ≤ a.natAbs) (hk : k ≠ 0) : terminal a k c ≠ a^5 := by
  intro h
  have ha0 : a ≠ 0 := by omega
  have ha1 : a ≠ 1 := by omega
  have hc : c ≠ 0 := by
    intro hz
    subst c
    exact no_quadratic a k 3 ha ha0 h
  let x := a.natAbs
  let y := k.natAbs
  let q := (a-1).natAbs
  let b := (off a k).natAbs
  let u := (k-1+c*off a k).natAbs
  let l := (1+(a-1)*(k-1+c*off a k)).natAbs
  let d := (a*k-1).natAbs
  have hx : 9 ≤ x := haAbs
  have hy : 1 ≤ y := Int.natAbs_pos.mpr hk
  have hq : x ≤ q+1 := by
    have ht := Int.natAbs_add_le (a-1) 1
    have he : a-1+1=a := by omega
    rw [he] at ht
    exact ht
  have hq8 : 8 ≤ q := by omega
  have hB : x*q*y ≤ b+1 := by
    have ht := Int.natAbs_sub_le (off a k) 1
    have he : off a k - 1 = a*(a-1)*k := by unfold off; omega
    rw [he, Int.natAbs_mul, Int.natAbs_mul] at ht
    exact ht
  have hK : (k-1).natAbs ≤ y+1 := Int.natAbs_sub_le k 1
  have hCB : b ≤ (c*off a k).natAbs := by
    rw [Int.natAbs_mul]
    exact Nat.le_mul_of_pos_left _ (Int.natAbs_pos.mpr hc)
  have hS : (c*off a k).natAbs ≤ u+(k-1).natAbs := by
    have ht := Int.natAbs_sub_le (k-1+c*off a k) (k-1)
    have he : k-1+c*off a k-(k-1)=c*off a k := by omega
    rwa [he] at ht
  have hT : x*q*y ≤ u+y+2 := by omega
  have hXQ : 1 ≤ x*q := by
    exact Nat.mul_pos (by omega) (by omega)
  have hm := Nat.mul_le_mul_right y (show 1 ≤ x*q by omega)
  have hm2 := Nat.mul_le_mul_right y (show x*q-1 ≤ x*q by omega)
  have hm3 := Nat.mul_le_mul_left (x*q-1) hy
  rw [Nat.mul_sub_right_distrib (x*q) 1 y] at hm3
  simp at hm3
  have hu : x*q ≤ u+3 := by omega
  have hxx := Nat.mul_le_mul_left x (show x-1 ≤ q by omega)
  rw [Nat.mul_sub_left_distrib] at hxx
  simp at hxx
  have hu2 : x*(x-2) ≤ u := by
    rw [Nat.mul_sub_left_distrib]
    omega
  have hqU : q*u ≤ l+1 := by
    have ht := Int.natAbs_sub_le (1+(a-1)*(k-1+c*off a k)) 1
    have he : 1+(a-1)*(k-1+c*off a k)-1 = (a-1)*(k-1+c*off a k) := by omega
    rw [he, Int.natAbs_mul] at ht
    exact ht
  have hqU2 := Nat.mul_le_mul hq8 hu2
  have h6 : 6*x*x ≤ q*u := by
    have hh : 6*x ≤ 8*(x-2) := by omega
    have ht := Nat.mul_le_mul_left x hh
    have he : x*(8*(x-2)) = 8*(x*(x-2)) := by grind
    rw [he] at ht
    have he2 : x*(6*x)=6*x*x := by grind
    rw [he2] at ht
    omega
  have hx2 : 1 ≤ x*x := Nat.mul_pos (by omega) (by omega)
  have hl : 5*x*x ≤ l := by
    have he : 6*x*x = 5*x*x+x*x := by grind
    rw [he] at h6
    omega
  have hd : x*y ≤ d+1 := by
    have ht := Int.natAbs_add_le (a*k-1) 1
    have he : a*k-1+1=a*k := by omega
    rw [he, Int.natAbs_mul] at ht
    exact ht
  have hxy := Nat.mul_le_mul_left x hy
  simp at hxy
  have hd2 : x-1 ≤ d := by omega
  have hlow : 4*x*x*x ≤ y*d*l := by
    have h1 := Nat.mul_le_mul hd2 hl
    have h2 := Nat.mul_le_mul_right (d*l) hy
    simp at h2
    have h3 := Nat.mul_le_mul_right (x*x) (show 4*x ≤ 5*(x-1) by omega)
    have he : (x-1)*(5*x*x)=5*(x-1)*(x*x) := by grind
    rw [he] at h1
    have he2 : 4*x*(x*x)=4*x*x*x := by grind
    rw [he2] at h3
    have he3 : y*(d*l)=y*d*l := by grind
    rw [he3] at h2
    omega
  have hRep := adjacent_factor a k c 4 ha1 ha0 h
  have hEq : rep a 4 = (a+1)*(a*a+1) := by simp [rep]; grind
  have habs := congrArg Int.natAbs hRep
  rw [hEq, Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_mul] at habs
  change (a+1).natAbs * (a*a+1).natAbs = y*d*l at habs
  have hTop1 : (a+1).natAbs ≤ x+1 := Int.natAbs_add_le a 1
  have hTop2 : (a*a+1).natAbs ≤ x*x+1 := by
    have ht := Int.natAbs_add_le (a*a) 1
    rw [Int.natAbs_mul] at ht
    exact ht
  have hTop3 : (a+1).natAbs < 2*x := by omega
  have hTop4 : (a*a+1).natAbs ≤ 2*(x*x) := by omega
  have hpos : 0 < 2*(x*x) := by omega
  have hUpper : (a+1).natAbs*(a*a+1).natAbs < 4*x*x*x := by
    have h1 := Nat.mul_le_mul_left (a+1).natAbs hTop4
    have h2 := Nat.mul_lt_mul_of_pos_right hTop3 hpos
    have he : (2*x)*(2*(x*x))=4*x*x*x := by grind
    rw [he] at h2
    exact Nat.lt_of_le_of_lt h1 h2
  omega

theorem quotient_five_small (a k c : Int) (ha : a = 3 ∨ a = -3)
    (hk : k ≠ 0) : terminal a k c ≠ a^5 := by
  intro h
  have ha0 : a ≠ 0 := by omega
  have ha1 : a ≠ 1 := by omega
  have h4 := adjacent_factor a k c 4 ha1 ha0 h
  have h5 := rep_newton a k c 5 ha1 h
  have hd : k*(a*k-1) ∣ rep a 4 := ⟨_, h4⟩
  have hb : off a k ∣ rep a 5 := ⟨_, h5⟩
  have hAbs : (rep a 4).natAbs = 40 ∨ (rep a 4).natAbs = 20 := by
    rcases ha with h|h <;> subst a <;> decide
  have hx : a.natAbs = 3 := by omega
  have hD : 3*k.natAbs ≤ (a*k-1).natAbs+1 := by
    have ht := Int.natAbs_add_le (a*k-1) 1
    have he : a*k-1+1=a*k := by omega
    rw [he, Int.natAbs_mul, hx] at ht
    exact ht
  have hD2 : (k*(a*k-1)).natAbs ≤ (rep a 4).natAbs := by
    exact Nat.le_of_dvd (by omega) (Int.natAbs_dvd_natAbs.mpr hd)
  rw [Int.natAbs_mul] at hD2
  have hK : k.natAbs ≤ 3 := by
    by_cases hn : k.natAbs ≤ 3
    · exact hn
    · have h1 : 4 ≤ k.natAbs := by omega
      have h2 : 11 ≤ (a*k-1).natAbs := by omega
      have h3 := Nat.mul_le_mul h1 h2
      omega
  have hcases : k = -3 ∨ k = -2 ∨ k = -1 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases ha with ha|ha <;> subst a <;>
    rcases hcases with h|h|h|h|h|h <;> subst k <;>
    first | exact (by decide : ¬ _ ∣ _) hd | exact (by decide : ¬ _ ∣ _) hb

theorem quotient_five_power (a k c : Int) (s : Nat) (hs : 1 ≤ s)
    (ha : a = (3:Int)^s ∨ a = -(3:Int)^s) (hk : k ≠ 0) :
    terminal a k c ≠ a^5 := by
  have ha3 : a % 3 = 0 := by
    have hd : (3:Int) ∣ (3:Int)^s := by
      cases s with
      | zero => omega
      | succ n => rw [Int.pow_succ]; exact Int.dvd_mul_left _ _
    rcases ha with h|h
    · rw [h]; exact Int.emod_eq_zero_of_dvd hd
    · rw [h, Int.neg_emod, if_pos hd]
  by_cases h : s = 1
  · subst s
    apply quotient_five_small a k c _ hk
    simpa using ha
  · have hAbs : a.natAbs = 3^s := by
      rcases ha with h|h <;> rw [h] <;> simp [Int.natAbs_pow]
    have h9 := Nat.pow_le_pow_right (by decide : 0 < 3) (show 2 ≤ s by omega)
    have hbig : 9 ≤ a.natAbs := by rw [hAbs]; exact h9
    exact quotient_five_large a k c ha3 hbig hk

#print axioms quotient_five_power
#print axioms no_quadratic
#print axioms quotient_five_large
#print axioms quotient_five_small

end PowerThreeFourDirector
