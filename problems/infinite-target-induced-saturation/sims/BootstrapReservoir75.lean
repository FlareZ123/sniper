import Std

namespace BootstrapReservoir75

/-- Abstract t-neighbor closure after finitely many rounds. -/
def ClosesAt {V : Type} (adj : V → V → Prop) (t : Nat)
    (seed : V → Prop) : Nat → V → Prop
  | 0, v => seed v
  | n + 1, v => ClosesAt adj t seed n v ∨
      ∃ ns : List V, ns.Nodup ∧ t ≤ ns.length ∧
        ∀ w, w ∈ ns → adj v w ∧ ClosesAt adj t seed n w

/-- The outside-neighbor cap of an original maximal clique is a closure invariant. -/
theorem bootstrap_stays {V : Type} {adj : V → V → Prop} {t : Nat}
    {seed C : V → Prop} (seed_in : ∀ v, seed v → C v)
    (cap : ∀ v (ns : List V), ¬ C v → ns.Nodup →
      (∀ w, w ∈ ns → adj v w ∧ C w) → ns.length < t)
    (n : Nat) (v : V) (h : ClosesAt adj t seed n v) : C v := by
  induction n generalizing v with
  | zero => exact seed_in v h
  | succ n ih =>
    rcases h with h | ⟨ns, hn, ht, hmembers⟩
    · exact ih v h
    · by_cases hc : C v
      · exact hc
      · have hlt := cap v ns hc hn (fun w hw => ⟨(hmembers w hw).1, ih w (hmembers w hw).2⟩)
        omega

/-- Exact counting of missing neighbors of a closed set. -/
theorem missing_count (t z s neighbors missing : Nat)
    (hs : s = t + 1 + z) (hp : s = neighbors + missing)
    (hc : neighbors < t) : z + 2 ≤ missing := by omega

theorem residual_size (t z w delta n : Nat)
    (hm : z + 2 ≤ delta) (hw : w ≤ delta)
    (hn : n = t + 1 + z + w) : n < t + 2 * delta := by omega

theorem delta_two_impossible (z delta : Nat) (hz : 1 ≤ z)
    (hm : z + 2 ≤ delta) (hd : delta ≤ 2) : False := by omega

theorem delta_three_exact (z missing delta : Nat) (hz : 1 ≤ z)
    (hm : z + 2 ≤ missing) (hmd : missing ≤ delta)
    (hd : delta ≤ 3) : z = 1 ∧ missing = 3 := by omega

/-- Two differently placed consecutive active gaps have separated midpoints. -/
theorem distinct_gap_midpoints (a b c d x y : Nat)
    (hax : x = a + 1) (hxb : b = x + 1)
    (hcy : y = c + 1) (hyd : d = y + 1)
    (horder : b ≤ c) : x + 2 ≤ y := by omega

theorem same_gap_same_rank (a x y : Nat)
    (hx : x = a + 1) (hy : y = a + 1) : x = y := by omega

/-- A rank one above a midpoint cannot be later by two than a vertex
    already at least two above the midpoint. -/
theorem upper_endpoint_cannot_follow (z x b : Nat)
    (hx : z + 2 ≤ x) (hb : b = z + 1) : ¬ x + 2 ≤ b := by omega

/-- The two-witness case in the degree-three reduction leaves one missing
    vertex with too few neighbors in the only common core. -/
theorem two_witness_capacity (t u core hit : Nat)
    (ht : 3 ≤ t) (hu : u ≤ 2) (hc : core = t - 1)
    (hh : hit + 2 ≤ core) : hit + u < t := by omega

/-- Enumeration of the three missing-pair multiplicities in the all-three case. -/
theorem three_pair_types (ab ac bc : Nat)
    (hs : ab + ac + bc = 3) (ha : ab + ac ≤ 2)
    (hb : ab + bc ≤ 2) :
    (ab = 1 ∧ ac = 1 ∧ bc = 1) ∨
    (ab = 0 ∧ ac = 1 ∧ bc = 2) ∨
    (ab = 0 ∧ ac = 2 ∧ bc = 1) := by omega

/-- Every surviving bounded-complement core has a bounded nonuniversal part:
    each gap vertex marks two clique vertices; each outside vertex marks at
    most delta. -/
theorem kernel_bound (delta z w marked n0 : Nat)
    (hz : z + 2 ≤ delta) (hw : w ≤ delta)
    (hm : marked ≤ 2*z + delta*w) (hn : n0 = marked + z + w) :
    n0 + 6 ≤ delta*delta + 4*delta := by
  have hmul := Nat.mul_le_mul_left delta hw
  omega

/-- The repeated-pair case gives a forbidden t-neighbor extension of Q'. -/
theorem repeated_pair_forces (t u : Nat) (ht : 3 ≤ t) (hu : u = t - 3) :
    t ≤ u + 1 + 2 := by omega

#print axioms bootstrap_stays
#print axioms missing_count
#print axioms residual_size
#print axioms delta_two_impossible
#print axioms delta_three_exact
#print axioms distinct_gap_midpoints
#print axioms same_gap_same_rank
#print axioms upper_endpoint_cannot_follow
#print axioms two_witness_capacity
#print axioms three_pair_types
#print axioms kernel_bound
#print axioms repeated_pair_forces

end BootstrapReservoir75
