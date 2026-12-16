import Std
namespace QRacahDeformed72
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-! Concrete nonempty-deletion example: q-Racah, N=6, D={1}.
All computations in this file are kernel proofs over Rat, not floating
point or native_decide. The paper's finite gauged Hamiltonian and
orthogonality give the spectral interpretation explained in the manuscript. -/
def q : Rat := 1/2
def a : Rat := 64
def b : Rat := 1/8192
def c : Rat := 3/4
def d : Rat := 1/2
def h : Rat := a*b*c/(d*q)
def rho : Rat := d*q

def eta (D y : Rat) : Rat := 1/y + D*y-1-D
def slope (A B C D : Rat) : Rat :=
  (1-(D*q*C/(A*B))*q)/((1-D*q/A)*(1-D*q/B)*(1-C))
def xi (y : Rat) : Rat := 1+slope a b c d*eta d y
def xip (y : Rat) : Rat := 1+slope (a*q) (b*q) (c*q) (d*q)*eta rho y

def k2 : Rat := 38291506155660/691346382848
def k1 : Rat := 61063736859367/691346382848
def X (u : Rat) : Rat := u^3+k2*u^2+k1*u
def Y (t : Rat) : Rat := 521985*(53704553*t+49363554)/345673191424

theorem parameters : 0<q ∧ q<1 ∧ a=1/q^6 ∧ 0<a*b ∧ a*b<d*q^2 ∧ d*q^2<d ∧ d<1 ∧ q*d<c ∧ c<1 ∧ h=3/128 ∧ h<q^5 := by decide +kernel

theorem slopes : slope a b c d=11264/521985 ∧ slope (a*q) (b*q) (c*q) (d*q)=22528/2609925 := by decide +kernel

theorem zeroConstant : -(1+rho)^3-6*rho*(1+rho)+k2*((1+rho)^2+2*rho)-k1*(1+rho)=0 := by decide +kernel

theorem admissible (y : Rat) (hy : y≠0) :
  X (eta rho y)-X (eta rho (y/q))=(eta rho y-eta rho (y/q))*xi y*Y (eta d y) := by
  have hs : slope a b c d=11264/521985 := slopes.1
  unfold X xi Y
  rw [hs]
  unfold eta rho q d k2 k1
  grind

def Bpot (y : Rat) : Rat := -(1-a*y)*(1-b*y)*(1-c*q*y)*(1-d*q*y)/((1-d*q*y^2)*(1-d*q*q*y^2))
def Dpot (y : Rat) : Rat := -h*(1-d*q*y/a)*(1-d*q*y/b)*(1-d*y/c)*(1-y)/((1-d*y^2)*(1-d*q*y^2))
def BA (y : Rat) : Rat := Bpot y*xi y/xi (q*y)
def DA (y : Rat) : Rat := Dpot y*xi (q*y)/xi y
def diag (y : Rat) : Rat := BA y*xip (q*y)/xip y+DA y*xip (y/q)/xip y
def upper (y : Rat) : Rat := -BA y
def lower (y : Rat) : Rat := -DA y
def energy (y : Rat) : Rat := 1/y+h*y-1-h

-- A second exact computation, using the normalized eigenvector recursion
-- and a diagonal symmetrizing measure instead of matrix inversion.
def yn (n : Nat) : Rat := q^n
def En (n : Nat) : Rat := energy (yn n)
def p (z : Rat) : Nat → Rat
  | 0 => 1
  | 1 => (z-diag 1)/upper 1
  | n+2 => ((z-diag (yn (n+1)))*p z (n+1)-lower (yn (n+1))*p z n)/upper (yn (n+1))
def weight : Nat → Rat
  | 0 => 1
  | n+1 => weight n*upper (yn n)/lower (yn (n+1))
def sumR : List Rat → Rat
  | [] => 0
  | t::ts => t+sumR ts

def inner (m n : Nat) : Rat := sumR ((List.range 7).map (fun j => weight j*p (En m) j*p (En n) j))
def weighted (m n : Nat) : Rat := sumR ((List.range 7).map (fun j => weight j*p (En m) j*X (eta rho (yn j))*p (En n) j))
def r (m n : Nat) : Rat := weighted m n/inner m m

def S (k : Nat) (z : Rat) : Rat := (q^k+1/q^k-2)*(z+1+h)
def P (k : Nat) (z : Rat) : Rat := (q^k+1/q^k-2)*((q^k+1/q^k+2)*h-(z+1+h)^2)
def G (u z : Rat) : Rat := (u^2-S 1 z*u+P 1 z)*(u^2-S 2 z*u+P 2 z)*(u^2-S 3 z*u+P 3 z)
def Q (z : Rat) : Rat :=
  110696986419963200498115/1449858449482448896*z^5
  -76284119519787470171526767205/11877240418160221356032*z^4
  -48791592926217112123653654144285/760143386762254166786048*z^3
  -1055951332093473766819193014274655/24324588376392133337153536*z^2
  -6834407289271911167658671459679345/1132199022610252024420237312*z
  -2496261198777656661606928834718366355/3188272447670469700767388270592

