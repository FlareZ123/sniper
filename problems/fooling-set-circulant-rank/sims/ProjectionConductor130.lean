import Lean

/- Arithmetic cores of the two-axis projection expansion and rank gap.
   Galois orbit invariance, the graph, Fourier reduction and parity analysis
   are proved in the accompanying manuscript, not formalized here. -/
namespace ProjectionConductor130

theorem common_odd_level (p z : Nat) (hp : 3 ≤ p) (hz : 1 ≤ z) :
    z + 1 ≤ (p-1)*z := by
  have h := Nat.mul_le_mul_right z (show 2 ≤ p-1 by omega)
  omega

theorem component_slack (A B P Q M c q : Nat)
    (hq : 3 ≤ q) (hc : 1 ≤ c) (hQ : 1 ≤ Q)
    (hBA : A ≤ B) (hcond : A*(q-1) ≤ B*(q-2))
    (hcomp : (q-1)*(c-1) ≤ Q-1)
    (hedge : P+Q ≤ M+c) (hP : 1 ≤ P) (hM : 1 ≤ M) :
    B*(P-1) + A*(Q-1) ≤ B*(M-1) := by
  have hdiff : B ≤ (B-A)*(q-1) := by
    have h1 : B*(q-1) = B*(q-2)+B := by
      have he : q-1 = (q-2)+1 := by omega
      conv => lhs; rw [he, Nat.mul_add, Nat.mul_one]
    have h2 : B*(q-1) = A*(q-1)+(B-A)*(q-1) := by
      have he : B=A+(B-A) := by omega
      conv => lhs; rw [he, Nat.add_mul]
    omega
  have h3 := Nat.mul_le_mul_right (c-1) hdiff
  have h4 := Nat.mul_le_mul_left (B-A) hcomp
  rw [Nat.mul_assoc] at h3
  have h5 : B*(c-1) ≤ (B-A)*(Q-1) := Nat.le_trans h3 h4
  have h6 : (B-A)*(Q-1)+A*(Q-1)=B*(Q-1) := by
    rw [← Nat.add_mul]
    congr 1
    omega
  have h7 : (P-1)+(Q-1) ≤ (M-1)+(c-1) := by omega
  have h8 := Nat.mul_le_mul_left B h7
  rw [Nat.mul_add, Nat.mul_add] at h8
  omega

theorem top_projection_payment (D B K R Y rank : Nat)
    (hR : 1 ≤ R) (hcover : D ≤ Y+B*(R-1))
    (hcost : Y+(B+K)*R ≤ rank) :
    D+B+K+K*(R-1) ≤ rank := by
  have h1 : (B+K)*R = B*(R-1)+B+K+K*(R-1) := by
    calc
      (B+K)*R = (B+K)*((R-1)+1) := by congr 1; omega
      _ = B*(R-1)+B+K+K*(R-1) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.add_mul]
        omega
  omega

theorem top_projection_bound (D C H B K R Y rank : Nat)
    (hR : 2 ≤ R) (hcover : D ≤ Y+B*(R-1))
    (hcost : Y+(H-1)*R ≤ rank) (hdef : H=B+K+1)
    (hgap : C ≤ H+K) : D+C-1 ≤ rank := by
  have hs : H-1=B+K := by omega
  rw [hs] at hcost
  have hpay := top_projection_payment D B K R Y rank (by omega) hcover hcost
  have hmul := Nat.mul_le_mul_left K (show 1 ≤ R-1 by omega)
  rw [Nat.mul_one] at hmul
  omega

theorem top_projection_gap (D C H B K R Y rank m E G : Nat)
    (hm : 2 ≤ m) (hR : m ≤ R) (hcover : D ≤ Y+B*(R-1))
    (hcost : Y+(H-1)*R ≤ rank) (hdef : H=B+K+1)
    (hHC : H ≤ C) (he : H+K=C+E)
    (hg : G ≤ E*(m-1)) : D+C-1+G ≤ rank := by
  have hs : H-1=B+K := by omega
  rw [hs] at hcost
  have hpay := top_projection_payment D B K R Y rank (by omega) hcover hcost
  have hsplit : K=(C-H)+E := by omega
  have h4 : K*(R-1) ≥ (C-H)+G := by
    rw [hsplit, Nat.add_mul]
    have h6 := Nat.mul_le_mul_left (C-H) (show 1 ≤ R-1 by omega)
    rw [Nat.mul_one] at h6
    have h7 := Nat.mul_le_mul_left E (show m-1 ≤ R-1 by omega)
    omega
  omega

