import Std
namespace Goh122WeightedScalarAgent97

def weightedDegree (d : Nat) (selfOutside : Bool) : Nat :=
  if selfOutside then 2 * (d + 1) - 1 else 2 * d

theorem weightedDegree_ge_twice (d : Nat) (selfOutside : Bool) :
    2 * d <= weightedDegree d selfOutside := by
  cases selfOutside <;> simp [weightedDegree] <;> omega

theorem ordinary_bound_of_weighted (b d s t : Nat)
    (hdegree : 2 * d <= t) (hweighted : 43 * b * t <= 234 * s) :
    43 * b * d <= 117 * s := by
  omega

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

def hExactMax : Bool := (List.range 11).all fun t =>
  if t == 0 then true else decide (7 * ((31 - 2 * t + 1) * (2 * t - 1)) <= 38 * (61 - 2 * t + 1))

def jExactMax : Bool := jParams.all fun bt =>
  let (b, t) := bt
  decide (17 * b * (2 * t - 1) <= 92 * (3 * b + t - 2))

def hStrict : Bool := (List.range 11).all fun t =>
  if t == 0 then true else decide (43 * ((31 - 2 * t + 1) * (2 * t - 1)) < 234 * (61 - 2 * t + 1))

def jStrict : Bool := jParams.all fun bt =>
  let (b, t) := bt
  decide (43 * b * (2 * t - 1) < 234 * (3 * b + t - 2))

theorem weighted_AP_scalar_envelope : eBound = true ∧ hBound = true ∧ jBound = true := by decide

theorem clique_HJ_strict : hStrict = true ∧ jStrict = true := by decide

theorem exact_HJ_maxima : hExactMax = true ∧ jExactMax = true := by decide

theorem H_gap : 234 * 7 - 38 * 43 = 4 := by decide

theorem J_gap : 234 * 17 - 92 * 43 = 22 := by decide

theorem H10_attains : 7 * ((31 - 2 * 10 + 1) * (2 * 10 - 1)) = 38 * (61 - 2 * 10 + 1) := by decide

theorem J8_12_attains : 17 * 8 * (2 * 12 - 1) = 92 * (3 * 8 + 12 - 2) := by decide

theorem E9_attains : 43 * (2 * 9 * (31 - 2 * 9)) = 234 * (61 - 2 * 9) := by decide

#print axioms weightedDegree_ge_twice
#print axioms ordinary_bound_of_weighted
#print axioms weighted_AP_scalar_envelope
#print axioms clique_HJ_strict
#print axioms exact_HJ_maxima
#print axioms H_gap
#print axioms J_gap
#print axioms H10_attains
#print axioms J8_12_attains
#print axioms E9_attains
end Goh122WeightedScalarAgent97
