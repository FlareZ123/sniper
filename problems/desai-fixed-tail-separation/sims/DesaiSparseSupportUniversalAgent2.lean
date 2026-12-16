import Std

namespace DesaiSparseSupportUniversalAgent2

def alpha (e r : Rat) := -e*e/8+e/8+r/6-1/12
def beta (e r d b : Rat) := 3*e^3/8-5*e^2/8+e+b+d*r-2*r/3+1/6
def off (d h : Rat) := (h-d*d+7*d/6-3)/3
def T (e r d h b : Rat) :=
    9*e^3/8+(-9*d/4-3/4)*e^2+(9*d*d/2-3*d-9*h/2+9*r+87/8)*e
      -13*b-9*d^3+15*d*d+9*d*h-99*d/4-9*h/2+(19-30*d)*r+317/12

theorem remainder_slope (e r d h b U : Rat) :
    T e r d h b+U+6*beta e r d b-9*alpha e r*(2*d-3*e+1)
      = 27/2*(r-off d h)*e+U-7*b-9*d^3+15*d*d+9*d*h
          -27*d*r-93*d/4-9*h/2+27*r/2+169/6 := by
  unfold T beta alpha off; grind

theorem coprime_identity (e d h b : Rat) :
    T e (off d h) d h b+(21*b-27*d-44)/3+6*beta e (off d h) d b
      =9*alpha e (off d h)*(2*d-3*e+1) := by
  unfold T beta alpha off; grind

theorem coprime_S (e r d b : Rat) :
    9*alpha e r*(2*d-3*e+1)-6*beta e r d b
      = 9*e^3/8+(-9*d/4-3/4)*e^2+(9*d/4-9*r/2-21/8)*e
         -6*b-3*d*r-3*d/2+11*r/2-7/4 := by
  unfold alpha beta; grind

theorem secant_identity (L t lam : Rat) :
    let bar := L+lam*t
    let d := -bar/2+5/6
    let h := 3/8*(L^2+lam*(2*L*t+t*t))-7/24*bar+49/36
    h-d*d+7*d/6-3 = bar^2/8+3/8*lam*(1-lam)*t*t-bar/24-49/36 := by grind

theorem aggregate_B (e K b2 Bs : Rat) :
    4*b2+(e+4)/6+Bs-(e+8+2*K)/6 = 4*(b2-1/6)+Bs-K/3 := by grind

theorem aggregate_G (e K g2 Gs : Rat) :
    4*g2+(e+4)*2/9+Gs-2/3-(e+5+2*K)*2/9 = 4*(g2-2/9)+Gs-4*K/9 := by grind

theorem ratio_geometric_bound : ((33:Rat)/32)^2<16/15 := by grind
theorem ratio_half_bound : (5/3:Rat)*(8/15)^2<1/2 := by grind
theorem shift_bound : (10/3:Rat)*2*(8/15)^2<2 := by grind
theorem variance_bound : (20/3:Rat)*9*(8/15)^3<10 := by grind
theorem large_offset_margin : (30:Rat)^2/16-13*30/96-49/36-30/8-3/32-9/1024>0 := by grind

theorem split_real_elimination (r d b t : Rat)
    (hr : 3*t*t-3*t+2=4*r)
    (hb : (r+1)*t/2+b+(d-1)*r+1/3=0) :
    let N := 2*((1-d)*r-b-1/3)
    3*N*N-3*N*(r+1)+(2-4*r)*(r+1)^2=0 := by grind

end DesaiSparseSupportUniversalAgent2
#print axioms DesaiSparseSupportUniversalAgent2.remainder_slope
#print axioms DesaiSparseSupportUniversalAgent2.coprime_identity
#print axioms DesaiSparseSupportUniversalAgent2.coprime_S
#print axioms DesaiSparseSupportUniversalAgent2.secant_identity
#print axioms DesaiSparseSupportUniversalAgent2.aggregate_B
#print axioms DesaiSparseSupportUniversalAgent2.aggregate_G
#print axioms DesaiSparseSupportUniversalAgent2.ratio_geometric_bound
#print axioms DesaiSparseSupportUniversalAgent2.ratio_half_bound
#print axioms DesaiSparseSupportUniversalAgent2.shift_bound
#print axioms DesaiSparseSupportUniversalAgent2.variance_bound
#print axioms DesaiSparseSupportUniversalAgent2.large_offset_margin
#print axioms DesaiSparseSupportUniversalAgent2.split_real_elimination
