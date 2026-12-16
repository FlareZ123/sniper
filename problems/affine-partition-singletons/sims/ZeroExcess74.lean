import Std

/-! Finite integer core for the mass221 zero-excess projective interpolation.
    Geometry, Newton polygons, lower-mass dependencies and the curve bound are
    proved/cited in the accompanying note; these checks are not a full formalization. -/

def interpolationOK (r b c : Nat) : Bool :=
  let h := r-1-c
  let n := 17-r
  decide (b <= n) && decide (b*h < n-b+1) &&
  (List.range (n-b)).all (fun i =>
    let j := b+1+i
    decide (j*(j-b) + j*h < (18-c)*(j-b)))

def rowOK (r b lo hi : Nat) : Bool :=
  (List.range (hi-lo+1)).all (fun i => interpolationOK r b (lo+i))

theorem zero_r3 : (List.range 4).all (fun i => rowOK 3 (i+1) 2 2) = true := by decide
theorem zero_r4 : (List.range 3).all (fun i => rowOK 4 (i+1) 2 3) = true := by decide
theorem zero_r5 : (List.range 2).all (fun i => rowOK 5 (i+1) 2 4) = true := by decide
theorem zero_r6 : (List.range 2).all (fun i => rowOK 6 (i+1) 2 5) = true := by decide
theorem zero_r7 : (List.range 2).all (fun i => rowOK 7 (i+1) 2 6) = true := by decide
theorem zero_r8_unit : rowOK 8 1 2 7 = true := by decide
theorem zero_r8_double : rowOK 8 2 4 7 = true := by decide
theorem zero_r9_unit : rowOK 9 1 2 8 = true := by decide
theorem zero_r10_unit : rowOK 10 1 3 9 = true := by decide

-- h is the number of excess roots among the crossings, and t is the number
-- of incident support planes at a particular crossing of a known plane.
-- At c >= 5 the indicated moments recover the entire known fibre.
theorem zero_recovery_degree :
  (List.range 5).all (fun i =>
    let r := i+6
    let n := 17-r
    let knownMax := if r <= 8 then 13-r+(r-4) else r-4
    decide (knownMax <= n)) = true := by decide

-- Hasse-Weil/Aubry-Perret and discriminant count (sqrt17 < 13/3).
theorem sqrt_upper : 17*9 < 13*13 := by decide
theorem curve_split_arithmetic :
  (List.range 3).all (fun i =>
    let d := i+2
    decide (3*(14*d-d*(d-1)) >= 54+13*(d-1)*(d-2))) = true := by decide
theorem quad_split_arithmetic : 2*11-2 > 18 := by decide

-- Extended capped mass170 collision budget J <= 18: A5's remaining
-- unit-pencil inequality is strict on its entire new excess range.
theorem mass170_unit_existence18 :
  (List.range 13).all (fun e =>
    decide (32*(297-18*e) > (97-8*e)*(97-8*e))) = true := by decide
theorem mass170_four_B : 36-6-9 > 17 := by decide
theorem mass170_three_B : 15*8+3*36 < 136+17*7 := by decide
theorem mass170_light_cost :
  (List.range 10).all (fun c =>
    decide ((136+17*c <= 200 ∧ (136+17*c)%4=0) -> c=0)) = true := by decide
theorem mass170_heavy_six : 60-15-9 > 34 := by decide
theorem mass170_max_weight18 :
  (List.range 171).all (fun w => decide (w*(w-1) <= 18 -> w <= 4)) = true := by decide
theorem mass170_split_center :
  (List.range 3).all (fun a => (List.range 5).all (fun c =>
    decide (8*a+c=10 -> a=1 ∧ c=2))) = true := by decide

-- Near-pencil final branches: the smaller chart collision ceilings.
theorem zero_nearpencil_four :
  (List.range 25).all (fun D => (List.range 25).all (fun s =>
    decide (D <= 24 ∧ s <= D ∧ D-s > 16 ∧ s%2=0 -> s<=6))) = true := by decide
theorem zero_nearpencil_three_two :
  (List.range 21).all (fun D =>
    decide (D <= 20 ∧ D%2=0 ∧ D>18 -> D=20)) = true := by decide

#print axioms zero_r3
#print axioms zero_r4
#print axioms zero_r5
#print axioms zero_r6
#print axioms zero_r7
#print axioms zero_r8_unit
#print axioms zero_r8_double
#print axioms zero_r9_unit
#print axioms zero_r10_unit
#print axioms zero_recovery_degree
#print axioms sqrt_upper
#print axioms curve_split_arithmetic
#print axioms quad_split_arithmetic
#print axioms mass170_unit_existence18
#print axioms mass170_four_B
#print axioms mass170_three_B
#print axioms mass170_light_cost
#print axioms mass170_heavy_six
#print axioms mass170_max_weight18
#print axioms mass170_split_center
#print axioms zero_nearpencil_four
#print axioms zero_nearpencil_three_two
