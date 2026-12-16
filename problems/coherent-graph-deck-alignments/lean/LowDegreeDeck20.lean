import Std

namespace LowDegreeDeck20

-- The degree-sum identity (n-2) h <= 2 n excludes higher degrees.
theorem max_degree_two (n h : Nat) (hn : 7 ≤ n) (hh : (n-2)*h ≤ 2*n) : h ≤ 2 := by
  by_cases ht : h ≤ 2
  · exact ht
  · have h3 : 3 ≤ h := by omega
    have hm := Nat.mul_le_mul_left (n-2) h3
    omega

-- I counts isolates in the output, k counts its path components, c counts
-- degree-two vertices' simultaneous omissions across the whole deck.
theorem isolate_budget (n k I c : Nat) (hn : 7 ≤ n) (hk : I ≤ k)
    (hc : 2*k + I*(n-4) + c = n) (hi : 1 ≤ I) : I = 1 ∧ k ≤ 2 := by
  have hI : I < 2 := by
    by_cases h : I < 2
    · exact h
    · have h2 : 2 ≤ I := by omega
      have hm := Nat.mul_le_mul_right (n-4) h2
      omega
  have he : I = 1 := by omega
  subst I
  simp at hc
  omega

theorem two_paths_no_double_omission (n c : Nat) (hn : 7 ≤ n)
    (hc : 2*2 + 1*(n-4) + c = n) : c = 0 := by omega

-- In the merged path of length p+q-1, all edge positions j satisfy exactly
-- one of j<p and p<=j, and exactly one of j<q and q<=j.
-- The four indicators below are exactly the four cut ranges used by the
-- two deletion families (one contribution per range containing j).
def ind (b : Prop) [Decidable b] : Nat := if b then 1 else 0

theorem merged_path_cut_count (p q j : Nat) (hp : 2 ≤ p) (hq : 2 ≤ q)
    (hj : 1 ≤ j) (hmax : j ≤ p+q-2) :
    ind (1 ≤ j ∧ j ≤ p-1) + ind (q ≤ j ∧ j ≤ p+q-2) +
    ind (1 ≤ j ∧ j ≤ q-1) + ind (p ≤ j ∧ j ≤ p+q-2) = 2 := by
  unfold ind
  split <;> split <;> split <;> split <;> omega

-- Alternating-extremes ordering of the L edge positions of a cycle.
def zig (L i : Nat) : Nat := if i % 2 = 0 then i/2 else L-1-i/2

theorem zig_bound (L i : Nat) (hi : i < L) : zig L i < L := by
  unfold zig
  split <;> omega

theorem zig_injective (L i j : Nat) (hi : i < L) (hj : j < L)
    (h : zig L i = zig L j) : i = j := by
  unfold zig at h
  split at h <;> split at h <;> omega

theorem zig_adjacent_difference (L i : Nat) (hi : i+1 < L) :
    zig L (i+1) - zig L i + (zig L i - zig L (i+1)) = L-1-i := by
  unfold zig
  split <;> split <;> omega

#print axioms max_degree_two
#print axioms isolate_budget
#print axioms two_paths_no_double_omission
#print axioms merged_path_cut_count
#print axioms zig_bound
#print axioms zig_injective
#print axioms zig_adjacent_difference
end LowDegreeDeck20
