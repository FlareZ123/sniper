import Std

namespace SaturatedPencil83

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def nz : List Nat := (List.range 15).map (fun n => n+1)
def act (a h : Nat) : Nat :=
  (if h &&& 1 != 0 then a &&& 15 else 0) ^^^
  (if h &&& 2 != 0 then (a >>> 4) &&& 15 else 0) ^^^
  (if h &&& 4 != 0 then (a >>> 8) &&& 15 else 0) ^^^
  (if h &&& 8 != 0 then (a >>> 12) &&& 15 else 0)
def parity (n : Nat) : Nat :=
  ((n &&& 1) ^^^ ((n >>> 1) &&& 1) ^^^ ((n >>> 2) &&& 1) ^^^ ((n >>> 3) &&& 1))
def annih (d h v : Nat) : List Nat := nz.filter (fun l =>
  parity (l &&& h) == 0 && parity (l &&& v) == 0 &&
  parity (l &&& act d h) == 0 && parity (l &&& act d v) == 0)
def allowed (d h : Nat) : List Nat := nz.filter (fun v => v != h && !(annih d h v).isEmpty)
def candidates (d : Nat) : List Nat :=
  let aa := allowed d 1
  let bb := allowed d 2
  let cc := allowed d 4
  let dd := allowed d 8
  let as := nz.map (fun h => (h, allowed d h))
  (dd.flatMap fun w => cc.flatMap fun z => bb.flatMap fun y => aa.map fun x => x+16*y+256*z+4096*w).filter
    (fun a => as.all fun (h, vs) => vs.contains (act a h))

def check (d a h1 h2 l : Nat) : Bool :=
  annih d h1 (act a h1) == [l] && annih d h2 (act a h2) == [l] &&
  annih d (h1 ^^^ h2) (act a (h1 ^^^ h2)) == [l]

theorem candidates14402 : candidates 14402 = [6623,14402,16921,40446,48227,50744] := by decide
theorem candidates38978 : candidates 38978 = [7267,16924,32697,38978,50749,64408] := by decide
theorem candidates63554 : candidates 63554 = [16927,23963,31843,50750,55738,63554] := by decide
theorem candidates22594 : candidates 22594 = [12909,15357,16922,19706,22594,24370,46668,49116,50747,51419,56083,56419] := by decide
theorem candidates51250 : candidates 51250 = [19475,51250] := by decide

theorem extra22594 :
  check 22594 12909 2 4 1 = true ∧ check 22594 19706 3 5 15 = true ∧
  check 22594 24370 1 2 8 = true ∧ check 22594 46668 2 4 1 = true ∧
  check 22594 51419 3 5 15 = true ∧ check 22594 56083 1 2 8 = true := by decide

def witness (d f : Nat) : Bool := nz.all (fun h =>
  let v := act d h
  (annih d h v).any fun l => parity (l &&& act f h) == 1)

theorem witnessAll : witness 14402 6623 = true ∧ witness 38978 16924 = true ∧
  witness 63554 8696 = true ∧ witness 22594 5723 = true ∧ witness 51250 4698 = true := by decide

#print axioms candidates14402
#print axioms candidates38978
#print axioms candidates63554
#print axioms candidates22594
#print axioms candidates51250
#print axioms extra22594
#print axioms witnessAll

end SaturatedPencil83
