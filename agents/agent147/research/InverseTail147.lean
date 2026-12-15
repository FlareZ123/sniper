import Lean
namespace InverseTail147

private theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem gapFactor (b x u : Rat) (hu : u=b-1) :
    8*b*x*(1+b-x)-18*b*x-3*b*x*x+3*x*(2+3*x)
      -2*(x-b+1)^3-2*b*x*(1-x)*(x+2)
    = u*(2*u^2+2*u*x+x*(2*x^2-3*x+2)) := by grind

theorem quadraticFloor (x : Rat) : 7/8 <= 2*x^2-3*x+2 := by
  have h := sqNonneg (4*x-3)
  grind

theorem gapRemainder (b x u G G1 : Rat)
    (hb : 1 <= b) (hx : 0 < x) (hu : u=b-1)
    (hG : 12*b*x*(G-G1)=u*(2*u^2+2*u*x+x*(2*x^2-3*x+2))) :
    G1 <= G ∧ 7*u <= 96*b*(G-G1) := by
  have hu0 : 0 <= u := by grind
  have h1 := sqNonneg u
  have h2 := Rat.mul_nonneg hu0 (show 0<=x by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_left (quadraticFloor x) (show 0<=x by grind)
  have h4 : 7*x/8 <= 2*u^2+2*u*x+x*(2*x^2-3*x+2) := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 hu0
  have h6 : 7*u*x <= 96*b*x*(G-G1) := by grind
  have h7 : 7*u <= 96*b*(G-G1) := by
    by_cases h : 7*u <= 96*b*(G-G1)
    · exact h
    · have hlt := Rat.mul_lt_mul_of_pos_right (show 96*b*(G-G1)<7*u by grind) hx
      grind
  constructor
  · by_cases h : G1<=G
    · exact h
    · have hlt := Rat.mul_lt_mul_of_pos_left (show G-G1<0 by grind) (show 0<96*b by grind)
      grind
  · exact h7

theorem middleMargin (x : Rat) (hx0 : 0 <= x) (hx1 : x <= 19/20) :
    59/2400 <= (1-x)*(x+2)/6 := by
  have h := Rat.mul_nonneg (a := 19/20-x) (b := 39/20+x) (by grind) (by grind)
  grind

theorem wideOrbitMargin (b G G1 : Rat) (hb : 7/6 <= b)
    (hG1 : 0 <= G1) (hG : 7*(b-1) <= 96*b*(G-G1)) : 1/96 <= G := by
  have h0 := Rat.mul_nonneg (show 0<=b by grind) hG1
  have h1 : b <= 96*b*G := by grind
  by_cases h : 1/96 <= G
  · exact h
  · have hlt := Rat.mul_lt_mul_of_pos_left (show G<1/96 by grind) (show 0<96*b by grind)
    grind

theorem highCostMargin (b x G : Rat) (hb : 1 <= b) (hx : 1 <= x)
    (hw : 7/6 <= b ∨ 11/10 <= x)
    (hG : 6*b*x*G=b*x+b^2-b-1) : 1/66 <= G := by
  have h1 := Rat.mul_nonneg (a := b-1) (b := b+1) (by grind) (by grind)
  have h2 : b <= b*x := by
    have h := Rat.mul_le_mul_of_nonneg_left hx (show 0<=b by grind)
    grind
  have h3 : b*x/11 <= b*x+b^2-b-1 := by
    rcases hw with hw|hw
    · have h := Rat.mul_nonneg (a := b-7/6) (b := b+7/6-1/11) (by grind) (by grind)
      grind
    · have h := Rat.mul_le_mul_of_nonneg_left hw (show 0<=b by grind)
      have h' := Rat.mul_nonneg (a := b-1) (b := b) (by grind) (by grind)
      grind
  by_cases h : 1/66 <= G
  · exact h
  · have hp : 0<6*b*x := Rat.mul_pos (by grind) (by grind)
    have hlt := Rat.mul_lt_mul_of_pos_left (show G<1/66 by grind) hp
    grind

theorem uniformErrorBudgets :
    (6/1000+3/(2*100)+8/(3*1000)+3/600000:Rat)<59/2400 ∧
    (6/1000+3/(2*950)+8/(3*1000)+3/600000:Rat)<1/96 ∧
    (6/1000+4/(3*1000)+3/600000:Rat)<1/66 := by grind

#print axioms gapFactor
#print axioms quadraticFloor
#print axioms gapRemainder
#print axioms middleMargin
#print axioms wideOrbitMargin
#print axioms highCostMargin
#print axioms uniformErrorBudgets
end InverseTail147
