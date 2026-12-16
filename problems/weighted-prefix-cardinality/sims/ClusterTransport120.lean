import Std

namespace ClusterTransport120

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

theorem ceilDiv_bounds (a b : Nat) (hb : 0 < b) :
    a ≤ ceilDiv a b * b ∧ ceilDiv a b * b < a+b := by
  unfold ceilDiv
  have h := Nat.div_mul_le_self (a+b-1) b
  have h2 := Nat.mod_add_div (a+b-1) b
  have h3 := Nat.mod_lt (a+b-1) hb
  rw [Nat.mul_comm b ((a+b-1)/b)] at h2
  omega

/-- The allocated ancestor mass always covers the physical demand, with
    an overshoot strictly less than one largest ancestor's descendant mass. -/
theorem clusterRound (m u s : Nat) :
    let T := 2^u * ceilDiv (m*2^s) (3^s)
    m*2^(u+s) ≤ T*3^s ∧ T*3^s < m*2^(u+s)+2^u*3^s := by
  dsimp
  have hb : 0 < (3:Nat)^s := Nat.pow_pos (by decide)
  have h := ceilDiv_bounds (m*2^s) (3^s) hb
  have ha : 0 < (2:Nat)^u := Nat.pow_pos (by decide)
  have h1 := Nat.mul_le_mul_left ((2:Nat)^u) h.1
  have h2 := Nat.mul_lt_mul_of_pos_left h.2 ha
  rw [Nat.mul_add] at h2
  simp only [Nat.pow_add]
  constructor
  · simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h1
  · simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2

/-- Rank interval at a physical descendant of an assigned ancestor. -/
theorem descendantWindow (A s d r j : Nat) (hs : s ≤ A) (hlo : A-s-d ≤ r)
    (hhi : r ≤ A-s) (hj : j ≤ s) : A-s-d ≤ r+j ∧ r+j ≤ A := by omega

/-- The weight of every chosen descendant divides the per-word demand. -/
theorem descendantDivides (A r : Nat) (h : r ≤ A) : (2:Nat)^r ∣ 2^A := by
  exact Nat.pow_dvd_pow 2 h

/-- For an exact bundle, lower leaf weights imply the bound on leaf count. -/
theorem countBound (n A d c : Nat) (h : d ≤ A)
    (hm : c * (2:Nat)^(A-d) ≤ n*2^A) : c ≤ n*2^d := by
  have he : A-d+d=A := by omega
  have hp : (2:Nat)^A=2^(A-d)*2^d := by rw [← Nat.pow_add, he]
  rw [hp] at hm
  have h2 : n*(2^(A-d)*2^d) = (n*2^d)*2^(A-d) := by
    simp only [Nat.mul_assoc, Nat.mul_comm]
  rw [h2] at hm
  exact Nat.le_of_mul_le_mul_right hm (Nat.pow_pos (by decide))

end ClusterTransport120
#print axioms ClusterTransport120.ceilDiv_bounds
#print axioms ClusterTransport120.clusterRound
#print axioms ClusterTransport120.descendantWindow
#print axioms ClusterTransport120.descendantDivides
#print axioms ClusterTransport120.countBound
