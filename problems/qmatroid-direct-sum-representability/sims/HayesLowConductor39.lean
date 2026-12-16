import Std

namespace HayesLowConductor39
set_option exponentiation.threshold 1000

-- Integers encode binary polynomials, with coefficient i at bit i.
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
def ppow (a e : Nat) : Nat := (List.range e).foldl (fun x _ => pmul x a) 1
def span : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := span bs; v ++ v.map (· ^^^ b)
def irr (p : Nat) : Bool := p > 1 && (List.range (2^(pdeg p / 2 + 1))).all
  (fun d => d < 2 || prem p d != 0)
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
def comp (a j : Nat) : Nat :=
  (List.range ((pdeg a+2)/2)).foldl
    (fun z i => if a.testBit (2*i+j) then z + 2^i else z) 0

def B : List Nat := [2181,2400,2673,657,1888]
def L : Int := 9
def factors : List (Nat × Nat) := [(2,10),(3,8),(7,3),(11,2),(13,2),(19,1),(25,1),(31,1),(37,1),(41,1),(47,1),(55,1),(59,1),(61,1),(67,1),(73,1),(87,1),(91,1),(103,1),(109,1),(115,1),(117,1),(143,1),(171,1),(185,1),(203,1),(211,1),(239,1),(247,1),(253,1),(313,1),(333,1),(379,1),(415,1),(477,1)]
def R : Nat := 30661201168667128545316511549490536011977794275030153772774620677232289154774500052634853811210666463210466262484487394432814731495433
def residue (f : Nat) : Nat := if f == 2 then 2057 else if f == 13 then 83 else if f == 87 then 3 else 2
def Dall : Nat := factors.foldl (fun x (p,e) => pmul x (ppow p e)) 1
def M : Nat := pmul Dall Dall

def pairs : List (Nat × Nat) :=
  let S := span B
  S.flatMap fun b => (S.filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)

def pairCheck (b c : Nat) : Bool :=
  let u := comp b 0; let v := comp b 1
  let w := comp c 0; let z := comp c 1
  let d := pmul u z ^^^ pmul v w
  let h := max (ideg b) (ideg c)-3
  d != 0 && prem Dall d == 0 && h >= 0 &&
    h+2*max (ideg v) (ideg z)-2*ideg d+1 <= L &&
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
     rank cols == h.toNat+1)

def pairCertificate : Bool :=
  (span B).eraseDups.length == 32 && pairs.length == 155 &&
  pairs.all (fun (b,c) => pairCheck b c)

def residueCertificate : Bool := factors.all (fun (f,e) =>
  irr f && e>0 && pgcd (residue f) f == 1 &&
  prem R (ppow f (2*e)) == prem (residue f) (ppow f (2*e)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_ranks : pairCertificate = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem conductor_and_residue :
    factors.length = 35 ∧ (factors.map Prod.fst).eraseDups.length = 35 ∧
    residueCertificate = true ∧ pdeg Dall = 222 ∧ pdeg M = 444 ∧
    pgcd R M = 1 ∧ pdeg R < pdeg M := by native_decide

-- Exact rational Fourier-norm numerator/denominator from the separate
-- exhaustive Walsh checker; the arithmetic inequality itself is kernel-only.
def numerator : Nat := 359484225456181434084845695950342205512632960014619496050639071346688
def denominator : Nat := 24942527983796375
set_option maxRecDepth 100000 in
theorem prime_bound :
    (2*denominator+454*(numerator-denominator))^2 < 2^365*denominator^2 := by decide
set_option maxRecDepth 100000 in
theorem predecessor_bound_fails :
    (2*denominator+454*(numerator-denominator))^2 >= 2^363*denominator^2 := by decide

#print axioms finite_ranks
#print axioms conductor_and_residue
#print axioms prime_bound
#print axioms predecessor_bound_fails
end HayesLowConductor39
