import Std

/-! Scalar core of the general root-deletion identity and the transitive
clone argument for regular tournaments. `altRank n` expands to
n - (n-1) + (n-2) - ...; the rank-pair sum for d points is altRank (d-1). -/
namespace RankPair5

def altRank : Nat → Int
  | 0 => 0
  | n+1 => (n+1 : Nat) - altRank n

theorem altRank_pair (k : Nat) :
    altRank (2*k) = k ∧ altRank (2*k+1) = (k+1 : Nat) := by
  induction k with
  | zero => exact ⟨rfl,rfl⟩
  | succ k ih =>
    have he : 2*(k+1) = (2*k+1)+1 := by omega
    have ho : 2*(k+1)+1 = ((2*k+1)+1)+1 := by omega
    constructor
    · rw [he,altRank,ih.2]
      omega
    · rw [ho,altRank,altRank,ih.2]
      omega

theorem even_rank_coefficient (k : Nat) (hk : k > 0) :
    altRank (2*k-1) = k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
  rw [show 2*(j+1)-1=2*j+1 by omega, (altRank_pair j).2]

theorem no_regular_repeat (external internalA internalB : Nat)
    (distinct : internalA ≠ internalB) :
    external + internalA ≠ external + internalB := by omega

#print axioms altRank_pair
#print axioms even_rank_coefficient
#print axioms no_regular_repeat
end RankPair5
