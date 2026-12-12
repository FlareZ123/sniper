import NBEvenCap16Star117

/-! Independent exact rational checks for the balanced d=16 dual.
The graph/electrical lemmas and finite combinatorial profile DP are not formalized here.
The final nine margins use outward-rounded cut upper bounds from the Python DP. -/
namespace NBEvenCap16Complete117
open NBEvenCap16Star117
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def MB (r : Nat) : Rat := match r with
  | 0 => 0 | 1 => -130/1000 | 2 => -215/1000 | 3 => -288/1000
  | 4 => -349/1000 | 5 => -411/1000 | 6 => -483/1000 | _ => M 7
def HB (b : Nat) : Rat := 1/16+c-MB (8-b/2)
def rootB (b : Nat) : Rat := HB b-MB (b/2)
def rootMaxB : Rat := 218016951331/273107562750
def ab : Rat := 1/8
def alphab : Rat := 7/16
def sigmab : Rat := 536/1377
def charge : Rat := 2/125
def sigp : Rat := sigmab-charge
def base : Rat := 3-A0+alphab+sigmab
def gamma : Rat := 1/2-w0
def sb (b : Nat) : Rat := 3*HB b-((A0-3/2)*(b:Rat)/2+3-A0)

theorem potentials : MB 0=0 /\ MB 7=M 7 /\ HB 2=2/3 /\ MB 1<=c /\
  MB 1>= -2*(1+1/14)/(3*(3+2/14)) /\
  ((interval 0 7).all (fun i => decide (MB i>=M i)))=true /\
  ((interval 0 7).all (fun i => (interval 0 (7-i)).all (fun j => decide (MB i+MB j<=MB (i+j)))))=true /\
  ((interval 1 7).all (fun r => decide (rootB (2*r)<=rootMaxB)))=true /\
  rootMaxB<4/5 /\ base-charge>3*rootMaxB := by decide +kernel

def ksB (B : Nat) : List Nat := ks.filter (· < B)
def dB (B K : Nat) : Rat := e K-(if K+2<B then e (K+2) else 0)
def akB (B K : Nat) : Rat := W K-dB B K
def rhoB (B : Nat) (g : Rat) (K : Nat) : Rat :=
  if K<=12 then (akB B K-(if K=4 then g else 0))/17 else rho K
def CB (B : Nat) (g : Rat) (K : Nat) : Rat :=
  if K<=12 then akB B K+2*dB B K+(if K=4 then g else 0) else C K
def chiB (B : Nat) (g : Rat) (K b k : Nat) : Rat :=
  let j := 16-b+k
  if K<=12 then (akB B K-(if K=4 then g else 0))*(j:Rat)/12 else
  if K=14 then mx [r14*min (al14*(j:Rat)) 15,r14*min (be14*(j:Rat)) 14,
      (v14-r14)*min (j:Rat) 2,if b<=14 then 16*r14 else 0]+dK K/2*min (j:Rat) 12
  else chi K j
def RB (B : Nat) (g : Rat) : Rat := ((ksB B).map (rhoB B g)).foldl (·+·) 0
def XB (B : Nat) (g : Rat) (b k : Nat) : Rat := ((ksB B).map (fun K => chiB B g K b k)).foldl (·+·) 0
def DB (B : Nat) (g : Rat) (t : Nat) : Rat := ((ksB B).map (fun K => min (rhoB B g K*(t:Rat)) (CB B g K))).foldl (·+·) 0
def LB (b : Nat) : Rat := ((b:Rat)+14)/(16*(b:Rat)-1)
def mu (b k : Nat) : Rat := max 1 (((b-k):Rat)*LB b)
def leafF (B b : Nat) (m : Rat) : Rat := max 0 (1/8-2/(B:Rat))*(((b:Rat)-m)/((b:Rat)-1))^(b-1)
def leafB (B b k : Nat) : Rat := leafF B b (mu b k)
def theta (B : Nat) : Rat := match B with
  | 14 => 0 | 16 => 0 | 18 => 747/200000 | 20 => 1681/250000
  | 22 => 9169/1000000 | 24 => 11207/1000000 | 26 => 12931/1000000
  | 28 => 14409/1000000 | 30 => 1569/100000 | _ => 0
