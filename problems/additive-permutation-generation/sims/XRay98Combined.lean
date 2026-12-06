import Std

/-! Independent integer certificate for the degree-11 product factor and its
row marginal. All declarations below use kernel decision, not native code.
The mathematical bridge (Bernstein convex hull, integration, and entropy)
is given in the accompanying manuscript. -/
namespace XRay98

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

def nums : Array Int := #[69334763, 59412016, 70235073, 33383607,
  -39308141, 68045599, -496294217, 1156728012, -1824619364,
  1791205168, -917670749, 186764899]
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n
def bc (n k : Nat) : Nat := if k ≤ n then fac n / (fac k * fac (n-k)) else 0
def F : Nat := fac 23
def scale : Nat := 100000000
def denD : Nat := 2 * F * scale^3

-- Integrate a(t)a(x-t) on [0,x], with factor 1/2, and
-- a(t)a(x+t) on [0,1-x], and multiply by a(x).
def preMarginal : Array Int := Id.run do
  let mut p : Array Int := Array.replicate 24 0
  for i in [:12] do
    for j in [:12] do
      let a := nums[i]! * nums[j]!
      let q := Int.ofNat (fac i * fac j * (F / fac (i+j+1)))
      p := p.set! (i+j+1) (p[i+j+1]! + a*q)
      -- Substitute u=x+t, expand (u-x)^i u^j, integrate u=x..1.
      for k in [:i+1] do
        let b := j+k+1
        let c := a * Int.ofNat (2 * (F / b) * bc i k) * (if (i-k)%2 == 0 then 1 else -1)
        p := p.set! (i-k) (p[i-k]! + c)
        p := p.set! (i+j+1) (p[i+j+1]! - c)
  return p

def marginal : Array Int := Id.run do
  let p := preMarginal
  let mut out : Array Int := Array.replicate 35 0
  for i in [:12] do
    for j in [:24] do
      out := out.set! (i+j) (out[i+j]! + nums[i]! * p[j]!)
  return out

def literalPre : Array Int := #[745715904848317308474539323231076352000, -638986367658317652969023602946211840000, -208510043081846075705317639329202176000, 483532806375415862492909995593400320000, 326257144924734618307663563705286656000, -390111571559436582100731238170722304000, -158012500197703727204247837928292352000, -604695016194209587162453775909879808000, 2557302876371467160329270801042538496000, -3325428651244063917411216949718679552000, 2141016412015759298273875690995548160000, -658173934123244644692230478878883840000, 41794955690887687968826707289817088000, 18239413916333189719024025417367552000, -1729987003351874840851616449757184000, 1658818253762491164993741336182784000, -1718425836819261983008465730961408000, 1112716890787116987423361311547392000, -564470233171032802899193126428672000, 220653366429769768008708988502016000, -57655868142789222875646337548288000, 9100510301327303853622600777728000, -1141980606357103182524470640640000, 166733630005423357385191710720000]
def literalMarginal : Array Int := #[51704035527988631531880075510407073100824576000, 516908482386056842768012752180248051712000, -45051705014818104913546156722453378220032000, 1153063039643859716988711633032686069874688000, -13940473157755394456724581830569807447539712000, 95195497642848101909786734600861162539663360000, -400454869681224653520530897084127231695831040000, 1078698647407918529182816025161629132958285824000, -1858958576628787271599236690511414937544769536000, 1931628948938104202355722817398441803811979264000, -961061786429378342385428066109959642718535680000, -12698619075964948404738119912352464561455104000, -168533204969692381752520264117977703903199232000, 1264586824848206931675297229691774409860923392000, -2916702386462502883424863265620566901890908160000, 6021974553339223907926866518725363640051515392000, -10632245344205187465373157733799266991448702976000, 13979077768136065012979308824687913357471752192000, -13103562891377268592922997020528534488319778816000, 8604292486037589541032887488278775323563089920000, -3818862258580391485697003675245356398754054144000, 1042445836458543506415535379961814420507262976000, -122577368019391094315155450711193825761443840000, -17645830841346900504473177004577586080849920000, 12685566105023965275106200482183349953224704000, -7720442748131465304765957201016523399700480000, 5194325620348556230520210441613246649638912000, -2827032723518453265676356122361808036626432000, 1237354662182509702834038820815770194993152000, -429192532321531677345363486477438997905408000, 112696833869320619218124105690223919104000000, -21469111468747113167113008511162189430784000, 3046272225400164694917916860906735009792000, -366288467736808860250524882912608624640000, 31139989567866262794286233948258017280000]


