import Lean

/-- Endpoint-basis index j belongs to the interval contributed by clause (A,B). -/
def endpointInterval (N A B j : Nat) : Prop := B ≤ j ∧ j ≤ N - A

/-- A count pair (c,z) can occur in a word of length N and satisfies (A,B). -/
def countFeasible (N A B c z : Nat) : Prop :=
  c + z ≤ N ∧ A ≤ c ∧ B ≤ z

/-- Endpoint index j occurs in the expansion of a word with c zero-shifts
and z cap-shifts precisely when z ≤ j ≤ N-c. -/
def wordInterval (N c z j : Nat) : Prop := z ≤ j ∧ j ≤ N - c

theorem endpoint_interval_iff_feasible_count
    (N A B j : Nat) (hAB : A + B ≤ N) :
    endpointInterval N A B j ↔
      ∃ c z, countFeasible N A B c z ∧ wordInterval N c z j := by
  constructor
  · intro hj
    rcases hj with ⟨hjB, hjA⟩
    refine ⟨N - j, j, ?_, ?_⟩
    · simp [countFeasible]
      omega
    · exact ⟨by omega, by omega⟩
  · rintro ⟨c, z, hcz, hzj, hjc⟩
    rcases hcz with ⟨hN, hA, hB⟩
    constructor <;> omega

/-- Every endpoint term in a feasible word is allowed by its count clause. -/
theorem word_interval_subset_endpoint_interval
    (N A B c z j : Nat) (hcz : countFeasible N A B c z)
    (hj : wordInterval N c z j) : endpointInterval N A B j := by
  have hAB : A + B ≤ N := by
    rcases hcz with ⟨hN, hA, hB⟩
    omega
  exact (endpoint_interval_iff_feasible_count N A B j hAB).2
    ⟨c, z, hcz, hj⟩

/-- Conversely, every allowed endpoint basis ray is itself a feasible
all-endpoint word: take c=N-j and z=j. -/
theorem endpoint_interval_has_endpoint_word
    (N A B j : Nat) (hAB : A + B ≤ N)
    (hj : endpointInterval N A B j) :
    countFeasible N A B (N - j) j := by
  rcases hj with ⟨hjB, hjA⟩
  simp [countFeasible]
  omega

def allFacesSatisfied (faces : List (Nat × Nat)) (c z : Nat) : Prop :=
  ∀ f, f ∈ faces → c ≥ f.1 ∨ z ≥ f.2

def validFrontierPair (N : Nat) (faces : List (Nat × Nat))
    (p : Nat × Nat) : Prop :=
  p.1 + p.2 ≤ N ∧ allFacesSatisfied faces p.1 p.2

def frontierSupport (N : Nat) (frontier : List (Nat × Nat)) (j : Nat) : Prop :=
  ∃ p, p ∈ frontier ∧ endpointInterval N p.1 p.2 j

/-- Given a sound and complete Pareto frontier of feasible count clauses,
its endpoint intervals are exactly the indices occurring in the expansion
of some word satisfying every face constraint. -/
theorem frontier_support_iff_feasible_word
    (N : Nat) (faces frontier : List (Nat × Nat)) (j : Nat)
    (hsound : ∀ p, p ∈ frontier → validFrontierPair N faces p)
    (hcover : ∀ c z, c + z ≤ N → allFacesSatisfied faces c z →
      ∃ p, p ∈ frontier ∧ p.1 ≤ c ∧ p.2 ≤ z) :
    frontierSupport N frontier j ↔
      ∃ c z, c + z ≤ N ∧ allFacesSatisfied faces c z ∧
        wordInterval N c z j := by
  constructor
  · rintro ⟨p, hp, hj⟩
    rcases hsound p hp with ⟨hN, hfaces⟩
    rcases (endpoint_interval_iff_feasible_count N p.1 p.2 j hN).1 hj with
      ⟨c, z, hcnt, hword⟩
    refine ⟨c, z, hcnt.1, ?_, hword⟩
    intro f hf
    have hface := hfaces f hf
    rcases hcnt with ⟨_, hc, hz⟩
    rcases hface with ha | hb
    · exact Or.inl (Nat.le_trans ha hc)
    · exact Or.inr (Nat.le_trans hb hz)
  · rintro ⟨c, z, hN, hfaces, hword⟩
    obtain ⟨p, hp, hpc, hpz⟩ := hcover c z hN hfaces
    have hAB : p.1 + p.2 ≤ N := (hsound p hp).1
    have hpair := (endpoint_interval_iff_feasible_count N p.1 p.2 j hAB).2
      ⟨c, z, ⟨hN, hpc, hpz⟩, hword⟩
    exact ⟨p, hp, hpair⟩

#print axioms endpoint_interval_iff_feasible_count
#print axioms word_interval_subset_endpoint_interval
#print axioms endpoint_interval_has_endpoint_word
#print axioms frontier_support_iff_feasible_word
