import Std

namespace DomResidue
/-- Eight times the rational envelope f(n). -/
def base (r : Nat) : Nat := if r = 1 then 5 else 8

def F (n : Nat) : Nat := base (n % 3) * 2 ^ (n / 3)

/-- The nine residual inequalities, checked by kernel reduction. -/
theorem residue_ineq (r s : Nat) (hr : r < 3) (hs : s < 3) :
    base r * base s ≤ 8 * base ((r+s)%3) * 2 ^ ((r+s)/3) := by
  have hr' : r=0 ∨ r=1 ∨ r=2 := by omega
  have hs' : s=0 ∨ s=1 ∨ s=2 := by omega
  rcases hr' with h|h|h <;> rcases hs' with k|k|k <;> subst r <;> subst s <;> decide

theorem F_supermul (a b : Nat) : F a * F b ≤ 8 * F (a+b) := by
  have ha := Nat.mod_lt a (by decide : 0 < 3)
  have hb := Nat.mod_lt b (by decide : 0 < 3)
  have hdiv : (a+b)/3 = a/3+b/3+(a%3+b%3)/3 := by
    rw [Nat.add_div (by decide : 0<3)]
    by_cases h : 3 ≤ a%3+b%3
    · have hq : (a%3+b%3)/3 = 1 := by omega
      simp [h,hq]
    · have hq : (a%3+b%3)/3 = 0 := by omega
      simp [h,hq]
  unfold F
  rw [Nat.add_mod a b 3, hdiv, Nat.pow_add, Nat.pow_add]
  have h := Nat.mul_le_mul_right (2^(a/3)*2^(b/3)) (residue_ineq (a%3) (b%3) ha hb)
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

theorem F_period (n : Nat) : F (n+3) = 2*F n := by
  unfold F
  have hm : (n+3)%3 = n%3 := by omega
  have hd : (n+3)/3 = n/3+1 := by omega
  rw [hm,hd,Nat.pow_succ]
  ac_rfl

theorem F_two_le (n : Nat) (hn : 2 ≤ n) : F (n-2) ≤ F n := by
  have h0 : n = (n-2)+2 := by omega
  have h : F (n-2)*F 2 ≤ 8*F ((n-2)+2) := F_supermul _ _
  have hF : F 2 = 8 := by decide
  rw [hF, ←h0] at h
  apply Nat.le_of_mul_le_mul_left (c:=8) _ (by decide)
  simpa only [Nat.mul_comm] using h

/-- Thirty-two times the envelope g(n) for beta. -/
def G (n : Nat) : Nat := if n=3 then 64 else if n=4 then 32 else if n=5 then 64 else 5*F n

theorem G_large (n : Nat) (hn : 6 ≤ n) : G n = 5*F n := by
  have h3 : n ≠ 3 := by omega
  have h4 : n ≠ 4 := by omega
  have h5 : n ≠ 5 := by omega
  simp [G,h3,h4,h5]

theorem F_ge20 (n : Nat) (hn : 6 ≤ n) : 20 ≤ F n := by
  have hq : 2 ≤ n/3 := by omega
  have hp := Nat.pow_le_pow_right (by decide : 0<2) hq
  have hbase : 5 ≤ base (n%3) := by unfold base; split <;> decide
  have h := Nat.mul_le_mul hbase hp
  exact h

theorem F_ge32 (n : Nat) (hn : 8 ≤ n) : 32 ≤ F n := by
  by_cases h : n=8
  · subst n; decide
  have hq : 3 ≤ n/3 := by omega
  have hp := Nat.pow_le_pow_right (by decide : 0<2) hq
  have hbase : 5 ≤ base (n%3) := by unfold base; split <;> decide
  have hx : 40 ≤ F n := Nat.mul_le_mul hbase hp
  omega

theorem product_dominates_sum (x y : Nat) (hx : 16 ≤ x) (hy : 16 ≤ y) :
    8*(x+y) ≤ x*y := by
  have h1 : x=16+(x-16) := by omega
  have h2 : y=16+(y-16) := by omega
  calc
    8*(x+y) = 8*((16+(x-16))+(16+(y-16))) := by
      omega
    _ ≤ (16+(x-16))*(16+(y-16)) := by
      simp only [Nat.mul_add,Nat.add_mul]
      omega
    _ = x*y := by rw [←h1,←h2]

theorem G_large_large (a b : Nat) (ha : 6 ≤ a) (hb : 6 ≤ b) : G a + G b ≤ G (a+b) := by
  have hsum : 6 ≤ a+b := by omega
  rw [G_large a ha,G_large b hb,G_large (a+b) hsum]
  have hx : 16 ≤ F a := by have h := F_ge20 a ha; omega
  have hy : 16 ≤ F b := by have h := F_ge20 b hb; omega
  have h1 := product_dominates_sum (F a) (F b) hx hy
  have h2 := F_supermul a b
  omega

theorem G_large_small (a b : Nat) (ha : 6 ≤ a) (hb : 3 ≤ b) (hb' : b ≤ 5) :
    G a + G b ≤ G (a+b) := by
  have hsum : 6 ≤ a+b := by omega
  have h2 := F_supermul a b
  have hx := F_ge20 a ha
  have hcases : b=3 ∨ b=4 ∨ b=5 := by omega
  rcases hcases with h|h|h <;> subst b
  · have hbF : F 3=16 := by decide
    have hbG : G 3=64 := by decide
    rw [hbF] at h2
    rw [G_large a ha,hbG,G_large (a+3) hsum]
    omega
  · by_cases h : a=7
    · subst a; decide
    have hx' : 32 ≤ F a := by
      by_cases h6 : a=6
      · subst a; decide
      apply F_ge32
      omega
    have hbF : F 4=10 := by decide
    have hbG : G 4=32 := by decide
    rw [hbF] at h2
    rw [G_large a ha,hbG,G_large (a+4) hsum]
    omega
  · have hbF : F 5=16 := by decide
    have hbG : G 5=64 := by decide
    rw [hbF] at h2
    rw [G_large a ha,hbG,G_large (a+5) hsum]
    omega

theorem G_superadd (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) : G a + G b ≤ G (a+b) := by
  by_cases ha' : 6 ≤ a
  · by_cases hb' : 6 ≤ b
    · exact G_large_large a b ha' hb'
    · exact G_large_small a b ha' hb (by omega)
  · by_cases hb' : 6 ≤ b
    · rw [Nat.add_comm (G a) (G b), Nat.add_comm a b]
      exact G_large_small b a hb' ha (by omega)
    · have hca : a=3 ∨ a=4 ∨ a=5 := by omega
      have hcb : b=3 ∨ b=4 ∨ b=5 := by omega
      rcases hca with h|h|h <;> rcases hcb with k|k|k <;> subst a <;> subst b <;> decide

#print axioms G_superadd
#print axioms residue_ineq
#print axioms F_supermul
#print axioms F_period
#print axioms F_two_le
end DomResidue
