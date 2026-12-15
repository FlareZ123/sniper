import Std

/- Exact finite certificates for forbidden exterior paths.  The integer
   inequalities below certify the arithmetic portion of the analytic
   all-order discharging proof, not the graph-to-charge implications. -/
namespace SingleFivePrivate61

abbrev Edge := Nat × Nat
abbrev Triple := Nat × Nat × Nat
abbrev Cert := Triple × Nat × List Nat

def anchor : List Edge := [(0,2),(0,3),(1,2),(1,3),(2,4),(3,4),(0,5),(5,6),(1,6)]

def edge (es : List Edge) (u v : Nat) : Bool :=
  es.any (fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u))

def pathEdges : List Nat → List Edge
  | u :: v :: vs => (u,v) :: pathEdges (v::vs)
  | _ => []

def simple (es : List Edge) (p : List Nat) : Bool :=
  p.Nodup && (pathEdges p).all (fun e => edge es e.1 e.2)

def extended (i j k : Nat) : List Edge :=
  anchor ++ pathEdges ([i] ++ (List.range (k-1)).map (·+7) ++ [j])

def verify (c : Cert) : Bool :=
  let ((i,j,k), kind, p) := c
  let es := extended i j k
  simple es p &&
    match kind with
    | 0 => p == [0,1]
    | 1 => p.length == 3 && p.head? == some 0 && p.getLast? == some 1 &&
           p[1]? != some 2 && p[1]? != some 3
    | 2 => p.length == 4 && p.head? == some 0 && p.getLast? == some 1 &&
           p != [0,5,6,1]
    | 3 => p.length == 5 && p.head? == some 1 && p.getLast? == some 5
    | 4 => p.length == 5 && p.head? == some 0 && p.getLast? == some 6
    | 5 => p.length == 6 && edge es (p.headD 0) (p.getLastD 0)
    | _ => false

def allowed : List Triple := [(0, 1, 5), (0, 2, 1), (0, 2, 4), (0, 3, 1), (0, 3, 4), (0, 4, 3), (0, 4, 5), (0, 5, 1), (0, 5, 4), (0, 6, 5), (1, 2, 1), (1, 2, 4), (1, 3, 1), (1, 3, 4), (1, 4, 3), (1, 4, 5), (1, 5, 5), (1, 6, 1), (1, 6, 4), (2, 3, 2), (2, 3, 3), (2, 3, 5), (2, 4, 1), (2, 4, 2), (2, 4, 4), (2, 5, 5), (2, 6, 5), (3, 4, 1), (3, 4, 2), (3, 4, 4), (3, 5, 5), (3, 6, 5), (4, 5, 4), (4, 5, 5), (4, 6, 4), (4, 6, 5), (5, 6, 1), (5, 6, 4)]

