import Std

/-- The arithmetic kernel of the two-line repair capacity bound. -/
theorem odd_capacity (q delta : Nat) (hq : 41 ≤ q)
    (hd : delta ≤ 5) (hmod : (q+1+delta) % 6 = 3)
    (hodd : q % 2 = 1) : (q+2*delta+5)/6 ≤ (q-5)/4 := by
  omega

/-- Pair the out-neighbours of each point on the deleted external line. -/
theorem even_capacity (q : Nat) (hq : 8 ≤ q) :
    (q/2+1)/2 ≤ q/2-1 := by omega

/-- A Hall charge, after multiplying all charges by six. -/
theorem mixed_block_charge (q delta two three : Nat)
    (hdeg : 2*(two+three) ≤ q+delta) (hd : two ≤ delta) :
    3*two+2*three ≤ q+2*delta := by omega

/-- Each available line serves at most two point-line request types. -/
theorem two_type_capacity (requests C available incidences : Nat)
    (hlo : (2*C)*requests ≤ incidences)
    (hhi : incidences ≤ 2*available) : C*requests ≤ available := by
  rw [Nat.mul_assoc] at hlo
  omega

theorem even_deficit (q : Nat) (hq : 8 ≤ q) :
    q*q+2*q+3 = (q*q+q+1-1)+(q+3) := by omega

theorem odd_deficit (q : Nat) (hq : 41 ≤ q) :
    q*q+2*q+2 = (q*q+q+1-2)+(q+3) := by omega

theorem repaired_overlap (q a b c : Nat) (hq : 5 ≤ q)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2) : a+b+c ≤ q+3-2 := by omega

/-- Double-counting incidence contradiction once all replications are at least k-1. -/
theorem uniform_degree_contradiction (k n m : Nat) (hk : 2 ≤ k)
    (hinc : (k-1)*n ≤ k*m) (hm : m+k ≤ n) (hn : n < k*k) : False := by
  have h := Nat.mul_le_mul_left k hm
  rw [Nat.mul_add] at h
  have hkn : k*n = (k-1)*n+n := by
    have he : k = (k-1)+1 := by omega
    calc
      k*n = ((k-1)+1)*n := congrArg (· * n) he
      _ = (k-1)*n+n := by simp [Nat.add_mul]
  omega

/-- Pair coverage forces the larger replication above the degree threshold. -/
theorem replication_threshold (k n r : Nat) (hk : 2 ≤ k)
    (hn : (k-2)*(k-1)+1 < n) (hcover : n-1 ≤ r*(k-1)) : k-1 ≤ r := by
  by_cases h : k-1 ≤ r
  · exact h
  · have hr : r ≤ k-2 := by omega
    have hm := Nat.mul_le_mul_right (k-1) hr
    omega

#print axioms odd_capacity
#print axioms even_capacity
#print axioms mixed_block_charge
#print axioms two_type_capacity
#print axioms even_deficit
#print axioms odd_deficit
#print axioms repaired_overlap
#print axioms uniform_degree_contradiction
#print axioms replication_threshold
