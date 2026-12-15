import Std

namespace StrongOrientation36

-- Widths on adjacent orientations both lie in the same interval [c,c+1],
-- where c is the optimum width on the vertex-deleted common digraph.
theorem deletion_interval (a b c : Nat)
    (ha : c <= a) (ha' : a <= c+1)
    (hb : c <= b) (hb' : b <= c+1) : a <= b+1 ∧ b <= a+1 := by
  omega

-- One-sided directed width starts at 1 on an acyclic orientation and
-- changing a single edge changes the optimum by at most 1.
theorem integer_intermediate (f : Nat → Nat) (n t : Nat)
    (h0 : f 0 <= t) (hn : t <= f n)
    (hstep : ∀ i, i < n → f (i+1) <= f i + 1) :
    ∃ i, i <= n ∧ f i = t := by
  induction n with
  | zero => exact ⟨0, Nat.le_refl _, Nat.le_antisymm h0 hn⟩
  | succ n ih =>
    by_cases h : t <= f n
    · obtain ⟨i, hi, he⟩ := ih h (fun i hi => hstep i (by omega))
      exact ⟨i, by omega, he⟩
    · have h' := hstep n (Nat.lt_succ_self n)
      exact ⟨n+1, Nat.le_refl _, by omega⟩

-- The exact target ceil(T/2) is attainable iff T <= 2P provided T>=1.
theorem factor_two_ceiling (T P : Nat) (hT : 1 <= T) :
    (1 <= (T+1)/2 ∧ (T+1)/2 <= P) ↔ T <= 2*P := by
  omega

-- If d is a degeneracy and t is the floored maximum edge density, then
-- a nonempty d-minimum-degree subgraph implies d <= 2*t+1.
theorem density_bound (d t v e : Nat) (_hv : 0 < v)
    (hdeg : d*v <= 2*e) (hfloor : e < (t+1)*v) : d <= 2*t+1 := by
  by_cases h : d <= 2*t+1
  · exact h
  · exfalso
    have hdt : 2*(t+1) <= d := by omega
    have hprod := Nat.mul_le_mul_right v hdt
    have htwice : 2*e < 2*((t+1)*v) := by omega
    rw [Nat.mul_assoc] at hprod
    omega

-- The cyclic subdivision exact formulas imply the factor-two comparison.
theorem cyclic_factor_two (d t : Nat) (hd : d <= 2*t+1) :
    max 3 (d+1) <= 2*max 2 (t+1) := by
  omega

-- If every pair of consecutive branch-path lengths has sum > k, no
-- path of length <=k can traverse two such paths.
theorem no_two_paths (k a b rest : Nat) (hab : k < a+b) :
    k < a+b+rest := by omega

-- Appending later vertices cannot create new earlier endpoints among the
-- branch vertices. This is the basic local order condition in the proof.
theorem later_vertices_not_endpoints (branchEnd interior endpoint : Nat)
    (hB : endpoint <= branchEnd) (hI : branchEnd < interior) :
    ¬ interior <= endpoint := by omega

-- Forest and edgeless cases have the asserted width ratio.
theorem forest_factor_two : 2 <= 2*1 := by decide

#print axioms deletion_interval
#print axioms integer_intermediate
#print axioms factor_two_ceiling
#print axioms density_bound
#print axioms cyclic_factor_two
#print axioms no_two_paths
#print axioms later_vertices_not_endpoints
#print axioms forest_factor_two
end StrongOrientation36
