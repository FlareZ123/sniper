import Std

namespace PairFeedback11

/-- Counts are truncated at two. preferX is only used when both counts are one. -/
abbrev repair (x y : Fin 3) (preferX : Bool) : Bool × Bool :=
  if x = 0 then (true, y == 0)
  else if y = 0 then (false, true)
  else if x = 2 then (false, y != 2)
  else if y = 2 then (true, false)
  else (preferX, !preferX)

abbrev valid (x y : Fin 3) (r : Bool × Bool) : Prop :=
  (r.1 = false → x.val + (if r.2 then 1 else 0) ≥ 2) ∧
  (r.2 = false → y.val + (if r.1 then 1 else 0) ≥ 2)

abbrev cost (r : Bool × Bool) : Nat := (if r.1 then 1 else 0) + (if r.2 then 1 else 0)
abbrev pairCost (x y : Fin 3) : Nat := if x = 2 ∧ y = 2 then 0 else if x = 0 ∧ y = 0 then 2 else 1

theorem repair_valid : ∀ (x y : Fin 3) (b : Bool), valid x y (repair x y b) := by decide
theorem repair_cost : ∀ (x y : Fin 3) (b : Bool), cost (repair x y b) = pairCost x y := by decide
theorem repair_minimal : ∀ (x y : Fin 3) (r s : Bool), valid x y (r,s) → pairCost x y ≤ cost (r,s) := by decide

abbrev B : Int := 200
abbrev D : Int := 1000000000
abbrev Z (a : Nat) : Int := 159^(a-1)*B^(6-a)
abbrev O (a : Nat) : Int := (a-1 : Nat)*41*159^(a-2)*B^(6-a)
abbrev U (a : Nat) : Int := B^5-Z a-O a
abbrev pref (a b : Nat) : Int := if a=b then 1 else if a>b then 2 else 0
abbrev Sden : Int := 2*B^9
abbrev S (a b : Nat) : Int := 2*B^5*159^(a-2)*B^(6-a) + (a-2 : Nat)*41*159^(a-3)*B^(6-a)*(2*U b+pref a b*O b)
abbrev C (a b : Nat) : Int := B^10-U a*U b+Z a*Z b
abbrev R (d : Nat) (x y : Int) : Int := (159^(d-1)*(Sden^2-x*y)+(d-2 : Nat)*41*159^(d-2)*(Sden-x)*(Sden-y))*B^(13-d)
abbrev Rden : Int := B^12*Sden^2
abbrev L (a : Nat) : Int := ([816919883,825780239,878501705,993968742] : List Int)[a-3]!
abbrev P (a b : Nat) : Int := ([59037516,65095687,59317846,57894586,66505182,68490255,73692416,69842402,83060658,75753573,79122622,88893220,101172256,96074083,88301918,96161234] : List Int)[4*(a-3)+(b-3)]!
abbrev H (d : Nat) : Int := ([39056456,100,-33188021,-54949685,-73044592,-84653779,-94190102] : List Int)[d-7]!
abbrev F (d : Nat) : Int := (159^(d+1)+(d:Int)*41*159^d)*B^(30-d)
abbrev bound_num : Int := D*(24*41*B^30 + ((List.range 17).map (fun i => F (i+14))).foldl (·+·) 0) + B^31*(((List.range 4).map (fun i => L (i+3))).foldl (·+·) 0 + ((List.range 7).map (fun i => H (i+7))).foldl (·+·) 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem low_dual : ∀ (a b : Fin 4), C (a.val+3) (b.val+3)*D ≤ (L (a.val+3)+L (b.val+3) - (a.val+2 : Nat)*P (a.val+3) (b.val+3) - (b.val+2 : Nat)*P (b.val+3) (a.val+3))*B^10 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_diagonal_dual : ∀ (d : Fin 7) (a b : Fin 4), R (d.val+7) (S (a.val+3) (b.val+3)) (S (a.val+3) (b.val+3))*D ≤ (H (d.val+7)+2*P (a.val+3) (b.val+3))*Rden := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high_full_dual : ∀ (d : Fin 7) (a b c' e : Fin 4), R (d.val+7) (S (a.val+3) (b.val+3)) (S (c'.val+3) (e.val+3))*D ≤ (H (d.val+7)+P (a.val+3) (b.val+3)+P (c'.val+3) (e.val+3))*Rden := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bound_lt_nine : bound_num < 9*B^31*D := by decide

#print axioms repair_valid
#print axioms repair_cost
#print axioms repair_minimal
#print axioms low_dual
#print axioms high_diagonal_dual
#print axioms high_full_dual
#print axioms bound_lt_nine
end PairFeedback11