def derivative (p : Array Int) : Array Int :=
  (List.range (p.size-1)).toArray.map (fun k => Int.ofNat (k+1) * p[k+1]!)

-- If p represents a polynomial of degree at most d with denominator den,
-- this computes its Bernstein numerators on [(a/q),(b/q)], with common
-- denominator den*q^d*d!. The extra factorial removes all binomial divisions.
def bern (p : Array Int) (a b q : Nat) : Array Int := Id.run do
  let d := p.size-1
  let mut t : Array Int := Array.replicate (d+1) 0
  for i in [:d+1] do
    for k in [i:d+1] do
      let v := p[k]! * Int.ofNat (bc k i * a^(k-i) * (b-a)^i * q^(d-k))
      t := t.set! i (t[i]!+v)
  let mut out : Array Int := Array.replicate (d+1) 0
  for j in [:d+1] do
    for i in [:j+1] do
      out := out.set! j (out[j]! + t[i]! * Int.ofNat (bc j i * fac i * fac (d-i)))
  return out

def bernDen (p : Array Int) (den q : Nat) : Int :=
  Int.ofNat (den * q^(p.size-1) * fac (p.size-1))
def allGt (p : Array Int) (den a b q : Nat) (num divisor : Int) : Bool :=
  let t := bernDen p den q
  (bern p a b q).all (fun v => decide (divisor*v > num*t))
def allLt (p : Array Int) (den a b q : Nat) (num divisor : Int) : Bool :=
  let t := bernDen p den q
  (bern p a b q).all (fun v => decide (divisor*v < num*t))

theorem factorialDivisionsExact :
  (List.range 23).all (fun k => F % fac (k+1) == 0 && F % (k+1) == 0) = true := by decide +kernel

theorem positiveFactor : allGt nums scale 0 1 1 2 3 = true := by decide +kernel

theorem centralFactor : allGt nums scale 9 10 20 11 10 = true := by decide +kernel

theorem farFactor : allGt nums scale 9 10 10 155 100 = true := by decide +kernel

theorem nearFactor : allLt nums scale 0 1 20 73 100 = true := by decide +kernel

theorem ratioBound : (155 : Int)*100*10 > 73*100*21 := by decide

theorem preExact : preMarginal = literalPre := by decide +kernel

theorem marginalExact : marginal = literalMarginal := by
  unfold marginal
  rw [preExact]
  decide +kernel

theorem endpointBound :
  let e := literalMarginal.foldl (·+·) 0 - Int.ofNat denD
  500000*e < Int.ofNat denD ∧ -Int.ofNat denD < 500000*e := by decide +kernel

theorem derivativeQ0 :
  let p := derivative literalMarginal
  allGt p denD 0 1 4 (-1) 100000 = true ∧ allLt p denD 0 1 4 1 100000 = true := by decide +kernel

theorem derivativeQ1 :
  let p := derivative literalMarginal
  allGt p denD 1 2 4 (-1) 100000 = true ∧ allLt p denD 1 2 4 1 100000 = true := by decide +kernel

theorem derivativeQ2 :
  let p := derivative literalMarginal
  allGt p denD 2 3 4 (-1) 100000 = true ∧ allLt p denD 2 3 4 1 100000 = true := by decide +kernel

theorem derivativeQ3 :
  let p := derivative literalMarginal
  allGt p denD 3 4 4 (-1) 100000 = true ∧ allLt p denD 3 4 4 1 100000 = true := by decide +kernel

