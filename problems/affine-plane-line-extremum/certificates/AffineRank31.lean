import Std.Tactic

namespace AffineRank31

-- All quantities are integer ranks multiplied by q. No division or reals.
theorem rank_gap (q m j : Nat) (hm : m ≤ q) (hj : j ≤ q) :
    q * (m-j) + min (j*(q-m)) (m*(q-j)) = m*(q-j) := by
  by_cases h : j ≤ m
  · have h1 := Nat.mul_le_mul_left q h
    have h2 := Nat.mul_le_mul_left j hm
    have h3 := Nat.mul_le_mul_left m hj
    have eq : q*(m-j)+j*(q-m)=m*(q-j) := by
      simp only [Nat.mul_sub_left_distrib]
      have hqm : q*m=m*q := Nat.mul_comm _ _
      have hqj : q*j=j*q := Nat.mul_comm _ _
      have hjm : j*m=m*j := Nat.mul_comm _ _
      omega
    have hg : j*(q-m) ≤ m*(q-j) := by omega
    rw [Nat.min_eq_left hg, eq]
  · have h' : m ≤ j := by omega
    have h1 := Nat.mul_le_mul_right q h'
    have h2 := Nat.mul_le_mul_left j hm
    have h3 := Nat.mul_le_mul_left m hj
    have hg : m*(q-j) ≤ j*(q-m) := by
      simp only [Nat.mul_sub_left_distrib]
      have hqm : q*m=m*q := Nat.mul_comm _ _
      have hqj : q*j=j*q := Nat.mul_comm _ _
      have hjm : j*m=m*j := Nat.mul_comm _ _
      omega
    rw [Nat.min_eq_right hg, Nat.sub_eq_zero_of_le h', Nat.mul_zero, Nat.zero_add]

theorem rank_gap_lower (q m j k : Nat) (h1 : k ≤ j) (h2 : k ≤ q-j) :
    k*min m (q-m) ≤ min (j*(q-m)) (m*(q-j)) := by
  apply Nat.le_min.mpr
  constructor
  · exact Nat.mul_le_mul h1 (Nat.min_le_right _ _)
  · rw [Nat.mul_comm m (q-j)]
    exact Nat.mul_le_mul h2 (Nat.min_le_left _ _)

theorem plane_concavity (s D : Nat) (hs : 3 ≤ s) (hD : s+1 ≤ D) :
    3*(D-1) ≤ s*(D-s+2) := by
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hs
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le hD
  subst s
  subst D
  have h : (3+a+1+b)-(3+a)+2=3+b := by omega
  rw [h]
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem residue0 (k : Nat) (h : 9 ≤ k) : 6*(3*k-1) ≤ (k+3)*(k+4) := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le h
  subst k
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem residue1 (k : Nat) (h : 4 ≤ k) : 18*k ≤ (k+4)*(k+5) := by
  by_cases hk : k=4
  · subst k; decide
  · have hk' : 5 ≤ k := by omega
    obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hk'
    subst k
    simp only [Nat.mul_add, Nat.add_mul]
    omega

theorem residue2 (k : Nat) (h : 7 ≤ k) : 6*(3*k+1) ≤ (k+4)*(k+5) := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le h
  subst k
  simp only [Nat.mul_add, Nat.add_mul]
  omega

-- Doubled/cross-multiplied gaps for the q=11 and q=17 degree certificates.
theorem exceptional_ranks :
    11*56 > 11*6*10 - 12*5 ∧ 17*120 > 17*8*16 - 18*8 := by decide

theorem small_ranks :
    35 > 5*6 ∧ 35 = 5*7 ∧ 56 > 6*8 := by decide

-- For the q=9 crossing exception, the graph forces s=2 and a>=11.
theorem nine_crossing (a s t : Nat) (hs : 2 ≤ s) (ht : 3 ≤ t) (ht' : t ≤ 3)
    (h1 : s*(5-t) ≤ 7-t) (h2 : t*(5-s) ≤ a-s) : 11 ≤ a := by
  have ht0 : t=3 := by omega
  subst t
  have hs0 : s=2 := by omega
  subst s
  omega

theorem nine_mass (a w : Nat) (ha : 11 ≤ a) (hw : 2 ≤ w) (hW : 63+w*(a-7) ≤ 72) :
    a=11 ∧ w=2 := by
  have h1 : 4*w ≤ (a-7)*w := Nat.mul_le_mul_right w (by omega)
  rw [Nat.mul_comm (a-7) w] at h1
  have hw0 : w=2 := by omega
  subst w
  omega

#print axioms rank_gap
#print axioms rank_gap_lower
#print axioms plane_concavity
#print axioms residue0
#print axioms residue1
#print axioms residue2
#print axioms exceptional_ranks
#print axioms small_ranks
#print axioms nine_crossing
#print axioms nine_mass
end AffineRank31
