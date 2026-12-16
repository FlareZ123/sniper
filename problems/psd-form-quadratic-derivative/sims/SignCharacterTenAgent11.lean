import Std

def lineMass7 : Nat → Nat
  | 0 => 28 | 1 => 14 | 2 => 6 | _ => 0

def planeMass7 : Nat → Nat
  | 0 => 28 | 1 => 14 | 2 => 6 | 3 => 4 | _ => 0

def maskMass7 (l p b : Nat) (empty : Bool) : Nat :=
  l * lineMass7 b + p * planeMass7 b + (if b = 0 then 14 else 0) +
  (if empty then 14 else 0)

def momentRows : List (Nat × Nat × Nat × Bool × Nat) := [
  (3,4,0,false,30), (1,2,0,false,14), (1,0,0,false,6),
  (0,1,0,false,6), (0,0,0,false,2), (0,1,1,false,2),
  (3,4,1,false,14), (3,4,2,false,6), (1,2,1,false,6),
  (7,7,1,true,30), (7,7,2,true,14), (7,7,3,true,6),
  (1,0,3,false,0)]

theorem fano_mask_moment_table : momentRows.all (fun (l,p,b,e,t) => maskMass7 l p b e = 7*t) = true := by decide

theorem line_binomial_sums :
  4+3*2+3*6 = lineMass7 0 ∧ 2+2*6 = lineMass7 1 ∧
  6 = lineMass7 2 ∧ 0 = lineMass7 3 := by decide

theorem plane_binomial_sums :
  3*6+3*2+4 = planeMass7 0 ∧ 6+2*2+4 = planeMass7 1 ∧
  2+4 = planeMass7 2 ∧ 4 = planeMass7 3 := by decide

theorem rank_projection_budget : 10*9/2 < (2:Nat)^6-1 ∧ 8*7/2 < (2:Nat)^5-1 := by decide

theorem rank_four_mask_coefficients : [0,1,2,3,4].map (fun r : Nat => 2*(2^(4-r)-1)) = [30,14,6,2,0] := by decide

#print axioms fano_mask_moment_table
#print axioms line_binomial_sums
#print axioms plane_binomial_sums
#print axioms rank_projection_budget
#print axioms rank_four_mask_coefficients