-- delta = 1/50000, epsilon = 1/100, l=1/20. The lower gain is
-- epsilon*l^2/(2*21); the upper quadratic error is
-- 4*delta^2 + (4/3)*(epsilon^2+2*epsilon*delta)*l^2.
-- Clearing the exact positive denominators gives this strict certificate.
theorem gap :
  (1 : Rat)/1680000 - (4*((1 : Rat)/50000)^2 + (4/3)*(((1 : Rat)/100)^2 + 2*((1 : Rat)/100)*((1 : Rat)/50000))*((1 : Rat)/20)^2) > 1/5000000 := by decide +kernel

#print axioms factorialDivisionsExact
#print axioms positiveFactor
#print axioms centralFactor
#print axioms farFactor
#print axioms nearFactor
#print axioms ratioBound
#print axioms preExact
#print axioms marginalExact
#print axioms endpointBound
#print axioms derivativeQ0
#print axioms derivativeQ1
#print axioms derivativeQ2
#print axioms derivativeQ3
#print axioms gap

-- For z=1+u, integrate from u to 1 the product a(t)a(1+u-t)/2.
def outside : Array Int := Id.run do
  let mut p : Array Int := Array.replicate 24 0
  for i in [:12] do
    for j in [:12] do
      for k in [:j+1] do
        let b := i+k+1
        let c := nums[i]! * nums[j]! * Int.ofNat (bc j k * (F / b)) * (if k%2 == 0 then 1 else -1)
        for l in [:j-k+1] do
          let d := c * Int.ofNat (bc (j-k) l)
          p := p.set! l (p[l]!+d)
          p := p.set! (l+b) (p[l+b]!-d)
  return p

def denOut : Nat := 2*F*scale^2
def literalOutside : Array Int := #[328871204916912333015707957706547200000, -8277099627155179214283324958752768000, -132881119229157425252481983067095040000, -216100462813769741412414317944872960000, -106448946309929454208685846035881984000, 67583764986469128734713040880230400000, -74496494294630506540803690606993408000, 578909746991755715192686633208242176000, -1172243721240744572958732594279677952000, 1624347692760134720052277103890464768000, -1422539549658938164605508428672319488000, 642156091994281782560065716278329344000, -100731856634735180589812207813050368000, -8727227474075472023987607618158592000, 82932076892840807629466179780608000, 449940013911490515168704006209536000, 87725098912693438919503739363328000, -26428103097511579656644109385728000, -17841788123401277776635271888896000, -916882347992811725457619771392000, 2209745929695826738749813891072000, 547359937888615638419357835264000, -136310557017809224095332474880000, -55577876668474452461730570240000]

theorem factorUpper : allLt nums scale 0 1 1 2 1 = true := by decide +kernel
theorem factorIncreasing : allGt (derivative nums) scale 0 1 1 1 30 = true := by decide +kernel
theorem outsideExact : outside = literalOutside := by decide +kernel
theorem outsideDecreasing : allLt (derivative literalOutside) denOut 0 1 1 0 1 = true := by decide +kernel
theorem boundaryMatch : literalOutside[0]! * (nums.foldl (·+·) 0) * Int.ofNat denD =
  literalMarginal.foldl (·+·) 0 * Int.ofNat (denOut*scale) := by decide +kernel
theorem outsideEnd : literalOutside.foldl (·+·) 0 = 0 := by decide +kernel
theorem lineMax : 2*literalMarginal[0]! * Int.ofNat scale < 3*nums[0]! * Int.ofNat denD := by decide +kernel
theorem lineThreshold : 5*literalOutside[0]! > 3*Int.ofNat denOut := by decide +kernel

#print axioms factorUpper
#print axioms factorIncreasing
#print axioms outsideExact
#print axioms outsideDecreasing
#print axioms boundaryMatch
#print axioms outsideEnd
#print axioms lineMax
#print axioms lineThreshold
end XRay98
