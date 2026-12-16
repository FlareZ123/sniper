import Std
import Init.Data.List.Nat.Range

/-!
# Exact arithmetic exception for prime valency 211

Agent 40 author-team formal support. The admissibility predicate below is
identical to that of PrimeAtomFinite40: it contains ONLY the atom size,
divisibility, internal degree, handshake, and complement-walk inequalities.
It does NOT encode a high-prime-valency graph theorem or the impossibility
of the remaining order-76, degree-59 atom.

The exhaustive arithmetic conclusion is exactly: an eligible tuple with
c>=143 either has c>=156 or is (c,a)=(152,76). Excluding that one tuple
requires the separate graph-theoretic argument. The attaining tuple (156,78)
is an arithmetic check, not a proof of the Kneser-graph construction.

All evaluation uses ordinary `decide`, never `native_decide`.
-/

namespace Prime211Arithmetic40

def Eligible (p c a : Nat) : Prop :=
  let r := p - c
  let s := a - 1 - r
  2 ≤ a ∧ 2 * a ≤ c ∧ a ∣ c ∧
  1 ≤ r ∧ r < a ∧ (a * r) % 2 = 0 ∧
  (s = 0 ∨ (r ≤ s * (s - 1) ∧
    (a % 2 = 0 → 2 * r ≤ s * (s - 1))))

instance eligibleDecidable (p c a : Nat) : Decidable (Eligible p c a) := by
  unfold Eligible
  infer_instance

/-- Enumerate every lo<=c<hi and 0<=a<=c, retaining exactly one possible pair. -/
def WindowOnly (p lo hi ec ea : Nat) : Bool :=
  (List.range (hi - lo)).all fun offset =>
    let c := lo + offset
    (List.range (c + 1)).all fun a =>
      decide (Eligible p c a → c = ec ∧ a = ea)

theorem window_only_restricts (p lo hi ec ea c a : Nat)
    (hwindow : WindowOnly p lo hi ec ea = true)
    (hlo : lo ≤ c) (hhi : c < hi) (ha : a ≤ c)
    (heligible : Eligible p c a) : c = ec ∧ a = ea := by
  unfold WindowOnly at hwindow
  have hoffset : c - lo ∈ List.range (hi - lo) :=
    List.mem_range.mpr (by omega)
  have hcancel : lo + (c - lo) = c := by omega
  have hrow := List.all_eq_true.mp hwindow (c - lo) hoffset
  dsimp only at hrow
  rw [hcancel] at hrow
  have hamem : a ∈ List.range (c + 1) := List.mem_range.mpr (by omega)
  have hentry := List.all_eq_true.mp hrow a hamem
  exact (of_decide_eq_true hentry) heligible

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem window211 : WindowOnly 211 143 156 152 76 = true := by decide

theorem lower211_or_exception (c a : Nat) (hsource : 143 ≤ c)
    (heligible : Eligible 211 c a) :
    156 ≤ c ∨ (c = 152 ∧ a = 76) := by
  by_cases hhi : 156 ≤ c
  · exact Or.inl hhi
  · have hsize : 2 * a ≤ c := heligible.2.1
    exact Or.inr (window_only_restricts 211 143 156 152 76 c a
      window211 hsource (by omega) (by omega) heligible)

/-- This remaining tuple really satisfies the unstrengthened conditions.
    Its graph-theoretic impossibility is deliberately not assumed here. -/
theorem exceptional_tuple_eligible : Eligible 211 152 76 := by decide

theorem attaining_tuple_eligible : Eligible 211 156 78 := by decide

theorem remaining_parameters :
    211 - 152 = 59 ∧ 76 - 1 - (211 - 152) = 16 ∧
    211 - 156 = 55 ∧ 78 - 1 - (211 - 156) = 22 := by decide

end Prime211Arithmetic40
