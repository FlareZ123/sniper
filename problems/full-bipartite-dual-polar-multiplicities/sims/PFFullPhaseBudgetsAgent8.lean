import Lean
namespace Agent8FullPhase
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024
def c : Rat := 400 * (2/5)^22
def Lr : Rat := 22
def LQ : Rat := 8/5
def Lt : Rat := 10
def G_r : Rat := 5+c*1000*Lr
def G_Q : Rat := 3/2+c*1000*LQ
def G_t : Rat := 3+c*1000*Lt
def G_rQ : Rat := 35+c*(2*10^6*Lr*LQ+1000*55)
def G_QQ : Rat := 10+c*(2*10^6*LQ*LQ+1000*15)
def G_rt : Rat := 35+c*(2*10^6*Lr*Lt+1000*155)
def G_Qt : Rat := 10+c*(2*10^6*LQ*Lt+1000*25)
def G_tt : Rat := 20+c*(2*10^6*Lt*Lt+1000*65)
def d : Rat := 20/21^3
def dd : Rat := 60/21^4
def den : Rat := 1-d*G_t
def tr : Rat := d*G_r/den
def tq : Rat := d*G_Q/den
def tqq : Rat := (dd*(G_Q+G_t*tq)^2+d*(G_QQ+2*G_Qt*tq+G_tt*tq^2))/den
def trq : Rat := (dd*(G_r+G_t*tr)*(G_Q+G_t*tq)+d*(G_rQ+G_rt*tq+G_Qt*tr+G_tt*tr*tq))/den
theorem contraction : c < 1/100 ∧ (10:Rat)/21^2 < 1/40 ∧ 0 < den := by decide +kernel
theorem curvature_QQ : 20*tq+60*tq*tq+8*tqq < 1/2 := by decide +kernel
theorem curvature_rQ : 150*tq+10*tr+60*tr*tq+8*trq < 5 := by decide +kernel
theorem endpoint_margin : 8*tq < 1/25 := by decide +kernel
theorem previous_edge : (40:Rat)/(5/2-6/5)^2*((2/5)^21+(2/5)^22) < 1/8 := by decide +kernel
theorem deflation_bounds : (1-86/100:Rat)*(1-4/5)/(1+7/100) > 1/40 ∧
  (1+86/100:Rat)*(1+4/5)/(1-7/100) < 4 ∧ (160:Rat)/(5/2-6/5)^2*4 < 400 := by decide +kernel
#print axioms contraction
#print axioms curvature_QQ
#print axioms curvature_rQ
#print axioms endpoint_margin
#print axioms previous_edge
#print axioms deflation_bounds
end Agent8FullPhase
