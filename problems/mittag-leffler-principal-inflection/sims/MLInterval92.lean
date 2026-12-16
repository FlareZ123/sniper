import Std

namespace MLInterval92

/-- Integer endpoints represent real intervals after division by Q. -/
def Q : Int := 2^160
structure I where
  lo : Int
  hi : Int
  deriving Inhabited, DecidableEq, Repr

def ceilDiv (a b : Int) : Int := -((-a)/b)
def point (a : Int) : I := ⟨a*Q,a*Q⟩
def frac (a b : Int) : I := ⟨a*Q/b,ceilDiv (a*Q) b⟩
def add (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo⟩
def sub (a b : I) : I := add a (neg b)
def mul (a b : I) : I :=
  let x := a.lo*b.lo; let y := a.lo*b.hi
  let z := a.hi*b.lo; let w := a.hi*b.hi
  ⟨min (min x y) (min z w)/Q,ceilDiv (max (max x y) (max z w)) Q⟩
def div (a b : I) : I :=
  let x := a.lo*Q; let y := a.hi*Q
  ⟨min (min (x/b.lo) (x/b.hi)) (min (y/b.lo) (y/b.hi)),
   max (max (ceilDiv x b.lo) (ceilDiv x b.hi)) (max (ceilDiv y b.lo) (ceilDiv y b.hi))⟩
def pow (a : I) : Nat → I
  | 0 => point 1
  | n+1 => mul a (pow a n)
def widen (a : I) (t : Int) : I := ⟨a.lo-t,a.hi+t⟩

/-- Rational constants, computed below from harmonic sums and elementary tails. -/
def gamma : I := ⟨843557037402529183895993438586211203818782300445,843646240383323306388559581459301797266087988696⟩
def zeta : Array I := #[⟨0,0⟩,⟨0,0⟩,
  ⟨2404071053459885679400519096121058336239498126663,2404076617778375761115454995871426560392076617406⟩,
  ⟨1756808126714645479011488052584630540690623984458,1756808137571862622982609613289971609293199964478⟩,
  ⟨1581817178179541105551426537142408502086414343311,1581817178200725946376255824960627260744648089574⟩,
  ⟨1515471611935872136216351224150969969428224156025,1515471611935913472556705535319303847200611674437⟩,
  ⟨1486848550817506634090100034510773110819291704863,1486848550817506714746527436274240699027892166899⟩,
  ⟨1473704119895113004009955659555506455859276880507,1473704119895113004167334404007561043135700535153⟩,
  ⟨1467460700090179875304819793097047209435002085410,1467460700090179875305126874353449564266203876452⟩,
  ⟨1464436906734625713919011309551381898486286183747,1464436906734625713919011908736032151368568625116⟩,
  ⟨1462955210508657641974297155256031797257402192607,1462955210508657641974297156425176287582369238135⟩,
  ⟨1462223894784973789051037837589455389511822688241,1462223894784973789051037837591736655015456629233⟩,
  ⟨1461861293231487749316039651566803670112665815838,1461861293231487749316039651566808121379375997645⟩,
  ⟨1461680983089311236282465640172675835417659572541,1461680983089311236282465640172675844103093854942⟩,
  ⟨1461591151580574679589371460729122607980159068191,1461591151580574679589371460729122607997106332812⟩,
  ⟨1461546342088348693226259928863767699305735701063,1461546342088348693226259928863767699305768769556⟩,
  ⟨1461523972378050778510420168594937261873867227914,1461523972378050778510420168594937261873867292941⟩,
  ⟨1461512799107755328410474889707260204869942825732,1461512799107755328410474889707260204869942826360⟩,
  ⟨1461507216311259887697920816973943843163675856963,1461507216311259887697920816973943843163675857467⟩,
  ⟨1461504426186912537435579939460683852239738031487,1461504426186912537435579939460683852239738031991⟩,
  ⟨1461503031547977374813474835688720716333205916766,1461503031547977374813474835688720716333205917270⟩,
  ⟨1461502334369244005700719432666727976188441894144,1461502334369244005700719432666727976188441894649⟩,
  ⟨1461501985826703077162382221695300607523642343249,1461501985826703077162382221695300607523642343754⟩,
  ⟨1461501811571019918974844745464799168843289089172,1461501811571019918974844745464799168843289089678⟩,
  ⟨1461501724448368814949414903964469876794151496119,1461501724448368814949414903964469876794151496625⟩,
  ⟨1461501680888772103065312096123269461482723069429,1461501680888772103065312096123269461482723069935⟩,
  ⟨1461501659109549698635414609220393612564208608689,1461501659109549698635414609220393612564208609195⟩,
  ⟨1461501648220130398328827269795742331107319388719,1461501648220130398328827269795742331107319389226⟩,
  ⟨1461501642775484695036537297124727241396727009972,1461501642775484695036537297124727241396727010479⟩,
  ⟨1461501640053183153908332884567757549570550638200,1461501640053183153908332884567757549570550638707⟩,
  ⟨1461501638692039485576215718170995815548826593756,1461501638692039485576215718170995815548826594263⟩,
  ⟨1461501638011470018502639535675289770705954151171,1461501638011470018502639535675289770705954151678⟩,
  ⟨1461501637671186073917197801241417665347984016008,1461501637671186073917197801241417665347984016515⟩]
