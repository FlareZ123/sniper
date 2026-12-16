import Std
namespace FiveRibbon86

-- Reducing a larger normalized plus-block length cannot decrease the merge ratio.
theorem ratio_monotone (u v j l : Rat) (h : j*v ≤ l*u) :
  (u+j)*(u+v) ≤ u*(u+v+j+l) := by grind

-- This is the cross-multiplied special case for adjacent single rows.
theorem pair_monotone (a b : Rat) (ha : 1 ≤ a) (hb : 1 ≤ b) (h : b ≤ a) :
  a*b*(a+b-2)*(a+b-1) ≤ (a-1)*b*(a+b-1)*(a+b) := by
  have h1 : 0 ≤ b*(a+b-1) := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_nonneg h1 (by grind : 0 ≤ a-b)
  grind

def budgets : Bool :=
  let N : Rat := 48
  let A := N-5
  let Mo : Rat := 1128
  let Mi : Rat := 194580
  let My : Rat := 1167480
  let Mz : Rat := 1104436080
  let so : Rat := 10
  let si : Rat := 57
  let qo : Rat := 33
  let qi : Rat := 441
  let qy : Rat := 1080
  let b21 : Rat := 1/3
  let b31 : Rat := 1/5
  let b41 : Rat := 1/7
  let b42 : Rat := 3/35
  let w := ((2*N-3)/(2*N-5))^5
  let ro := min (1/9) (256*w/3125)
  let ri := min (1/21) (108*w/3125)
  let ho : Rat := 11/6
  let hi : Rat := 13/10
  let Ko := 11+41*ro+18/A+4*ho^2/so+12*ho/so^2+9/Mo
  let Ki := 5+29*ri+6/A+4*hi^2/si+12*hi/si^2+9/Mi
  let eo := Ko/3+1/Mo
  let ei := Ki/3+1/Mi
  let go := 9/qo+4/Mo
  let gi := 6/qi+4/Mi
  let ld2 := 4/A+(9/2)/qy+4/My+max (b41*go+b21*gi) (2*b41*go)
  let ld1 := 2/A+3/qy+4/My+max (b42*go+b31*gi) (2*b31*gi)
  let T := (3+ld2)*b31
  let P := (2+ld1)*b21
  let H := max (6+2*Ko/A+3*go) (4+2*Ki/A+3*gi)
  let B := max (1+ro+6/A^3+4/Mo+H/A) (1+ri+2/A^3+4/Mi+H/A)
  let Y := 1-2/A^2-2/My-4/(3*Mo)-(B/3+1/Mo)*max (max (b41+b21) (b42+b31)) (max (2*b41) (2*b31))
  let lam := 1+1/A+1/Mz+1/My
  decide (ho^3>6 ∧ hi^3>2 ∧ so^3≤Mo ∧ si^3≤Mi ∧ qo^2≤Mo ∧ qi^2≤Mi ∧ qy^2≤My ∧
    30*ro<6 ∧ 20*ri<2 ∧ b41*eo+b21*ei<2 ∧ b42*eo+b31*ei<1 ∧ 2*b41*eo<2 ∧ 2*b31*ei<1 ∧ eo<9 ∧ ei<4 ∧
    T/2+(49/50)*P+(2*b21+b31)/My<1 ∧ T+(13/25)*P+(b21+2*b31)/My<1 ∧
    0<6-12*ro-18/A^2-6*ho/so^2-9/Mo ∧ 0<4-10*ri-6/A^2-6*hi/si^2-9/Mi ∧
    3/4<Y ∧ 1/2<lam)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_budgets : budgets = true := by decide +kernel
end FiveRibbon86
#print axioms FiveRibbon86.ratio_monotone
#print axioms FiveRibbon86.pair_monotone
#print axioms FiveRibbon86.scalar_budgets
