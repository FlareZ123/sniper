import Prime211Arithmetic40
import Prime211Triangle40

/-!
The final conditional arithmetic bound for degree 211, importing the exact
finite-exception certificate and the separate triangle-count lemma.
Only the natural graph-derived count identities are assumed. In particular,
the graph-theoretic impossibility of an atom is not an input hypothesis.
-/

namespace Prime211Combined40

theorem lower211 (c a : Nat) (hsource : 143 ≤ c)
    (heligible : Prime211Arithmetic40.Eligible 211 c a)
    (hcounts : c = 152 → a = 76 →
      ∃ mu T : Nat, 0 < mu ∧
        (211 - c) * mu + 2 * T =
          (a - 1 - (211 - c)) * ((a - 1 - (211 - c)) - 1) ∧
        3 ∣ a * T) :
    156 ≤ c := by
  exact Prime211Triangle40.finish211 c a
    (Prime211Arithmetic40.lower211_or_exception c a hsource heligible) hcounts

end Prime211Combined40
