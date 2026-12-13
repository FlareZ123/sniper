import Std

/-! Exact scalar certificate for the d=14 six-cut metric-core proof.
The graph, electrical and quotient-tree arguments are analytic; the complete
finite profile and chain DPs are in metric14_six_cut139.py. -/
namespace NBEvenCap14SixCut139

def lam : Rat := 13/12
def A (k : Rat) : Rat :=
  let a := 15-k
  a*(a-1)/(14*k*15*(1+14*lam)) +
    a/((a+1)*(1+(k-1)*lam)) +
    k*(k-2)/(14*(a+1)*16*(1+15*lam))
def c : Rat := (2/3-1/14+A 12)/16
def M0 (r : Nat) : Rat :=
  if r=0 then 0 else max (A (2*(r:Rat))-15*c) ((r:Rat)*(A 2-15*c))
def M : Nat → Rat
  | 0 => 0 | 1 => -13/100 | 2 => -21/100 | 3 => -277/1000
  | 4 => -347/1000 | 5 => -53/125 | _ => M0 6
def h (b : Nat) : Rat := 1/14+c-M (7-b/2)
def Rroot (b : Nat) : Rat := h b - M (b/2)
def Rmax : Rat := 239/300
def w0 : Rat := 2/15
def A0 : Rat := 41/30
def a : Rat := 1/7
def alpha : Rat := 3/7
def sigma : Rat := A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a))
def gamma : Rat := 1/2-w0
def C4 (b : Nat) : Rat := (A0-3/2)*(b:Rat)/2+3-A0
def s (b : Nat) : Rat := 3*h b-C4 b
def degrees : List Nat := [4,6,8,10,12,14]
def roots : List Nat := [2,4,6,8,10,12]
def rmax (xs : List Rat) : Rat := xs.foldl max 0
def rmin (xs : List Rat) : Rat := xs.foldl min 1
def pairs : List (Nat × Nat) := (List.range 7).flatMap (fun (i : Nat) => (List.range (7-i)).map (fun j => (i,j)))

theorem potential : c=19206689/464761920 ∧ 14*c=19206689/33197280 ∧ M 0=0 ∧ M 1<=c ∧ h 2=2/3 ∧ M 1>= -13/57 ∧ (List.range 7).all (fun r => decide (M0 r<=M r))=true ∧ pairs.all (fun (i,j) => decide (M i+M j<=M (i+j)))=true ∧ roots.all (fun b => decide (Rroot b<=Rmax))=true := by decide +kernel

def cut (k : Nat) : Rat := 168/(26*((k:Rat)/2)*(14-(k:Rat)/2)-14)
def e (k : Nat) : Rat := if k<14 then cut k-w0 else 0
def W (k : Nat) : Rat := 2/(k:Rat)-2/((k:Rat)+2)
def d (k : Nat) : Rat := e k-e (k+2)
def ak (k : Nat) : Rat := W k-2*d k
def f (x : Nat) : Rat := (x:Rat)*(15-(x:Rat))
def cutTriangle (k x y : Nat) : Bool :=
  let aa := 13-(x:Rat)
  let bb := (y:Rat)
  let hh := 12+(k:Rat)-2*(x:Rat)
  let den := 195*hh-14*(aa^2+bb^2)-2*aa*bb
  decide (0<den ∧ cut k <= (26*hh-(aa+bb)^2)/den)

theorem cut_floors : ([6,8,10,12] : List Nat).all (fun k => (List.range k).all (fun x => (List.range (k-x)).all (fun y => cutTriangle k x y)))=true := by decide +kernel

def lowRho (k : Nat) : Rat := ak k/15
def ca (k : Nat) : Rat := (ak k-lowRho k)/8
def ck (k : Nat) : Rat := rmax ((List.range 13).map (fun (z : Nat) => (ak k-lowRho k*((z:Rat)+2))/(f (z+2)-6)))
def midV : Rat := ak 12-4*d 12
def midRho : Rat := (ak 12+3*midV)/18
def midAl : Rat := rmax ((List.range 13).map (fun (z : Nat) => (13-(z:Rat))/(f (z+2)-12)))
def midBe : Rat := rmax ((List.range 12).map (fun (z : Nat) => (12-(z:Rat))/(f (z+2)-24)))

