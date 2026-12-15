import Std
namespace SignedSliceFace141

theorem pureNegStep (q k b : Int) :
    (b+1)*(q-b) >= b*(q+k-b) ↔ q >= b*(k+1) := by
  grind

theorem pairCrossover (q k : Int) :
    2*(k-1)*(q-1) >= k*(q+k-1) ↔ (k-2)*(q-k-3) >= 4 := by
  grind

theorem pairBoundary (q k : Int) :
    2*(k-1)*(q-1) = k*(q+k-1) ↔ (k-2)*(q-k-3) = 4 := by
  grind

theorem strictMixedStep (q k b u v : Int) :
    (q-b)*(u+(b+1)*v) < (q+k-1-b)*(u+b*v) ↔
      (q-k*b)*v < (k-1)*u := by
  grind

theorem fiveSplitDeficit (h : Nat) (hh : 1 <= h) (hh' : h <= 4) :
    12-h*(7-h) + (12-(5-h)*(7-(5-h))) >= 2 := by
  have hcases : h = 1 ∨ h = 2 ∨ h = 3 ∨ h = 4 := by omega
  rcases hcases with h1 | h2 | h3 | h4 <;> subst h <;> decide

theorem crossoverLarge (k q : Int) (hk : k >= 7) :
    (k-2)*(q-k-3) >= 4 ↔ q >= k+4 := by
  constructor
  · intro h
    by_cases hn : q >= k+4
    · exact hn
    · have hb : q-k-3 <= 0 := by omega
      have hnon : 0 <= k-2 := by omega
      have hz := Int.mul_nonpos_of_nonneg_of_nonpos hnon hb
      omega
  · intro h
    have hb : 1 <= q-k-3 := by omega
    have hnon : 0 <= k-2 := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hb hnon
    omega

theorem noLargeBoundary (k q : Int) (hk : k >= 7) :
    (k-2)*(q-k-3) ≠ 4 := by
  intro h
  have hq : q >= k+4 := (crossoverLarge k q hk).mp (by omega)
  have hb : 1 <= q-k-3 := by omega
  have hnon : 0 <= k-2 := by omega
  have hp := Int.mul_le_mul_of_nonneg_left hb hnon
  omega

theorem pairCrossoverExact (k q : Int) (hk : k >= 4) :
    (k-2)*(q-k-3) >= 4 ↔
      (k = 4 ∧ q >= 9) ∨ (k = 5 ∧ q >= 10) ∨ (k >= 6 ∧ q >= k+4) := by
  by_cases h : k >= 7
  · rw [crossoverLarge k q h]
    omega
  · have hc : k = 4 ∨ k = 5 ∨ k = 6 := by omega
    rcases hc with h4 | h5 | h6 <;> subst k <;> omega

theorem pairBoundaryExact (k q : Int) (hk : k >= 4) :
    (k-2)*(q-k-3) = 4 ↔ (k = 4 ∧ q = 9) ∨ (k = 6 ∧ q = 10) := by
  by_cases h : k >= 7
  · have hn := noLargeBoundary k q h
    omega
  · have hc : k = 4 ∨ k = 5 ∨ k = 6 := by omega
    rcases hc with h4 | h5 | h6 <;> subst k <;> omega

end SignedSliceFace141

#print axioms SignedSliceFace141.pureNegStep
#print axioms SignedSliceFace141.pairCrossover
#print axioms SignedSliceFace141.pairBoundary
#print axioms SignedSliceFace141.strictMixedStep
#print axioms SignedSliceFace141.fiveSplitDeficit
#print axioms SignedSliceFace141.crossoverLarge
#print axioms SignedSliceFace141.noLargeBoundary
#print axioms SignedSliceFace141.pairCrossoverExact
#print axioms SignedSliceFace141.pairBoundaryExact
