import Std

namespace NBQuarticBlocks47

-- Denominators cleared for exact kernel arithmetic.
theorem saturation : (2*223+191 : Int)=13*49 ∧ (5*223-191 : Int)=11*84 := by decide

theorem normalized_lower : (4*(223-147):Int)=76*4 := by decide

theorem cap_ports : (5*11+3*1*3:Int)=2*32 := by decide

theorem cap_bulk : (2*3*2+2*1*3:Int)=9*2 := by decide

theorem cap_total : (2*14+3*9:Int)=11*5 := by decide

theorem finite_margin : (157*100:Int) ≥ 14700 := by decide

theorem cycle_num (s : Int) :
    414*s*(s+1)-605*(s+1)-98*(s-1)*(4*s+1)=(s-3)*(22*s+169) := by grind

theorem cycle_margin (s : Int) (h : s≥3) :
    (s-3)*(22*s+169) ≥ 22*(s-3)*(s+1) := by grind

theorem cycle_pair_loss (s : Int) (h : s≥3) :
    8*(2*s-1) ≥ 10*(s+1) := by omega

theorem triangle_count (I L n : Nat) (hL : L=I+2) (hn : n=1+2*I+5*L) : n=7*I+11 := by omega

theorem triangle_mix_num (x y z : Int) :
    24*((x+y)^2+(x+z)^2+(y+z)^2) + 2*((x-y)^2+(x-z)^2+(y-z)^2)
      = 22*(x+y+z)^2+30*(x^2+y^2+z^2) := by grind

-- The actual identity is 24*J=11*S^2+15*sum squares.
-- Multiplication by two in the preceding lemma uses the common numerator 48.

#print axioms saturation
#print axioms normalized_lower
#print axioms cap_ports
#print axioms cap_bulk
#print axioms cap_total
#print axioms finite_margin
#print axioms cycle_num
#print axioms cycle_margin
#print axioms cycle_pair_loss
#print axioms triangle_count
#print axioms triangle_mix_num
end NBQuarticBlocks47