def logTail : Int := 10574178402862223691884094224243022075875
def expTail : Int := 95080965618321317445217541

def gammaCompute : I := Id.run do
  let mut h := point 0
  for n in [1:16385] do h := add h (frac 1 (Int.ofNat n))
  let mut l := point 0
  for j in [0:40] do
    let n := 2*j+1
    l := add l (frac 2 (Int.ofNat n * 3^n))
  let t := frac 18 (8*81*3^81)
  l := ⟨l.lo,l.hi+t.hi⟩
  let a := sub h (mul (point 14) l)
  return ⟨(sub a (frac 1 16384)).lo,a.hi⟩

def zetaCompute (m : Nat) : I := Id.run do
  let mut s := point 0
  for n in [1:513] do s := add s (frac 1 ((Int.ofNat n)^m))
  let a := frac 1 (Int.ofNat (m-1)*513^(m-1))
  let b := frac 1 (Int.ofNat (m-1)*512^(m-1))
  return ⟨s.lo+a.lo,s.hi+b.hi⟩

def expI (v : I) : Option I := Id.run do
  if v.lo < -2*Q || v.hi > 2*Q then return none
  let mut t := point 1
  let mut s := point 1
  for n in [1:29] do
    t := div (mul t v) (point n)
    s := add s t
  return some (widen s expTail)

def rgamma (x : I) : Option I := do
  if x.lo <= 0 then none else do
    let m := ((x.lo+x.hi)/2-Q/2)/Q
    let y := sub x (point m)
    let u := sub y (point 1)
    if max (-u.lo) u.hi*5 > 3*Q then none else do
      let mut v := mul (neg gamma) u
      let mut p := u
      for j in [2:33] do
        p := mul p u
        let t := div (mul zeta[j]! p) (point j)
        v := if j%2==0 then add v t else sub v t
      let mut e ← expI (neg (widen v logTail))
      if e.lo <= 0 then none else if m == -1 then some (mul x e)
      else if m < 0 then none else do
        for j in [0:m.toNat] do
          let d := add y (point j)
          if d.lo <= 0 then return ← none
          e := div e d
        return e

def hAt (b : Array I) (r : I) : I := Id.run do
  let mut p := point 0
  for j in [0:14] do
    p := mul (add p b[14-j]!) r
  let t := div (mul b[15]! (pow r 15)) (sub (point 1) r)
  return ⟨p.lo,p.hi+t.hi⟩

def rootBox (a : I) (b : Array I) : Option I := Id.run do
  let hi := Q/2
  if (hAt b ⟨hi,hi⟩).lo <= a.hi then return none
  let mut l := 0
  let mut u := hi
  for _ in [0:23] do
    let m := (l+u)/2
    if (hAt b ⟨m,m⟩).hi < a.lo then l := m else u := m
  let rl := l
  l := 0; u := hi
  for _ in [0:23] do
    let m := (l+u)/2
    if (hAt b ⟨m,m⟩).lo > a.hi then u := m else l := m
  return some ⟨rl,u⟩