def forbidden : List Cert := [
  ((0, 1, 1), 0, [0, 1]),
  ((0, 1, 2), 1, [0, 7, 1]),
  ((0, 1, 3), 2, [0, 7, 8, 1]),
  ((0, 1, 4), 5, [0, 7, 8, 9, 1, 2]),
  ((0, 2, 2), 2, [0, 7, 2, 1]),
  ((0, 2, 3), 5, [0, 7, 8, 2, 1, 3]),
  ((0, 2, 5), 5, [0, 7, 8, 9, 10, 2]),
  ((0, 3, 2), 2, [0, 7, 3, 1]),
  ((0, 3, 3), 5, [0, 7, 8, 3, 1, 2]),
  ((0, 3, 5), 5, [0, 7, 8, 9, 10, 3]),
  ((0, 4, 1), 2, [0, 4, 2, 1]),
  ((0, 4, 2), 5, [0, 7, 4, 3, 1, 2]),
  ((0, 4, 4), 5, [0, 7, 8, 9, 4, 2]),
  ((0, 5, 2), 3, [1, 2, 0, 7, 5]),
  ((0, 5, 3), 4, [0, 7, 8, 5, 6]),
  ((0, 5, 5), 5, [0, 7, 8, 9, 10, 5]),
  ((0, 6, 1), 1, [0, 6, 1]),
  ((0, 6, 2), 2, [0, 7, 6, 1]),
  ((0, 6, 3), 5, [0, 7, 8, 6, 1, 2]),
  ((0, 6, 4), 4, [0, 7, 8, 9, 6]),
  ((1, 2, 2), 2, [0, 2, 7, 1]),
  ((1, 2, 3), 5, [0, 3, 1, 7, 8, 2]),
  ((1, 2, 5), 5, [1, 7, 8, 9, 10, 2]),
  ((1, 3, 2), 2, [0, 3, 7, 1]),
  ((1, 3, 3), 5, [0, 3, 8, 7, 1, 2]),
  ((1, 3, 5), 5, [1, 7, 8, 9, 10, 3]),
  ((1, 4, 1), 2, [0, 2, 4, 1]),
  ((1, 4, 2), 5, [0, 3, 1, 7, 4, 2]),
  ((1, 4, 4), 5, [1, 7, 8, 9, 4, 2]),
  ((1, 5, 1), 1, [0, 5, 1]),
  ((1, 5, 2), 2, [0, 5, 7, 1]),
  ((1, 5, 3), 5, [0, 5, 8, 7, 1, 2]),
  ((1, 5, 4), 3, [1, 7, 8, 9, 5]),
  ((1, 6, 2), 4, [0, 2, 1, 7, 6]),
  ((1, 6, 3), 3, [1, 7, 8, 6, 5]),
  ((1, 6, 5), 5, [1, 7, 8, 9, 10, 6]),
  ((2, 3, 1), 2, [0, 2, 3, 1]),
  ((2, 3, 4), 5, [0, 3, 9, 8, 7, 2]),
  ((2, 4, 3), 5, [0, 3, 4, 8, 7, 2]),
  ((2, 4, 5), 5, [2, 7, 8, 9, 10, 4]),
  ((2, 5, 1), 2, [0, 5, 2, 1]),
  ((2, 5, 2), 4, [0, 2, 7, 5, 6]),
  ((2, 5, 3), 3, [1, 2, 7, 8, 5]),
  ((2, 5, 4), 5, [0, 5, 9, 8, 7, 2]),
  ((2, 6, 1), 2, [0, 2, 6, 1]),
  ((2, 6, 2), 3, [1, 2, 7, 6, 5]),
  ((2, 6, 3), 4, [0, 2, 7, 8, 6]),
  ((2, 6, 4), 5, [1, 6, 9, 8, 7, 2]),
  ((3, 4, 3), 5, [0, 3, 7, 8, 4, 2]),
  ((3, 4, 5), 5, [3, 7, 8, 9, 10, 4]),
  ((3, 5, 1), 2, [0, 5, 3, 1]),
  ((3, 5, 2), 4, [0, 3, 7, 5, 6]),
  ((3, 5, 3), 3, [1, 3, 7, 8, 5]),
  ((3, 5, 4), 5, [0, 5, 9, 8, 7, 3]),
  ((3, 6, 1), 2, [0, 3, 6, 1]),
  ((3, 6, 2), 3, [1, 3, 7, 6, 5]),
  ((3, 6, 3), 4, [0, 3, 7, 8, 6]),
  ((3, 6, 4), 5, [1, 6, 9, 8, 7, 3]),
  ((4, 5, 1), 4, [0, 2, 4, 5, 6]),
  ((4, 5, 2), 3, [1, 2, 4, 7, 5]),
  ((4, 5, 3), 5, [0, 5, 8, 7, 4, 2]),
  ((4, 6, 1), 3, [1, 2, 4, 6, 5]),
  ((4, 6, 2), 4, [0, 2, 4, 7, 6]),
  ((4, 6, 3), 5, [1, 6, 8, 7, 4, 2]),
  ((5, 6, 2), 5, [0, 5, 7, 6, 1, 2]),
  ((5, 6, 3), 3, [1, 6, 8, 7, 5]),
  ((5, 6, 5), 5, [5, 7, 8, 9, 10, 6])]

def domain : List Triple := (List.range 7).flatMap (fun i =>
  (List.range 7).flatMap (fun j => if i < j then
    (List.range 5).map (fun k => (i,j,k+1)) else []))

theorem exactCoverage : domain.length = 105 ∧
    forbidden.length + allowed.length = domain.length ∧
    (domain.all (fun t => allowed.contains t != (forbidden.any (fun c => c.1 == t)))) = true := by decide

theorem everyForbiddenWitness : forbidden.all verify = true := by decide

/- Twice the charge, allowing a third port and mixed B labels. -/
theorem activeBDonor (a b c l : Int) (ha : 1 <= a) (_hb : 0 <= b)
    (_hc : 0 <= c) (hd : 3 <= a+b+c) (hl : l <= 1)
    (hs : a = 1 → l = 0) :
    0 <= 4*a - 2*l + 3*b + 4*c - 8 - b - 2*c := by
  by_cases h : a = 1
  · have := hs h; omega
  · omega