def rr (b k : Nat) : Rat := max 0 (1-((b-k):Rat)*LB b)
def QB (B : Nat) (g : Rat) (b k : Nat) : Rat := leafB B b k+XB B g b k+theta B*rr b k-theta B*(k:Rat)*(LB b-w0)
def slope (B : Nat) (g : Rat) : Rat := mx (bs.flatMap (fun b => (interval 1 b).map (fun k => (QB B g b k-QB B g b 0)/(k:Rat))))-theta B*w0/2
def VB (B : Nat) (g : Rat) : Rat := e 4+g+2*slope B g
def eta (B : Nat) (g : Rat) : Rat := gamma-e 4-g-2*slope B g
def zetaB (B : Nat) : Rat := 1/2-2/(B:Rat)
def GB (B : Nat) (g : Rat) (b : Nat) : Rat := sb b+zetaB B-leafB B b 0-RB B g-XB B g b 0+theta B*(1-w0*(b:Rat)/2-(b:Rat)*(LB b-w0))
def minG (B : Nat) (g : Rat) : Rat := bs.foldl (fun m b => min m (GB B g b)) 1

def variants : List (Nat × Rat) := [(30,1/200),(28,0),(26,0),(24,0),(22,0),(20,0),(18,0),(16,0),(14,0),(30,9/500),(28,1/50)]
theorem modified_threshold_checks : variants.all (fun bg =>
  let B:=bg.1; let g:=bg.2
  decide (0<=g /\ g<=1/3-(w0+e 4) /\ W 4<=3*dB B 4 /\ 0<=theta B /\ 0<=eta B g) &&
  ((ksB B).all (fun K => decide (0<=dB B K /\ 0<=akB B K /\ 0<rhoB B g K /\ 0<CB B g K))) &&
  (((ksB B).filter (· <= 12)).all (fun K =>
    let x := if K=4 then g else 0
    decide (0<=akB B K-x /\ akB B K-x<=6*(dB B K-3*x)))) &&
  (bs.all (fun b => decide (mu b 0+1<=(b:Rat) /\ theta B<=leafF B b (mu b 0)-leafF B b (mu b 0+1)))))=true := by decide +kernel

theorem all_order_tails : 0<minG 30 (1/200) /\ 0<eta 30 (1/200) /\ sigp>VB 30 (1/200) /\
  0<minG 26 0 /\ 0<eta 26 0 /\ sigp>VB 26 0 /\
  141*minG 30 (1/200)+DB 30 (1/200) 141-zetaB 30-theta 30>3*rootMaxB-(3-A0) /\
  141*minG 30 (1/200)+DB 30 (1/200) 141-zetaB 30-theta 30-VB 30 (1/200)>alphab /\
  2*minG 26 0+DB 26 0 2-zetaB 26-theta 26+24*eta 26 0>3*rootMaxB-(3-A0) /\
  2*minG 26 0+DB 26 0 2-zetaB 26-theta 26+24*eta 26 0-VB 26 0>alphab /\
  2*minG 26 0+DB 26 0 2-zetaB 26-theta 26+27*(sigp-VB 26 0)>alphab+sigp := by decide +kernel

def beadR (w : Rat) : Rat :=
  let k := (2-17*w)/(2*17*15)
  let sw2 := 105*w0*w0+30*(w0+k)^2+w*w
  let grad := 30*k*k+4/17*(16/17+2*k)
  let Ruv := 2/15*(1-w)
  3*17*HB 16-(3-A0)-3/2*(sw2+grad)+(1-w)*(w0+Ruv/2-3/2*w)
def R0 : Rat := 2/15
def bead0 : Rat := 37096777117/82539174520
def b1 : Rat := -689/510
def b2 : Rat := -1/30
def kappa : Rat := R0*(-b1-b2*R0/(2*(1+ab)))
def termcredit : Rat := 441/4885
def bulkcredit : Rat := 315/73406
def knew : Rat := kappa-termcredit
def bcnew : Rat := bead0-alphab+bulkcredit

