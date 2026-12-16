import Std

namespace PeriodicAxes100

-- A moving cutoff whose other predecessor always contributes one carry.
theorem carryLower (T C : Nat -> Nat) (B K : Nat)
    (cap : forall k, K <= k -> B <= C (k+1))
    (step : forall k, K <= k -> min (C (k+1)) (T k+1) <= T (k+1)) :
    forall n, min B n <= T (K+n) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hc := cap (K+n) (by omega)
    have hs := step (K+n) (by omega)
    have hnext : min B (n+1) <= T (K+n+1) := by
      omega
    exact hnext

-- If the residual cap is above the observed low mass, the preceding low
-- mass cannot exceed it by more than one modulus.
theorem backwardLow (U V R Q : Nat)
    (step : min R (U-Q) <= V) (big : V < R) : U <= V+Q := by
  omega

theorem erasedWindow (U R : Nat -> Nat) (Q K H : Nat)
    (step : forall k, K <= k -> k < K+H -> min (R (k+1)) (U k-Q) <= U (k+1))
    (big : forall k, K <= k -> k < K+H -> H*Q < R (k+1))
    (erased : U (K+H) = 0) : U K <= H*Q := by
  have aux : forall n, n <= H -> U (K+(H-n)) <= n*Q := by
    intro n
    induction n with
    | zero => simpa using erased
    | succ n ih =>
      intro hn
      have hp := ih (by omega)
      have heq : K+(H-(n+1))+1 = K+(H-n) := by omega
      have hs := step (K+(H-(n+1))) (by omega) (by omega)
      have hb := big (K+(H-(n+1))) (by omega) (by omega)
      rw [heq] at hs hb
      have hm : n*Q <= H*Q := Nat.mul_le_mul_right Q (by omega)
      have h := backwardLow _ _ _ _ hs (by omega)
      rw [Nat.succ_mul]
      omega
  simpa using aux H (by omega)

-- If a free root has rank r, every bridge leaf descended from it weighs
-- at least the root weight. The counting bound is just this inequality.
theorem untouchedRoots (available touched needed weight total : Nat)
    (_hw : 0 < weight) (paid : touched*weight <= total)
    (budget : total + needed*weight < available*weight) :
    touched+needed < available := by
  by_cases h : touched+needed < available
  · exact h
  · have hle : available*weight <= (touched+needed)*weight := Nat.mul_le_mul_right weight (by omega)
    rw [Nat.add_mul] at hle
    omega

#print axioms carryLower
#print axioms backwardLow
#print axioms erasedWindow
#print axioms untouchedRoots
end PeriodicAxes100
