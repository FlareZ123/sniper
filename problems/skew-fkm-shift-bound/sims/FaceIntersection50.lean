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

/-- Largest left threshold among constraints already met at count c. -/
def maxAUnder (faces : List (Nat × Nat)) (c : Nat) : Nat :=
  match faces with
  | [] => 0
  | f :: fs => max (if f.1 ≤ c then f.1 else 0) (maxAUnder fs c)

/-- Suffix maximum of right thresholds for constraints whose left threshold
strictly exceeds A. -/
def suffixMaxB (faces : List (Nat × Nat)) (A : Nat) : Nat :=
  match faces with
  | [] => 0
  | f :: fs => if A < f.1 then max f.2 (suffixMaxB fs A) else suffixMaxB fs A

theorem maxAUnder_le (faces : List (Nat × Nat)) (c : Nat) :
    maxAUnder faces c ≤ c := by
  induction faces with
  | nil => simp [maxAUnder]
  | cons f fs ih =>
      simp only [maxAUnder]
      by_cases h : f.1 ≤ c <;> simp [h] <;> omega

theorem maxAUnder_ge_member (faces : List (Nat × Nat)) (c : Nat)
    (f : Nat × Nat) (hf : f ∈ faces) (hfc : f.1 ≤ c) :
    f.1 ≤ maxAUnder faces c := by
  induction faces with
  | nil => simp at hf
  | cons g gs ih =>
      simp only [maxAUnder]
      simp only [List.mem_cons] at hf
      rcases hf with hfg | hfg
      · subst g
        simp [hfc]
        exact Nat.le_max_left _ _
      · by_cases hg : g.1 ≤ c
        · simp [hg]
          exact Nat.le_trans (ih hfg) (Nat.le_max_right g.1 (maxAUnder gs c))
        · simp [hg]
          exact ih hfg

theorem suffixMaxB_ge_member (faces : List (Nat × Nat)) (A : Nat)
    (f : Nat × Nat) (hf : f ∈ faces) (hAf : A < f.1) :
    f.2 ≤ suffixMaxB faces A := by
  induction faces with
  | nil => simp at hf
  | cons g gs ih =>
      simp only [List.mem_cons] at hf
      simp only [suffixMaxB]
      rcases hf with hfg | hfg
      · subst g
        simp [hAf]
        exact Nat.le_max_left _ _
      · by_cases hg : A < g.1
        · simp [hg]
          exact Nat.le_trans (ih hfg) (Nat.le_max_right g.2 (suffixMaxB gs A))
        · simp [hg]
          exact ih hfg

theorem suffixMaxB_le_of_all_above (faces : List (Nat × Nat)) (A z : Nat)
    (h : ∀ f, f ∈ faces → A < f.1 → f.2 ≤ z) :
    suffixMaxB faces A ≤ z := by
  induction faces with
  | nil => simp [suffixMaxB]
  | cons f fs ih =>
      have ht : suffixMaxB fs A ≤ z := by
        apply ih
        intro g hg hAg
        exact h g (by simp [hg]) hAg
      by_cases hAf : A < f.1
      · have hb := h f (by simp) hAf
        simp [suffixMaxB, hAf]
        omega
      · simp [suffixMaxB, hAf]
        exact ht

/-- The suffix-max candidate is sound and dominated by any feasible count pair.
This is the key O(m log m) Pareto-frontier coverage lemma. -/
theorem suffixCandidate_covers_feasible_count
    (N : Nat) (faces : List (Nat × Nat)) (c z : Nat)
    (hcz : c + z ≤ N)
    (hfaces : allFacesSatisfied faces c z) :
    let A := maxAUnder faces c
    let B := suffixMaxB faces A
    A ≤ c ∧ B ≤ z ∧ A + B ≤ N ∧ allFacesSatisfied faces A B := by
  dsimp
  have hA : maxAUnder faces c ≤ c := maxAUnder_le faces c
  have hB : suffixMaxB faces (maxAUnder faces c) ≤ z := by
    apply suffixMaxB_le_of_all_above
    intro f hf hAf
    have hs := hfaces f hf
    rcases hs with hc | hz
    · have hmem := maxAUnder_ge_member faces c f hf hc
      omega
    · exact hz
  refine ⟨hA, hB, ?_, ?_⟩
  · omega
  · intro f hf
    by_cases hfa : f.1 ≤ maxAUnder faces c
    · exact Or.inl hfa
    · right
      have hb := suffixMaxB_ge_member faces (maxAUnder faces c) f hf (by omega)
      omega

#print axioms suffixCandidate_covers_feasible_count


/-- Classify a shift as the zero endpoint. -/
def isZeroShift (x : Nat) : Bool := decide (x = 0)

/-- Classify a shift as the cap endpoint. -/
def isCapShift (C x : Nat) : Bool := decide (x = C)

/-- Shifts strictly between the two distinct endpoints. -/
def isInteriorShift (C x : Nat) : Bool := decide (x ≠ 0 ∧ x ≠ C)

/-- For a positive cap, zero, cap, and interior positions partition every word.
This is the word-level disjointness behind simultaneous endpoint-factor removal. -/
theorem endpoint_count_partition (C : Nat) (hC : 0 < C) (xs : List Nat) :
    List.countP isZeroShift xs + List.countP (isCapShift C) xs +
      List.countP (isInteriorShift C) xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.countP_cons, List.length_cons]
      by_cases h0 : x = 0
      · subst x
        have hne : 0 ≠ C := by omega
        simp [isZeroShift, isCapShift, isInteriorShift, hne]
        omega
      · by_cases hcap : x = C
        · subst x
          have hne : C ≠ 0 := by omega
          simp [isZeroShift, isCapShift, isInteriorShift, hne]
          omega
        · simp [isZeroShift, isCapShift, isInteriorShift, h0, hcap]
          omega

/-- After removing A of the c cap shifts and B of the z zero shifts, the
remaining positions split into unremoved endpoints and interior shifts. -/
theorem residual_degree (N c z A B : Nat)
    (hcz : c + z ≤ N) (hA : A ≤ c) (hB : B ≤ z) :
    N - A - B = (N - c - z) + (c - A) + (z - B) := by
  omega

#print axioms endpoint_count_partition
#print axioms residual_degree