theorem bead_polynomial_checks : beadR 0=bead0 /\ beadR (1/2)=bead0+b1/2+b2/4 /\ beadR 1=bead0+b1+b2 /\
  bead0>alphab /\ b1<0 /\ b2<0 /\ kappa=93151/516375 /\
  termcredit=3*(16/15)*(8/105)/2*(1-2/16)^2*(2*(1+ab))/(2*(1+ab)+8/105) /\
  bulkcredit=3*15*(14/32)*(1/(17:Rat)^2-1/(17*(1+16*lam))) := by decide +kernel

theorem class_compensation : sigmab=A0/(1+ab)-alphab-1/(2*(1+ab)^2)-ab^2/(2*(1+ab)) /\
  sigmab<=alphab+ab /\ 2*(alphab+ab)>=sigmab+1/(2*(1+ab)^2) /\
  (knew-e 4*ab)/(2*(1+ab))-bcnew<charge /\
  max 0 (knew/(1+ab)-3*bcnew)<1/(6*(1+ab)^2) /\
  base-2*max 0 (knew/(2*(1+ab))-bcnew)>3*rootMaxB := by decide +kernel

def cpath : Rat := 1-w0+R0/2
def linpath : Rat := b1-cpath-1/R0-1/2
def quadpath : Rat := b2+1/R0
theorem one_subdivided_path : 0<=quadpath /\ linpath+2*quadpath/16<0 /\
  bead0+cpath+linpath/16+quadpath/(16:Rat)^2>3*rootB 2-(3-A0) := by decide +kernel

def U1 : Rat := 7/(18:Rat)^2+8/(16:Rat)^2+2*(16^2+2)/((16:Rat)^2-2)^2
def U2 : Rat := 7/(18:Rat)^2+6/(16:Rat)^2+2/(17:Rat)^2+2/(15:Rat)^2
def w18 (R : Rat) : Rat := R/(2+ab+R)
def v18 (R : Rat) : Rat := let w:=w18 R; (1-w)*(w0+(R*(1-w)-3*w)/2)-e 4*w
theorem order18 : ([(17/127,U1),(17/135,U2)] : List (Rat × Rat)).all (fun ru => decide
  (-(w0+ru.1+3/2+e 4)+2*(ru.1/2+3/2)*w18 ru.1<0 /\
  3*18*HB 16-(3-A0)-3*(16/17+2/16+ru.2)+v18 ru.1>alphab))=true := by decide +kernel

-- Rounded data from finite quotient-chain DP; upward rounding of A,I.
def specialData : List (Nat × Nat × Rat × Rat × Rat × Rat) := [
  (33,42,3435866/10000000,30/15929,29073/10000000,104067/5000000),
  (34,42,4351437/10000000,57023/1171419,29073/10000000,104067/5000000),
  (35,42,4930336/10000000,57023/1171419,29073/10000000,104067/5000000),
  (36,42,5217966/10000000,57023/1171419,29073/10000000,104067/5000000),
  (37,42,5367150/10000000,57023/1171419,29073/10000000,104067/5000000),
  (38,42,5483654/10000000,57023/1171419,29073/10000000,104067/5000000),
  (85,36,21986336/10000000,270/1751,26091/10000000,186787/10000000),
  (102,36,28332477/10000000,270/1751,26091/10000000,186787/10000000),
  (103,36,28610330/10000000,270/1751,26091/10000000,186787/10000000)]

theorem special_margins_from_cut_data : specialData.all (fun s =>
  let t:=s.1; let B:=s.2.1; let A:=s.2.2.1; let z:=s.2.2.2.1; let I:=s.2.2.2.2.1; let theta:=s.2.2.2.2.2
  let H:=sb 16+zetaB B-leafB B 16 0+theta*(1-w0*8-16*(LB 16-w0))
  let vpen:=if t>38 then e 4 else z+(e 4-z)*40/57
  decide (0<=z /\ z<=e 4 /\ theta>=0 /\
    theta<=leafF B 16 (mu 16 0)-leafF B 16 (mu 16 0+1) /\
    ((t:Rat)*H-zetaB B-theta-A-2*I-vpen)>alphab))=true := by decide +kernel

#print axioms potentials
#print axioms modified_threshold_checks
#print axioms all_order_tails
#print axioms bead_polynomial_checks
#print axioms class_compensation
#print axioms one_subdivided_path
#print axioms order18
#print axioms special_margins_from_cut_data
end NBEvenCap16Complete117
