import Lean

namespace AwanOddPrimeGap41

def A (n : Int) : Int := n * n + 5 * n + 5

def gapResultant (a b : Int) : Int :=
  (b - a)^2 * ((b - a)^2 - 5)

/-- The resultant identity for A(X)=X^2+5X+5 and A(X+d). -/
theorem common_divisor_divides_gap_resultant
    (a b g : Int) (ha : g ∣ A a) (hb : g ∣ A b) :
    g ∣ gapResultant a b := by
  rcases ha with ⟨u, hu⟩
  rcases hb with ⟨v, hv⟩
  let d : Int := b - a
  let w : Int := 2 * a + 5
  have hA : 4 * A a = w^2 - 5 := by
    dsimp [A, w]
    grind
  have hdiff : A b - A a = d * (w + d) := by
    dsimp [A, d, w]
    grind
  refine ⟨4 * d^2 * u - (v - u) * d * (w - d), ?_⟩
  dsimp [gapResultant, d]
  calc
    (b - a)^2 * ((b - a)^2 - 5)
        = d^2 * (4 * A a) - (A b - A a) * d * (w - d) := by
            dsimp [d]
            grind
    _ = d^2 * (w^2 - 5) - (d * (w + d)) * d * (w - d) := by
          rw [hA, hdiff]
    _ = 4 * d^2 * A a - (A b - A a) * d * (w - d) := by grind
    _ = 4 * d^2 * (g * u) - (g * v - g * u) * d * (w - d) := by
          rw [hu, hv]
    _ = g * (4 * d^2 * u - (v - u) * d * (w - d)) := by grind

/-- The same common divisor also divides the first-difference factor. -/
theorem common_divisor_divides_gap_difference
    (a b g : Int) (ha : g ∣ A a) (hb : g ∣ A b) :
    g ∣ (b - a) * (a + b + 5) := by
  rcases ha with ⟨u, hu⟩
  rcases hb with ⟨v, hv⟩
  have hdiff : A b - A a = (b - a) * (a + b + 5) := by
    dsimp [A]
    grind
  refine ⟨v - u, ?_⟩
  calc
    (b - a) * (a + b + 5) = A b - A a := hdiff.symm
    _ = g * (v - u) := by rw [hu, hv]; grind

end AwanOddPrimeGap41

#print axioms AwanOddPrimeGap41.common_divisor_divides_gap_resultant
#print axioms AwanOddPrimeGap41.common_divisor_divides_gap_difference
