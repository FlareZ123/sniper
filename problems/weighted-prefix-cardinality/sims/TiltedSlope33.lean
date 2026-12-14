import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace TiltedSlope33

-- Clearing the denominators of the change in theta/p likelihood
-- when a rank is lowered from A to a.
theorem tilted_rank_loss (r s j A a : Nat) (ha : a ≤ A) (hA : A ≤ j) :
    r^a*s^(j-a)*2^A*r^(A-a) =
      r^A*s^(j-A)*2^a*(2*s)^(A-a) := by
  have h1 : a+(A-a)=A := by omega
  have h2 : (j-A)+(A-a)=j-a := by omega
  have hr : r^a*r^(A-a)=r^A := by rw [← Nat.pow_add,h1]
  have hs : s^(j-A)*s^(A-a)=s^(j-a) := by rw [← Nat.pow_add,h2]
  have ht : 2^a*2^(A-a)=2^A := by rw [← Nat.pow_add,h1]
  calc
    r^a*s^(j-a)*2^A*r^(A-a) = (r^a*r^(A-a))*s^(j-a)*2^A := by ac_rfl
    _ = r^A*s^(j-a)*2^A := by rw [hr]
    _ = r^A*(s^(j-A)*s^(A-a))*(2^a*2^(A-a)) := by rw [hs,ht]
    _ = r^A*s^(j-A)*2^a*(2*s)^(A-a) := by rw [Nat.mul_pow]; ac_rfl

theorem noncritical_spacing (r s m k : Nat) (hr : 2*s < r) (hk : m < k) :
    1 ≤ (r-2*s)*(k-m) := by
  have a : 1 ≤ r-2*s := by omega
  have b : 1 ≤ k-m := by omega
  have c := Nat.mul_le_mul a b
  simpa using c

theorem rank_window (j A s a : Nat) (hA : A ≤ j) (hs : 2*s ≤ A)
    (ha : A-2*s ≤ a) (ha' : a ≤ A-s) :
    a ≤ A ∧ s ≤ A-a ∧ A-a ≤ 2*s ∧ a ≤ j := by omega

theorem dyadic_loss (A s : Nat) (h : 2*s ≤ A) :
    2^A = 2^(A-2*s)*2^(2*s) := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem centered_gap (oldLoss targetLoss gap : Int)
    (h : targetLoss+gap ≤ oldLoss) : gap ≤ oldLoss-targetLoss := by omega

theorem band_count (r s m k B : Nat) (hr : 2*s < r) (_hm : m ≤ k)
    (h : (r-2*s)*(k-m) ≤ B) : k-m ≤ B := by
  have h1 : 1 ≤ r-2*s := by omega
  have h2 : 1*(k-m) ≤ (r-2*s)*(k-m) := Nat.mul_le_mul_right (k-m) h1
  rw [Nat.one_mul] at h2
  exact Nat.le_trans h2 h

#print axioms tilted_rank_loss
#print axioms noncritical_spacing
#print axioms rank_window
#print axioms dyadic_loss
#print axioms centered_gap
#print axioms band_count
end TiltedSlope33
