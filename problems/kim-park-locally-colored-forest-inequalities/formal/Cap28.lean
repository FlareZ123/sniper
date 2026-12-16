import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Cap28
/-! Exact kernel-checkable arithmetic certificate for the unlimited local-color
critical point. The analytic tail estimates and species interpretation are
separate mathematical proofs, not asserted as Lean theorems here. -/
def N : Nat := 40
def J : Nat := 40
def scale : Nat := 2^220
def f : Array Nat := #[1, 1, 2, 5, 14, 42, 134, 444, 1518, 5318, 18989, 68856, 252901, 938847, 3517082, 13278844, 50475876, 193014868, 741963015, 2865552848, 11113696421, 43266626430, 169019868095, 662337418989, 2602923589451, 10256100717875, 40509051770972, 160358235118147, 636105322940332, 2528145370578361, 10065919658721528, 40145054660371252, 160358320063600738, 641489808409197220, 2569736482799530383, 10307493557943897655, 41395320872325718081, 166438508861291603794, 669936740129293479515, 2699394346052445367116, 10887507483661972942013]
def t : Array Nat := #[0, 1, 1, 3, 8, 25, 77, 258, 871, 3049, 10834, 39207, 143609, 532193, 1990163, 7503471, 28486071, 108809503, 417862340, 1612440612, 6248778642, 24309992576, 94905791606, 371691137827, 1459935388202, 5749666477454, 22699546597059, 89820574012959, 356160819724697, 1415022803145667, 5632091116925103, 22454975322476263, 89669538982760520, 358611252660242157, 1436185571733245439, 5759295283150793146, 23124256147064347118, 92955701181107853333, 374081925037289564903, 1507004687065951905362, 6077099568385981910370]
def h : Array Nat := #[1, 1, 3, 8, 25, 77, 258, 871, 3049, 10834, 39207, 143609, 532193, 1990163, 7503471, 28486071, 108809503, 417862340, 1612440612, 6248778642, 24309992576, 94905791606, 371691137827, 1459935388202, 5749666477454, 22699546597059, 89820574012959, 356160819724697, 1415022803145667, 5632091116925103, 22454975322476263, 89669538982760520, 358611252660242157, 1436185571733245439, 5759295283150793146, 23124256147064347118, 92955701181107853333, 374081925037289564903, 1507004687065951905362, 6077099568385981910370, 24529596038475011430370]
def u : Array Nat := #[0, 1, 3, 10, 35, 126, 474, 1807, 7003, 27451, 108468, 431278, 1723814, 6918510, 27864091, 112552200, 455784139, 1849761552, 7521550035, 30636371629, 124975681340, 510509845912, 2087927846612, 8548896170022, 35038451047630, 143741661936476, 590188218442046, 2425155498377344, 9972502980155639, 41035661291224344, 168962733620414094, 696104234996764154, 2869425247904120779, 11834171337788422468, 48830309440780106480, 201575334910277762042, 832473221301839769623, 3439360943700990573322, 14215113151447639837945, 58773182795572131227637, 243083982735564252103108]
def v : Array Nat := #[0, 1, 5, 16, 61, 211, 824, 3109, 12205, 47878, 190105, 757417, 3035692, 12205012, 49242261, 199182886, 807626221, 3281252757, 13355382956, 54445504113, 222274118581, 908599158154, 3718437855511, 15233760636748, 62470169194660, 256402517947086, 1053235358250288, 4329672348237847, 17810949091571613, 73316215746772470, 301977589961019424, 1244496694471508813, 5131466242842849837, 21169163677504265692, 87371040418465285783, 360762274528036421244, 1490231551417084268740, 6158224827867789340379, 25457596124967597725687, 105276379496045381522551, 435500299346701191811245]

