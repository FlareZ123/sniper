import Std
namespace OddAllocation56
theorem complement_odd (M x : Nat) (hx : x < M) :
    2*x+1 + (2*(M-1-x)+1) = 2*M := by omega
theorem complement_involutive (M x : Nat) (hx : x < M) :
    M-1-(M-1-x) = x := by omega
theorem complement_fixed (M x : Nat) (hx : x < M) :
    M-1-x = x ↔ 2*x+1 = M := by omega
theorem even_sum_pair (M u x : Nat) (hx : x < M) (hu : x < u) (hy : u-1-x < M) :
    (2*x+1) + (2*(u-1-x)+1) = 2*u := by omega
theorem distinct_pair_criterion (u x : Nat) (hx : x < u) :
    x < u-1-x ↔ 2*x+1 < u := by omega
theorem pair_index_range (M u x : Nat) (hx : x < M) (hu : x < u) :
    u-1-x < M ↔ u ≤ M+x := by omega
theorem residual_parity (P M D v : Nat) (hP : 0 < P)
    (hM : 1024*P < M) (hD : 1024*P ≤ D) (hD' : D < 2*M+1024*P)
    (hv : v ≤ 145*P) :
    879*P ≤ D-v ∧ D-v < 2*M+1024*P ∧ 1024*P ≤ 4*M-(D-v) := by omega
theorem forbidden_pair_room (P : Nat) (hP : 0 < P) : 72*P+2 < 219*P := by omega
theorem residual_largest_room (P t q s M : Nat) (ht : 0 < t)
    (hq : 0 < q) (hs : s ≤ P) (hM : 100*P*t ≤ M) :
    74*P*t + 2*s ≤ q*M := by
  have h1 : P ≤ P*t := by
    simpa using Nat.mul_le_mul_left P ht
  have h2 : 100*(P*t) ≤ M := by simpa [Nat.mul_assoc] using hM
  have h3 : 74*(P*t)+2*s ≤ 100*(P*t) := by omega
  have h4 : M ≤ q*M := by
    simpa using Nat.mul_le_mul_right M hq
  simpa [Nat.mul_assoc] using Nat.le_trans h3 (Nat.le_trans h2 h4)
theorem remaining_divisible (T U V p : Nat) (h : T=U+V) (hT : p ∣ T) (hU : p ∣ U) : p ∣ V := by
  have e : V = T-U := by omega
  rw [e]
  exact Nat.dvd_sub hT hU
#print axioms complement_odd
#print axioms complement_involutive
#print axioms complement_fixed
#print axioms even_sum_pair
#print axioms distinct_pair_criterion
#print axioms pair_index_range
#print axioms residual_parity
#print axioms forbidden_pair_room
#print axioms residual_largest_room
#print axioms remaining_divisible
end OddAllocation56
