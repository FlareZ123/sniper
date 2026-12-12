import Std

namespace RationalSlope44

/-- A bounded-step ascent of fixed height in a nonpositive sequence forces
    a linear negative bound. This is the discrete core of the rational-slope
    obstruction, without any real/valuation library. -/
theorem boundedClimb (f : Nat → Int) (K N : Nat) (delta : Int)
    (h0 : ∀ n, f n ≤ 0)
    (step : ∀ n, N ≤ n → ∃ j, n ≤ j + K ∧ f n + delta ≤ f j)
    (k n : Nat) (hn : N + K*k ≤ n) : f n + (k : Int)*delta ≤ 0 := by
  induction k generalizing n with
  | zero => simpa using h0 n
  | succ k ih =>
    have hN : N ≤ n := by omega
    obtain ⟨j,hj,hgain⟩ := step n hN
    have hjN : N + K*k ≤ j := by
      rw [Nat.mul_succ] at hn
      omega
    have hi := ih j hjN
    have heq : ((k+1 : Nat) : Int)*delta = (k : Int)*delta + delta := by
      simp [Int.add_mul]
    rw [heq]
    omega

def dev (d : Nat → Int) (a b : Int) (n : Nat) : Int := b * d n - a * (n : Int)
def score (c : Nat → Int) (a b : Int) (i : Nat) : Int := b * c i - a * (i : Int)

/-- A tie for maximal total recurrence degree produces an ascent of the
    rescaled deviation whenever the denominator score has a strict leader. -/
theorem gainFromDegree (d c : Nat → Int) (a b delta : Int)
    (m i0 i : Nat) (hb : 0 ≤ b) (hi0 : i0 ≤ m) (hi : i ≤ m)
    (hdeg : c i0 + d (m-i0) ≤ c i + d (m-i))
    (hgap : score c a b i + delta ≤ score c a b i0) :
    dev d a b (m-i0) + delta ≤ dev d a b (m-i) := by
  have hmul := Int.mul_le_mul_of_nonneg_left hdeg hb
  simp only [Int.mul_add] at hmul
  have h0 : ((m-i0 : Nat) : Int) = (m : Int) - (i0 : Int) := by omega
  have h1 : ((m-i : Nat) : Int) = (m : Int) - (i : Int) := by omega
  unfold score at hgap
  unfold dev
  rw [h0,h1]
  simp only [Int.mul_sub]
  omega

/-- Exact, finite-index statement: suppose a polynomial recurrence has
    a degree witness for every sufficiently large m. If one denominator
    score is uniformly ahead of all other participating scores by delta,
    and d_n/n ≤ a/b, then a quantitative stronger bound follows at all n
    at least N+K*k. No real-number approximation is assumed here. -/
theorem rationalTestBound (d c : Nat → Int) (a b delta : Int)
    (I : Nat → Prop) (i0 K N : Nat) (hb : 0 ≤ b)
    (hupper : ∀ n, dev d a b n ≤ 0)
    (hgap : ∀ i, I i → i ≠ i0 → score c a b i + delta ≤ score c a b i0)
    (hdegree : ∀ m, N ≤ m → K ≤ m →
       ∃ i, I i ∧ i ≤ K ∧ i ≠ i0 ∧ c i0 + d (m-i0) ≤ c i + d (m-i))
    (k n : Nat) (hn : max N K + K*k ≤ n) :
    dev d a b n + (k : Int)*delta ≤ 0 := by
  apply boundedClimb (dev d a b) K (max N K) delta hupper _ k n hn
  intro j hj
  let m := j+i0
  have hmN : N ≤ m := by dsimp [m]; omega
  have hmK : K ≤ m := by dsimp [m]; omega
  obtain ⟨i,hI,hiK,hne,hdeg⟩ := hdegree m hmN hmK
  have hi0m : i0 ≤ m := by dsimp [m]; omega
  have him : i ≤ m := by omega
  have h := gainFromDegree d c a b delta m i0 i hb hi0m him hdeg (hgap i hI hne)
  have heq : m-i0 = j := by dsimp [m]; omega
  rw [heq] at h
  exact ⟨m-i,by dsimp [m]; omega,h⟩

#print axioms boundedClimb
#print axioms gainFromDegree
#print axioms rationalTestBound
end RationalSlope44
