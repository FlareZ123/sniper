import Std

namespace CausalDefectForest89

theorem reflection_step (u v cprev rprev : Int)
    (hv : 0 ≤ v) (hc : 0 ≤ cprev) (hr : 0 ≤ rprev) :
    let t := u + cprev
    let c := max 0 (-t)
    let r := t + c
    let d := max 0 (v - r - rprev)
    0 ≤ r ∧ 0 ≤ d ∧ d ≤ v ∧ 0 ≤ c ∧ c + d ≤ max 0 (v-u) ∧
      0 ≤ rprev + r - v + d := by
  dsimp
  omega

theorem reflection_no_delete (u v cprev rprev : Int)
    (hv : 0 ≤ v) (hc : 0 ≤ cprev) (hr : 0 ≤ rprev)
    (hf : v ≤ u) :
    max 0 (-(u + cprev)) = 0 ∧
    max 0 (v - (u + cprev + max 0 (-(u+cprev))) - rprev) = 0 := by
  omega

theorem rank_one_reflection (stock demand : Int)
    (hs : 0 ≤ stock) (hd : 0 ≤ demand) :
    let c := max 0 (demand - stock - 1)
    0 ≤ c ∧ c ≤ demand ∧ 0 ≤ stock + 1 - demand + c := by
  dsimp
  omega

theorem rank_two_increment (stock f csum d : Int) :
    stock + f + csum + d - stock = f + csum + d := by omega

theorem stock_bound (u S stock fsum sumc sumd : Nat)
    (hf : fsum ≤ S) (hc : sumc ≤ u*S) (hd : sumd ≤ S)
    (hs : stock ≤ fsum + sumc + sumd) : stock ≤ (u+2)*S := by
  simp [Nat.add_mul] at *
  omega

def rank (w : List Bool) : Nat := (w.filter id).length

theorem rank_append (u v : List Bool) : rank (u++v) = rank u + rank v := by
  simp [rank, List.filter_append]

theorem rank_monotone (u v : List Bool) : rank u ≤ rank (u++v) := by
  rw [rank_append]
  omega

theorem rank_cap_exclusion (u v : List Bool) (hu : 3 ≤ rank u) :
    ¬ rank (u++v) ≤ 2 := by
  rw [rank_append]
  omega

theorem terminal_rank_antichain (u v : List Bool)
    (hv : v = [] ∨ ∃ w, v = w ++ [true])
    (heq : rank (u++v) = rank u) : v = [] := by
  rcases hv with h | ⟨w, hw⟩
  · exact h
  · rw [hw, rank_append, rank_append] at heq
    have hb : rank [true] = 1 := rfl
    omega

theorem local_mass_balance (forest unused removed deleted gap : Int)
    (hbalance : forest = unused + removed)
    (hcapture : unused ≥ deleted + gap) : removed + deleted ≤ forest - gap := by
  omega

theorem rank_one_survives (old take : Nat) (hold : 1 ≤ old) (htake : take ≤ 1) :
    1 ≤ old+1-take := by omega

#print axioms reflection_step
#print axioms reflection_no_delete
#print axioms rank_one_reflection
#print axioms rank_two_increment
#print axioms stock_bound
#print axioms rank_append
#print axioms rank_cap_exclusion
#print axioms terminal_rank_antichain
#print axioms local_mass_balance
#print axioms rank_one_survives
end CausalDefectForest89
