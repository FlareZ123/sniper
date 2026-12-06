import Lean

namespace Coin48

def cubicNumerator (k : Int) : Int :=
  k * (3*k-1) * (3*k-2) - 6*k*(k-1)*(3*k-2) + 9*k*(k-1)*(k-2)

def perturbNumerator (k : Int) : Int :=
  (12*k-1) * cubicNumerator k + 4*k*(3*k-1)*(3*k-2)

theorem cubic_identity (k : Int) : cubicNumerator k = k*(8-6*k) := by
  unfold cubicNumerator
  grind

theorem perturb_identity (k : Int) : perturbNumerator k = 6*k*k*(11-6*k) := by
  unfold perturbNumerator cubicNumerator
  grind

theorem perturb_negative (k : Int) (hk : 2 <= k) : perturbNumerator k < 0 := by
  rw [perturb_identity]
  have hpos : 0 < 6*k*k := Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)
  exact Int.mul_neg_of_pos_of_neg hpos (by omega)

#print axioms cubic_identity
#print axioms perturb_identity
#print axioms perturb_negative
end Coin48

namespace Coin48

def sample (e a b s t : Int) : Int := e*s*t*t + s*(t-s)*(a*t+b*s)
def goodSample (e a b s t : Int) : Prop := 0 < sample e a b s t ∧ sample e a b s t < t*t*t
instance (e a b s t : Int) : Decidable (goodSample e a b s t) := by unfold goodSample; infer_instance

def bernNum (e a b n j : Int) : Int :=
  (e+a)*j*(n-1)*(n-2) + (b-a)*j*(j-1)*(n-2) - b*j*(j-1)*(j-2)
def bernGood (e a b n j : Int) : Prop := 0 ≤ bernNum e a b n j ∧ bernNum e a b n j ≤ n*(n-1)*(n-2)
instance (e a b n j : Int) : Decidable (bernGood e a b n j) := by unfold bernGood; infer_instance

def admissibleSamples (e a b : Int) : Prop :=
  goodSample e a b 1 3 ∧ goodSample e a b 2 3 ∧ goodSample e a b 1 8 ∧
  goodSample e a b 7 8 ∧ goodSample e a b 1 2 ∧ goodSample e a b 1 4
instance (e a b : Int) : Decidable (admissibleSamples e a b) := by unfold admissibleSamples; infer_instance

def shifted (a : Fin 41) : Int := (a.val : Int) - 20

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bounded_cubic_certificate :
  ∀ (e : Fin 2) (a b : Fin 41), admissibleSamples e.val (shifted a) (shifted b) →
    ∀ j : Fin 47, bernGood e.val (shifted a) (shifted b) 46 j.val := by
  decide

#print axioms bounded_cubic_certificate
end Coin48

namespace Coin48

theorem sampleBounds (e a b : Int) (he : 0 ≤ e ∧ e ≤ 1) (hs : admissibleSamples e a b) :
    -20 ≤ a ∧ a ≤ 20 ∧ -20 ≤ b ∧ b ≤ 20 := by
  have h1 := hs.1
  have h2 := hs.2.1
  unfold goodSample sample at h1 h2
  omega

theorem cubic_upper (e a b j : Int) (he : 0 ≤ e ∧ e ≤ 1)
    (hs : admissibleSamples e a b) (hj : 0 ≤ j ∧ j ≤ 46) : bernGood e a b 46 j := by
  obtain ⟨ha, ha', hb, hb'⟩ := sampleBounds e a b he hs
  let E : Fin 2 := ⟨e.toNat, by omega⟩
  let A : Fin 41 := ⟨(a+20).toNat, by omega⟩
  let B : Fin 41 := ⟨(b+20).toNat, by omega⟩
  let J : Fin 47 := ⟨j.toNat, by omega⟩
  have hE : (E.val : Int) = e := by dsimp [E]; omega
  have hA : shifted A = a := by dsimp [shifted, A]; omega
  have hB : shifted B = b := by dsimp [shifted, B]; omega
  have hJ : (J.val : Int) = j := by dsimp [J]; omega
  have H := bounded_cubic_certificate E A B
  rw [hE, hA, hB] at H
  have T := H hs J
  simpa only [hJ] using T

-- All rational interior points are strictly between 0 and 1 for the witness.
-- The same polynomial square identities prove the real inequalities.
theorem witness_sample (s t : Int) (hs : 0 < s) (ht : s < t) : goodSample 1 7 (-13) s t := by
  have htpos : 0 < t := by omega
  have hts : 0 < t-s := by omega
  have sq1 : 0 ≤ (13*s-10*t)*(13*s-10*t) := by simpa [Int.pow_succ] using Int.sq_nonneg (13*s-10*t)
  have sq2 : 0 ≤ (26*s-7*t)*(26*s-7*t) := by simpa [Int.pow_succ] using Int.sq_nonneg (26*s-7*t)
  have t2 : 0 < t*t := Int.mul_pos htpos htpos
  have q1 : 13*(8*t*t-20*s*t+13*s*s) = (13*s-10*t)*(13*s-10*t)+4*t*t := by grind
  have q2 : 52*(t*t-7*s*t+13*s*s) = (26*s-7*t)*(26*s-7*t)+3*t*t := by grind
  have hq1 : 0 < 8*t*t-20*s*t+13*s*s := by grind
  have hq2 : 0 < t*t-7*s*t+13*s*s := by grind
  have h1 : sample 1 7 (-13) s t = s*(8*t*t-20*s*t+13*s*s) := by unfold sample; grind
  have h2 : t*t*t - sample 1 7 (-13) s t = (t-s)*(t*t-7*s*t+13*s*s) := by unfold sample; grind
  have p1 := Int.mul_pos hs hq1
  have p2 := Int.mul_pos hts hq2
  unfold goodSample
  omega

-- Direct integer obstruction at degree 45.
theorem witness_degree45_bad : ¬ bernGood 1 7 (-13) 45 12 := by decide

#print axioms cubic_upper
#print axioms witness_sample
#print axioms witness_degree45_bad
end Coin48
