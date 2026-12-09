import Std

namespace AdditiveHeightFour39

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
def base : List Nat := [891,934,220,916]
def D : Nat := 1014528240
def L : Int := 11
def M : Nat := pmul D D
def conductorPair (b c : Nat) : Bool :=
  if b==0 || c==0 || b==c then true else
  let u := comp b 0; let v := comp b 1
  let w := comp c 0; let z := comp c 1
  let d := pmul u z ^^^ pmul v w
  let h := max (ideg b) (ideg c)-3
  d != 0 && prem D d == 0 &&
  (h < 0 || (h+2*max (ideg v) (ideg z)-2*ideg d+1 <= L &&
             h+2*max (ideg u) (ideg w)-2*ideg d <= L))
def conductorCheck : Bool :=
  let v := span base
  v.all (fun b => v.all (conductorPair b))
def factors : List (Nat × Nat) :=
  [(2,4),(3,5),(7,1),(11,1),(13,1),(19,1),(25,1),(31,1)]
def ppow (a e : Nat) : Nat :=
  (List.range e).foldl (fun x _ => pmul x a) 1
def phi : Nat :=
  factors.foldl (fun x (f,_) => x / 2^(pdeg f) * (2^(pdeg f)-1)) (2^(pdeg M))
def G : Nat := phi * 2^11
def missing : List (Nat × Nat) :=
  [(63,304005586665808038058895986806831646969),
   (65,2990618156899630046722631025323318278547),
   (68,233855224587737372183262643028854207099797),
   (69,737649012333513757799963530521152829466483)]
def graph (n : Nat) : List Nat :=
  let f := 706 ^^^ (7017352 <<< (n-22))
  [1,f,(f <<< 1) ^^^ 4,(f <<< 2) ^^^ 6]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_rank : fieldCheck 5 3865 2 base = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem conductor : conductorCheck = true := by decide
theorem factors_and_bound :
    factors.all (fun x => irr x.1) = true ∧
    factors.foldl (fun x (f,e) => pmul x (ppow f e)) 1 = D ∧
    pdeg M = 58 ∧ pgcd 3865 M = 1 ∧
    phi = 34093450395648000 ∧ G = 69823386410287104000 ∧
    (2+(G-1)*70)^2 < 2^145 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem missing_ranks : missing.all (fun (n,p) => fieldCheck n p 1 (graph n)) = true := by native_decide
theorem coverage :
    ((List.range 11).map (·+61)).filter
      (fun n => (List.range 56).all (fun i => (2*n+1)%(11+2*i) != 0))
    = missing.map Prod.fst := by decide
#print axioms base_rank
#print axioms conductor
#print axioms factors_and_bound
#print axioms missing_ranks
#print axioms coverage
end AdditiveHeightFour39
