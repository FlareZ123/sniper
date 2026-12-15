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

#print axioms endpoint_interval_iff_feasible_count
#print axioms word_interval_subset_endpoint_interval
#print axioms endpoint_interval_has_endpoint_word