theorem low_middle : ([6,8,10] : List Nat).all (fun k => decide (0<d k ∧ 0<ak k ∧ ak k<=4*d k ∧ 0<=ck k ∧ ck k<=ca k))=true ∧ midV>=midRho ∧ 14*midRho>=4*d 12 ∧ max (midV-14*midRho) (ak 12-15*midRho)+midV-midRho<=0 ∧ (List.range 13).all (fun (z : Nat) => decide (f (z+2)>12))=true ∧ (List.range 12).all (fun (z : Nat) => decide (f (z+2)>24))=true := by decide +kernel

def S (k : Nat) : Nat := if k<=16 then 2 else if k<=20 then 3 else 4
def starC (k : Nat) : Rat := if k=14 then 2 else if k=16 then 3/2 else 0
def starM (k : Nat) : Nat := if k=14 then 4 else 5
def starG (k : Nat) : Rat := f (starM k)-3*(k:Rat)
def V (k : Nat) : Rat := rmax ((List.range 13).map (fun (i : Nat) => (((S k:Nat):Rat)+1-(if i=0 then starC k else 0))/((i:Rat)+1)))
def r (k : Nat) : Rat := (((S k:Nat):Rat)+1+V k)/(14+((S k:Nat):Rat)+V k)
def P (k : Nat) : Nat := 15-S k
def highAl (k : Nat) : Rat := rmax ((List.range 12).map (fun (z : Nat) => (12-(z:Rat))/(f (z+2)-(k:Rat))))
def highBe (k : Nat) : Rat := rmax ((List.range (P k-S k-1)).map (fun (z : Nat) => ((P k:Rat)-(S k:Rat)-1-(z:Rat))/(f (S k+1+z)-2*(k:Rat))))
def highGa (k : Nat) : Rat := rmax ((List.range (S k)).map (fun (z : Nat) => ((S k:Rat)+1+(z:Rat))/(f (S k+1+z)-2*(k:Rat))))

theorem high_hypotheses : ([14,16,18,20,22,24] : List Nat).all (fun k => decide (f (S k)<=2*(k:Rat) ∧ f (S k+1)>2*(k:Rat) ∧ (1-r k)*((S k:Rat)+1)<=r k*((P k:Rat)-1)) && (List.range 12).all (fun (z : Nat) => decide (f (z+2)>(k:Rat))) && (List.range (P k-S k-1)).all (fun (z : Nat) => decide (f (S k+1+z)>2*(k:Rat))) && (List.range (S k)).all (fun (z : Nat) => decide (f (S k+1+z)>2*(k:Rat))))=true ∧ ([14,16] : List Nat).all (fun k => decide (starG k>0 ∧ starM k+S k-1<=15-starM k ∧ 2*starC k<=3*(S k:Rat)-(starM k:Rat)+2 ∧ (1-r k)*starC k<=r k*(15-(starM k:Rat))))=true := by decide +kernel

def rho (k : Nat) : Rat := if k<12 then lowRho k else if k=12 then midRho else W k*r k
def C (k : Nat) : Rat := if k<12 then ak k+3*d k else if k=12 then ak k+3*d k+5*(midV-midRho) else W k*(1+(1-r k)*((S k:Rat)+2*V k))
def chi (k b i : Nat) : Rat :=
  let j : Rat := 14-(b:Rat)+(i:Rat)
  if k<12 then ca k*(14-(b:Rat))+ck k*(i:Rat)
  else if k=12 then rmax [midRho*min (midAl*j) 13,midRho*min (midBe*j) 12,(midV-midRho)*min j 2,if b<=12 then 14*midRho else 0]+d 12/2*min j 8
  else W k*(rmax [r k*min (highAl k*j) 12,r k*min (highBe k*j) ((P k:Rat)-(S k:Rat)-1),(1-r k)*min (highGa k*j) (2*(S k:Rat))]+(1-r k)*(if starC k=0 then 0 else 2*starC k/starG k*min j (starG k)))
