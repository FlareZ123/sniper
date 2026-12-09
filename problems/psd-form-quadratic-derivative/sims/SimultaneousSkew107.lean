import Std
namespace SimultaneousSkew107

theorem ideal_reserve (r k : Rat) :
    r-k*((1+r)/16)+k*((1+r)/16)=r ∧
    (16-k)*((1+r)/16)=1+(r-k*((1+r)/16)) ∧
    16*(1+k*((1+r)/16))=16+k*(1+r) := by
  constructor
  · grind
  constructor <;> grind

theorem core_pure_budget (q a s r k : Rat) :
    (15*q*a-(r+k)*s)+(k+1)*s=15*q*a-(r-1)*s := by grind

theorem cancel_reference (c d C b w h1 h2 x y z p ref : Rat) :
    2*c*b*w*(h1+(x+y)/2-ref/2)+b*w*(h2+c*ref+d*z-C*p) =
      b*w*(2*c*h1+h2+c*x+c*y+d*z-C*p) := by grind

theorem explicit_slack (h k : Rat) :
    (16-h-k-1/4)+1/16+1/16+k=16-h-1/8 ∧
    (16-h-k-1/4)+1/16+1/16+h=16-k-1/8 := by
  constructor <;> grind

theorem cost_bound (m : Nat) (hm : m <= 13) :
    32*(16*m+1) < 253*(2*m+1) := by omega

theorem base_ranks :
    1+1+0+5 <= 13 ∧ 1+2+1+4 <= 13 ∧
    1+3+3+3 <= 13 ∧ 1+4+6+2 <= 13 := by decide

#print axioms ideal_reserve
#print axioms core_pure_budget
#print axioms cancel_reference
#print axioms explicit_slack
#print axioms cost_bound
#print axioms base_ranks
end SimultaneousSkew107
