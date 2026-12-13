import Std

namespace UniversalDominating33
set_option exponentiation.threshold 2048

-- A coordinate word is decoded by flipping the indicated zero-based bits.
def decode (start : Nat) (word : String) : List Nat :=
  word.toList.foldl (fun p c => (p.head! ^^^ (2^(c.toNat-48))) :: p) [start] |>.reverse

def roots : List Nat := [2,4]
def tips : List Nat := [264,291,294,303,312]
def preword : Nat → Nat → String
  | 0, 2 => "173267351720174167362751376417623714674527102761473267315726371"
  | 0, 4 => "273267403726371027304762374257614736274617304761472637641725471"
  | 1, 2 => "276327102745271647351741675247146720176417263764176057102763271"
  | 1, 4 => "176327102745271647623746172457416750674617263764176057102763271"
  | _, _ => ""
def postword : Nat → Nat → String
  | 0, 264 => "271467362750674617254764175067146736271027425761475427102751374"
  | 0, 291 => "273267201750672017362710275427351763271537201751374527614731573"
  | 0, 294 => "273267201724574167362764174527614762371027542714673627146754275"
  | 0, 303 => "273267201750672017362710275427326720175067362710274527641731572"
  | 0, 312 => "271467326754271467362710274257614762376417425746172637102751375"
  | 1, 264 => "274527153720174617362735172637614723673517403751376237416713573"
  | 1, 291 => "273627524713576057102716473627524720174617362764175317461726374"
  | 1, 294 => "273627513763274167135762372017326751372547326731572637164710276"
  | 1, 303 => "274167542763274167263715376417201764173267416735172637614723671"
  | 1, 312 => "274527326713576237614720176417326741673157263716472367304762376"
  | _, _ => ""
def route (f r t : Nat) : List Nat := decode r (preword f r ++ "8" ++ postword f t)

def neighbors (n x : Nat) : List Nat := (List.range n).map fun j => x ^^^ (2^j)
def mask (p : List Nat) : Nat := p.foldl (fun m x => m ||| (2^x)) 0
def adj (n x y : Nat) : Bool := (neighbors n x).contains y
def countNeighbors (n m x : Nat) : Nat := ((neighbors n x).filter fun y => m.testBit y).length
def dominates (n : Nat) (p : List Nat) : Bool :=
  let m := mask p
  (List.range (2^n)).all fun x => m.testBit x || (neighbors n x).any (fun y => m.testBit y)
def validPath (n r t : Nat) (p : List Nat) : Bool :=
  let m := mask p
  p.length == 128 && p.head? == some r && p.getLast? == some t &&
  p.all (fun x => x < 2^n) && p.eraseDups.length == p.length &&
  (p.zip (p.drop 1)).all (fun (x,y) => adj n x y) &&
  p.all (fun x => countNeighbors n m x == (if x == r || x == t then 1 else 2))
def validCycle (n : Nat) (p : List Nat) : Bool :=
  let m := mask p
  p.length >= 4 && p.all (fun x => x < 2^n) && p.eraseDups.length == p.length &&
  (p.zip (p.drop 1 ++ p.take 1)).all (fun (x,y) => adj n x y) &&
  p.all (fun x => countNeighbors n m x == 2)
def terminalExact (r t : Nat) (p : List Nat) : Bool :=
  (roots ++ tips).all fun z => p.contains z == (z == r || z == t)
def oppositeExact (r t s u : Nat) : Bool :=
  (mask (route 0 r t) &&& mask (route 1 s u)) ==
    ((if r == s then 2^r else 0) ||| (if t == u then 2^t else 0))

def smallCycle : Nat → List Nat
  | 2 => decode 0 "010"
  | 3 => decode 0 "02102"
  | 4 => decode 0 "0123012"
  | 5 => decode 0 "0432013043203"
  | 6 => decode 0 "0420532510451250130542041"
  | 7 => decode 0 "36214613516410236241623615362316432630415361431"
  | 8 => decode 128 "736271467135716471027362741672367153762371647326730471537614731"
  | 9 => decode 2 "1750674167362751376327102742571647236740371357623710271537254728172017614731574167254761475317614710271467135764175427146753172"
  | 10 => decode 2 "173267351720174167362751376417623714674527102761473267315726371827146736275067461725476417506714673627102742576147542710275137493753176147326731573047153763274167362715372637164710273517254728172367201750671467362714671027641742576147153746172547201723672"
  | _ => []

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def routeCheck (f r t : Nat) : Bool :=
  let p := route f r t
  validPath 9 r t p && dominates 9 p && terminalExact r t p

