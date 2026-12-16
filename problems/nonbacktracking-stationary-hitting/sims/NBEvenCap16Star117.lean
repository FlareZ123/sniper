import Std

/-! Finite rational checks for the d=16 branch-star quotient reserve.
The graph, electrical and series-class identities are proved analytically in the manuscript. -/
namespace NBEvenCap16Star117
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def ks : List Nat := [4,6,8,10,12,14,16,18,20,22,24,26,28]
def bs : List Nat := [4,6,8,10,12,14,16]
def interval (lo hi : Nat) : List Nat := (List.range (hi+1-lo)).map (fun i => lo+i)
def mx (xs : List Rat) : Rat := xs.foldl max 0
def lam : Rat := 15/14
def A (k : Rat) : Rat :=
  let a := 17-k
  a*(a-1)/(16*k*17*(1+16*lam))+a/((a+1)*(1+(k-1)*lam))+
  k*(k-2)/(16*(a+1)*18*(1+17*lam))
def c : Rat := (2/3-1/16+A 14)/18
def M (r : Nat) : Rat := if r=0 then 0 else max (A (2*(r:Rat))-17*c) ((r:Rat)*(A 2-17*c))
def h (b : Nat) : Rat := 1/16+c-M (8-b/2)
def w0 : Rat := 2/17
def beta : Rat := 1/15
def zeta : Rat := 1/2-beta
def A0 : Rat := 3/2-w0
def f (t : Nat) : Rat := (t:Rat)*(17-(t:Rat))
def e (K : Nat) : Rat := if K >=16 then 0 else
  let s : Rat := (K:Rat)/2
  224/(30*s*(16-s)-16)-w0
def dK (K : Nat) : Rat := e K-e (K+2)
def W (K : Nat) : Rat := 2/(K:Rat)-2/((K:Rat)+2)
def aK (K : Nat) : Rat := W K-dK K
def v14 : Rat := aK 14-6*dK 14
def r14 : Rat := (aK 14+3*v14)/20
def al14 : Rat := mx ((interval 2 16).map (fun (t : Nat) => (17-(t:Rat))/(f t-14)))
def be14 : Rat := mx ((interval 2 15).map (fun (t : Nat) => (16-(t:Rat))/(f t-28)))
def S (K : Nat) : Nat := ((interval 1 8).filter (fun t => f t <= 2*(K:Rat))).foldl max 0
def P (K : Nat) : Nat := 17-S K
def star (K : Nat) : List (Nat × Nat × Rat) :=
  if K=16 then [(3,4,2),(4,6,1)] else if K=18 then [(3,5,3/2)] else
  if K=20 then [(3,6,1)] else if K=22 then [(3,7,2)] else []
def cc (K ell : Nat) : Rat := mx ((star K).filter (fun x => x.1=ell) |>.map (fun x => x.2.2))
def v (K : Nat) : Rat := mx ((interval 3 16).map (fun ell => ((S K:Rat)+1-cc K ell)/((ell:Rat)-2)))
def r (K : Nat) : Rat := ((S K:Rat)+1+v K)/(16+(S K:Rat)+v K)
def al (K : Nat) : Rat := mx ((interval 2 15).map (fun (t : Nat) => (16-(t:Rat))/(f t-(K:Rat))))
def be (K : Nat) : Rat := mx ((interval (S K+1) (P K-1)).map (fun (t : Nat) => ((P K:Rat)-(t:Rat))/(f t-2*(K:Rat))))
def ga (K : Nat) : Rat := mx ((interval (S K+1) (2*S K)).map (fun (t : Nat) => (t:Rat)/(f t-2*(K:Rat))))
def rho (K : Nat) : Rat := if K<=12 then aK K/17 else if K=14 then r14 else W K*r K
def C (K : Nat) : Rat := if K<=12 then aK K+2*dK K else if K=14 then aK K+2*dK K+5*(v14-r14) else W K*(1+(1-r K)*((S K:Rat)+2*v K))
def chi (K j : Nat) : Rat := if K<=12 then aK K*(j:Rat)/12 else if K=14 then
  mx [r14*min (al14*(j:Rat)) 15,r14*min (be14*(j:Rat)) 14,(v14-r14)*min (j:Rat) 2]+dK K/2*min (j:Rat) 12
  else
    let g (x : Nat × Nat × Rat) : Rat := f x.2.1-(x.1:Rat)*(K:Rat)
    W K*(mx [r K*min (al K*(j:Rat)) 14,r K*min (be K*(j:Rat)) ((P K:Rat)-(S K:Rat)-1),(1-r K)*min (ga K*(j:Rat)) (2*(S K:Rat))]+
      (1-r K)*mx ((star K).map (fun x => 2*x.2.2/g x*min (j:Rat) (g x))))
def R : Rat := (ks.map rho).foldl (·+·) 0
def X (j : Nat) : Rat := (ks.map (fun K => chi K j)).foldl (·+·) 0
def D (t : Nat) : Rat := (ks.map (fun K => min (rho K*(t:Rat)) (C K))).foldl (·+·) 0
def leaf (b k : Nat) : Rat :=
  let mu := max 1 (((b-k):Rat)*((b:Rat)+14)/(16*(b:Rat)-1))
  (2/(b:Rat)-beta)*(((b:Rat)-mu)/((b:Rat)-1))^(b-1)
