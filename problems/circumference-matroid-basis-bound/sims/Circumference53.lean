import Std
namespace Circumference53

-- The parity obstruction to a perfect pairing on an odd ground set.
theorem odd_pairing_impossible (r m : Nat) (hr : r % 2 = 1) :
    r + 2 ≠ 2*m := by omega

-- In a two-outsider design, if every (r-1)-set of H contains exactly
-- one selected (r-2)-set, restricting to an r-set gives a perfect matching.
theorem local_parity (r m : Nat) (h : 2*m = r) : r % 2 = 0 := by omega

-- Elementary bound for S(t,t+1,v) from counting omitted pairs.
theorem design_size_bound (k v : Nat) (hk : 2 ≤ k) (hv : k+1 ≤ v)
    (h : k*(k-1) ≤ (v-k-1)*k) : 2*k ≤ v := by
  by_cases hn : 2*k ≤ v
  · exact hn
  · have hv' : v-k-1 < k-1 := by omega
    have hh : k*(v-k-1) < k*(k-1) :=
      Nat.mul_lt_mul_of_pos_left hv' (by omega)
    rw [Nat.mul_comm k (v-k-1)] at hh
    omega

-- Combine the outside-pair bound with the hyperplane bound.
theorem paving_ground_bound (n r h : Nat) (hr : 4 ≤ r)
    (hrh : r ≤ h) (hh : h ≤ 2*r-4)
    (hn : n ≤ h+1+(r-1)*(h-r+1)) :
    n ≤ r*(r-2) := by
  have hdiff : h-r+1 ≤ r-3 := by omega
  have hmul := Nat.mul_le_mul_left (r-1) hdiff
  have hrw : r = (r-1)+1 := by omega
  have hsub : r-2 = (r-3)+1 := by omega
  have hex : (2*r-4)+1+(r-1)*(r-3) = r*(r-2) := by
    have hpos : 2*r-4 = (r-2)+(r-2) := by omega
    rw [hpos]
    calc
      (r-2+(r-2))+1+(r-1)*(r-3)
          = (r-1)*(r-3)+(r-2)+(r-1) := by omega
      _ = (r-1)*(r-2)+(r-2) := by
        rw [hsub, Nat.mul_add]; omega
      _ = r*(r-2) := by
        have hx := congrArg (fun x : Nat => x*(r-2)) hrw
        simpa [Nat.add_mul] using hx.symm
  exact Nat.le_trans hn (Nat.le_trans
    (Nat.add_le_add (Nat.add_le_add_right hh 1) hmul) (Nat.le_of_eq hex))

-- When r≥4 is even and divides 12, only r=4,6,12 remain.
theorem equality_rank_candidates (r : Nat) (hr : 4 ≤ r)
    (he : r % 2 = 0) (hd : r ∣ 12) :
    r = 4 ∨ r = 6 ∨ r = 12 := by
  have hle : r ≤ 12 := Nat.le_of_dvd (by decide) hd
  have hcases : r=4 ∨ r=6 ∨ r=8 ∨ r=10 ∨ r=12 := by omega
  rcases hcases with h|h|h|h|h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · subst r
    exact False.elim ((by decide : ¬ (8 ∣ 12)) hd)
  · subst r
    exact False.elim ((by decide : ¬ (10 ∣ 12)) hd)
  · exact Or.inr (Or.inr h)

-- Steiner S(11,20,120) would require a nonintegral derived count.
theorem equality_rank_twelve_excluded :
    ¬ (13 ∣ (111*112*113 : Nat)) := by decide

-- Corrected complement-pair incidence: covered sets have increments
-- four, uncovered sets increments five, and the total is divisible by 3.
theorem pair6 (a b : Nat) (h : (22+4*a+5*b)%3=0) :
    27 ≤ 22+4*a+5*b := by omega
theorem pair0 (b : Nat) (h : (28+5*b)%3=0) :
    33 ≤ 28+5*b := by omega
theorem pair12 (a b : Nat) (h : (16+4*a+5*b)%3=0) :
    21 ≤ 16+4*a+5*b := by omega
theorem pair11 (a b : Nat) (h : (19+4*a+5*b)%3=0) :
    24 ≤ 19+4*a+5*b := by omega
theorem corrected_fivecircuits (d : Nat)
    (h : 1323 ≤ 30*d) : 45 ≤ d := by omega

#print axioms odd_pairing_impossible
#print axioms local_parity
#print axioms design_size_bound
#print axioms paving_ground_bound
#print axioms equality_rank_candidates
#print axioms equality_rank_twelve_excluded
#print axioms pair6
#print axioms pair0
#print axioms pair12
#print axioms pair11
#print axioms corrected_fivecircuits
end Circumference53
