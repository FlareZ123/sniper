import Std
namespace FourierRatio27

def threeTwice (s r : Int) : Int :=
  if r = 0 then -s*(s+1)
  else if r = 1 then s*(s+1)
  else (s+1)*(3*s+2)

theorem three_shift (s r z : Int) : (3 : Int) ∣ threeTwice (s+3*z) r - threeTwice s r := by
  by_cases h0 : r = 0
  · simp only [threeTwice, if_pos h0]
    refine ⟨-z*(2*s+3*z+1), ?_⟩
    grind
  · by_cases h1 : r = 1
    · simp only [threeTwice, if_neg h0, if_pos h1]
      refine ⟨z*(2*s+3*z+1), ?_⟩
      grind
    · simp only [threeTwice, if_neg h0, if_neg h1]
      refine ⟨6*s*z+9*z*z+5*z, ?_⟩
      grind

theorem three_table : ∀ s r : Fin 3,
    (3 : Int) ∣ threeTwice (Int.ofNat s.val) (Int.ofNat r.val) →
    3*s.val+r.val = 0 ∨ 3*s.val+r.val = 1 ∨
    3*s.val+r.val = 6 ∨ 3*s.val+r.val = 7 ∨ 3*s.val+r.val = 8 := by decide

theorem carry_certificate (p m T : Int) (hp : p=2*m+1) (hT : 2*T=m*(m+1)) :
    8*(-T)=1-p*p := by grind

theorem binom_down (q : Int) : q*(q-1)-q*(q+1) = -2*q := by grind
theorem binom_up (q : Int) : q*(q+1)-q*(q-1) = 2*q := by grind

def primeLike (p : Int) : Prop := ∀ a b : Int, p ∣ a*b → p ∣ a ∨ p ∣ b

theorem lift_scaled (p q W C : Int) (hp : primeLike p)
    (hW : p ∣ 8*W-1) (hS : p ∣ -q*W+C*q)
    (hn : ¬ p ∣ 8*C-1) : p ∣ q := by
  have h1 := Int.dvd_mul_of_dvd_right (b := (8 : Int)) hS
  have h2 := Int.dvd_mul_of_dvd_right (b := q) hW
  have hh := Int.dvd_add h1 h2
  have heq : 8*(-q*W+C*q)+q*(8*W-1)=(8*C-1)*q := by grind
  rw [heq] at hh
  exact (hp (8*C-1) q hh).resolve_left hn

theorem seven_carries :
    (1+2+4 : Int) % 7 = 0 ∧
    ∀ l : Fin 6, ((3*(l.val+1))%7 + (5*(l.val+1))%7 - (l.val+1))/7 =
      (if l.val=0 ∨ l.val=1 ∨ l.val=3 then 1 else 0) := by decide

theorem seven_lift (q W : Int) (hW : (7 : Int) ∣ W)
    (hS : (7 : Int) ∣ -q*W+q) : (7 : Int) ∣ q := by
  have h1 := Int.dvd_mul_of_dvd_right (b := q) hW
  have hh := Int.dvd_add hS h1
  have heq : -q*W+q+q*W=q := by grind
  rw [heq] at hh
  exact hh

theorem terminal_residue (n k e : Int) (hk0 : 2 ≤ k) (hk1 : k ≤ n-4)
    (he0 : -3 ≤ e) (he1 : e ≤ 1) (h : n ∣ k-e) : False := by
  have hm := Int.emod_eq_zero_of_dvd h
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ k-e) (by omega : k-e < n)] at hm
  omega

end FourierRatio27
