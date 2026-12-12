import Std

/-! Independent finite-check arithmetic and elementary endpoint obstructions. -/
namespace Primary3Audit87

theorem credit_identity (f N q z : Nat) (hf : f ≤ N) (hz : z ≤ q) :
    f*q + (N-f)*z = N*z + f*(q-z) := by
  have hq : z+(q-z)=q := by omega
  have hN : f+(N-f)=N := by omega
  calc
    f*q + (N-f)*z = f*(z+(q-z))+(N-f)*z := by rw [hq]
    _ = (f+(N-f))*z+f*(q-z) := by
      rw [Nat.mul_add, Nat.add_mul]
      ac_rfl
    _ = N*z+f*(q-z) := by rw [hN]

theorem interval_credit (f g N q z w : Nat)
    (hf : f ≤ g) (hg : g ≤ N) (hz : z ≤ w) (hw : w ≤ q) :
    f*q+(N-f)*z ≤ g*q+(N-g)*w := by
  have hfN : f ≤ N := Nat.le_trans hf hg
  have hzq : z ≤ q := Nat.le_trans hz hw
  calc
    f*q+(N-f)*z = N*z+f*(q-z) := credit_identity f N q z hfN hzq
    _ ≤ N*z+g*(q-z) := Nat.add_le_add_left (Nat.mul_le_mul_right _ hf) _
    _ = g*q+(N-g)*z := (credit_identity g N q z hg hzq).symm
    _ ≤ g*q+(N-g)*w := Nat.add_le_add_left (Nat.mul_le_mul_left _ hz) _

theorem triangle_interval (N zlo zhi slo shi : Nat)
    (hz : zlo ≤ zhi) (hs : slo ≤ shi)
    (h : shi*(shi+1)/2+1 ≤ ((N+1)/2)*zlo) :
    slo*(slo+1)/2+1 ≤ ((N+1)/2)*zhi := by
  have h1 : slo*(slo+1) ≤ shi*(shi+1) := Nat.mul_le_mul hs (by omega)
  have h2 := Nat.div_le_div_right (c:=2) h1
  have h3 := Nat.mul_le_mul_left ((N+1)/2) hz
  omega

theorem endpoint_one (k : Nat) : (k*k+1)%3 ≠ 0 := by
  have h : k%3=0 ∨ k%3=1 ∨ k%3=2 := by omega
  rw [Nat.add_mod, Nat.mul_mod]
  rcases h with h | h | h <;> simp [h]

theorem endpoint_two (k : Nat) : (k*k+k+1)%9 ≠ 0 := by
  have h : k%9=0 ∨ k%9=1 ∨ k%9=2 ∨ k%9=3 ∨ k%9=4 ∨
      k%9=5 ∨ k%9=6 ∨ k%9=7 ∨ k%9=8 := by omega
  rw [Nat.add_mod (k*k+k) 1 9, Nat.add_mod (k*k) k 9, Nat.mul_mod k k 9]
  rcases h with h|h|h|h|h|h|h|h|h <;> simp [h]

#print axioms credit_identity
#print axioms interval_credit
#print axioms triangle_interval
#print axioms endpoint_one
#print axioms endpoint_two
end Primary3Audit87
