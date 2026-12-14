import Std
import Init.Data.List.Nat.Range

/-!
# Finite arithmetic exclusions for four prime-valency minima

Agent 40 author-team formal support. This file is separate from PrimeAtom40
and from the earlier shape-(L) certificate. Its only import is the official
Lean distribution; no graph-library assumptions, new axioms, `sorry`, or
`native_decide` are used.

The proposed graph proof supplies these NECESSARY atom conditions. Let p be
the graph degree, c its deficient connectivity, a the atom size, r=p-c the
internal degree, and s=a-1-r the complement degree:

* a>=2, 2a<=c, and a divides c;
* 1<=r<a and ar is even;
* s=0 is allowed (the clique case);
* for s>0, r<=s(s-1), strengthened to 2r<=s(s-1) when a is even.

Primality, graph atom/module theory, complement counting, and constructions
are NOT established by this file. It proves exact finite consequences of
the displayed arithmetic conditions. All finite evaluation uses `decide`
and is intended for ordinary-kernel replay. The attainer theorem asserts
only satisfaction of arithmetic conditions, not existence of a graph.

The source lower bound ceil((2p+7)/3) is `(2*p+9)/3` in natural arithmetic.
Using that lower bound shortens the four exhaustive windows to 150, 65,
350, and 3666 pairs (c,a), respectively. Every a from 0 through c is tested;
the admissibility predicate itself rejects a outside its permitted range.
-/

namespace PrimeAtomFinite40

def SourceLower (p : Nat) : Nat := (2 * p + 9) / 3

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

/-- Exhaust the exact interval lo <= c < hi and every 0 <= a <= c. -/
def WindowClear (p lo hi : Nat) : Bool :=
  (List.range (hi - lo)).all fun offset =>
    let c := lo + offset
    (List.range (c + 1)).all fun a => !(decide (Eligible p c a))

theorem window_clear_excludes (p lo hi c a : Nat)
    (hwindow : WindowClear p lo hi = true)
    (hlo : lo ≤ c) (hhi : c < hi) (ha : a ≤ c) :
    ¬ Eligible p c a := by
  unfold WindowClear at hwindow
  have hoffset : c - lo ∈ List.range (hi - lo) :=
    List.mem_range.mpr (by omega)
  have hcancel : lo + (c - lo) = c := by omega
  have hrow := List.all_eq_true.mp hwindow (c - lo) hoffset
  dsimp only at hrow
  rw [hcancel] at hrow
  have hamem : a ∈ List.range (c + 1) := List.mem_range.mpr (by omega)
  have hentry := List.all_eq_true.mp hrow a hamem
  intro heligible
  simp [heligible] at hentry

theorem lower_of_window (p lo hi c a : Nat)
    (hwindow : WindowClear p lo hi = true)
    (hlo : lo ≤ c) (heligible : Eligible p c a) : hi ≤ c := by
  by_cases hhi : hi ≤ c
  · exact hhi
  · have hsize : 2 * a ≤ c := heligible.2.1
    exact False.elim (window_clear_excludes p lo hi c a
      hwindow hlo (by omega) (by omega) heligible)

-- These options permit finite reduction without weakening kernel checking.
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem source_lower_values :
    SourceLower 37 = 27 ∧ SourceLower 43 = 31 ∧
    SourceLower 97 = 67 ∧ SourceLower 409 = 275 := by
  decide

theorem window37 : WindowClear 37 27 32 = true := by decide
theorem window43 : WindowClear 43 31 33 = true := by decide
theorem window97 : WindowClear 97 67 72 = true := by decide
theorem window409 : WindowClear 409 275 288 = true := by decide

theorem lower37 (c a : Nat) (hsource : SourceLower 37 ≤ c)
    (heligible : Eligible 37 c a) : 32 ≤ c := by
  exact lower_of_window 37 27 32 c a window37 hsource heligible

theorem lower43 (c a : Nat) (hsource : SourceLower 43 ≤ c)
    (heligible : Eligible 43 c a) : 33 ≤ c := by
  exact lower_of_window 43 31 33 c a window43 hsource heligible

theorem lower97 (c a : Nat) (hsource : SourceLower 97 ≤ c)
    (heligible : Eligible 97 c a) : 72 ≤ c := by
  exact lower_of_window 97 67 72 c a window97 hsource heligible

theorem lower409 (c a : Nat) (hsource : SourceLower 409 ≤ c)
    (heligible : Eligible 409 c a) : 288 ≤ c := by
  exact lower_of_window 409 275 288 c a window409 hsource heligible

/-- Arithmetic checks only; existence and symmetry of the four atoms must
    be established by the separate graph constructions. -/
theorem attaining_tuples :
    Eligible 37 32 16 ∧ Eligible 43 33 11 ∧
    Eligible 97 72 36 ∧ Eligible 409 288 144 := by
  decide

end PrimeAtomFinite40
