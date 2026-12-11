import Std

/-! Local arithmetic used in the boundary-center orientation repair.
The graph contraction, finite cut census, and orientation existence are
proved in the accompanying manuscript, not formalized end to end here. -/

theorem alternative_spin_same_residue (d : Int) (h : 5 ≤ d) :
    0 ≤ d - 5 ∧ d - 5 ≤ 2*d ∧ (3 - 8 : Int) % 8 = 3 % 8 := by omega

theorem complement_phases (a : Int) (h : a = 0 ∨ a = 1) :
    (1 - 4*a) * (1 - 4*(1-a)) = -3 ∧
    (-1 + 4*a) * (-1 + 4*(1-a)) = -3 := by
  rcases h with h | h <;> subst a <;> decide

theorem positive_pair_removed (d r t : Int) :
    2*(r-t)-(d-1) = (2*r-d)+1-2*t := by omega

theorem orientation_balance (a b c d : Int)
    (hs : a+b+c+d = 0) (t : Int) :
    (a+1-2*t)+(b+1-2*t)+c+d+(-2+4*t)=0 := by omega

theorem boundary_four_odd (k : Int) (h0 : 0 ≤ k) (h4 : k ≤ 4)
    (hp : k % 2 = 1) : k = 1 ∨ k = 3 := by omega

theorem cap_parity_cut (k : Nat) (h : 8 < k) :
    let c := 7 + (1 - k % 2)
    7 ≤ c ∧ c ≤ k ∧ c % 2 = k % 2 := by omega

#print axioms alternative_spin_same_residue
#print axioms complement_phases
#print axioms positive_pair_removed
#print axioms orientation_balance
#print axioms boundary_four_odd
#print axioms cap_parity_cut
