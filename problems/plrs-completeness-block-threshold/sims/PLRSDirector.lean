import Std

namespace PLRSDirector

/-- The only possible zero of the first delay block does not obstruct the tail.
The recurrence is represented by its lower bound retaining lag one and lag L.
The finite growth estimate through 2L-2 is a separate hypothesis proved by
induction from the complete recurrence in the manuscript. -/
theorem heal (L : Nat) (N D : Int) (u : Nat → Int)
    (hL : 2 ≤ L) (hN : 1 ≤ N) (hD : 1 ≤ D)
    (hsmall : ∀ j, j < L - 1 → 1 ≤ u j)
    (hcritical : 0 ≤ u (L - 1))
    (hpre : ∀ j, L ≤ j → j ≤ 2*L-2 → 1 ≤ u j)
    (hgrowth : N - 2 < u (2*L-2))
    (hrec : ∀ j, L ≤ j → (∀ i, i < j → 0 ≤ u i) →
       u (j-1) + N * u (j-L) + D + 2 - N ≤ u j) :
    (∀ j, 0 ≤ u j) ∧ (∀ j, L ≤ j → 1 ≤ u j) := by
  have htail : ∀ j, (0 ≤ u j) ∧ (L ≤ j → 1 ≤ u j) := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      by_cases hj : j < L
      · have hz : 0 ≤ u j := by
          by_cases h : j < L-1
          · have := hsmall j h
            omega
          · have he : j = L-1 := by omega
            rw [he]
            exact hcritical
        exact ⟨hz, by omega⟩
      · have hLj : L ≤ j := by omega
        by_cases hmid : j ≤ 2*L-2
        · have hp := hpre j hLj hmid
          exact ⟨by omega, fun _ => hp⟩
        · have hn := hrec j hLj (fun i hi => (ih i hi).1)
          have hj1 : j-1 < j := by omega
          have hjL : j-L < j := by omega
          have hz1 := (ih (j-1) hj1).1
          have hzL := (ih (j-L) hjL).1
          by_cases hspecial : j = 2*L-1
          · have he : j-1 = 2*L-2 := by omega
            rw [he] at hn
            have hm : 0 ≤ N * u (j-L) := Int.mul_nonneg (by omega) hzL
            have hp : 1 ≤ u j := by omega
            exact ⟨by omega, fun _ => hp⟩
          · have hl : L ≤ j-L := by omega
            have hpos := (ih (j-L) hjL).2 hl
            have hm : N ≤ N * u (j-L) := by
              have h := Int.mul_le_mul_of_nonneg_left hpos (show 0 ≤ N by omega)
              simpa using h
            have hp : 1 ≤ u j := by omega
            exact ⟨by omega, fun _ => hp⟩
  exact ⟨fun j => (htail j).1, fun j => (htail j).2⟩

/-- If every earlier gap is at least one, a delayed gap at least one pays for
 the negative forcing and leaves the uniform positive margin D+2. -/
theorem positiveDelay (N D u delay prev rest : Int)
    (hN : 0 ≤ N) (hd : 1 ≤ delay) (hp : 0 ≤ prev) (hr : 0 ≤ rest)
    (eq : u = prev + rest + N*delay + D+2-N) : D+2 ≤ u := by
  have h := Int.mul_le_mul_of_nonneg_left hd hN
  simp at h
  omega

/-- Convert the normalized strict threshold comparison to an integral gap.
All denominators are positive; the proof uses the cross-multiplied statement. -/
theorem strictPrefix (a b p q N : Int)
    (hp : 0 < p) (h : b*p < a*q) (hN : N*q ≤ b)
    (hq : 0 < q) : 1 ≤ a-N*p := by
  have h1 := Int.mul_le_mul_of_nonneg_right hN (show 0 ≤ p by omega)
  have he : N*q*p = N*p*q := by ac_rfl
  rw [he] at h1
  have h2 : N*p*q < a*q := by omega
  have h3 : N*p < a := (Int.mul_lt_mul_right hq).mp h2
  omega

/-- The finite bridge occurs at a term no later than 2L-1. -/
theorem criticalIndex (L g : Nat) (h : g+2 ≤ L) : L+g+1 ≤ 2*L-1 := by omega

#print axioms heal
#print axioms positiveDelay
#print axioms strictPrefix
#print axioms criticalIndex
end PLRSDirector
