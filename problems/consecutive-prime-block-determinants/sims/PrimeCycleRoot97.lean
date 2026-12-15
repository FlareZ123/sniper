import Std.Tactic

namespace PrimeCycleRoot97

theorem even_of_odd_mul (a b : Int) (ha : a % 2 = 1) (h : 2 ∣ a * b) : 2 ∣ b := by
  have h0 := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod, ha, Int.one_mul] at h0
  exact Int.dvd_of_emod_eq_zero (by simpa using h0)

theorem cancel_two (a b : Int) (h : 2*a ∣ 2*b) : a ∣ b := by
  obtain ⟨c,hc⟩ := h
  refine ⟨c, Int.eq_of_mul_eq_mul_left (by decide : (2:Int) ≠ 0) ?_⟩
  simpa only [Int.mul_assoc] using hc

theorem pow2_odd_cancel (n : Nat) (a b : Int) (ha : a % 2 = 1)
    (h : (2:Int)^n ∣ a*b) : (2:Int)^n ∣ b := by
  induction n generalizing b with
  | zero => simp
  | succ n ih =>
    have hd : (2:Int) ∣ a*b := Int.dvd_trans (by rw [Int.pow_succ]; exact Int.dvd_mul_left _ 2) h
    obtain ⟨c,hc⟩ := even_of_odd_mul a b ha hd
    have h' : (2:Int)*2^n ∣ 2*(a*c) := by
      simpa only [Int.pow_succ, hc, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using h
    have hh := ih c (cancel_two _ _ h')
    rw [hc, Int.pow_succ, Int.mul_comm ((2:Int)^n) 2]
    exact Int.mul_dvd_mul_left 2 hh

theorem deficit_cancel (n m : Nat) (a b : Int)
    (ha : ¬ (2:Int)^n ∣ a) (h : (2:Int)^(n+m) ∣ a*b) : (2:Int)^(m+1) ∣ b := by
  induction n generalizing a b with
  | zero => simp at ha
  | succ n ih =>
    by_cases he : (2:Int) ∣ a
    · obtain ⟨c,hc⟩ := he
      have hn : ¬ (2:Int)^n ∣ c := by
        intro hh
        apply ha
        rw [hc, Int.pow_succ, Int.mul_comm ((2:Int)^n) 2]
        exact Int.mul_dvd_mul_left 2 hh
      have heq : n+1+m = (n+m)+1 := by omega
      have h' : (2:Int)*2^(n+m) ∣ 2*(c*b) := by
        simpa only [Nat.succ_eq_add_one, heq, Int.pow_succ, hc, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using h
      exact ih c b hn (cancel_two _ _ h')
    · have hodd : a % 2 = 1 := by
        have hh := Int.emod_nonneg a (by decide : (2:Int) ≠ 0)
        have ht := Int.emod_lt_of_pos a (by decide : (0:Int)<2)
        have hne : a % 2 ≠ 0 := fun h0 => he (Int.dvd_of_emod_eq_zero h0)
        omega
      have hd := pow2_odd_cancel (n+1+m) a b hodd h
      apply Int.dvd_trans _ hd
      rw [show n+1+m = (m+1)+n by omega]; simp only [Int.pow_add]
      exact Int.dvd_mul_right _ _


theorem pow2_mono (n m : Nat) (h : n ≤ m) : (2:Int)^n ∣ (2:Int)^m := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
  rw [hk, Int.pow_add]
  exact Int.dvd_mul_right _ _

theorem linear_root_class (s : Nat) (a b x y : Int)
    (hp : ¬ (2 ∣ a ∧ 2 ∣ b))
    (hx : (2:Int)^s ∣ a*x+b) (hy : (2:Int)^s ∣ a*y+b) :
    (2:Int)^s ∣ x-y := by
  cases s with
  | zero => simp
  | succ s =>
    have he : ¬ (2:Int) ∣ a := by
      intro ha
      have hd := Int.dvd_trans (pow2_mono 1 (s+1) (by omega)) hx
      have hb : (2:Int) ∣ b := by
        have h0 := Int.dvd_sub hd (Int.dvd_trans ha (Int.dvd_mul_right a x))
        have heq : a*x+b-a*x=b := by omega
        simpa only [heq, Int.pow_one] using h0
      exact hp ⟨ha,hb⟩
    have hodd : a % 2 = 1 := by
      have hn := Int.emod_nonneg a (by decide : (2:Int) ≠ 0)
      have ht := Int.emod_lt_of_pos a (by decide : (0:Int)<2)
      have hz : a % 2 ≠ 0 := fun h0 => he (Int.dvd_of_emod_eq_zero h0)
      omega
    apply pow2_odd_cancel (s+1) a (x-y) hodd
    have heq : (a*x+b)-(a*y+b)=a*(x-y) := by rw [Int.mul_sub]; omega
    simpa only [heq] using Int.dvd_sub hx hy

theorem quad_diff (a b c x y : Int) :
    (a*x*x+b*x+c)-(a*y*y+b*y+c)=(x-y)*(a*(x+y)+b) := by
  simp only [Int.sub_mul, Int.mul_add, Int.mul_assoc]
  have h1 : x*(a*x)=a*(x*x) := by ac_rfl
  have h2 : y*(a*x)=x*(a*y) := by ac_rfl
  have h3 : y*(a*y)=a*(y*y) := by ac_rfl
  rw [h1,h2,h3,Int.mul_comm x b,Int.mul_comm y b]
  omega

theorem quadratic_root_class (s : Nat) (a b c x y z : Int) (hs : 1 ≤ s)
    (hxy : ¬ (2:Int)^s ∣ x-y) (hxz : ¬ (2:Int)^s ∣ x-z) (hyz : ¬ (2:Int)^s ∣ y-z)
    (hx : (2:Int)^(s+s) ∣ a*x*x+b*x+c)
    (hy : (2:Int)^(s+s) ∣ a*y*y+b*y+c)
    (hz : (2:Int)^(s+s) ∣ a*z*z+b*z+c) :
    2 ∣ a ∧ 2 ∣ b ∧ 2 ∣ c := by
  have hdxy : (2:Int)^(s+1) ∣ a*(x+y)+b :=
    deficit_cancel s s (x-y) (a*(x+y)+b) hxy (by simpa only [quad_diff] using Int.dvd_sub hx hy)
  have hdxz : (2:Int)^(s+1) ∣ a*(x+z)+b :=
    deficit_cancel s s (x-z) (a*(x+z)+b) hxz (by simpa only [quad_diff] using Int.dvd_sub hx hz)
  have hfact : (a*(x+y)+b)-(a*(x+z)+b)=(y-z)*a := by
    rw [Int.mul_comm (y-z) a, Int.mul_sub, Int.mul_add, Int.mul_add]; omega
  have h4 : (2:Int)^(1+1) ∣ a := deficit_cancel s 1 (y-z) a hyz (by simpa only [hfact] using Int.dvd_sub hdxy hdxz)
  have ha : (2:Int) ∣ a := Int.dvd_trans (pow2_mono 1 2 (by decide)) h4
  have hb : (2:Int) ∣ b := by
    have hp := Int.dvd_trans (pow2_mono 1 (s+1) (by omega)) hdxy
    have h0 := Int.dvd_sub hp (Int.dvd_trans ha (Int.dvd_mul_right a (x+y)))
    have heq : a*(x+y)+b-a*(x+y)=b := by omega
    simpa only [heq, Int.pow_one] using h0
  have hc : (2:Int) ∣ c := by
    have hval := Int.dvd_trans (pow2_mono 1 (s+s) (by omega)) hx
    have hax := Int.dvd_trans ha (Int.dvd_mul_right a x)
    have haxx := Int.dvd_trans hax (Int.dvd_mul_right (a*x) x)
    have hbx := Int.dvd_trans hb (Int.dvd_mul_right b x)
    have h0 := Int.dvd_sub (Int.dvd_sub hval haxx) hbx
    have heq : a*x*x+b*x+c-a*x*x-b*x=c := by omega
    simpa only [heq, Int.pow_one] using h0
  exact ⟨ha,hb,hc⟩

#print axioms deficit_cancel
#print axioms linear_root_class
#print axioms quadratic_root_class
end PrimeCycleRoot97
