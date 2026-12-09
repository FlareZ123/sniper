import Lean

namespace Q6Global9

-- The weighted T-O path has an odd number of weight-three edges.
theorem residue (L m k : Nat) (hw : L = 3*m + 2*k) :
    (L + k) % 3 = 0 := by omega

theorem length_seven (m k L : Nat) (hm : m = 1) (hk : k = 2)
    (hw : L = 3*m + 2*k) : L = 7 := by omega

theorem three_arms_residue_one (a b c : Nat)
    (ha : a % 3 = 2) (hb : b % 3 = 2) (hc : c % 3 = 2)
    (hs : a+b+c <= 6) : a = 2 ∧ b = 2 ∧ c = 2 := by omega

theorem three_arms_residue_two (a b c d : Nat)
    (ha : a % 3 = 1) (hb : b % 3 = 1) (hc : c % 3 = 1)
    (hd : d >= 1) (hs : a+b+c+d <= 6) : a = 1 ∧ b = 1 ∧ c = 1 := by omega

theorem residue_zero_distribution (a b c : Nat)
    (ha : a % 3 = 0) (hb : b % 3 = 0) (hc : c % 3 = 0)
    (hs : a+b+c <= 6) : a = 0 ∨ b = 0 ∨ c = 0 := by omega

theorem aligned_gap (s t k : Nat) (hs : s % 6 = 0) (ht : t % 6 = 0)
    (h : t = s + 6 + 2*k) : k % 3 = 0 := by omega

theorem aligned_tail (s t k : Nat) (hs : s % 6 = 0) (ht : t % 6 = 3)
    (h : t = s + 3 + 2*k) : k % 3 = 0 := by omega

theorem no_three_induced_edges_on_six_path (a b c : Nat)
    (hc : c < 6) (hab : a+3 <= b) (hbc : b+3 <= c) : False := by omega

-- Any proper component grouping of the deficit masses 4,4,3,1
-- with positive sum divisible by three has mass three or nine.
theorem component_deficit (a b c d : Bool)
    (hpos : 0 < (if a then 4 else 0) + (if b then 4 else 0) +
      (if c then 3 else 0) + (if d then 1 else 0))
    (hproper : (if a then 4 else 0) + (if b then 4 else 0) +
      (if c then 3 else 0) + (if d then 1 else 0) < 12)
    (hmod : ((if a then 4 else 0) + (if b then 4 else 0) +
      (if c then 3 else 0) + (if d then 1 else 0)) % 3 = 0) :
    (a = false ∧ b = false ∧ c = true ∧ d = false) ∨
    (a = true ∧ b = true ∧ c = false ∧ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem deficit_cut_three (d : Nat) (hpos : 0 < d) (hsmall : d < 6)
    (hmod : d % 3 = 0) : d = 3 := by omega


#print axioms residue
#print axioms length_seven
#print axioms three_arms_residue_one
#print axioms three_arms_residue_two
#print axioms residue_zero_distribution
#print axioms aligned_gap
#print axioms aligned_tail
#print axioms no_three_induced_edges_on_six_path
#print axioms component_deficit
#print axioms deficit_cut_three

end Q6Global9
