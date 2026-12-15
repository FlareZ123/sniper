import Lean
open Lean.Grind Std
namespace AwanStarExposure74
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- The two Hessian probes isolate the only exposed negative terms.
-- The weighted probe uses the strictly positive actual cell weights.
theorem twoJoinExposure (a b alpha beta : R)
    (ha : 0 < alpha) (hb : 0 < beta)
    (h1 : a + b = 0) (h2 : alpha*a - beta*b = 0) :
    a = 0 ∧ b = 0 := by
  have h : (alpha+beta)*a = 0 := by grind
  have hp : 0 < alpha+beta := by grind
  by_cases hn : 0 < a
  · have hh := OrderedRing.mul_pos hp hn
    grind
  · by_cases hm : a < 0
    · have hneg : 0 < -a := by grind
      have hh := OrderedRing.mul_pos hp hneg
      grind
    · grind

theorem mulZero (a b : R) (h : a*b=0) : a=0 ∨ b=0 := by
  by_cases ha : a=0
  · exact Or.inl ha
  · by_cases hb : b=0
    · exact Or.inr hb
    · by_cases hap : 0<a
      · by_cases hbp : 0<b
        · have hp := OrderedRing.mul_pos hap hbp
          grind
        · have hbn : 0< -b := by grind
          have hp := OrderedRing.mul_pos hap hbn
          grind
      · have han : 0< -a := by grind
        by_cases hbp : 0<b
        · have hp := OrderedRing.mul_pos han hbp
          grind
        · have hbn : 0< -b := by grind
          have hp := OrderedRing.mul_pos han hbn
          grind

theorem powZero (a : R) (n : Nat) (h : a^(n+1)=0) : a=0 := by
  induction n with
  | zero => rwa [Nat.zero_add, Semiring.pow_one] at h
  | succ n ih =>
    rw [Semiring.pow_succ] at h
    rcases mulZero _ _ h with hz | hz
    · exact ih hz
    · exact hz

-- All cutoff masks: each omitted join contributes zero by definition.
theorem maskedExposure (x y alpha beta : R) (n : Nat) (left right : Bool)
    (ha : 0 < alpha) (hb : 0 < beta)
    (h1 : (if left then x^(n+1) else 0)+(if right then y^(n+1) else 0)=0)
    (h2 : alpha*(if left then x^(n+1) else 0)-beta*(if right then y^(n+1) else 0)=0) :
    (left=true → x=0) ∧ (right=true → y=0) := by
  obtain ⟨hl,hr⟩ := twoJoinExposure _ _ alpha beta ha hb h1 h2
  constructor
  · intro ht
    simp [ht] at hl
    exact powZero x n hl
  · intro ht
    simp [ht] at hr
    exact powZero y n hr

end Ordered
#print axioms twoJoinExposure
#print axioms powZero
#print axioms maskedExposure
end AwanStarExposure74
