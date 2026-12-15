import Std

namespace BigramCore57

/-- The literal repeated-factor condition, allowing overlap. -/
def RepeatedFactor (w : List Nat) : Prop :=
  ∃ (i j l : Nat), i < j ∧ 2 ≤ l ∧ j + l ≤ w.length ∧
    (w.drop i).take l = (w.drop j).take l

/-- Two occurrences of the same ordered pair. -/
def RepeatedPair (w : List Nat) : Prop :=
  ∃ (i j : Nat), i < j ∧ j + 2 ≤ w.length ∧
    (w.drop i).take 2 = (w.drop j).take 2

theorem factor_iff_pair (w : List Nat) : RepeatedFactor w ↔ RepeatedPair w := by
  constructor
  · rintro ⟨i, j, l, hij, hl, hj, he⟩
    refine ⟨i, j, hij, by omega, ?_⟩
    have h := congrArg (List.take 2) he
    simpa [List.take_take, Nat.min_eq_left hl, Nat.min_eq_right hl] using h
  · rintro ⟨i, j, hij, hj, he⟩
    exact ⟨i, j, 2, hij, by decide, hj, he⟩

/-- Enumerate extensions of a word with no used pair repeated. Fuel is the
    number of remaining edges; bit current*n+v represents the directed pair. -/
def extensions (n : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | fuel + 1, current, mask =>
      1 + (List.range n).foldl (fun acc v =>
        let edge := current*n+v
        if mask.testBit edge then acc else
          acc + extensions n fuel v (mask ||| (1 <<< edge))) 0

def wordCount (n : Nat) : Nat :=
  1 + (List.range n).foldl (fun acc s => acc + extensions n (n*n) s 0) 0

theorem count_one : wordCount 1 = 3 := by decide
theorem count_two : wordCount 2 = 25 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem count_three : wordCount 3 = 1885 := by decide

/-- First-order polynomial correction in the double-only occupancy sum,
    after taking Poisson moments. The variables k and n here are rationals;
    p = k/n and q = k^3/n^2, so the five coefficients are independent. -/
theorem double_coeff (p q : Rat) :
  (3/2 : Rat)*p + q/4 - q/6 - q/8 - p/4 = 5*p/4 - q/24 := by grind

theorem triple_coeff (p q : Rat) :
  5*p/4 - q/24 + q/36 = 5*p/4 - q/72 := by grind

theorem open_coeff (p q : Rat) :
  5*p/4 - q/72 - p - p/2 = -p/4 - q/72 := by grind

theorem sum_coeff (g : Rat) :
  g - (2*g)/4 - (12*g)/72 = g/3 := by grind

#print axioms factor_iff_pair
#print axioms count_one
#print axioms count_two
#print axioms count_three
#print axioms double_coeff
#print axioms triple_coeff
#print axioms open_coeff
#print axioms sum_coeff
end BigramCore57
