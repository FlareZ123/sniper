import Std
namespace Goh122WeightedScalarAgent97

def eBound : Bool := (List.range 11).all fun e =>
  if e == 0 then true else decide (43 * (2 * e * (31 - 2 * e)) <= 234 * (61 - 2 * e))

def hBound : Bool := (List.range 11).all fun t =>
  if t == 0 then true else decide (43 * ((31 - 2 * t + 1) * (2 * t - 1)) <= 234 * (61 - 2 * t + 1))

def jParams : List (Nat × Nat) :=
  (List.range 61).flatMap fun b =>
    ((List.range 61).map fun t => (b, t)).filter fun bt =>
      let (b, t) := bt
      decide (2 <= b) && decide (2 <= t) &&
      decide (2 * b + 2 * t + 2 * max b (t - 1) - 1 <= 61)

def jBound : Bool := jParams.all fun bt =>
  let (b, t) := bt
  decide (43 * b * (2 * t - 1) <= 234 * (3 * b + t - 2))

def hStrict : Bool := (List.range 11).all fun t =>
  if t == 0 then true else decide (43 * ((31 - 2 * t + 1) * (2 * t - 1)) < 234 * (61 - 2 * t + 1))

def jStrict : Bool := jParams.all fun bt =>
  let (b, t) := bt
  decide (43 * b * (2 * t - 1) < 234 * (3 * b + t - 2))

theorem weighted_AP_scalar_envelope : eBound = true ∧ hBound = true ∧ jBound = true := by decide

theorem clique_HJ_strict : hStrict = true ∧ jStrict = true := by decide

theorem E9_attains : 43 * (2 * 9 * (31 - 2 * 9)) = 234 * (61 - 2 * 9) := by decide

#print axioms weighted_AP_scalar_envelope
#print axioms clique_HJ_strict
#print axioms E9_attains
end Goh122WeightedScalarAgent97
