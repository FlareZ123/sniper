import Std

namespace NBEvenCapVariational82

-- Algebraic pieces of the cycle-space response and edge subdivision.
theorem response_inner (a b c delta : Rat) (hd : 0 ≤ delta) (hc : 0 ≤ c)
    (h : a=b+delta*c) : b ≤ a := by
  have hn := Rat.mul_nonneg hd hc
  grind

theorem add_edge_response (a b q t : Rat) (h : a=b-q*t) : a-b= -q*t := by grind

theorem squared_two_step (a b c : Rat) :
    (a-c)^2 ≤ 2*((a-b)^2+(b-c)^2) := by
  have h : 0 ≤ (a-2*b+c)*(a-2*b+c) := by
    rcases Rat.le_total (a := 0) (b := a-2*b+c) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(a-2*b+c) := by grind
      have hn := Rat.mul_nonneg h' h'
      grind
  grind

theorem jensen_gap (a b t : Rat) :
    t*a^2+(1-t)*b^2-(t*a+(1-t)*b)^2=t*(1-t)*(a-b)^2 := by grind

theorem point_uniform_baseline (n d : Rat) (hn : n ≠ 0) (_hd : d ≠ 0) :
    (n-1)/d-n*(1-1/n)^2/d=(1-1/n)/d := by grind

theorem cap_density_equiv (s a c : Rat) (hs : 0 < s) :
    a/s ≤ c ↔ a ≤ c*s := by
  have h0 : s ≠ 0 := by grind
  have h1 : (a/s)*s=a := by grind
  constructor
  · intro h
    have h2 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hs)
    simpa [h1] using h2
  · intro h
    apply Rat.le_of_mul_le_mul_right _ hs
    simpa [h1] using h

theorem cycle_excess (t b c m : Rat) (h : m=c-b) :
    (t-1)*(b-c+m)=0 := by grind

theorem cycle_monotone_cleared (t z : Rat) (ht : 3 ≤ t) (hz : 0 ≤ z) :
    2*(t+2*z) ≤ (t-1)*(3+2*z) := by
  have ha : 0 ≤ t-3 := by grind
  have hb : 0 ≤ 1+2*z := by grind
  have hc := Rat.mul_nonneg ha hb
  grind

theorem partition_endpoint (a b j r : Rat) :
    (j-1)*a+b-j*r=(j-1)*(a-r)+(b-r) := by grind

def cap (d k : Rat) : Rat :=
  let m := d+1-k
  let l := (d-1)/(d-2)
  m*(m-1)/(d*k*(d+1)*(1+d*l))+
  m/((m+1)*(1+(k-1)*l))+
  k*(k-2)/(d*(m+1)*(d+2)*(1+(d+1)*l))
def B (d t : Rat) : Rat := 1/2+(t-2)/(6*(t+2/(d-2)))-1/d
def Binf (d : Rat) : Rat := 2/3-1/d
def big (d : Rat) : Rat := (Binf d+cap d (d-2))/(d+2)
def small (d : Rat) : Rat := (Binf d+(d-2)/2*cap d 2)/(1+(d-2)/2*(d+1))
def c4 : Rat := 19/147
def c6 : Rat := 8333/96390
def c8 : Rat := 1156379/17539800

theorem cap4 : cap 4 2=9/28 := by simp [cap]; grind
theorem c6_small : small 6=c6 := by simp [small, Binf, cap, c6]; grind
theorem c6_big : big 6 < c6 := by simp [big, Binf, cap, c6]; grind
theorem c6_cycle : -5/21 ≤ cap 6 2-7*c6 := by simp [cap,c6]; grind
theorem c8_big : big 8=c8 := by simp [big,Binf,cap,c8]; grind
theorem c8_small : small 8 < c8 := by simp [small,Binf,cap,c8]; grind
theorem c8_cycle : -7/30 ≤ cap 8 2-9*c8 := by simp [cap,c8]; grind
theorem c4_triangle : 2*(B 4 3-c4+(cap 4 2-5*c4))=cap 4 2-5*c4 := by simp [B,cap,c4]; grind
theorem c4_slope : Binf 4-c4+(cap 4 2-5*c4) = -11/294 := by simp [Binf,c4,cap]; grind

-- The strict all-large-even-degree comparison and cycle certificate use
-- positive coefficients after shifting d by 8.  Full rational clearing
-- and cap partial fractions are independently checked in the Python file.
def P (d : Rat) : Rat :=
  (d-4)*(d-2)*(2*d^10-10*d^9-61*d^8+119*d^7+169*d^6-275*d^5-5*d^4-41*d^3-174*d^2+444*d-144)
def Pshift (x : Rat) : Rat :=
  2*x^12+170*x^11+6527*x^10+149445*x^9+2267807*x^8+23955823*x^7+179841789*x^6+960409613*x^5+3582592872*x^4+8932919560*x^3+13590265944*x^2+10193436864*x+1600781184
def Q (d : Rat) : Rat :=
  2*d^12+18*d^11-113*d^10-521*d^9+2673*d^8-899*d^7-8281*d^6+10799*d^5-350*d^4-10600*d^3+16704*d^2-13056*d+3456
def Qshift (x : Rat) : Rat :=
  2*x^12+210*x^11+9919*x^10+279079*x^9+5215401*x^8+68261821*x^7+642066943*x^6+4374935999*x^5+21437535802*x^4+73672468568*x^3+168510557824*x^2+230211293952*x+141934826880
def R (d : Rat) : Rat :=
  2*d^11-2*d^10-5*d^9+151*d^8-471*d^7-283*d^6+1823*d^5-1165*d^4-770*d^3+2376*d^2-2688*d+864
def Rshift (x : Rat) : Rat :=
  2*x^11+174*x^10+6875*x^9+162991*x^8+2578153*x^7+28586205*x^6+226810191*x^5+1288030475*x^4+5130858718*x^3+13652232600*x^2+21831258240*x+15887412576

theorem shift_P (x : Rat) : P (x+8)=Pshift x := by unfold P Pshift; grind
theorem shift_Q (x : Rat) : Q (x+8)=Qshift x := by unfold Q Qshift; grind
theorem shift_R (x : Rat) : R (x+8)=Rshift x := by unfold R Rshift; grind

#print axioms response_inner
#print axioms add_edge_response
#print axioms squared_two_step
#print axioms jensen_gap
#print axioms point_uniform_baseline
#print axioms cap_density_equiv
#print axioms cycle_excess
#print axioms cycle_monotone_cleared
#print axioms partition_endpoint
#print axioms cap4
#print axioms c6_small
#print axioms c6_big
#print axioms c6_cycle
#print axioms c8_big
#print axioms c8_small
#print axioms c8_cycle
#print axioms c4_triangle
#print axioms c4_slope
#print axioms shift_P
#print axioms shift_Q
#print axioms shift_R
end NBEvenCapVariational82
