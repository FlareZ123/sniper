import Lean

namespace ZeroSingleton4

abbrev Row := List Nat × Nat × Nat × List Nat × List Nat
-- (marked E, the two exceptional types, marked extra type(s), interior extras Q)
def e0 : List Nat := [4,5,6,8]
def e1 : List Nat := [4,5,8,10]
def e2 : List Nat := [4,5,8,12]
def e3 : List Nat := [4,5,8,14]

def rows : List Row := [
 (e0,4,5,[],[7,9,12,13,14]),
 (e0,4,6,[],[7,10,12,13,14]),
 (e0,4,8,[],[7,9,10,13,14]),
 (e0,5,6,[],[7,11,12,13,14]),
 (e0,5,8,[],[7,9,11,12,14]),
 (e0,6,8,[],[7,10,11,12,13]),
 (e1,4,5,[],[9,12,13,14,15]),
 (e1,4,8,[],[6,9,13,14,15]),
 (e1,4,10,[],[6,11,12,13,15]),
 (e1,5,8,[],[7,9,12,14,15]),
 (e1,5,10,[],[7,11,12,13,14]),
 (e1,8,10,[],[6,12,13,14,15]),
 (e2,4,5,[4],[6,7,9,13]),
 (e2,4,8,[8],[6,9,11,15]),
 (e2,4,12,[12],[6,11,13,15]),
 (e2,5,8,[8],[6,9,11,14]),
 (e2,5,12,[12],[6,10,13,15]),
 (e2,8,12,[12],[6,10,11,13]),
 (e3,4,5,[5],[6,7,10,12]),
 (e3,4,8,[],[6,9,10,11,13]),
 (e3,4,14,[],[6,11,12,13,15]),
 (e3,5,8,[],[6,9,10,11,12]),
 (e3,5,14,[],[6,10,12,13,15]),
 (e3,8,14,[],[6,10,11,12,13])]

def hit (w g : Nat) : Bool := ((List.range 4).countP (fun i => w.testBit i && g.testBit i)) % 2 == 1

def common (r : Row) : List Nat := r.1.filter (fun g => g != r.2.1 && g != r.2.2.1)

def shift (r : Row) (g : Nat) : Int := if (common r).contains g then -1 else if (r.2.2.2.1 ++ r.2.2.2.2).contains g then 1 else 0

def gap (r : Row) (w : Nat) : Int := ((List.range 12).map (fun i => if hit w (i+4) then 1 - 2*shift r (i+4) else 0)).sum

def check (r : Row) : Bool :=
  let (e,a,b,p,q) := r
  e.length == 4 && a < b && e.contains a && e.contains b &&
  (common r).length == 2 && p.Nodup && q.Nodup &&
  p.all (fun g => g == a || g == b) &&
  q.all (fun g => 4 <= g && g <= 15 && !(e.contains g)) &&
  ((List.range 12).map (fun i => shift r (i+4))).sum == 3 &&
  (List.range 16).all (fun w => 0 <= gap r w && (gap r w != 0 || (common r).all (fun g => !(hit w g))))

def expectedKeys : List (List Nat × Nat × Nat) :=
  [e0,e1,e2,e3].flatMap (fun e => e.flatMap (fun a => (e.filter (fun b => a < b)).map (fun b => (e,a,b))))
def actualKeys : List (List Nat × Nat × Nat) := rows.map (fun r => (r.1,r.2.1,r.2.2.1))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem coverage : actualKeys = expectedKeys := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_profiles : rows.all check = true := by decide
#print axioms coverage
#print axioms all_profiles
end ZeroSingleton4
