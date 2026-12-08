import Std

/-!
# Order-12 phase/stage invariant distinction

The BEL one-phase lemma has 11 slots, whereas the later obstruction has 13
slots. This file formalizes that the 13-slot condition alone does not imply
the 11-slot phase condition. Lists are used as finite multiset encodings.
-/
namespace Erdos881K12

def PhaseForbFree (H Ta G : List Nat) : Prop :=
  ∀ s : List Nat, s ≠ [] → (∀ x, x ∈ s → x ∈ G) →
    (s.length < 11 → s.sum ∉ Ta) ∧ (s.length = 11 → s.sum ∉ H)

def StageForbFree (H Ta G : List Nat) : Prop :=
  ∀ s : List Nat, s ≠ [] → (∀ x, x ∈ s → x ∈ G) →
    (s.length < 13 → s.sum ∉ Ta) ∧ (s.length = 13 → s.sum ∉ H)

theorem singleton_sum_eq_length (s : List Nat)
    (h : ∀ x, x ∈ s → x = 1) : s.sum = s.length := by
  induction s with
  | nil => simp
  | cons a t ih =>
      have ha : a = 1 := h a (by simp)
      have ht : ∀ x, x ∈ t → x = 1 := by
        intro x hx
        exact h x (by simp [hx])
      simp [ha, ih ht]
      omega

theorem stage_forbids_not_phase_counterexample :
    ∃ H Ta G : List Nat, StageForbFree H Ta G ∧ ¬ PhaseForbFree H Ta G := by
  refine ⟨[11], [], [1], ?_, ?_⟩
  · intro s hs hmem
    constructor
    · intro _
      simp
    · intro hlen
      have hsum : s.sum = s.length := singleton_sum_eq_length s (by
        intro x hx
        have hxG := hmem x hx
        simpa using hxG)
      have : s.sum = 13 := by omega
      simp [this]
  · intro hphase
    let s : List Nat := List.replicate 11 1
    have hs : s ≠ [] := by simp [s]
    have hmem : ∀ x, x ∈ s → x ∈ [1] := by simp [s]
    have hlen : s.length = 11 := by simp [s]
    have hsum : s.sum = 11 := by simp [s]
    have hnot := (hphase s hs hmem).2 hlen
    exact hnot (by simp [hsum])

/-- A constant coefficient on eleven slots with total eleven is exactly one. -/
theorem constant_eleven_coefficients (c : Nat) (h : 11 * c = 11) : c = 1 := by
  omega

/-- A selected slot plus at most nine further occurrences cannot be constant
    across all eleven row labels. -/
theorem pt_constant_vector_impossible (c total : Nat)
    (hselected : 1 ≤ total) (hslots : total ≤ 10)
    (hconstant : 11 * c = total) : False := by
  omega

/-- A nonconstant row-count vector gives a nonzero two-coordinate minor. -/
theorem bel_two_coordinate_minor (a b : Nat) (h : a ≠ b) :
    (1 : Int) * b - (1 : Int) * a ≠ 0 := by
  intro hz
  have hab : (b : Int) = (a : Int) := by omega
  exact h (Int.ofNat.inj hab).symm

end Erdos881K12
