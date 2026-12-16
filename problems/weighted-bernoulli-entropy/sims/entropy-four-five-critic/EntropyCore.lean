import Lean

/-! Finite certificate for weighted Bernoulli entropy (m=4,5).
   Analytic bridge and real-to-integer representative lemma are in the manuscript.
   Integer-only, directed-rounded interval bounds; no native_decide. -/
namespace EntropyCritic
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def D : Int := 16777216
structure I where
  lo : Int
  hi : Int
  deriving Repr

def point (a : Int) : I := ⟨a*D,a*D⟩
def frac (a b : Int) : I := ⟨a*D/b,-((-a*D)/b)⟩
def plus (a b : I) : I := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : I) : I := ⟨-a.hi,-a.lo⟩
def minus (a b : I) : I := plus a (neg b)
def mul (a b : I) : I :=
  let p := a.lo*b.lo; let q := a.lo*b.hi
  let r := a.hi*b.lo; let s := a.hi*b.hi
  ⟨min (min p q) (min r s) / D, -((-max (max p q) (max r s))/D)⟩
def div (a b : I) : I :=
  let p := a.lo*D/b.lo; let q := a.lo*D/b.hi
  let r := a.hi*D/b.lo; let s := a.hi*D/b.hi
  ⟨min (min p q) (min r s), -min (min ((-a.lo*D)/b.lo) ((-a.lo*D)/b.hi))
    (min ((-a.hi*D)/b.lo) ((-a.hi*D)/b.hi))⟩
def pow (a : I) : Nat → I
  | 0 => point 1
  | n+1 => mul a (pow a n)
def smul (k : Int) (a : I) : I := if k ≥ 0 then ⟨k*a.lo,k*a.hi⟩ else ⟨k*a.hi,k*a.lo⟩
def isum (xs : List I) : I := xs.foldl plus (point 0)

-- Normalize an exact rational x=a/b by a power of 2. All inputs in this
-- certificate have 1/64 <= x <= 32, so fuel=12 suffices.
def normalize (a b : Int) (k : Int) : Nat → Int × Int × Int
  | 0 => (a,b,k)
  | fuel+1 => if a < b then normalize (2*a) b (k-1) fuel
              else if a > 2*b then normalize a (2*b) (k+1) fuel
              else (a,b,k)

def logUnit (a b : Int) : I :=
  let z := frac (a-b) (a+b)
  let z2 := mul z z
  let (s,_) := (List.range 8).foldl (fun (s,v) j =>
    (plus s (div (smul 2 v) (point (2*(Int.ofNat j)+1))),mul v z2)) (point 0,z)
  -- 2*(1/3)^17 / (17*(1-1/9)) < 1/D
  ⟨s.lo,s.hi+1⟩
def logPoint (a : Int) : I :=
  let (u,v,k) := normalize a D 0 12
  plus (logUnit u v) (smul k (logUnit 2 1))
def logI (a : I) : I := ⟨(logPoint a.lo).lo,(logPoint a.hi).hi⟩

def digit (p k : Nat) : Nat := p / 64^k % 64
def ks (n p : Nat) : List Nat := (List.range (n+1)).filter (fun k => digit p k != 0)
def rpoly (p : Nat) (ks : List Nat) (m : Nat) (t : I) : I :=
  isum (ks.map fun k => smul (Int.ofNat (digit p k)) (pow t (k-m)))
