import Std

namespace FourPlusTwo108

-- Exact rational certificate for the continuous four-plus-two collision law.
-- The manuscript proves the real interpolation and cone statements.
def s : Rat := 41/50
def kappa : Rat := 21/50
def T : Rat := 233/500
def p : Rat := s/(1+s)
def a4 : Rat := (12*p*p-8*p+2)/6
def a2 : Rat := 4*p-1-3*a4
def a1 : Rat := 1-a2-a4
def B4 : Rat := 77/250
def B1 : Rat := 4*p-4*B4
def B0 : Rat := 1-B1-B4
def b4 : Rat := 2*(p*p-B4)
def D4 : Rat := 18/25
def E4 : Rat := -87/200
def E1 : Rat := 4*p-4*D4-4*E4
def E0 : Rat := -E1-E4
def c4 : Rat := (12*p*p+8*p-20*D4-24*E4)/6
def c2 : Rat := 4*(D4-p)-3*c4
def c1 : Rat := -c2-c4

def aa : List Rat := [0,a1,a2,0,a4]
def bb : List Rat := [0,2*b4,-3*b4,0,b4]
def cc : List Rat := [0,c1,c2,0,c4]
def BB : List Rat := [B0,B1,0,0,B4]
def EE : List Rat := [E0,E1,0,0,E4]
def DD : List Rat := [1-D4,0,0,0,D4]
def get (xs : List Rat) (j : Nat) : Rat := xs[j]?.getD 0
def moment (xs : List Rat) (k : Nat) : Rat :=
  ((List.range 5).map (fun j => (get xs j) * (if k=0 then 1 else if k=1 then (j:Rat) else (j:Rat)*((j:Rat)-1)))).foldl (· + ·) 0

theorem massSums :
  [aa,bb,cc,BB,EE,DD].map (fun xs => moment xs 0) = [1,0,0,1,0,1] := by decide +kernel

theorem firstMoments : moment aa 1 = 4*p ∧ moment bb 1 = 0 ∧ moment BB 1 = 4*p ∧
  moment EE 1 + moment DD 1 = 4*p ∧ moment cc 1 + moment EE 1 = 0 := by decide +kernel

theorem secondMoments : moment aa 2 = 12*p*p ∧ moment bb 2+moment BB 2 = 12*p*p ∧
  moment cc 2+2*moment EE 2+moment DD 2 = 12*p*p := by decide +kernel

def M00 (j : Nat) (t u : Rat) : Rat := get aa j+(t+u)*get bb j+t*u*get cc j
def M10 (j : Nat) (u : Rat) : Rat := get BB j+u*get EE j

def massControls : List Rat :=
  ((List.range 5).flatMap (fun j => ([0,T]:List Rat).flatMap (fun t => ([0,T]:List Rat).map (M00 j t)))) ++
  ((List.range 5).flatMap (fun j => ([0,T]:List Rat).map (M10 j))) ++ DD

theorem nonnegativeMassControls : massControls.all (fun x => decide (0<=x)) = true := by decide +kernel

def rr : Rat := 16*kappa*kappa*D4-(1+kappa)^2
def rd (u : Rat) : Rat := 16*kappa*((B4+u*E4)*(1-u)+u*D4)-(1+kappa)^2
def dd (t u : Rat) : Rat := 16*(M00 4 t u*(1-t)*(1-u)+t*M10 4 u*(1-u)+u*M10 4 t*(1-t)+t*u*D4)-(1+kappa)^2

def bern2 (f : Rat → Rat) : List Rat := [f 0, 2*f (T/2)-(f 0+f T)/2, f T]
def bern22 (f : Rat → Rat → Rat) : List Rat :=
  (List.range 3).flatMap (fun i => bern2 (fun u => get (bern2 (fun t => f t u)) i))

def reserveControls : List Rat := rr::(bern2 rd ++ bern22 dd)

theorem strictReserveControls : reserveControls.all (fun x => decide ((983/62500:Rat)<=x)) = true := by decide +kernel

theorem exceptionBox : kappa*(103/200) < T*T := by decide +kernel

theorem reserveBound : (983/62500:Rat)/(1+kappa)^2 > 1/130 := by decide +kernel

theorem ordinaryCancellation (r : Rat) : r-r=0 ∧ -r+r=0 := by grind

theorem binaryNull (t k : Rat) : t*t*k-t*(t*k)=0 ∧ -t*k+t*k=0 := by grind

theorem groupBudget :
  let p : Rat := (181/200)/(1+181/200)
  let alpha := p*p-4*p/9+1/9
  let m20 := 8*p/3-2/3
  let m10 := 4/3-8*p/3
  let m11 := 4*p/3-4*alpha
  let m01 := 1/3-m11-alpha
  0<=m20 ∧ 0<=m10 ∧ 0<=m11 ∧ 0<=m01 ∧ 0<=alpha ∧
  m20+m10+m11+m01+alpha=1 ∧
  2*m20+m10+m11+4*alpha=4*p ∧
  2*m20+12*alpha=12*p*p ∧ m11+m01+alpha=1/3 ∧
  m11+4*alpha=4*p/3 ∧ 8*alpha-1=2293/435483 ∧ 1/200<8*alpha-1 := by decide +kernel

theorem groupChord (x : Rat) : (3-2*x)*(1+2*x)-3=4*x*(1-x) := by grind

#print axioms massSums
#print axioms firstMoments
#print axioms secondMoments
#print axioms nonnegativeMassControls
#print axioms strictReserveControls
#print axioms exceptionBox
#print axioms reserveBound
#print axioms ordinaryCancellation
#print axioms binaryNull
#print axioms groupBudget
#print axioms groupChord

end FourPlusTwo108
