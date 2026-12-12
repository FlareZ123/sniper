import Std

namespace JacobiHalfThird118

def aa (z : Rat) := -z^2+30*z-192
def bb (z : Rat) := 15*z^2-216*z+768
def cc (z : Rat) := z^3-38*z^2+312*z-768

theorem trace_num (z : Rat) :
    aa z*z+cc z = -8*(z^2-15*z+96) := by
  simp [aa, cc]
  grind

theorem det_num (z : Rat) :
    4*aa z*cc z-bb z*bb z = -z^3*(4*z^2-47*z+96) := by
  simp [aa, bb, cc]
  grind

def Rnum (z : Rat) := 4*z^6-47*z^5+160*z^4-1920*z^3+26688*z^2-184320*z+589824

def Pnum (z : Rat) := 8*z^6-47*z^5+1920*z^3-53376*z^2+552960*z-2359296

def Qnum (z : Rat) := 64*z^8-752*z^7+2209*z^6+30720*z^5-1264896*z^4+22470144*z^3-202309632*z^2+806879232*z-905969664

theorem discriminant_num (z : Rat) :
    (aa z*z-cc z)^2+z*(bb z)^2 = Rnum z := by
  simp [aa, bb, cc, Rnum]
  grind

theorem derivative_num (z : Rat) :
    z*(24*z^5-235*z^4+640*z^3-5760*z^2+53376*z-184320)-4*Rnum z=Pnum z := by
  simp [Rnum,Pnum]
  grind

theorem discriminant_derivative_comparison (z : Rat) :
    Pnum z^2-16*(768-60*z)^2*Rnum z=z^4*Qnum z := by
  simp [Pnum,Qnum,Rnum]
  grind

theorem Pshift (z : Rat) :
    Pnum (z+16)=8*z^6+721*z^5+26960*z^4+536960*z^3+5977984*z^2+35250176*z+85622784 := by
  simp [Pnum]
  grind

theorem Qshift (z : Rat) :
    Qnum (z+16)=64*z^8+7440*z^7+376737*z^6+10880096*z^5+195469824*z^4+2234310144*z^3+15868862464*z^2+63953829888*z+111641886720 := by
  simp [Qnum]
  grind

theorem determinant_shift (z : Rat) :
    4*(z+16)^2-47*(z+16)+96=4*z^2+81*z+368 := by grind

-- At s=4 the Rayleigh quotients on (1,+/-1)/sqrt(2).
theorem small_envelopes :
    (16:Rat)*(3/8)^2*((1-11/4+9)/2)>7 ∧
    (16:Rat)*(3/8)^2*((-1+11/4+9)/2)>7 := by grind

theorem angle_bound : ((1-11/4+9)/2-1)/(9/2) > (1:Rat)/3 := by grind

#print axioms trace_num
#print axioms det_num
#print axioms discriminant_num
#print axioms derivative_num
#print axioms discriminant_derivative_comparison
#print axioms Pshift
#print axioms Qshift
#print axioms determinant_shift
#print axioms small_envelopes
#print axioms angle_bound
end JacobiHalfThird118
