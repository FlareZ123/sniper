import Lean
namespace Agent8MixedRank
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024
def th : Rat := 3/20
def ell (k : Rat) : Rat := k*(1-k^2*th^2/6)
def tail (n : Nat) : Rat := 4*(9/20)^n
def slo : Rat := 8/9
def shi : Rat := 9/8
def err : Rat := 1/100000
theorem scale_and_mass :
  (22:Rat)/7/21 < th ∧
  (199:Rat)/200*(109/120)*(1-th^2/2)>slo ∧
  (199:Rat)/200*(1/2+(2/5)/14-(3/40)/14^2)>1/2 ∧
  (3:Rat)/4/(1-th^2/2)<4/5 ∧
  (2:Rat)/3/(1-th^2/2)<7/10 ∧
  (2:Rat)+9/20+13/100+1/2=77/25 ∧ shi/196<1/100 := by decide +kernel
theorem phase_ratios :
  tail 22+tail 19<err ∧ tail 22+tail 10<1/500 ∧
  (99:Rat)/100*ell 2-err>19/10 ∧
  (99:Rat)/100*ell 3-err>19/10 ∧
  (3+err)/((99:Rat)/100*2*(1-th^2/2)-err)<8/5 ∧
  (2+err)/((99:Rat)/100-err)<21/10 ∧
  8+err<801/100 := by decide +kernel
def p (k : Rat) : Rat := ell k/4-1/2
def reserve2 : Rat := p 5*ell 6+slo*p 4*ell 5
def negative2 : Rat := shi^5/2+(77/100)*shi^4
def reserve3 : Rat := p 6*ell 6+slo*p 5*ell 5
def negative3 : Rat := shi^5/4
theorem outer_compensation :
  0<p 4 ∧ 0<p 5 ∧ 0<p 6 ∧
  2*negative2<reserve2 ∧ 2*negative3<reserve3 := by decide +kernel
theorem inner_compensation :
  (77:Rat)/25+2*shi<6 ∧
  2*(1/100:Rat)^19<(19/20:Rat)/100 ∧
  (16:Rat)/5/(99/100)<13/4 ∧
  (128:Rat)/25/(99/100)<21/4 := by decide +kernel
def coreTerm (r : Rat) (m : Nat) : Rat :=
  (if m=0 then 1 else (1-r)^2*ell (m+1:Nat)) *
  ((49/50:Rat)*ell (m+2:Nat)-1/500)*slo^m
def core (r : Rat) : Rat := (List.range 11).foldl (fun a m => a+coreTerm r m) 0
def phaseLowerOK (m : Nat) : Bool :=
  decide (((99:Rat)/100*ell (m+2:Nat)-1/500)/(1+err) > (49/50:Rat)*ell (m+2:Nat)-1/500 ∧
           (49/50:Rat)*ell (m+2:Nat)-1/500>0)
theorem core_budgets :
  (List.range 11).all phaseLowerOK = true ∧
  (99:Rat)/100*core (1/3)>56 ∧
  (99:Rat)/100*core (1/2)>32 ∧
  (99:Rat)/200*(p 5*ell 6/shi^5+p 4*ell 5/shi^4)*6>801/100 := by decide +kernel
theorem infinity_witnesses :
  (449:Rat)/1800<1/4 ∧ 3*(5/2:Rat)^2>2*(5/2+2) ∧
  (15:Rat)/64<1/4 ∧ 2*(4:Rat)^2>2*(4+2) ∧
  (20:Rat)/81<1/4 ∧ (9:Rat)^2>2*(9+2) ∧
  (1:Rat)/14*(2+(1/14)^2)/(1-1/14)^2<1/4 := by decide +kernel
def amin : Rat := 8/3
def eover : Rat := 33/64
def pos1 : Rat := (7/10:Rat)/56+(1/3:Rat)^4*eover*(21/10)/56+(1/3:Rat)^11*21/amin^4
def pos2 : Rat := (4/5:Rat)/32+(1/2:Rat)^4*eover*(21/10)/32+(1/2:Rat)^11*21/amin^4
theorem final_signs :
  (1/2:Rat)-1/256-(1/64)*(6+13/2)=77/256 ∧
  ((11/3:Rat)-7/2)/(11/3-1)^2=3/128 ∧
  ((5:Rat)-7/2)/16>3/128 ∧
  ((11/3:Rat)-3)/(11/3-1)^2>7/81 ∧
  ((11/3:Rat))/(11/3-1)^2=eover ∧
  pos1<3/128 ∧ pos2<7/81 := by decide +kernel
#print axioms scale_and_mass
#print axioms phase_ratios
#print axioms outer_compensation
#print axioms inner_compensation
#print axioms core_budgets
#print axioms infinity_witnesses
#print axioms final_signs
end Agent8MixedRank