def G (b : Nat) : Rat := 3*h b-(1+w0+beta-w0*(b:Rat)/2)-leaf b 0-R-X (16-b)

def cutDen (z x y : Nat) : Rat :=
  let aa : Rat := 15-(x:Rat)
  let bb : Rat := y
  let hh : Rat := 14+(z:Rat)-2*(x:Rat)
  255*hh-16*(aa^2+bb^2)-2*aa*bb

def cutNum (z x y : Nat) : Rat :=
  let aa : Rat := 15-(x:Rat)
  let bb : Rat := y
  let hh : Rat := 14+(z:Rat)-2*(x:Rat)
  30*hh-(aa+bb)^2

theorem cut_floors : ([4,6,8,10,12,14] : List Nat).all (fun z =>
  (List.range z).all (fun x => (List.range (z-x)).all (fun y => decide
   (0<cutDen z x y /\ cutNum z x y >= (w0+e z)*cutDen z x y)))) = true := by decide +kernel

theorem small_thresholds : ([4,6,8,10,12] : List Nat).all (fun K => decide
 (0<=dK K /\ 0<=aK K /\ aK K<=6*dK K)) = true := by decide +kernel

theorem middle_threshold : 0<=dK 14 /\ 0<=aK 14 /\ 0<=v14-r14 /\
  16*r14>=6*dK 14 /\ max (v14-16*r14) (aK 14-17*r14)+v14-r14<=0 /\
  ((interval 2 16).all (fun t => decide (f t>14)))=true /\
  ((interval 2 15).all (fun t => decide (f t>28)))=true := by decide +kernel

theorem high_thresholds : ([16,18,20,22,24,26,28] : List Nat).all (fun K => decide
 (0<r K /\ r K<1 /\ S K>=1 /\ 2*P K>=17 /\
  (1-r K)*((S K:Rat)+1)<=r K*((P K:Rat)-1) /\
  ((interval 2 15).all (fun t => decide (f t>(K:Rat))))=true /\
  ((interval (S K+1) (P K-1)).all (fun t => decide (f t>2*(K:Rat))))=true /\
  ((interval (S K+1) (2*S K)).all (fun t => decide (f t>2*(K:Rat))))=true)) = true := by decide +kernel

theorem star_checks : ([16,18,20,22] : List Nat).all (fun K => (star K).all (fun x => decide
 (0<f x.2.1-(x.1:Rat)*(K:Rat) /\ x.2.1+S K-1<=17-x.2.1 /\
  0<=x.2.2 /\ 2*x.2.2<=(x.1:Rat)*(S K:Rat)-(x.2.1:Rat)+2 /\
  (1-r K)*x.2.2/((17-x.2.1):Rat)<=r K))) = true := by decide +kernel

theorem threshold_reserves : ks.all (fun K => decide (0<rho K /\ 0<C K /\ C K<=47*rho K)) = true := by decide +kernel

theorem coefficient_sum : R = 19252517354599/645927479297100 := by decide +kernel

theorem degree_gaps : bs.all (fun b => decide (G b>7/5000)) = true := by decide +kernel

theorem incidence_bound : bs.all (fun b => (interval 1 b).all (fun k => decide
 (leaf b k-leaf b 0+X (16-b+k)-X (16-b)<=27/250*(k:Rat))))=true := by decide +kernel

def alpha : Rat := 7/16
def sigma : Rat := 536/1377
def aa : Rat := 1/8
def V : Rat := 371/1000
def Q : Rat := 3/250
def gg : Rat := 7/5000
def rootMax : Rat := 9899478463/8739442008

theorem class_and_metric : alpha=(1-aa)/2 /\ sigma=A0/(1+aa)-alpha-1/(2*(1+aa)^2)-aa^2/(2*(1+aa)) /\
  sigma<=alpha+aa /\ 1-w0-1/2-e 4-2*(27/250)>=Q /\ 1/2-2*(27/250)>=Q /\
  e 4+2*(27/250)<=V /\ sigma>V := by decide +kernel

theorem root_constants : c=642914707/17478884016 /\ h 2=2/3 /\ M 1<=c /\
  (interval 1 7).all (fun r => decide (h (2*r)-M r<=rootMax))=true /\
  D 47>=9/10 /\ 3-A0+alpha+sigma+2*(12/25)>3*rootMax := by decide +kernel

theorem tails : (3-A0)+gg*940+9/10-zeta>=3*rootMax /\
  (3-A0)+gg*2+D 2+Q*180-zeta>=3*rootMax /\
  gg*590+9/10-alpha-zeta-V>=12/25 /\
  gg*2+D 2+Q*140-alpha-zeta-V>=12/25 /\
  gg*245+9/10-alpha-zeta-V>=0 /\
  gg*2+D 2+Q*100-alpha-zeta-V>=0 /\
  gg*2+D 2+(sigma-V)*65-alpha-zeta-V>=0 := by decide +kernel

#print axioms cut_floors
#print axioms small_thresholds
#print axioms middle_threshold
#print axioms high_thresholds
#print axioms star_checks
#print axioms threshold_reserves
#print axioms coefficient_sum
#print axioms degree_gaps
#print axioms incidence_bound
#print axioms class_and_metric
#print axioms root_constants
#print axioms tails
end NBEvenCap16Star117
