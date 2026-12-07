import Std

theorem gap_mod_stable (a b g : Int) :
    (a + 2*g*b) % (2*g) = a % (2*g) := by
  rw [Int.add_emod, Int.mul_emod_right, Int.add_zero, Int.emod_emod]

theorem selected_regular (b g : Int) : g ∣ 2*g*b := by
  exact ⟨2*b, by rw [Int.mul_comm 2 g, Int.mul_assoc]⟩

theorem rank_two_budget (n regular low : Nat)
    (h₁ : 4 ≤ regular) (h₂ : 3 ≤ low) (h₃ : regular + low ≤ n) : 7 ≤ n := by omega

theorem projected_rank_budget (r mandatory : Nat) (hm : 1 ≤ mandatory)
    (h : r + mandatory + 3 ≤ 6) : r ≤ 2 := by omega

#print axioms gap_mod_stable
#print axioms selected_regular
#print axioms rank_two_budget
#print axioms projected_rank_budget