theorem lower_orbit_odd_gap (r m z : Nat)
    (hr : 3 ≤ r) (hz : 1 ≤ z)
    (hpos : r ≤ m*(r-2)) :
    r*z + (m*(r-2)-r) ≤ m*((r-1)*z-1) := by
  have h1 : (r-1)*z-1 = (r-2)*z+(z-1) := by
    have h : r-1=(r-2)+1 := by omega
    rw [h, Nat.add_mul, Nat.one_mul]
    omega
  rw [h1, Nat.mul_add, ← Nat.mul_assoc]
  have hs : m*(r-2)=r+(m*(r-2)-r) := by omega
  conv => rhs; rw [hs, Nat.add_mul]
  have h2 := Nat.mul_le_mul_left (m*(r-2)-r) hz
  rw [Nat.mul_one] at h2
  omega

theorem lower_orbit_even (r z : Nat) (hr : 5 ≤ r) (hz : 1 ≤ z) :
    r*z+1 ≤ 2*((r-1)*z-1) := by
  have h1 : 2*((r-1)*z-1) = 2*((r-1)*z)-2 := by
    omega
  rw [h1, ← Nat.mul_assoc]
  have h2 : r+3 ≤ 2*(r-1) := by omega
  have h3 := Nat.mul_le_mul_right z h2
  rw [Nat.add_mul] at h3
  omega

theorem equal_power_first (p q a : Nat) (hp : 2 ≤ p)
    (hq : p+2 ≤ q) (ha : 1 ≤ a) :
    p^a*(q-1) ≤ q^a*(q-2) := by
  cases a with
  | zero => omega
  | succ a =>
    simp only [Nat.pow_succ]
    have h1 : p*(q-1) ≤ q*(q-2) := by
      have h := Nat.mul_le_mul_right (q-1) (show p ≤ q-2 by omega)
      have h2 := Nat.mul_le_mul_left (q-2) (show q-1 ≤ q by omega)
      rw [Nat.mul_comm (q-2) q] at h2
      exact Nat.le_trans h h2
    have h2 : p^a ≤ q^a := Nat.pow_le_pow_left (by omega) a
    have h3 := Nat.mul_le_mul h2 h1
    simpa only [Nat.mul_assoc] using h3

theorem equal_power_23 (a : Nat) (ha : 2 ≤ a) :
    2*(2^a) ≤ 3^a := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : a=1
    · subst a; decide
    · have ha' : 2 ≤ a := by omega
      have hi := ih ha'
      simp only [Nat.pow_succ]
      omega

theorem power_gap_two (q r k : Nat) (hq : 1 ≤ q) (hr : q+2 ≤ r) (hk : 1 ≤ k) :
    q^k+2 ≤ r^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=0
    · subst k; simpa using hr
    · have hi := ih (by omega)
      have h1 := Nat.mul_le_mul_right q hi
      have h2 := Nat.mul_le_mul_left (r^k) (show q ≤ r by omega)
      simp only [Nat.pow_succ]
      rw [Nat.add_mul] at h1
      omega

theorem equal_power_top_margin (q r k : Nat) (hq : 3 ≤ q)
    (hr : q+2 ≤ r) (hk : 1 ≤ k) :
    q^(k+1)+1+(r-2) ≤ (r-2)*r^k := by
  have hgap := power_gap_two q r k (by omega) hr hk
  have h1 := Nat.mul_le_mul_left (r-2) hgap
  rw [Nat.mul_add] at h1
  have h2 := Nat.mul_le_mul_left (q^k) (show q ≤ r-2 by omega)
  rw [Nat.mul_comm (q^k) (r-2)] at h2
  simp only [Nat.pow_succ]
  omega

#print axioms common_odd_level
#print axioms component_slack
#print axioms top_projection_payment
#print axioms top_projection_bound
#print axioms top_projection_gap
#print axioms lower_orbit_odd_gap
#print axioms lower_orbit_even
#print axioms equal_power_first
#print axioms equal_power_23
#print axioms power_gap_two
#print axioms equal_power_top_margin
end ProjectionConductor130
