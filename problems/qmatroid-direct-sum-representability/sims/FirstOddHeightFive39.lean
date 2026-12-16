import Std

namespace FirstOddHeightFive39

def pdeg (a : Nat) : Nat := a.log2
def ideg (a : Nat) : Int := if a == 0 then -1 else Int.ofNat (pdeg a)
def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b
def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b
def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)
def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b
def pmulFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b => (if b % 2 == 1 then a else 0) ^^^ pmulFuel k (a <<< 1) (b >>> 1)
def pmul (a b : Nat) : Nat := pmulFuel (pdeg b+1) a b
def span : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := span bs; v ++ v.map (· ^^^ b)
def irreducibleFuel (p : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | k+1, f => let z := prem (pmul f f) p
      pgcd (z ^^^ 2) p == 1 && irreducibleFuel p k z
def irr (p : Nat) : Bool := p > 1 && irreducibleFuel p (pdeg p / 2) 2
def reduceFuel : Nat → List Nat → Nat → Nat
  | 0, _, x => x
  | _, [], x => x
  | k+1, b::bs, x => reduceFuel k bs (if x.testBit (pdeg b) then x ^^^ b else x)
def insertPivot (x : Nat) : List Nat → List Nat
  | [] => [x]
  | b::bs => if pdeg x > pdeg b then x::b::bs else b::insertPivot x bs
def rank (xs : List Nat) : Nat :=
  (xs.foldl (fun bs x =>
    let y := reduceFuel bs.length bs x
    if y == 0 then bs else insertPivot y bs) []).length
def ab (n p step b : Nat) : List Nat :=
  (List.range n).map (fun i => prem (b <<< (step*i)) p)
def fieldCheck (n p step : Nat) (bs : List Nat) : Bool :=
  let v := span bs
  pdeg p == 2*n+1 && irr p && v.eraseDups.length == 16 &&
  v.all (fun b => v.all (fun c => b==0 || c==0 || b==c ||
    rank (ab n p step b ++ ab n p step c) == 2*n))
def comp (a j : Nat) : Nat :=
  (List.range ((pdeg a+2)/2)).foldl
    (fun z i => if a.testBit (2*i+j) then z + 2^i else z) 0

def B : List Nat := [41408,32176,52506,39850,52507]
def R : Nat := 143077295967225378144150192970446665112413612214454443353650694723084333447417831982851389994308524665081536704010433998345646651006629022075823716652282135590831514458262528143677153520996106323332687071174874540153088190581559078460024081113746945076792571154259027280646464306320586497199869475646715309454706781811727578913679892232562739860524926005696563930635833021522675569214392517951768102930240692629929732772088018459589085025885757200918022764225028725828760438314329
def L : Int := 17
def factors : List (Nat × Nat) := [(2,11),(3,7),(7,3),(11,2),(13,2),(19,2),(25,2),(31,2),(37,1),(41,1),(47,1),(55,1),(59,1),(61,1),(67,1),(73,1),(87,1),(91,1),(97,1),(103,1),(109,1),(115,1),(117,1),(131,1),(145,1),(167,1),(171,1),(185,1),(191,1),(193,1),(203,1),(211,1),(213,1),(229,1),(239,1),(247,1),(283,1),(319,1),(351,1),(355,1),(357,1),(361,1),(391,1),(445,1),(463,1),(487,1),(499,1),(501,1),(539,1),(719,1),(769,1),(817,1),(877,1),(895,1),(901,1),(1039,1),(1291,1),(1347,1),(1531,1),(1591,1),(1663,1),(1809,1),(1815,1),(1939,1),(2217,1),(2317,1),(2377,1),(2489,1),(2543,1),(2669,1),(2739,1),(2965,1),(3319,1),(3439,1),(3529,1),(3985,1),(4159,1),(4711,1),(6253,1),(6265,1),(8125,1),(8469,1),(9443,1),(12037,1),(15379,1),(15559,1),(15649,1),(17407,1),(18771,1),(25379,1)]
def ppow (a e : Nat) : Nat :=
  (List.range e).foldl (fun x _ => pmul x a) 1
def Dall : Nat := factors.foldl (fun x (p,e) => pmul x (ppow p e)) 1
def M : Nat := pmul Dall Dall
def phi : Nat :=
  factors.foldl (fun x (f,_) => x / 2^(pdeg f) * (2^(pdeg f)-1)) (2^(pdeg M))
def G : Nat := phi * 2^17
def pairCheck (b c : Nat) : Bool :=
  if b==0 || c==0 || b>=c || c >= (b ^^^ c) then true else
  let u := comp b 0; let v := comp b 1
  let w := comp c 0; let z := comp c 1
  let d := pmul u z ^^^ pmul v w
  let h := max (ideg b) (ideg c)-3
  d != 0 && prem Dall d == 0 &&
  (h < 0 ||
    (h+2*max (ideg v) (ideg z)-2*ideg d+1 <= L &&
     h+2*max (ideg u) (ideg w)-2*ideg d <= L &&
     (let rr := prem R (pmul d d)
      let cols := (List.range (h.toNat+1)).map fun i =>
        let e := comp (2 <<< i) 0; let o := comp (2 <<< i) 1
        let a := (pmul z e ^^^ pmul w o) >>> pdeg d
        let a2 := (pmul v e ^^^ pmul u o) >>> pdeg d
        let e1 := comp (rr <<< i) 0; let o1 := comp (rr <<< i) 1
        let b1 := prem (pmul z e1 ^^^ pmul w o1) d
        let b2 := prem (pmul v e1 ^^^ pmul u o1) d
        a ||| (a2 <<< 32) ||| (b1 <<< 64) ||| (b2 <<< 96)
      rank cols == h.toNat+1)))
def pairCertificate : Bool :=
  let v := span B
  v.eraseDups.length == 32 && v.all (fun b => v.all (pairCheck b))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_ranks : pairCertificate = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem conductor_and_prime_bound :
    factors.length = 90 ∧ (factors.map Prod.fst).eraseDups.length = 90 ∧
    factors.all (fun (p,e) => irr p && e>0) = true ∧
    pdeg M = 1592 ∧ pgcd R M = 1 ∧ pdeg R < pdeg M ∧
    (2+(G-1)*1610)^2 < 2^3233 := by native_decide

#print axioms finite_ranks
#print axioms conductor_and_prime_bound
end FirstOddHeightFive39