theorem activeTwoXportsStrict (a b c l : Int) (ha : 2+l <= a)
    (_hb : 0 <= b) (_hc : 0 <= c) (hd : 3 <= a+b+c) :
    2 <= 4*a - 2*l + 3*b + 4*c - 8 - b - 2*c := by omega

theorem inactiveBDonor (a b c l : Int) (ha : 1 <= a) (_hb : 0 <= b)
    (hc : 0 <= c) (hd : 3 <= a+b+c) (hl : l <= 1)
    (hex : a+b+c = 3 → a = 1 → l = 1 → c = 0 → False) :
    0 <= 4*a - 2*l + 3*b + 4*c - 8 - b := by
  by_cases hn : 0 <= 4*a - 2*l + 3*b + 4*c - 8 - b
  · exact hn
  · exfalso
    apply hex <;> omega

theorem inactiveZeroTypes (a b l k : Int) (ha : 1 <= a) (hb : 0 <= b)
    (hd : 3 <= a+b) (hl0 : 0 <= l) (hl1 : l <= 1)
    (hk0 : 0 <= k) (hk1 : k <= b)
    (hz : 4*a - 2*l + 3*b - 8 - k = 0) :
    (a=1 ∧ b=2 ∧ l=0 ∧ k=2) ∨ (a=2 ∧ b=1 ∧ l=1 ∧ k=1) ∨
    (a=1 ∧ b=3 ∧ l=1 ∧ k=3) ∨ (a=1 ∧ b=2 ∧ l=1 ∧ k=0) := by
  have ha2 : a=1 ∨ a=2 := by omega
  have hb3 : b=1 ∨ b=2 ∨ b=3 := by omega
  have hl2 : l=0 ∨ l=1 := by omega
  rcases ha2 with ha2 | ha2 <;> rcases hb3 with hb3 | hb3 | hb3 <;>
    rcases hl2 with hl2 | hl2 <;> omega

theorem singletonAAMargin (e aa ordinary pay : Int)
    (haa : 1 <= aa) (hq : pay <= 2*(e-aa)) :
    ordinary <= 2*e - 2 + ordinary - pay := by omega

theorem singletonNoAA (e weak exc : Int) (he : 2 <= e)
    (hw : weak <= e) (hx : exc <= 1)
    (ht : e=2 → weak=2 → exc=1 → False) :
    0 <= 2*e - 2 - weak - exc := by
  by_cases h : 0 <= 2*e - 2 - weak - exc
  · exact h
  · exfalso; apply ht <;> omega

theorem multiMargin (p e l pay : Int) (hp : 2 <= p) (hl : l <= 1)
    (hq : pay <= 2*e) : 2 <= 6*p - 8 - 2*l + 2*e - pay := by omega

theorem multiRLeafMargin (p e l pay : Int) (hp : 2 <= p)
    (hd : 3 <= p+e) (_he : 0 <= e) (hl : l=0 ∨ l=1)
    (hq : pay <= 2*e) (hLeaf : l=1 → pay=0) :
    4 <= 6*p - 8 - 2*l + 2*e - pay := by
  rcases hl with h | h
  · omega
  · have := hLeaf h; omega

theorem finalDefect (D ext leaf : Int) (hD : D=1-leaf+ext)
    (hl : leaf=0 ∨ leaf=1) (he : 0 <= ext)
    (h0 : leaf=0 → ext ≠ 0) (h1 : leaf=1 → 2 <= ext) : D >= 2 := by
  rcases hl with h | h
  · have := h0 h; omega
  · have := h1 h; omega

end SingleFivePrivate61
#print axioms SingleFivePrivate61.exactCoverage
#print axioms SingleFivePrivate61.everyForbiddenWitness
#print axioms SingleFivePrivate61.activeBDonor
#print axioms SingleFivePrivate61.activeTwoXportsStrict
#print axioms SingleFivePrivate61.inactiveBDonor
#print axioms SingleFivePrivate61.inactiveZeroTypes
#print axioms SingleFivePrivate61.singletonAAMargin
#print axioms SingleFivePrivate61.singletonNoAA
#print axioms SingleFivePrivate61.multiMargin
#print axioms SingleFivePrivate61.multiRLeafMargin
#print axioms SingleFivePrivate61.finalDefect

