import Std
namespace GapLaneHall89
theorem exponent_copies (t k d j : Nat) (_hj : j <= d - 1) :
    2^t * (2^(d-1-j) * 2^k) = 2^(t+k+(d-1-j)) := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega
theorem length_to_exponent (t k d j n a : Nat)
    (hd : 1 <= d) (hj : j <= d-1) (hn : n = t+d-1+k)
    (ha : n = a+j) : a = t+k+(d-1-j) := by omega
theorem copies_bound (d j : Nat) (hd : 2 <= d) (hj : 1 <= j) :
    2^(d-1-j) <= 2^(d-2) := by
  apply Nat.pow_le_pow_right (by decide : 0 < 2)
  omega
theorem unused_slot_count (eligible used k : Nat)
    (he : k <= eligible) (hu : used < k) : 0 < eligible-used := by omega
theorem release_delay (n h L u : Nat) (hr : h+L+u <= n) :
    L+u <= n-h := by omega
theorem total_local_count (hi lo c : Nat) (hc : 1 <= c) :
    hi+c*lo <= c*(hi+lo) := by
  rw [Nat.mul_add]
  have hh : hi <= c*hi := by
    simpa using Nat.mul_le_mul_right hi hc
  omega
theorem dyadic_target_divisibility (k a b : Nat) (hk : 1 <= k) :
    2^(k-1) ∣ a*2^k+b*2^(k-1) := by
  have he : k = (k-1)+1 := by omega
  have hp : 2^k = 2^(k-1)*2 := by
    calc
      2^k = 2^((k-1)+1) := congrArg (fun x : Nat => 2^x) he
      _ = 2^(k-1)*2 := Nat.pow_succ _ _
  refine ⟨2*a+b, ?_⟩
  rw [hp, Nat.mul_add]
  ac_rfl
#print axioms exponent_copies
#print axioms length_to_exponent
#print axioms copies_bound
#print axioms unused_slot_count
#print axioms release_delay
#print axioms total_local_count
#print axioms dyadic_target_divisibility
end GapLaneHall89
