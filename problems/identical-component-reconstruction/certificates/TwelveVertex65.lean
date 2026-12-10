import Std

/- Exact finite certificate for a twin-free vertex-transitive graph with rn=4
   and drn=3. No native_decide, external graph isomorphism, or hash. -/
namespace TwelveVertex65
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 2048

def V : List Nat := List.range 12

def rows : Array Nat := #[1158,2121,537,294,2148,1176,402,609,1608,2436,2337,1554]
def H (u v : Nat) : Bool := rows[u]!.testBit v

def F (s u v : Nat) : Bool :=
  if u == 11 then (v != 11 && s.testBit v)
  else if v == 11 then s.testBit u else H u v

def nibble : Array Nat := #[0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4]
def pop12 (m : Nat) : Nat := nibble[m%16]! + nibble[(m/16)%16]! + nibble[(m/256)%16]!
def rowF (s u : Nat) : Nat := if u == 11 then s else rows[u]! % 2048 + (if s.testBit u then 2048 else 0)
def degree (A : Nat → Nat → Bool) (u : Nat) : Nat := V.countP (A u)
def dF (s u : Nat) : Nat := pop12 (rowF s u)
def afterDegree (s y v : Nat) : Nat := dF s v - (F s v y).toNat

def possible (s y : Nat) : Bool :=
  dF s y == dF s 11 && V.all (fun v => v == y || afterDegree s y v == 3 || afterDegree s y v == 4)

def common (A : Nat → Nat → Bool) (u v : Nat) : Nat := V.countP (fun w => A u w && A v w)
def hist (l : List Nat) : List Nat := (List.range 5).map (fun c => l.count c)
def profile (A : Nat → Nat → Bool) (u : Nat) : List Nat :=
  hist ((V.filter (· != u)).map (common A u))
def triFree (A : Nat → Nat → Bool) (u : Nat) : Bool := V.all (fun v => !A u v || common A u v == 0)

def restore (s y u v : Nat) : Bool :=
  if u == y then v != y && afterDegree s y v == 3
  else if v == y then afterDegree s y u == 3
  else F s u v

def profileOK (s y : Nat) : Bool :=
  let A := restore s y
  V.all (fun u => degree A u == 4 && triFree A u && profile A u == profile H 0)

def eligible (s : Nat) : List Nat := V.filter (possible s)
def possibleBound (s : Nat) : Nat := if dF s 11 == 4 then 2 else 3
def relevant (s : Nat) : Bool := s != 1554 && 3 ≤ dF s 11 && dF s 11 ≤ 5
def hard (s : Nat) : Bool := relevant s && (eligible s).length > possibleBound s

def hardMasks : List Nat := [54,531,534,538,562,579,594,624,658,774,786,1043,1046,1050,1074,1106,1170,1298,1314,1539,1542,1546,1553,1556,1560,1569,1570,1584,1602,1616,1666,1680,1794,1808]
def hardCheck (s : Nat) : Bool := ((eligible s).filter (profileOK s)).length ≤ possibleBound s

theorem hard_upper : hardMasks.all hardCheck = true := by decide
#print axioms hard_upper

def simple (A : Nat → Nat → Bool) : Bool := V.all fun u => !A u u && V.all (fun v => A u v == A v u)

def twinFree (A : Nat → Nat → Bool) : Bool := V.all fun u => V.all fun v => u == v ||
  V.any fun w => w != u && w != v && A u w != A v w

def translations : List (List Nat) :=
  [[0,1,2,3,4,5,6,7,8,9,10,11], [1,0,11,10,9,8,7,6,5,4,3,2],
   [2,3,4,5,6,7,8,9,10,11,0,1], [3,2,1,0,11,10,9,8,7,6,5,4],
   [4,5,6,7,8,9,10,11,0,1,2,3], [5,4,3,2,1,0,11,10,9,8,7,6],
   [6,7,8,9,10,11,0,1,2,3,4,5], [7,6,5,4,3,2,1,0,11,10,9,8],
   [8,9,10,11,0,1,2,3,4,5,6,7], [9,8,7,6,5,4,3,2,1,0,11,10],
   [10,11,0,1,2,3,4,5,6,7,8,9], [11,10,9,8,7,6,5,4,3,2,1,0]]

def permutation (p : List Nat) : Bool := p.length == 12 && V.all (fun u => p.count u == 1)

def iso (A B : Nat → Nat → Bool) (p : List Nat) : Bool := permutation p &&
  V.all (fun u => V.all fun v => A u v == B p[u]! p[v]!)

def cardIso (A B : Nat → Nat → Bool) (x : Nat) (p : List Nat) : Bool := permutation p &&
  V.all (fun u => V.all fun v => u == x || v == x || A u v == B p[u]! p[v]!)

def connected (A : Nat → Nat → Bool) : Bool :=
  let spread := fun (l : List Nat) => V.filter (fun v => l.contains v || l.any (A v))
  (((List.range 12).foldl (fun l _ => spread l) [0]).length == 12)

theorem target_structure : simple H && (V.all (fun v => degree H v == 4)) &&
    twinFree H && connected H && connected (fun u v => u != v && !H u v) &&
    (V.all (fun u => triFree H u && profile H u == profile H 0)) = true := by decide

theorem transitive_cert : (translations.all (iso H H) && (translations.map (fun p => p[0]!) == V)) = true := by decide

def p4 : List Nat := [0,2,1,3,11,5,9,7,8,6,10,4]
def p10 : List Nat := [0,1,7,6,9,8,11,10,4,5,2,3]

theorem ordinary_witness : simple (F 546) && degree (F 546) 11 == 3 &&
    degree (F 546) 5 == 5 && cardIso (F 546) H 4 p4 &&
    cardIso (F 546) H 10 p10 && cardIso (F 546) H 11 V = true := by decide

theorem degree_witness : simple (F 562) && degree (F 562) 11 == 4 &&
    degree (F 562) 4 == 4 && degree (F 562) 5 == 5 &&
    cardIso (F 562) H 4 p4 && cardIso (F 562) H 11 V = true := by decide

#print axioms target_structure
#print axioms transitive_cert
#print axioms ordinary_witness
#print axioms degree_witness
end TwelveVertex65
