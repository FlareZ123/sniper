import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace NearLinear33

-- The transformed suffix, the reserved prefix and the multiplicity
-- amplification recover the input coin exactly, even when d varies.
theorem high_shift_mass (H d s A : Nat) (hd : d ≤ H)
    (ha : H+3+s ≤ A) :
    2^(H-d+1) * (2^(d+2+s) * 2^(A-(H+3+s))) = 2^A := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

theorem high_shift_length (k A H s : Nat) (ha : H+3+s ≤ A)
    (hk : A ≤ k) :
    (A-(H+3+s)) + (k-A+s) = k-(H+3) := by omega

theorem middle_lane_mass (H d h A : Nat) (hd : d ≤ H)
    (ha : H+h+d ≤ A) :
    2^d * 2^(H-d+(h+d)+(A-(H+h+d))) = 2^A := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem middle_lane_length (A B H d h : Nat) (hd : d ≤ H)
    (ha : H+h+d ≤ A) (hb : h+d+3 ≤ B) :
    (H-d+(h+d)+(A-(H+h+d))) +
      (d+3+(h+d)+(B-(h+d+3))) = A+B := by omega

theorem header_capacity (n h d : Nat) (hn : n ≤ 2^h) :
    2^d*n ≤ 2^(h+d) := by
  rw [Nat.pow_add, Nat.mul_comm (2^h)]
  exact Nat.mul_le_mul_left _ hn

-- One all-a continuation and exactly 2^(d+1)-2 one-extra-b continuations.
theorem marker_mass (d t : Nat) :
    2^(t+1) + (2^(d+1)-2)*2^t = 2^(t+1+d) := by
  have h : 2 ≤ 2^(d+1) := by
    rw [Nat.pow_succ]
    have hp : 0 < 2^d := Nat.pow_pos (by decide)
    omega
  calc
    2^(t+1) + (2^(d+1)-2)*2^t = (2+(2^(d+1)-2))*2^t := by
      rw [Nat.add_mul, Nat.pow_succ 2 t, Nat.mul_comm 2 (2^t)]
    _ = 2^(d+1)*2^t := by
      have he : 2 + (2^(d+1)-2) = 2^(d+1) := by omega
      rw [he]
    _ = 2^(t+1+d) := by
      rw [← Nat.pow_add]
      congr 1
      omega


-- If the post-removal stock has a coin above rank r, the still unpaid
-- demand below that survivor is a binary remainder. Every lower rank
-- then spends at most one available coin, and the next remainder shrinks.
theorem greedy_binary_step (v q : Nat) (hq : 0 < q)
    (hv : v < 2*q) : v/q ≤ 1 ∧ v%q < q ∧ v/q*q + v%q=v := by
  refine ⟨?_,Nat.mod_lt _ hq,?_⟩
  · exact Nat.lt_succ_iff.mp ((Nat.div_lt_iff_lt_mul hq).2 (by simpa [Nat.mul_comm] using hv))
  · simpa [Nat.add_comm,Nat.mul_comm] using Nat.mod_add_div v q

-- At a sufficiently late depth the protected reserve cost is fixed;
-- the low-rank inputs contribute a total below a known binary digit cap.
theorem low_demand_cap (n h A0 : Nat) (hn : n ≤ 2^h) :
    n*2^A0 ≤ 2^(h+A0) := by
  rw [Nat.pow_add]
  exact Nat.mul_le_mul_right _ hn

#print axioms high_shift_mass
#print axioms high_shift_length
#print axioms middle_lane_mass
#print axioms middle_lane_length
#print axioms header_capacity
#print axioms marker_mass
#print axioms greedy_binary_step
#print axioms low_demand_cap
end NearLinear33
