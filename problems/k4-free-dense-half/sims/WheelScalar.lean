import Lean

namespace WheelScalar

-- Rational inequalities are checked after multiplying positive denominators.
theorem crossing : (25*25*57-23*625 : Nat)*6498 = 425*100*3249 ∧
    (25*5*57-8*625 : Nat)*6498 = 425*10*3249 := by decide

theorem slope_bounds : (20*57 : Nat) < 46*25 ∧
    (7*5*57 : Nat) < 10*8*25 := by decide

theorem local_radius : (5*240 : Nat) = 6*200 ∧
    (3*3249*240 : Nat) < 625*20*200 := by decide

theorem split_feasible : (4 : Nat) < 39 ∧ (41 : Nat) < 156 := by decide

theorem int128_safety :
  6498 * ((60 * 2^41 * 1024 / 2)^2 : Nat) < 2^127 ∧
  850 * ((60 * 2^41 * 1024)^2 : Nat) < 2^127 ∧
  60 * 2^41 * 1024 < (2^63 : Nat) := by decide

theorem strict_grid : (850 * ((60 * 2^41 * 1024)^2 : Nat)) % 19 ≠ 0 ∧
    (6498 : Nat) % 19 = 0 := by decide

theorem source_knot_values : (490 : Nat) > 425 ∧ (455 : Nat) > 425 := by decide

#print axioms crossing
#print axioms slope_bounds
#print axioms local_radius
#print axioms split_feasible
#print axioms int128_safety
#print axioms strict_grid
#print axioms source_knot_values
end WheelScalar