def atom2 (n k : Nat) (t : I) : I :=
  let k' := Int.ofNat k; let l := Int.ofNat (n-k)
  let e := plus (minus (point (k'*(k'-1))) (smul (2*k'*l) t)) (smul (l*(l-1)) (pow t 2))
  div (mul (pow t (k-1)) e) (pow (plus (point 1) t) n)
def fiber (n p j : Nat) : Int :=
  let is := ks n p
  if is.foldl (fun s k => s+digit p k) 0 == 1 then 0 else
  let m := is.head!
  let t : I := ⟨(Int.ofNat j)*D/64,(Int.ofNat (j+1))*D/64⟩
  let r := rpoly p is m t
  let lr := logI r; let lt := logI t
  let lsum := isum (is.map fun k =>
    let L := minus lr (smul (Int.ofNat (k-m)) lt)
    let L := ⟨max 0 L.lo,L.hi⟩
    smul (Int.ofNat (digit p k)) (mul (neg (atom2 n k t)) L))
  let num := isum (is.flatMap fun k => (is.filter (fun l => k<l)).map fun l =>
    smul (Int.ofNat (digit p k * digit p l * (l-k)^2)) (pow t (k+l-m-1)))
  let denom := mul (pow (plus (point 1) t) (n-2)) r
  (plus lsum (div num denom)).hi

-- Packed tuple digits are its positive weights (base 32).
def weight (w i : Nat) : Nat := w / 32^i % 32
def sumMask (n w mask : Nat) : Nat :=
  (List.range n).foldl (fun a i => if mask.testBit i then a+weight w i else a) 0
def sizeMask (n mask : Nat) : Nat := (List.range n).foldl (fun a i => if mask.testBit i then a+1 else a) 0
def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::insert x ys
def sort (xs : List Nat) : List Nat := xs.foldl (fun ys x => insert x ys) []
def unique (xs : List Nat) : List Nat := xs.foldl (fun ys x => if ys.contains x then ys else x::ys) []
def profile (n w : Nat) : List Nat :=
  let masks := List.range (2^n)
  let s := (List.range n).foldl (fun a i => a+weight w i) 0
  sort (((List.range (s+1)).map (fun v => masks.foldl (fun a mask =>
    if sumMask n w mask == v then a+64^(sizeMask n mask) else a) 0)).filter (· != 0))
def reps4 : List Nat := [
266305,234593,233537,232513,168001,199713,167009,199745,166977,134209,
101441,166945,134177,165921,100417,132129,101409,133153,100385,67617,
99361,66593,33825
]
def reps5 : List Nat := [
17043521,16096321,15013953,13931585,12915809,12884097,13966465,8624292,15994945,15962177,
17011809,13897793,14912577,12883009,11834433,11800641,13799489,11768929,9703489,10754145,
9705569,11769921,9671777,8623201,10687553,7541891,12782625,11801633,10719265,10688577,
8591457,9606209,7509089,6459523,14913601,13865025,13864001,12816449,13831233,11801665,
10784865,12750913,11766849,10718273,10719297,12749889,9669697,11702337,9639009,8621121,
9671745,10653761,8623169,7573569,11668545,7540834,9638977,7540801,7541825,10587201,
9670753,8556609,7508033,6459457,10621025,5410881,7541858,6459490,6426721,11734049,
10685473,9636897,11701281,9635905,10619937,7538753,12749921,9670689,8557633,8588321,
7539745,8556577,10651681,7540865,11701345,7475265,9537601,7539778,5378113,11734113,
8588385,5378146,8522850,7507041,6458465,5377122,8520737,8490081,5344353,12782657,
11734081,9703521,11701313,10685505,9636929,10652737,8588353,8556641,10719329,7539777,
10619969,9604161,8555585,6491201,9538625,7507009,9571393,6458433,5409857,8490049,
5378145,6459489,8522817,7474241,6425665,5377089,4328513,7441473,6392897,5344321,
4295745,3247169,9538593,8557601,7475233,4328546,10652705,9604129,9571361,8522785,
8555553,7474209,9671713,8554561,7540769,6459425,9603105,8554529,7505953,6457377,
6457409,8589345,8489025,7506977,5409825,6458401,4328481,6425633,5377057,9570337,
7473217,8488993,5377090,5377121,5376065,7407649,7440449,6391873,5343297,4294721,
3246145,7472161,6423585,5375009,7439393,5310529,6358049,3213377,5276705,8490017,
7441441,5378081,5408801,6426657,5344289,4295713,4295746,4326433,3246146,8521761,
7473185,6424609,5376033,7440417,4327457,6391841,5343265,4294689,3246113,6359073,
5310497,4261921,3213345,2164769,6390817,5342241,4293665,5309473,3245089,4260897,
3212321,2163745,4228129,3179553,2130977,1082401
]
def profiles (n : Nat) : List (List Nat) := (if n==4 then reps4 else reps5).map (profile n)
def types (n : Nat) : List Nat := unique (profiles n).flatten
def check (n j : Nat) : Bool :=
  let table := (types n).map (fun p => (p,fiber n p j))
  (profiles n).all (fun ps => (ps.foldl (fun acc p => acc + ((table.find? (fun row => row.1 == p)).get!).2) 0) < Int.ofNat n*D)

end EntropyCritic