def ks : List Nat := [6,8,10,12,14,16,18,20,22,24]
def R : Rat := (ks.map rho).foldl (·+·) 0
def X (b i : Nat) : Rat := (ks.map (fun k => chi k b i)).foldl (·+·) 0
def DD (t : Nat) : Rat := (ks.map (fun k => min (rho k*(t:Rat)) (C k))).foldl (·+·) 0
def L (b : Nat) : Rat := ((b:Rat)+12)/(14*(b:Rat)-1)
def mu (b i : Nat) : Rat := max 1 (((b:Rat)-(i:Rat))*L b)
def zeta : Rat := 1/2-2/26
def lf (b : Nat) (m : Rat) : Rat := (2/14-2/26)*(((b:Rat)-m)/((b:Rat)-1))^(b-1)
def leaf (b i : Nat) : Rat := lf b (mu b i)
def theta : Rat := 181/10000
def rr (b i : Nat) : Rat := max 0 (1-((b:Rat)-(i:Rat))*L b)
def Q (b i : Nat) : Rat := leaf b i+X b i+theta*rr b i-theta*(i:Rat)*(L b-w0)
def G (b : Nat) : Rat := s b+zeta-leaf b 0-R-X b 0+theta*(1-w0*(b:Rat)/2-(b:Rat)*(L b-w0))
def vmax : Rat := 297582/1000000
def etamin : Rat := gamma-vmax

theorem balanced : ks.all (fun k => decide (rho k>0 ∧ C k>0))=true ∧ degrees.all (fun b => decide (G b>8824/1000000 ∧ mu b 0+1<=(b:Rat) ∧ theta<=lf b (mu b 0)-lf b (mu b 0+1)) && (List.range b).all (fun (i : Nat) => decide (e 6+2*((Q b (i+1)-Q b 0)/((i:Rat)+1)-theta*w0/2)<=vmax)))=true := by decide +kernel

def R0 : Rat := 2/13
def bead (w : Rat) : Rat :=
  let k := (2-15*w)/(2*15*13)
  let sw2 := 78*w0^2+26*(w0+k)^2+w^2
  let grad := 26*k^2+4/15*(14/15+2*k)
  let Ruv := R0*(1-w)
  3*15*h 14-(3-A0)-3/2*(sw2+grad)+(1-w)*(w0+Ruv/2-3*w/2)
def bead0 : Rat := 4478249199/10069841600
def b1 : Rat := -517/390
def b2 : Rat := -1/26
def Tmin : Rat := 2*(1+a)
def kap : Rat := R0*(-b1-b2*R0/Tmin)
def Dt : Rat := (1/12)*(14/13)
def Kt : Rat := 3*(14/13)*Dt/2*(1-2/14)^2
def bcnew : Rat := bead0-alpha+3*13*(12/28)*(1/15^2-1/(15*(1+14*lam)))
def knew : Rat := kap-Kt*Tmin/(Tmin+Dt)
def charge : Rat := max 0 (knew/Tmin-bcnew)
def sigp : Rat := sigma-charge
def base : Rat := 3-A0+alpha+sigma

theorem bead_compensation : sigma=721/1920 ∧ sigma<=alpha+a ∧ 2*(alpha+a)>=sigma+1/(2*(1+a)^2) ∧ bead 0=bead0 ∧ bead 1=bead0+b1+b2 ∧ bead (1/2)=bead0+b1/2+b2/4 ∧ bead0>alpha ∧ bcnew>0 ∧ knew>0 ∧ charge=61064290715671/2648686547794560 ∧ base-charge>3*Rmax ∧ base-2*charge>3*Rmax ∧ max 0 (knew/(1+a)-3*bcnew)<1/(6*(1+a)^2) := by decide +kernel

def gg : Rat := 8824/1000000

theorem tails : gg>0 ∧ etamin>0 ∧ sigp>vmax ∧ gg*64+DD 64-zeta-theta>3*Rmax-(3-A0) ∧ gg*64+DD 64-zeta-theta-vmax>alpha ∧ gg*2+DD 2-zeta-theta+etamin*17>3*Rmax-(3-A0) ∧ gg*2+DD 2-zeta-theta+etamin*17-vmax>alpha ∧ gg*2+DD 2-zeta-theta+(sigp-vmax)*21>alpha+sigp := by decide +kernel

def cc : Rat := 1-w0+R0/2
def lin : Rat := b1-cc-1/R0-1/2
def quad : Rat := b2+1/R0
theorem subdivided_clique : quad>=0 ∧ lin+2*quad/14<0 ∧ bead0+cc+lin/14+quad/14^2-(3*Rroot 2-(3-A0))=78115/30984128 ∧ 78115/30984128 > (1/400:Rat) := by decide +kernel
#print axioms potential
#print axioms cut_floors
#print axioms low_middle
#print axioms high_hypotheses
#print axioms balanced
#print axioms bead_compensation
#print axioms tails
#print axioms subdivided_clique
end NBEvenCap14SixCut139
