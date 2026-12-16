import Std

namespace FirstOddHeightFour39

def pdeg (a : Nat) : Nat := a.log2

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

def goodPair (n a b : Nat) : Bool :=
  a == 0 || b == 0 || a == b || n + pdeg (pgcd a b) <= max (pdeg a) (pdeg b)

def good (n : Nat) (bs : List Nat) : Bool :=
  let v := span bs
  v.all (fun a => v.all (goodPair n a))

def graph (f h : Nat) : List Nat := [1,f,(f <<< 1) ^^^ 4,(f <<< 2) ^^^ h]

def baseCases : List (Nat × List Nat) :=
  [(5,[1,32,86,146]),(6,graph 98 20),(7,graph 158 26),(8,graph 418 20),
   (9,graph 706 6),(10,graph 1546 6),(11,graph 2618 6),(12,graph 4698 6),
   (13,graph 8482 6),(14,graph 16842 6),(15,graph 33138 6),(16,graph 65538 6),
   (17,graph 131122 6),(18,graph 262458 6),(19,graph 524794 6),(20,graph 1048698 6),
   (21,graph 2097578 6)]


def moduli : List Nat := [3865,11403,42281,231809,1024709,2662311,15868637,46970471,135599023,872976297,2659509559,15178345381,46673877299,265555747257,637836148503,2455179248939,17341483987881,70004114063493,188371599355609,1049203344820949,3345809843472185,10337160921432151,71921902368414293,186920808878186027,975238414318731013,2630149512130006257,17379618292509734317,50748087851429275597,216819194145596793873,1034391729701969907185,4671647203302693706373,14956518039861220303497,70985846634181790869733,196627233779829656620963,623456188257395671276553,4333424568465304271305361,15511205119917647202661521,61174939603001360021455277,307695397474196471476972541,948599647912535985712009469,4370829530701344870828721685,13836982322652287896226385407,73305626252185452040280272561,252088912039332307017907258185,966349326487468264503827514905,4647115656489112578297206249925,10797157497843559913392388554459,79873977220176609927055385984081,257286607165369677695199288869049,734283542212641585355187722836531,4809849967636351442511445572174209,10428760834730867351856478332004401,51806786205984349529925687033555287,247590860605468041185742168442473573,847326104409310159763304445706734875,4459688832636825048144961129644872905]

def bases (n : Nat) : List Nat :=
  match baseCases.find? (fun p => p.1 == n) with
  | some p => p.2
  | none => graph (706 ^^^ (7017352 <<< (n-22))) 6

def irreducibleFuel (p : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | k+1, f => let z := prem (pmul f f) p
      pgcd (z ^^^ 2) p == 1 && irreducibleFuel p k z

def irr (p : Nat) : Bool := irreducibleFuel p (pdeg p / 2) 2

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

def ab (n p b : Nat) : List Nat := (List.range n).map (fun i => prem (b <<< i) p)
def fieldCheck (n p : Nat) : Bool :=
  let bs := bases n
  let v := span bs
  pdeg p == 2*n+1 && irr p && v.eraseDups.length == 16 &&
  v.all (fun b => v.all (fun c => b==0 || c==0 || b==c || rank (ab n p b ++ ab n p c) == 2*n))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem first_odd : moduli.length = 56 ∧ (moduli.zipIdx 5).all (fun (p,n) => fieldCheck n p) = true := by native_decide

#print axioms first_odd
end FirstOddHeightFour39
