import Std
set_option maxHeartbeats 0
namespace FiskA3
-- Rational inequalities in the all-degree Sturm and bulk certificates.
theorem sturmScalars :
  ((71:Rat)/2)^2 < 16^2*5 ∧
  ((314:Rat)/100)^2 > ((35:Rat)/100)^2*80 ∧
  ((22:Rat)/7)^2 < ((53:Rat)/100)^2*(71/2) ∧
  (35:Rat)/4/(71/2) < 1/4 ∧
  1-((21:Rat)/20)^2*(289/500)-1/36 > 1/3 ∧
  1-((13:Rat)/10)^2*(8000/408^2)-1/4 > 16/25 ∧
  ((179:Rat)/1000)/(7/4)-67/1000 > (53/1000)*(19/50+7/125) := by decide +kernel
#print axioms sturmScalars

theorem bulkBootstrap :
  ((7:Rat)/6)^2*3>4 ∧
  ((13:Rat)/12)^4*3>4 ∧
  1+((13:Rat)/12)^2-13/12 < ((21:Rat)/20)^2 ∧
  (16:Rat)/3*(21/40+11/250)/(1-11/250)<13/4 ∧
  (16:Rat)/3*(21/40+13/1000)/(1-13/1000)<3 ∧
  let b : Rat := 21/40+3/250
  ((133:Rat)/9*b+3*(13/12+7/3*b+441/1600))/(1-3/250)<17 := by decide +kernel
#print axioms bulkBootstrap

theorem bulkErrors :
  let U : Rat := (13/4)^4
  let d1 : Rat := 77/1000
  let d2 : Rat := 104/1000
  let d3 : Rat := 212/1000
  U+4<11^2 ∧ U+16<(23/2)^2 ∧ U*(U+16)<11^4 ∧
  (U+16)^2<12^2*(U+4) ∧
  4*(13/4)/250+70*22/250^2<d1 ∧
  4*(13/4)/250+280*(23/2)/250^2<d2 ∧
  8*(13/4)/250+560*12/250^2<d3 ∧
  2*(d1+d3+d1*d3)+2*d2+d2^2<83/100 ∧
  ((83:Rat)/100)^2<3/4 ∧ d1<1/4 ∧ d2<1/4 := by decide +kernel
#print axioms bulkErrors

theorem farScalars :
  (4+(8:Rat)/51)/(13/4)^2<2/5 ∧
  (1+(3:Rat)/51)/(13/4)^4<1/100 ∧
  (1+(2:Rat)/5)^2<2 ∧
  (1-((2:Rat)/5)^2)/(1+(2/5)^2)>7/10 ∧
  (1:Rat)/100*(1+(1+(2/5)^2)^2/(7/10))<3/100 := by decide +kernel
#print axioms farScalars

-- Polynomial identities checking the algebraic reductions after clearing denominators.
theorem pairTerm (a b u v : Int) :
  (a*u^2+b*v^2)*(a*u^4+b*v^4)-(a*u^3+b*v^3)^2 = a*b*u^2*v^2*(u-v)^2 := by grind
#print axioms pairTerm

theorem mobiusDifference (a b B D R : Int) :
  a*(D+R)*(b+B*D)-a*D*(b+B*(D+R)) = a*b*R := by grind
#print axioms mobiusDifference

theorem wronskianPair (A p q r x : Int) :
  q*(-A*(3*q+x*r))-r*(2-A*(2*p+x*q)) = 2*(A*p-1)*r-3*A*q^2 := by grind
#print axioms wronskianPair
end FiskA3