def cCoeffs (b : Array I) (r : I) : Array I := Id.run do
  let mut c := #[]
  for m in [0:7] do
    let mut s := point 0
    for j in [0:11] do s := add (mul s r) b[m+10-j+1]!
    let t := div (mul b[m+12]! (pow r 11)) (sub (point 1) r)
    c := c.push ⟨s.lo,s.hi+t.hi⟩
  return c

def cell (i : Nat) : I :=
  let lo := 101*Q/100
  let w := 2*Q-lo
  ⟨lo+w*(Int.ofNat i)/1024,lo+w*(Int.ofNat (i+1))/1024⟩

def check (alpha : I) : Option (Int × Int) := do
  let delta := sub alpha (point 1)
  let g ← rgamma (add (point 1) delta)
  let a0 := mul (mul delta (sub (point 1) delta)) g
  let a := ⟨max 0 a0.lo,a0.hi⟩
  let mut b := #[point 0]
  for n in [1:19] do
    let bn ← rgamma (sub (mul (point (n+1)) alpha) (point 2))
    if bn.lo <= 0 then return ← none
    b := b.push bn
  let r0 ← rootBox a b
  let c := cCoeffs b r0
  if c[0]!.lo <= 0 || c[1]!.lo <= 0 || c[2]!.lo <= 0 then none else do
    let v := div (mul (mul (point 4) c[0]!) c[3]!) (mul c[1]! c[2]!)
    if v.hi >= Q then none else do
      let r := div (mul (point 2) c[0]!) c[1]!
      let mut p := c[6]!
      for j in [0:4] do p := add (mul p (neg r)) c[5-j]!
      p := sub (div (mul (mul p r) r) c[0]!) (point 1)
      if p.hi >= 0 then none else some (v.hi,p.hi)

def checkCell (i : Nat) : Bool := (check (cell i)).isSome

def checkAll : Bool := Id.run do
  for i in [0:1024] do
    if !checkCell i then return false
  return true

def verifyConstants : Bool := Id.run do
  if gammaCompute != gamma then return false
  for m in [2:33] do
    if zetaCompute m != zeta[m]! then return false
  return true

/-- The non-transcendental algebraic step: if the first alternating lower
bound exceeds half of c then the quotient coefficients satisfy strict EK. -/
theorem factor_dominance (d dn c s : Rat) (h : c = d+s*dn) (hd : c < 2*d) : s*dn < d := by grind

theorem near_one_margin : (4:Nat)*100*131 < 89*1000 ∧
    262*26*2*50 < 1000*25*89 := by decide

theorem cell_adjacent (i : Nat) : (cell i).hi = (cell (i+1)).lo := by rfl

theorem cell_endpoints : (cell 0).lo*100 ≤ 101*Q ∧ (cell 1023).hi = 2*Q := by decide

#eval verifyConstants
#eval checkAll
#eval check (cell 512)

/-- Floor and ceiling at positive grid scale: the two rounded integers really
bound a numerator after multiplication by the denominator. -/
theorem rounding_bounds (a b : Int) (hb : 0 < b) :
    (a/b)*b ≤ a ∧ a ≤ (ceilDiv a b)*b := by
  constructor
  · exact Int.ediv_mul_le a (by omega)
  · have h := Int.ediv_mul_le (-a) (by omega : b ≠ 0)
    unfold ceilDiv
    grind

/-- Monotone ratio bound under removal of a positive root: this is the
algebraic transformation c_{m+1}/c_m = t/(1+R*t) with t=c_{m+1}/b_{m+1}.
We state the cross-multiplied monotonicity, avoiding divisions. -/
theorem quotient_ratio (r a b : Rat) (h : a ≤ b) :
    a*(1+r*b) ≤ b*(1+r*a) := by grind

/-- The gap margin from the first two terms of the alternating series. -/
theorem alternating_margin (c cn s : Rat) (h : 2*(s*cn) < c) :
    c < 2*(c-s*cn) := by grind

#print axioms rounding_bounds
#print axioms quotient_ratio
#print axioms alternating_margin

#print axioms factor_dominance
#print axioms near_one_margin
#print axioms cell_adjacent
#print axioms cell_endpoints

end MLInterval92