theorem route_0_2_264 : routeCheck 0 2 264 = true := by decide
theorem route_0_2_291 : routeCheck 0 2 291 = true := by decide
theorem route_0_2_294 : routeCheck 0 2 294 = true := by decide
theorem route_0_2_303 : routeCheck 0 2 303 = true := by decide
theorem route_0_2_312 : routeCheck 0 2 312 = true := by decide
theorem route_0_4_264 : routeCheck 0 4 264 = true := by decide
theorem route_0_4_291 : routeCheck 0 4 291 = true := by decide
theorem route_0_4_294 : routeCheck 0 4 294 = true := by decide
theorem route_0_4_303 : routeCheck 0 4 303 = true := by decide
theorem route_0_4_312 : routeCheck 0 4 312 = true := by decide
theorem route_1_2_264 : routeCheck 1 2 264 = true := by decide
theorem route_1_2_291 : routeCheck 1 2 291 = true := by decide
theorem route_1_2_294 : routeCheck 1 2 294 = true := by decide
theorem route_1_2_303 : routeCheck 1 2 303 = true := by decide
theorem route_1_2_312 : routeCheck 1 2 312 = true := by decide
theorem route_1_4_264 : routeCheck 1 4 264 = true := by decide
theorem route_1_4_291 : routeCheck 1 4 291 = true := by decide
theorem route_1_4_294 : routeCheck 1 4 294 = true := by decide
theorem route_1_4_303 : routeCheck 1 4 303 = true := by decide
theorem route_1_4_312 : routeCheck 1 4 312 = true := by decide

theorem allRoutes : ([0,1] : List Nat).all (fun f => roots.all (fun r => tips.all (fun t =>
  routeCheck f r t))) = true := by
  simp only [roots, tips, List.all_cons, List.all_nil, route_0_2_264, route_0_2_291, route_0_2_294, route_0_2_303, route_0_2_312, route_0_4_264, route_0_4_291, route_0_4_294, route_0_4_303, route_0_4_312, route_1_2_264, route_1_2_291, route_1_2_294, route_1_2_303, route_1_2_312, route_1_4_264, route_1_4_291, route_1_4_294, route_1_4_303, route_1_4_312, Bool.and_true]

def crossCheck (r t : Nat) : Bool := roots.all fun s => tips.all fun u => oppositeExact r t s u
theorem cross_2_264 : crossCheck 2 264 = true := by decide
theorem cross_2_291 : crossCheck 2 291 = true := by decide
theorem cross_2_294 : crossCheck 2 294 = true := by decide
theorem cross_2_303 : crossCheck 2 303 = true := by decide
theorem cross_2_312 : crossCheck 2 312 = true := by decide
theorem cross_4_264 : crossCheck 4 264 = true := by decide
theorem cross_4_291 : crossCheck 4 291 = true := by decide
theorem cross_4_294 : crossCheck 4 294 = true := by decide
theorem cross_4_303 : crossCheck 4 303 = true := by decide
theorem cross_4_312 : crossCheck 4 312 = true := by decide

theorem allIntersections : roots.all (fun r => tips.all (fun t => crossCheck r t)) = true := by
  simp only [roots, tips, List.all_cons, List.all_nil, cross_2_264, cross_2_291, cross_2_294, cross_2_303, cross_2_312, cross_4_264, cross_4_291, cross_4_294, cross_4_303, cross_4_312, Bool.and_true]

def smallCheck (n : Nat) : Bool := validCycle n (smallCycle n) && dominates n (smallCycle n)
theorem small_2 : smallCheck 2 = true := by decide
theorem small_3 : smallCheck 3 = true := by decide
theorem small_4 : smallCheck 4 = true := by decide
theorem small_5 : smallCheck 5 = true := by decide
theorem small_6 : smallCheck 6 = true := by decide
theorem small_7 : smallCheck 7 = true := by decide
theorem small_8 : smallCheck 8 = true := by decide
theorem small_9 : smallCheck 9 = true := by decide
theorem small_10 : smallCheck 10 = true := by decide

theorem allSmallCycles : ([2,3,4,5,6,7,8,9,10] : List Nat).all smallCheck = true := by
  simp only [List.all_cons, List.all_nil, small_2, small_3, small_4, small_5, small_6, small_7, small_8, small_9, small_10, Bool.and_true]

#print axioms allRoutes
#print axioms allIntersections
#print axioms allSmallCycles

end UniversalDominating33
