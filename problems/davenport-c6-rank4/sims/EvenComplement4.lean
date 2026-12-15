import Lean

namespace EvenComplement4

-- (E, exceptional A, exceptional B, marked +1, interior +1, reversal A, reversal B)
abbrev Row := List Nat × Nat × Nat × List Nat × List Nat × Bool × Bool

def e2 : List Nat := [4,5,8,12]
def e3 : List Nat := [4,5,8,14]

def oneZero : List Row := [
 (e2,4,5,[4],[6,7,9,13],true,false),
 (e2,8,5,[8],[6,9,11,14],true,false),
 (e2,12,5,[12],[6,10,13,15],true,false),
 (e3,8,4,[],[6,9,10,11,13],true,false),
 (e3,8,5,[],[6,9,10,11,12],true,false),
 (e3,14,4,[],[6,11,12,13,15],true,false),
 (e3,14,5,[],[6,10,12,13,15],true,false)]

def bothZero : List Row := [
 (e2,4,5,[4],[6,7,9,13],true,false),
 (e2,5,8,[8],[6,9,11,14],false,true),
 (e2,5,12,[12],[6,10,13,15],false,true),
 (e3,4,5,[5],[6,7,10,12],true,true),
 (e3,4,8,[],[6,9,10,11,13],false,true),
 (e3,4,14,[],[6,11,12,13,15],false,true),
 (e3,5,8,[],[6,9,10,11,12],false,true),
 (e3,5,14,[],[6,10,12,13,15],false,true)]

def hit (w g : Nat) : Bool := ((List.range 4).countP (fun i => w.testBit i && g.testBit i)) % 2 == 1

def check (r : Row) : Bool :=
  let (e,a,b,p,q,ra,rb) := r
  let c := e.filter (fun g => g != a && g != b)
  let shift (g : Nat) : Int := if c.contains g then -1 else if (p++q).contains g then 1 else 0
  let gap (w : Nat) : Int := ((List.range 12).map (fun i => if hit w (i+4) then 1-2*shift (i+4) else 0)).sum
  e.length == 4 && e.contains a && e.contains b && a != b && c.length == 2 &&
  p.Nodup && q.Nodup && p.all (fun g => g == a || g == b) &&
  q.all (fun g => 4 <= g && g <= 15 && !(e.contains g)) &&
  ((List.range 12).map (fun i => shift (i+4))).sum == 3 &&
  (List.range 16).all (fun w => 0 <= gap w && (gap w != 0 ||
    (c.all (fun g => !(hit w g)) &&
     !((xor (xor (p.contains a) (hit w a)) ra) && (xor (xor (p.contains b) (hit w b)) rb)))))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem one_zero_profiles : oneZero.length = 7 ∧ oneZero.all check = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem both_zero_profiles : bothZero.length = 8 ∧ bothZero.all check = true := by decide

#print axioms one_zero_profiles
#print axioms both_zero_profiles
end EvenComplement4
