import Lean

def natWordCoeffs : List Nat → Nat → Nat
  | [], k => if k = 0 then 1 else 0
  | a :: xs, k => a * natWordCoeffs xs k +
      (if k = 0 then 0 else natWordCoeffs xs (k - 1))

def positiveCount (xs : List Nat) : Nat :=
  (xs.filter (fun a => 0 < a)).length

theorem positiveCount_cons (a : Nat) (xs : List Nat) :
    positiveCount (a :: xs) = positiveCount xs + (if 0 < a then 1 else 0) := by
  by_cases ha : 0 < a <;> simp [positiveCount, ha]

theorem natWordCoeffs_pos_iff (xs : List Nat) (k : Nat) :
    0 < natWordCoeffs xs k ↔
      k ≤ xs.length ∧ positiveCount xs ≥ xs.length - k := by
  induction xs generalizing k with
  | nil =>
      cases k <;> simp [natWordCoeffs, positiveCount]
  | cons a xs ih =>
      cases k with
      | zero =>
          simp only [natWordCoeffs, Nat.zero_sub, Nat.zero_le]
          rw [positiveCount_cons]
          have hcount : positiveCount xs ≤ xs.length := by
            exact List.length_filter_le _ _
          constructor
          · intro h
            have ha : 0 < a := Nat.pos_of_mul_pos_right h
            have hc : 0 < natWordCoeffs xs 0 := Nat.pos_of_mul_pos_left h
            have hp := (ih 0).mp hc
            simp [ha]
            omega
          · intro h
            have ha : 0 < a := by
              by_cases ha : 0 < a
              · exact ha
              · simp [ha] at h
                omega
            have hp : positiveCount xs ≥ xs.length := by
              simp [ha] at h
              omega
            have hc := (ih 0).mpr ⟨by omega, by omega⟩
            exact Nat.mul_pos ha hc
      | succ k =>
          simp only [natWordCoeffs, Nat.succ_ne_zero, ite_false, Nat.succ_sub_one]
          have hrec :
              (0 < a * natWordCoeffs xs (k + 1) + natWordCoeffs xs k) ↔
              ((0 < a) ∧ (0 < natWordCoeffs xs (k + 1))) ∨
                0 < natWordCoeffs xs k := by
            by_cases ha : 0 < a
            · simp [Nat.add_pos_iff_pos_or_pos, ha]
            · have ha0 : a = 0 := by omega
              simp [ha0]
          rw [hrec, positiveCount_cons, ih (k + 1), ih k]
          by_cases ha : 0 < a <;> simp [ha] <;> omega

/-- The coefficient of z^k in a product of factors (a + z) is positive
exactly when at least N-k of the constants a are positive. -/
theorem wordCoefficient_positive_iff (constants : List Nat) (k : Nat) :
    0 < natWordCoeffs constants k ↔
      k ≤ constants.length ∧
        (constants.filter (fun a => 0 < a)).length ≥ constants.length - k := by
  simpa [positiveCount] using natWordCoeffs_pos_iff constants k

theorem wordCoefficient_zero_iff (constants : List Nat) (k : Nat)
    (hk : k ≤ constants.length) :
    natWordCoeffs constants k = 0 ↔
      constants.length - positiveCount constants > k := by
  have hcount : positiveCount constants ≤ constants.length := by
    exact List.length_filter_le _ _
  constructor
  · intro hz
    by_cases hlt : positiveCount constants < constants.length - k
    · omega
    · have hge : positiveCount constants ≥ constants.length - k := by omega
      have hp := (natWordCoeffs_pos_iff constants k).2 ⟨hk, hge⟩
      omega
  · intro hmult
    have hlt : positiveCount constants < constants.length - k := by omega
    have hnpos : ¬ 0 < natWordCoeffs constants k := by
      intro hp
      have h := (natWordCoeffs_pos_iff constants k).1 hp
      omega
    omega

/-- Vanishing of the first q coefficients of prod_i (a_i + z) is equivalent
to at least q zero constants, i.e. q factors exactly equal to z. -/
theorem word_boundary_multiplicity_iff (constants : List Nat) (q : Nat)
    (hq : q ≤ constants.length) :
    (∀ k, k < q → natWordCoeffs constants k = 0) ↔
      constants.length - positiveCount constants ≥ q := by
  by_cases hq0 : q = 0
  · subst q
    simp
  · have hqpos : 0 < q := by omega
    constructor
    · intro h
      have hlast := h (q - 1) (by omega)
      have hz := (wordCoefficient_zero_iff constants (q - 1) (by omega)).1 hlast
      omega
    · intro h k hk
      exact (wordCoefficient_zero_iff constants k (by omega)).2 (by omega)

#print axioms word_boundary_multiplicity_iff

def weightedWordCoeffs : List (Nat × List Nat) → Nat → Nat
  | [], _ => 0
  | (weight, constants) :: rest, k =>
      weight * natWordCoeffs constants k + weightedWordCoeffs rest k

theorem weightedWordCoeffs_zero_iff
    (terms : List (Nat × List Nat))
    (hweights : ∀ term ∈ terms, 0 < term.1) (k : Nat) :
    weightedWordCoeffs terms k = 0 ↔
      ∀ term ∈ terms, natWordCoeffs term.2 k = 0 := by
  induction terms generalizing k with
  | nil =>
      simp [weightedWordCoeffs]
  | cons term rest ih =>
      have hweight : 0 < term.1 := hweights term (by simp)
      have htail : ∀ x ∈ rest, 0 < x.1 := by
        intro x hx
        exact hweights x (by simp [hx])
      simp only [weightedWordCoeffs, Nat.add_eq_zero_iff]
      constructor
      · intro h x hx
        rcases h with ⟨hhead, hrest⟩
        simp at hx
        rcases hx with rfl | hx
        · rcases Nat.mul_eq_zero.mp hhead with hw | hc
          · omega
          · exact hc
        · exact (ih htail k).1 hrest x hx
      · intro h
        constructor
        · have hc := h term (by simp)
          simp [hc]
        · apply (ih htail k).2
          intro x hx
          exact h x (by simp [hx])

theorem mixture_boundary_multiplicity_iff
    (terms : List (Nat × List Nat)) (q : Nat)
    (hweights : ∀ term ∈ terms, 0 < term.1)
    (hlengths : ∀ term ∈ terms, q ≤ term.2.length) :
    (∀ k, k < q → weightedWordCoeffs terms k = 0) ↔
      (∀ term ∈ terms,
        term.2.length - positiveCount term.2 ≥ q) := by
  constructor
  · intro h term hterm
    have hword : ∀ k, k < q → natWordCoeffs term.2 k = 0 := by
      intro k hk
      have hzero := (weightedWordCoeffs_zero_iff terms hweights k).1
        (h k hk)
      exact hzero term hterm
    exact (word_boundary_multiplicity_iff term.2 q (hlengths term hterm)).1 hword
  · intro h k hk
    apply (weightedWordCoeffs_zero_iff terms hweights k).2
    intro term hterm
    have hword := (word_boundary_multiplicity_iff term.2 q
      (hlengths term hterm)).2 (h term hterm)
    exact hword k hk

#print axioms mixture_boundary_multiplicity_iff
