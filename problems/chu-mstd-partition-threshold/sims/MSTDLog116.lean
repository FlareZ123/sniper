import Std

namespace MSTDLog116

def H : List Nat := [0,2,3,4,7,11,12,14]
def G : List Nat := [1,2,4,8,16,32,37,55,64]
def residues : List Nat := G.flatMap (fun g => H.map (fun h => (g*(32+h))%73))

theorem residue_partition : residues.length=72 ∧ residues.eraseDups.length=72 ∧ ∀ x : Fin 73, x.val ≠ 0 → x.val ∈ residues := by decide

theorem boundary_count : (G.map (fun g => (14*min g (73-g)+72)/73)).sum = 29 := by decide

theorem strong_excess : 26^18 > 2*25^18+4*8^18+2 := by decide

-- The Sidon polynomial has unique quotient/remainder data for unordered sums.
-- These bounds ensure no carries from the square terms into the index sum.
theorem square_remainder (m i j : Nat) (hi : i < m) (hj : j < m) : i*i+j*j < 2*(m*m) := by
  have h₁ : i*i < m*m := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right i (Nat.le_of_lt hi)) (Nat.mul_lt_mul_of_pos_left hi (by omega))
  have h₂ : j*j < m*m := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right j (Nat.le_of_lt hj)) (Nat.mul_lt_mul_of_pos_left hj (by omega))
  omega

-- An arithmetic certificate of the monotone threshold-to-tail step.
theorem tail_length (k s m k' s' m' n : Nat)
    (hk : k = k'+2) (hk' : 1 ≤ k') (hs : s' ≤ s) (hm : m' ≤ m)
    (hn : 8*(k-1)+s+m+4 ≤ n) : 20 ≤ n-(8*(k'-1)+s'+m') := by omega

#print axioms residue_partition
#print axioms boundary_count
#print axioms strong_excess
#print axioms square_remainder
#print axioms tail_length
end MSTDLog116