theorem endpoints : upper (yn 6)=0 ∧ lower 1=0 := by decide +kernel

theorem finitePositive : (List.range 8).all (fun n => decide (xi (yn n)>0 ∧ xip (yn n)>0)) = true := by decide +kernel

theorem finiteRegular : xip (1/q)>0 ∧
  (List.range 7).all (fun n => decide (1-d*q*(yn n)^2>0 ∧ 1-d*q*q*(yn n)^2>0 ∧ 1-d*(yn n)^2>0))=true ∧
  (List.range 6).all (fun n => decide (upper (yn n)<0 ∧ lower (yn (n+1))<0))=true := by decide +kernel

theorem finiteGaps : (List.range 6).all (fun n => decide (En n<En (n+1)))=true := by decide +kernel

theorem finiteSpectral : (List.range 7).all (fun n => decide ((En n-diag (yn 6))*p (En n) 6=lower (yn 6)*p (En n) 5))=true := by decide +kernel

theorem finiteWeights : (List.range 7).all (fun n => decide (weight n>0 ∧ inner n n>0))=true := by decide +kernel

theorem finiteOrthogonal : (List.range 7).all (fun m => (List.range 7).all (fun n => decide (m=n ∨ inner m n=0)))=true := by decide +kernel

theorem finiteBand : (List.range 7).all (fun m => (List.range 7).all (fun n => decide (m≤n+3 ∧ n≤m+3 ∨ r m n=0)))=true := by decide +kernel

theorem finiteOuterBand : (List.range 4).all (fun n => decide (r (n+3) n≠0 ∧ r n (n+3)≠0))=true := by decide +kernel

theorem finiteClosure : (List.range 7).all (fun m => (List.range 7).all (fun n => decide (G (En m-En n) (En n)*r m n=(if m=n then Q (En n) else 0))))=true := by decide +kernel

theorem degree5 : (110696986419963200498115:Rat)/1449858449482448896≠0 := by decide +kernel

def poly6 (c0 c1 c2 c3 c4 c5 c6 z : Rat) : Rat := c0+c1*z+c2*z^2+c3*z^3+c4*z^4+c5*z^5+c6*z^6
-- Ground evaluation rewrites keep the final linear algebra small.
theorem E0 : En 0=(0:Rat) := by decide +kernel
theorem Q0 : Q (En 0)=(-2496261198777656661606928834718366355/3188272447670469700767388270592:Rat) := by decide +kernel
theorem E1 : En 1=(253/256:Rat) := by decide +kernel
theorem Q1 : Q (En 1)=(-5976609153404129357615052688241799665625/51012359162727515212278212329472:Rat) := by decide +kernel
theorem E2 : En 2=(1527/512:Rat) := by decide +kernel
theorem Q2 : Q (En 2)=(-192758387395316651055950662475011214936775/74199795145785476672404672479232:Rat) := by decide +kernel
theorem E3 : En 3=(7147/1024:Rat) := by decide +kernel
theorem Q3 : Q (En 3)=(-495692064541578104168735304342955834664392125/13059163945658243894343222356344832:Rat) := by decide +kernel
theorem E4 : En 4=(30675/2048:Rat) := by decide +kernel
theorem Q4 : Q (En 4)=(-9330523620973204751746412037116512756774010355/18995147557321082028135596154683392:Rat) := by decide +kernel
theorem E5 : En 5=(126883/4096:Rat) := by decide +kernel
theorem Q5 : Q (En 5)=(-1728149956474664150283590209001587203148076339625/303922360917137312450169538474934272:Rat) := by decide +kernel
theorem E6 : En 6=(515907/8192:Rat) := by decide +kernel
theorem Q6 : Q (En 6)=(-50571867181281584146031662959418478060194186600725/1215689443668549249800678153899737088:Rat) := by decide +kernel

theorem noDegree6 (c0 c1 c2 c3 c4 c5 c6 : Rat)
    (h0 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 0)=Q (En 0))
    (h1 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 1)=Q (En 1))
    (h2 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 2)=Q (En 2))
    (h3 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 3)=Q (En 3))
    (h4 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 4)=Q (En 4))
    (h5 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 5)=Q (En 5))
    (h6 : poly6 c0 c1 c2 c3 c4 c5 c6 (En 6)=Q (En 6))
    : c6=0 := by
  rw [Q0,E0] at h0
  rw [Q1,E1] at h1
  rw [Q2,E2] at h2
  rw [Q3,E3] at h3
  rw [Q4,E4] at h4
  rw [Q5,E5] at h5
  rw [Q6,E6] at h6
  unfold poly6 at h0 h1 h2 h3 h4 h5 h6
  grind

#print axioms parameters
#print axioms slopes
#print axioms zeroConstant
#print axioms admissible
#print axioms endpoints
#print axioms finitePositive
#print axioms finiteRegular
#print axioms finiteGaps
#print axioms finiteSpectral
#print axioms finiteWeights
#print axioms finiteOrthogonal
#print axioms finiteBand
#print axioms finiteOuterBand
#print axioms finiteClosure
#print axioms degree5
#print axioms noDegree6
end QRacahDeformed72
