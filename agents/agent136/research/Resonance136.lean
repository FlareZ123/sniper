import Lean
namespace Resonance136

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

theorem variance_identity (b k : Rat) :
    (b-k)*k^2+k*(b-k)^2 = b*k*(b-k) := by grind

theorem variance_bound (b k : Rat) : 4*k*(b-k) <= b^2 := by
  have h := sq_nonneg (b-2*k)
  grind

theorem secant_numerator (L R x : Rat) (hL : L <= x) (hR : x <= R) :
    0 <= (L+R-x)*x-L*R := by
  have h := Rat.mul_nonneg (show 0<=x-L by grind) (show 0<=R-x by grind)
  grind

theorem weighted_bound_drop (h b y z : Rat) (hb : 1 <= b) (hz : 0 <= z) :
    (b-1)+(h-b+1)*(y+z) <= (b-1)+(h-b+1)*y+h*z := by
  have hn := Rat.mul_nonneg (show 0<=b-1 by grind) hz
  grind

theorem band4_left : (5/8:Rat)*(1/4+(2+1/4)/256+64/256^2)
    < (1-1/128^2)*(1-1/128)/6 := by grind

theorem band5_left : (3/4:Rat)*(1/5+(3+1/5)/256+80/256^2)
    < (1-1/128^2)*(1-1/128)/6 := by grind

theorem band6_left : (7/8:Rat)*(1/6+(4+1/6)/256+96/256^2)
    < (1-1/128^2)*(1-1/128)/6 := by grind

theorem band7_left : (257/256:Rat)*(1/7+(5+1/7)/256+112/256^2)
    < (1-1/128^2)*(1-1/128)/6 := by grind

theorem right_endpoint : (257/256:Rat)*(1/8+8/256+8/256^2)
    < (1-1/128^2)*(1-1/128)/6 := by grind

#print axioms variance_identity
#print axioms variance_bound
#print axioms secant_numerator
#print axioms weighted_bound_drop
#print axioms band4_left
#print axioms band5_left
#print axioms band6_left
#print axioms band7_left
#print axioms right_endpoint
end Resonance136
