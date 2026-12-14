import OrderedCovariance96

/-!
An eleven-index obstruction for the nonnegative profile c(4)=c(6)=1/2.

The literal indices have maximum 7776.  Two small integer vectors cancel
every entry left unspecified by divisibility and have variance sum -1.
The conclusion ranges over arbitrary matrices over any linearly ordered
commutative ring; no value is imposed at incomparable pairs.

This file proves the obstruction and its maximum-index value.  It does
not formalize the separate exhaustive lower bound on witness size or
the smallest achievable maximum index.
-/

namespace ElevenCovariance96

open OrderedCovariance96

set_option maxRecDepth 100000
set_option maxHeartbeats 0

variable {R : Type} [Lean.Grind.CommRing R]
attribute [local instance] Lean.Grind.Ring.intCast

def indices11 (i : Fin 11) : Nat :=
  match i.val with
  | 0 => 1 | 1 => 4 | 2 => 6 | 3 => 24 | 4 => 36 | 5 => 144
  | 6 => 216 | 7 => 864 | 8 => 1296 | 9 => 5184 | _ => 7776

def a11 (i : Fin 11) : Int :=
  match i.val with
  | 0 => -2 | 1 => 4 | 2 => 0 | 3 => -6 | 4 => 4 | 5 => 3
  | 6 => -6 | 7 => 0 | 8 => 5 | 9 => -2 | _ => -2

def b11 (i : Fin 11) : Int :=
  match i.val with
  | 0 => -3 | 1 => 0 | 2 => 6 | 3 => -4 | 4 => -6 | 5 => 6
  | 6 => 3 | 7 => -6 | 8 => 0 | 9 => 4 | _ => -1

theorem eleven_literal_indices :
    (List.finRange 11).map indices11 =
      [1,4,6,24,36,144,216,864,1296,5184,7776] := by decide +kernel

theorem eleven_literal_witnesses :
    (List.finRange 11).map a11 = [-2,4,0,-6,4,3,-6,0,5,-2,-2] ∧
    (List.finRange 11).map b11 = [-3,0,6,-4,-6,6,3,-6,0,4,-1] := by decide +kernel

theorem eleven_distinct_positive :
    (∀ i : Fin 11, 0 < indices11 i) ∧
    (∀ i j : Fin 11, indices11 i = indices11 j → i = j) := by decide +kernel

theorem eleven_maximum_index :
    (∀ i : Fin 11, indices11 i ≤ 7776) ∧
    (∃ i : Fin 11, indices11 i = 7776) := by decide +kernel

theorem eleven_unknown_cancel :
    ∀ i j : Fin 11, ¬ indices11 i ∣ indices11 j → ¬ indices11 j ∣ indices11 i →
      pairCoefficient a11 b11 i j = 0 := by decide +kernel

theorem eleven_integer_certificate :
    integerCertificate indices11 twoSupport a11 b11 = -2 := by decide +kernel

theorem eleven_trace_identity [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 11 → Fin 11 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices11 twoSupport C) :
    quadratic C (fun i => (a11 i : R)) + quadratic C (fun i => (b11 i : R)) =
      -1 := by
  have h := universal_certificate_identity indices11 twoSupport a11 b11
    eleven_unknown_cancel C hs hm
  rw [eleven_integer_certificate] at h
  simp only [Lean.Grind.Ring.intCast_neg, Lean.Grind.Ring.intCast_ofNat] at h
  grind

theorem eleven_no_psd_completion [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] (C : Fin 11 → Fin 11 → R)
    (hs : Symmetric C) (hm : MatchesDivisibility indices11 twoSupport C) :
    ¬ PositiveSemidefinite C := by
  intro hp
  have he := eleven_trace_identity C hs hm
  have ha := hp (fun i => (a11 i : R))
  have hb := hp (fun i => (b11 i : R))
  grind

#print axioms eleven_literal_indices
#print axioms eleven_literal_witnesses
#print axioms eleven_distinct_positive
#print axioms eleven_maximum_index
#print axioms eleven_unknown_cancel
#print axioms eleven_integer_certificate
#print axioms eleven_trace_identity
#print axioms eleven_no_psd_completion

end ElevenCovariance96
