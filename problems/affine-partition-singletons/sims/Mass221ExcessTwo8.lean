import Std

/-! Exact scalar certificates for the weighted blocking and capped rechart
    arguments. No projective geometry or polynomial discriminant is formalized here. -/

theorem equality_blocker_b3_to7 : (List.range 5).all (fun i =>
  let b : Int := Int.ofNat (i+3)
  decide (17*b*b*(8-b)+81*b-648 > 0)) = true := by decide

theorem equality_blocker_b2_repeated (D : Int) (h : D >= 2) :
    -78 + 43*D > 0 := by omega

theorem equality_double_simple :
    2*7*17-7*7 > 180 ∧ 9*196-8*127+8 < 778 := by decide

theorem light_three_to_eight : (List.range 6).all (fun i =>
  let b := i+3
  decide (17*(9*b-b*(b-1)/2-17) > 8+28*b)) = true := by decide

theorem light_large_B_only : (List.range 19).all (fun a =>
  (List.range 19).all (fun b => (List.range 31).all (fun c =>
    decide (a+b<=18 ∧ b>=9 ∧ c>=28 ∧ 8*a+36*b=136+17*c ->
      a=0 ∧ b=17 ∧ c=28)))) = true := by decide

def subsetIncidenceOK (r w n l : Nat) : Bool :=
  let mn := r-(n-l)
  let mx := min r l
  decide (w<=mn ∧ mx<=w+1)

theorem light_all_nine_incidence : (List.range 18).all (fun r =>
  (List.range 7).all (fun i => let w:=i+2
    decide (subsetIncidenceOK r w 17 9 = true -> r>=16 ∧ w=8))) = true := by decide

theorem heavy34_all_ten_incidence : (List.range 18).all (fun r =>
  (List.range 6).all (fun i =>
    subsetIncidenceOK r (i+2) 17 10 == false)) = true := by decide

theorem heavy34_cost : 17*53+17=561+17*21 ∧ 10*10-45-21=34 := by decide

theorem heavy34_B_coefficient : (List.range 17).all (fun d =>
  decide ((List.range 17).foldl (fun a s => a+(d+4*(s^8%17))%17) 0 != 34)) = true := by decide

def sb (k J e : Nat) : Nat := k*(k-1)+J-(18*k+16)/17-(18-k)*e

def lowOK (k J e : Nat) : Bool :=
  if e+k-1 <= 17 then decide (sb k J e < 18*k+17*e)
  else decide (sb k J e * sb k J e < 4*(k-2)*(307-k-18*e))

theorem capped153_scalar64 : (List.range 6).all (fun i =>
  let k := i+4
  let maxE := (k*(k-1)+64-(18*k+16)/17)/(18-k)
  (List.range (maxE+1)).all (fun e => lowOK k 64 e)) = true := by decide

theorem capped170_scalar56 : (List.range 17).all (fun e => lowOK 10 56 e) = true := by decide

theorem capped170_e_bound56 : (10*9+56-(18*10+16)/17)/(18-10)=16 := by decide

theorem small_k_excess64 : (List.range 3).all (fun i =>
  let k:=i+1
  let maxE := (k*(k-1)+64-(18*k+16)/17)/(18-k)
  decide (maxE+k-1 <= 17 ∧ 307-k-18*maxE>0)) = true := by decide

theorem capped170_center56 : (List.range 4).all (fun a => (List.range 9).all (fun c =>
  decide (8*a+c=10 -> a=1 ∧ c=2))) = true := by decide

theorem t_extra_cap5 : (List.range 4).all (fun a => (List.range 4).all (fun b =>
  (List.range 4).all (fun c => decide (a+2*b+3*c<=3 -> 2*a+6*b+12*c<=12)))) = true := by decide

theorem t_extra_cap4 : (List.range 4).all (fun a => (List.range 4).all (fun b =>
  decide (a+2*b<=3 -> 2*a+6*b<=8))) = true := by decide

theorem d_bound : 2*14+12+10=50 ∧ 2*14+8+10=46 := by decide

#print axioms equality_blocker_b3_to7
#print axioms equality_blocker_b2_repeated
#print axioms equality_double_simple
#print axioms light_three_to_eight
#print axioms light_large_B_only
#print axioms light_all_nine_incidence
#print axioms heavy34_all_ten_incidence
#print axioms heavy34_cost
#print axioms heavy34_B_coefficient
#print axioms capped153_scalar64
#print axioms capped170_scalar56
#print axioms capped170_e_bound56
#print axioms small_k_excess64
#print axioms capped170_center56
#print axioms t_extra_cap5
#print axioms t_extra_cap4
#print axioms d_bound
