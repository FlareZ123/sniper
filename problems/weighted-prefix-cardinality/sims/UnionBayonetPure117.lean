import Std

namespace UnionBayonetPure117

abbrev Word := List Bool

-- A high pure-a demand is exactly two ordinary one-b weight units.
theorem high_units (k c t : Nat) (hk : 0 < k) :
    c * 2^(k-1) + t * 2^k = (c+2*t)*2^(k-1) := by
  have he : k = (k-1)+1 := by omega
  have hp : 2^k = 2^(k-1)*2 := by
    calc
      2^k = 2^((k-1)+1) := congrArg (fun n : Nat => 2^n) he
      _ = 2^(k-1)*2 := Nat.pow_succ _ _
  simp [hp, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm]

-- The high part disappears modulo the unit; a sufficiently small cheap
-- residue is recovered exactly even when the pure-a marker is at this level.
theorem low_residue (k c t L : Nat) (hk : 0 < k) (hL : L < 2^(k-1)) :
    (c * 2^(k-1) + t * 2^k + L) % 2^(k-1) = L := by
  rw [high_units k c t hk, Nat.add_mod, Nat.mul_mod_left]
  simp [Nat.mod_eq_of_lt hL]

-- If the high reserve root has j b's, a two-b suffix loses j+1 a's
-- relative to a one-b target. Its copies recover that target exactly.
theorem pair_leaf_weight (k j : Nat) (h : j+2 <= k) :
    2^(j+1) * 2^(k-j-2) = 2^(k-1) := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem pure_pair_leaf_weight (k j : Nat) (h : j+2 <= k) :
    (2 * 2^(j+1)) * 2^(k-j-2) = 2^k := by
  rw [Nat.mul_assoc, pair_leaf_weight k j h]
  have he : k=(k-1)+1 := by omega
  calc
    2 * 2^(k-1) = 2^(k-1)*2 := Nat.mul_comm _ _
    _ = 2^((k-1)+1) := (Nat.pow_succ _ _).symm
    _ = 2^k := congrArg (fun n : Nat => 2^n) he.symm

-- Counting the saved rank-one units: the head spent at most H of the
-- g rank-one paths, and large carry savings ensure one path survives.
theorem rank_one_budget (g H M S R : Nat) (hM : M <= g)
    (hS : H < S) (hR : R+S = M) : H+R < g := by omega

-- The full forest replication is exact for any root weight sum, not just
-- a literal pure-a root.
theorem forest_scale (k e s : Nat) (h : e <= k) :
    (2^e) * (s * 2^(k-e)) = s * 2^k := by
  rw [Nat.mul_left_comm, ← Nat.pow_add]
  congr 2
  omega

-- Ordered b-positions. Offsets are measured in the suffix itself.
def bpos : Nat → Word → List Nat
  | _, [] => []
  | n, true::w => bpos (n+1) w
  | n, false::w => n :: bpos (n+1) w

theorem bpos_append (n : Nat) (u v : Word) :
    bpos n (u++v) = bpos n u ++ bpos (n+u.length) v := by
  induction u generalizing n with
  | nil => simp [bpos]
  | cons x u ih =>
    cases x <;> simp [bpos, ih, Nat.add_comm, Nat.add_left_comm]

theorem bpos_length (n : Nat) (u : Word) : (bpos n u).length = u.count false := by
  induction u generalizing n with
  | nil => rfl
  | cons x u ih => cases x <;> simp [bpos, ih]

-- Distinct pairs of b-positions are a prefix antichain, even across lengths.
theorem equal_count_prefix_positions {u v : Word} (h : u <+: v)
    (hc : u.count false = v.count false) : bpos 0 u = bpos 0 v := by
  obtain ⟨z, rfl⟩ := h
  rw [List.count_append] at hc
  have hz : z.count false = 0 := by omega
  have hnil : bpos u.length z = [] := by
    apply List.length_eq_zero_iff.mp
    rw [bpos_length, hz]
  rw [bpos_append]
  simp [hnil]

theorem distinct_pairs_incomparable {u v : Word}
    (hu : u.count false = 2) (hv : v.count false = 2)
    (hd : bpos 0 u ≠ bpos 0 v) : ¬ u <+: v ∧ ¬ v <+: u := by
  constructor
  · intro h; exact hd (equal_count_prefix_positions h (hu.trans hv.symm))
  · intro h; exact hd (equal_count_prefix_positions h (hv.trans hu.symm)).symm

#print axioms high_units
#print axioms low_residue
#print axioms pair_leaf_weight
#print axioms pure_pair_leaf_weight
#print axioms rank_one_budget
#print axioms forest_scale
#print axioms equal_count_prefix_positions
#print axioms distinct_pairs_incomparable
end UnionBayonetPure117
