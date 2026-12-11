import Std
namespace QuaternaryHeightFive55
abbrev Vec := Array Nat

def mul4 (a b : Nat) : Nat :=
  let t := (if b % 2 = 1 then a else 0) ^^^ (if b / 2 = 1 then 2*a else 0)
  if t >= 4 then t ^^^ 7 else t

def inv4 (a : Nat) : Nat := if a = 1 then 1 else if a = 2 then 3 else if a = 3 then 2 else 0

def digits (x d : Nat) : Vec := (List.range d).toArray.map (fun i => (x / 4^i)%4)
def add (a b : Vec) : Vec := a.zipWith (· ^^^ ·) b
def scale (c : Nat) (a : Vec) : Vec := a.map (mul4 c)
def p : Vec := #[1,3,1,2,0,0,2,2,1,0,2,1]
def bases : Array Vec := #[digits 1 11, digits 1176 11, digits 4640 11, digits 17084 11]
def reduction (a b : Vec) : Vec := Id.run do
  let mut w := a
  let d := b.size-1
  for i in (List.range (a.size-d)).reverse do
    let c := w[i+d]!
    for j in [:b.size] do
      w := w.set! (i+j) (w[i+j]! ^^^ mul4 c b[j]!)
  return w.extract 0 d

def irred : Bool := (List.range 5).all (fun k =>
  let d := k+1
  (List.range (4^d)).all (fun n => (reduction p ((digits n d).push 1)).any (· != 0)))

def shifted (a : Vec) : Vec := reduction (#[0] ++ a) p

def powers (a : Vec) : List Vec := (List.range 5).map (fun i => Nat.rec a (fun _ x => shifted x) i)
def linear (c : Nat) : Vec := (List.range 4).foldl (fun w i => add w (scale ((c/4^i)%4) bases[i]!)) (digits 0 11)
def planeReps : List (Nat × Nat) := (List.range 4).flatMap (fun i =>
  (List.range (4-i-1)).flatMap (fun j0 =>
    let j := j0+i+1
    (List.range (4^i)).flatMap (fun a =>
      (List.range (4^j)).filterMap (fun b => if (b/4^i)%4 == 0 then some (4^i+a,4^j+b) else none))))

def rank (rows : List Vec) : Nat := Id.run do
  let mut rs := rows
  let mut count := 0
  for i in [:11] do
    match rs.find? (fun v => v[i]! != 0) with
    | none => pure ()
    | some row =>
      let piv := scale (inv4 row[i]!) row
      rs := (rs.erase row).map (fun v => add v (scale v[i]! piv))
      count := count+1
  return count

def allRanks : Bool := planeReps.all (fun (a,b) => rank (powers (linear a) ++ powers (linear b)) == 10)
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem planeCount : planeReps.length = 357 := by decide
theorem bRank : rank bases.toList = 4 := by native_decide
theorem irredCheck : irred = true := by native_decide
theorem compatibilityCheck : allRanks = true := by native_decide
#print axioms planeCount
#print axioms bRank
#print axioms irredCheck
#print axioms compatibilityCheck
end QuaternaryHeightFive55
