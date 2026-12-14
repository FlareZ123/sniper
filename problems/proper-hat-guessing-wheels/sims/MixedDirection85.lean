import Std
namespace MixedDirection85

def slack (t : Nat) (p q : Fin 3) : Int :=
  let s : Int := (t : Int) - 2 * p.val
  let u : Int := 7 - (t : Int) + 2 * q.val
  s*u - min s u - (q.val : Int)*s - (2-(p.val : Int))*u

theorem threshold5 : ∀ p q : Fin 3, 0 < slack 5 p q := by decide
theorem threshold6 : ∀ p q : Fin 3, 0 < slack 6 p q := by decide

abbrev possibleLocal (a b : Fin 3) (d e : Nat) : Prop :=
  d ≤ 5-b.val ∧ e ≤ 3+a.val ∧
  (d+2*b.val ≥ 5 → e ≤ 1+2*a.val) ∧
  (d+2*b.val ≥ 6 → e ≤ 2*a.val)

theorem risingTwo (d e : Fin 6) : possibleLocal 0 2 d.val e.val → d.val + e.val ≤ 3 := by
  decide +revert

theorem rising01 (d e : Fin 6) : possibleLocal 0 1 d.val e.val →
    d.val + e.val ≤ 5 ∧ (d.val + e.val = 5 → d.val = 2 ∧ e.val = 3) := by
  decide +revert

theorem rising12 (d e : Fin 6) : possibleLocal 1 2 d.val e.val →
    d.val + e.val ≤ 5 ∧ (d.val + e.val = 5 → d.val = 3 ∧ e.val = 2) := by
  decide +revert

def rectangleSlack (p q : Fin 3) (s u : Nat) : Int :=
  (s : Int)*u - min (s : Int) (u : Int) - (q.val : Int)*s - (2-(p.val : Int))*u

theorem alternatingCuts :
  0 < rectangleSlack 0 1 4 5 ∧ 0 < rectangleSlack 1 0 2 3 ∧
  0 < rectangleSlack 0 1 5 3 ∧ 0 < rectangleSlack 1 0 4 1 ∧
  0 < rectangleSlack 2 1 3 2 ∧ 0 < rectangleSlack 1 2 5 4 ∧
  0 < rectangleSlack 2 2 1 4 := by decide

theorem alternatingLocal (d e : Fin 6) : d.val ≤ 5 → e.val ≤ 3 →
    (d.val = 5 → e.val = 0) → (d.val ≥ 4 → e.val ≤ 2) →
    (e.val = 3 → d.val ≤ 3) →
    d.val+e.val ≤ 6 ∧ (d.val+e.val = 6 → (d.val = 4 ∧ e.val = 2) ∨ (d.val = 3 ∧ e.val = 3)) := by
  decide +revert

#print axioms threshold5
#print axioms threshold6
#print axioms risingTwo
#print axioms rising01
#print axioms rising12
#print axioms alternatingCuts
#print axioms alternatingLocal
end MixedDirection85
