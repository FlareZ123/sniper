import Std

namespace MassRoundingAgent23

-- A prefix exchange changes the hybrid's segment count by at most one.
-- This discrete intermediate-value lemma is the only property needed to
-- select a hybrid with exactly the target count.
theorem discrete_crossing (f : Nat → Nat) (K n : Nat)
    (h0 : K ≤ f 0) (hn : f n ≤ K)
    (hstep : ∀ i < n, f i ≤ f (i+1) + 1) :
    ∃ i ≤ n, f i = K := by
  induction n with
  | zero => exact ⟨0, by omega, by omega⟩
  | succ n ih =>
    by_cases h : f n ≤ K
    · obtain ⟨i, hi, he⟩ := ih h (fun i hi => hstep i (by omega))
      exact ⟨i, by omega, he⟩
    · have hlast := hstep n (by omega)
      exact ⟨n+1, by omega, by omega⟩

-- If the fixed hybrid has count K, the other hybrid has strict
-- intermediate count. delta is the number of segments split at the cut.
theorem complement_between (p q K delta : Nat)
    (hp : p+3 ≤ K) (hq : K < q) (hd : delta ≤ 2) :
    p < p+q+delta-K ∧ p+q+delta-K < q := by omega

-- Counts multiplied by a common denominator; lack of a sufficiently low
-- unfixed configuration contradicts the preserved mean bound.
theorem low_needed (mean twiceMass lower actual : Nat)
    (hMean : actual ≤ mean+twiceMass) (hLower : lower ≤ actual)
    (hGap : mean+twiceMass < lower) : False := by omega

-- Scaled mass accounting: old fractional blocks each contain at least one
-- segment in expectation, and k>=4 implies that three times the cut mass
-- is at most the old expected segment mass.
theorem balanced_mass (M P cuts f : Nat)
    (hP : P ≤ M) (hc : 3*cuts ≤ M) (hf : f ≤ M+2*P+3*cuts) :
    f ≤ 4*M := by omega

-- m<=9t/16 remaining fractional chunks, each with cap<=5t/8.
theorem next_mass (m cap t nxt : Nat)
    (hm : 16*m ≤ 9*t) (hc : 8*cap ≤ 5*t) (hn : nxt ≤ m*cap) :
    128*nxt ≤ 45*(t*t) := by
  calc
    128*nxt ≤ 128*(m*cap) := Nat.mul_le_mul_left 128 hn
    _ = (16*m)*(8*cap) := by ac_rfl
    _ ≤ (9*t)*(5*t) := Nat.mul_le_mul hm hc
    _ = 45*(t*t) := by ac_rfl

theorem strict_contraction_constant : 45*25 < 9*128 := by decide

-- Potential 86 sqrt(M)+2P: if t'=sqrt(M')<=3t/5 and
-- P'<=9t/16, the one-phase cost is absorbed.
theorem potential_step (P Pnext t tnext : Nat)
    (ht : 5*tnext ≤ 3*t) (hp : 16*Pnext ≤ 9*t) :
    2*P + 33*t + 86*tnext + 2*Pnext ≤ 86*t + 2*P := by omega

theorem initial_potential (t P : Nat) (ht : 1 ≤ t) (hp : P ≤ 1) :
    86*t+2*P ≤ 88*t := by omega

#print axioms discrete_crossing
#print axioms complement_between
#print axioms low_needed
#print axioms balanced_mass
#print axioms next_mass
#print axioms strict_contraction_constant
#print axioms potential_step
#print axioms initial_potential

end MassRoundingAgent23