def get (a : Array Nat) (i : Nat) : Nat := a[i]?.getD 0
def sumN (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN g n + g n

def divsum (a : Array Nat) (n : Nat) : Nat :=
  sumN (fun k => if n % (k+1) = 0 then (k+1) * get a (k+1) else 0) n

def convpos (a b : Array Nat) (n : Nat) : Nat :=
  sumN (fun k => get a (k+1) * get b (n-k-1)) n

def countCheck (n : Nat) : Bool :=
  get t n == get h (n-1) && get u n == divsum t n &&
  get v n == divsum f n && n * get f n == convpos u f n &&
  n * get h n == convpos v h n && decide (get t n ≤ get f n ∧ get f n ≤ 8^n)

theorem initialCounts : get f 0 = 1 ∧ get h 0 = 1 ∧ get t 0 = 0 := by decide +kernel

theorem exactRecurrences : (List.range N).all (fun n => countCheck (n+1)) = true := by decide +kernel
#print axioms initialCounts
#print axioms exactRecurrences

structure I where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def up (a b : Nat) : Nat := (a+b-1)/b

def rat (a : Nat) (b : Nat := 1) : I := ⟨a*scale/b,up (a*scale) b⟩
def add (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def sub (a b : I) : I := ⟨a.lo-b.hi,a.hi-b.lo⟩
def mul (a b : I) : I := ⟨a.lo*b.lo/scale,up (a.hi*b.hi) scale⟩
def div (a b : I) : I := ⟨a.lo*scale/b.hi,up (a.hi*scale) b.lo⟩
def addTail (a b : I) : I := ⟨a.lo,a.hi+b.hi⟩
instance : Add I := ⟨add⟩
instance : Sub I := ⟨sub⟩
instance : Mul I := ⟨mul⟩
instance : Div I := ⟨div⟩
instance : OfNat I n := ⟨rat n⟩

def pow (a : I) : Nat → I
  | 0 => 1
  | n+1 => pow a n * a

def logTail (q : I) : I := Id.run do
  let (s,term) := (List.range (J-1)).foldl (fun (s,term) k =>
    (s+term/rat (k+2),term*q)) ((0:I),q*q)
  return addTail s (term/(rat (J+1)*(1-q)))

def logPos (y : I) : I := Id.run do
  let a := (y-1)/(y+1)
  let a2 := a*a
  let (s,term) := (List.range (J+1)).foldl (fun (s,term) k =>
    (s+2*term/rat (2*k+1),term*a2)) ((0:I),a)
  return addTail s (2*term/(rat (2*J+3)*(1-a2)))

def expPos (y : I) : I := Id.run do
  let (s,term) := (List.range J).foldl (fun (s,term) k =>
    let t := term*y/rat (k+1)
    (s+t,t)) ((1:I),(1:I))
  return addTail s ((term*y/rat (J+1))/(1-y/rat (J+2)))

structure Terms where
  e : I
  b : I
  ep : I
  bp : I
  w : I
  deriving DecidableEq, Repr

def terms (x : I) : Terms := Id.run do
  let a := (List.range N).foldl (fun (a : Terms) k =>
    let n := k+1
    let q := pow x n
    let l := logTail q
    let d := rat n*q*q/(x*(1-q))
    let w := if n≥2 then rat (get f n)*logTail (pow x (n-1)) else 0
    ⟨a.e+rat (get t n)*l,a.b+rat (get f n)*l,
      a.ep+rat (get t n)*d,a.bp+rat (get f n)*d,a.w+w⟩)
    (⟨0,0,0,0,0⟩ : Terms)
  let z := 8*x*x
  let tail := pow z (N+1)/((1-z)*(1-x))
  let dtail := tail*(rat (N+1)+z/(1-z))/x
  return ⟨addTail a.e tail,addTail a.b tail,addTail a.ep dtail,
    addTail a.bp dtail,addTail a.w (tail/(x*x))⟩

def xl : I := rat 23868564645 (10^11)
def xh : I := rat 23868564646 (10^11)
def yl : I := rat 180441683103 (10^11)
def yh : I := rat 180441683104 (10^11)
def lower : Terms := terms xl
def upper : Terms := terms xh

def below (a b : I) : Bool := a.hi < b.lo

def criticalCheck (l h : Terms) : Bool :=
  below (logPos yl) (1/yl+l.e) && below (1/yh+h.e) (logPos yh) &&
  below (xl*yh*expPos (yh-1+l.b)) 1 && below 1 (xh*yl*expPos (yl-1+h.b))

def join (a b : I) : I := ⟨a.lo,b.hi⟩
def intensity (l h : Terms) : I :=
  let x := join xl xh
  let y := join yl yh
  let E' := join l.ep h.ep
  let B' := join l.bp h.bp
  let W := join l.w h.w
  let M := expPos ((y-1)/x-1+W)
  let D := (1/x+B')/y+E'
  M/D/(1-x)

def intensityCheck (l h : Terms) : Bool :=
  let q := intensity l h
  below (rat 526304869 (10^8)) q && below q (rat 526304871 (10^8))

theorem criticalBrackets : criticalCheck lower upper = true := by decide +kernel

theorem intensityBrackets : intensityCheck lower upper = true := by decide +kernel
#print axioms criticalBrackets
#print axioms intensityBrackets
end Cap28
