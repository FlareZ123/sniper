import Std

/-! Scalar arithmetic only for extended capped lower-mass theorem and e=1
    double-valued reduction. Geometric and finite-field lemmas are separate. -/

def sb (k J e : Nat) : Nat := k*(k-1)+J-(18*k+16)/17-(18-k)*e

def lowOK (k J e : Nat) : Bool :=
  if e+k-1 <= 17 then decide (sb k J e < 18*k+17*e)
  else decide (sb k J e * sb k J e < 4*(k-2)*(307-k-18*e))

theorem light_nine_B : 9*9-9*8/2-27 > 17 := by decide

theorem light_three_to_eight : (List.range 6).all (fun i =>
  let b := i+3
  decide (17*(9*b-b*(b-1)/2-17) > 8+28*b)) = true := by decide

theorem light_small_B : (List.range 28).all (fun c =>
  decide (136+17*c <= 200 ∧ (136+17*c)%4=0 -> c=0)) = true := by decide

theorem capped170_heavy : 8*10-8*7/2-17 > 34 := by decide

theorem capped187_heavy : 11*11-11*10/2-12 > 51 := by decide

theorem capped187_two_heavy : 8*10-8*7/2-12 > 34 ∧ 850>561+17*12 := by decide

theorem capped187_B_coefficient : (List.range 17).all (fun d =>
  decide ((List.range 17).foldl (fun a s => a+(d+4*(s^8%17))%17) 0 != 51)) = true := by decide

theorem capped153_scalar : (List.range 6).all (fun i =>
  let k := i+4
  let maxE := (k*(k-1)+54-(18*k+16)/17)/(18-k)
  (List.range (maxE+1)).all (fun e => lowOK k 54 e)) = true := by decide

theorem capped170_scalar : (List.range 15).all (fun e => lowOK 10 34 e) = true := by decide

theorem capped170_e_bound : (10*9+34-(18*10+16)/17)/(18-10)=14 := by decide

theorem small_k_excess : (List.range 3).all (fun i =>
  let k:=i+1
  let maxE := (k*(k-1)+54-(18*k+16)/17)/(18-k)
  decide (maxE+k-1 <= 17 ∧ 307-k-18*maxE>0)) = true := by decide

theorem capped187_two : (List.range 5).all (fun e =>
  decide (146-9*e>122-7*e)) = true := by decide

theorem capped187_three : (List.range 5).all (fun e =>
  decide (126-8*e>121-7*e)) = true := by decide

theorem capped187_defect_three : (198+3*(10-3)+16)/17=13 := by decide

theorem capped187_pairs : (List.range 5).all (fun e =>
  decide (142-11*e>122-7*e ∧ 138-11*e+3>122-7*e)) = true := by decide

theorem capped170_center : (List.range 4).all (fun a => (List.range 7).all (fun c =>
  decide (8*a+c=10 -> a=1 ∧ c=2))) = true := by decide

theorem capped187_center : (List.range 4).all (fun a => (List.range 6).all (fun c =>
  decide (8*a+c=11 -> a=1 ∧ c=3))) = true := by decide

theorem capped187_double_branch : 34-(9+1)>22 ∧ 17-12/3>11 := by decide

theorem e1_direction_collision : (List.range 5).all (fun a =>
  (List.range 3).all (fun b => decide (a+2*b<=4 -> 2*a+6*b<=12))) = true := by decide

theorem e1_chart_sizes : (List.range 4).all (fun i =>
  let b:=i+4
  decide (14-b<=10 ∧ 14-b>=7)) = true := by decide

#print axioms light_nine_B
#print axioms light_three_to_eight
#print axioms light_small_B
#print axioms capped170_heavy
#print axioms capped187_heavy
#print axioms capped187_two_heavy
#print axioms capped187_B_coefficient
#print axioms capped153_scalar
#print axioms capped170_scalar
#print axioms capped170_e_bound
#print axioms small_k_excess
#print axioms capped187_two
#print axioms capped187_three
#print axioms capped187_defect_three
#print axioms capped187_pairs
#print axioms capped170_center
#print axioms capped187_center
#print axioms capped187_double_branch
#print axioms e1_direction_collision
#print axioms e1_chart_sizes
