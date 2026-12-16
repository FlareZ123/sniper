import Std

namespace InputPlane92

/-- The nonzero points of the Fano plane are 1,...,7, with xor addition. -/
def points : List Nat := (List.range 8).drop 1

def lines : List (List Nat) :=
  points.flatMap fun p => (points.filter fun q => p < q && q < Nat.xor p q).map fun q => [p,q,Nat.xor p q]

def selected (m : Nat) (p : Nat) : Bool := m.testBit (p-1)

def fanoCondition (m : Nat) : Bool :=
  (points.filter (selected m)).length < 5 || lines.any (fun l => l.all (selected m))

theorem five_contains_line : ((List.range 128).all fanoCondition) = true := by decide

/-- Incidence threshold for nine points in the projective 3-space. -/
theorem nine_threshold : 15 * 4 < 7 * 9 := by decide

/-- Packed-column evaluation in 4-dimensional binary output. -/
def eval (t p : Nat) : Nat :=
  (List.range 4).foldl (fun x j => if p.testBit j then Nat.xor x ((t >>> (4*j)) &&& 15) else x) 0

def span (bs : List Nat) : List Nat :=
  bs.foldl (fun s b => s ++ s.map (Nat.xor b)) [0]

def image (t : Nat) : List Nat := ((List.range 8).map (eval t)).eraseDups

def forbidden (d t : Nat) : List Nat :=
  let e := image t
  (e.flatMap fun x => e.map fun y => Nat.xor x (eval d y)).eraseDups

def liftOK (d t l : Nat) : Bool :=
  let n := (image t).length
  n == 8 || (n == 4 && !(forbidden d t).contains l)

def witnessOK (d : Nat) (tb lb : List Nat) : Bool :=
  let ts := span tb
  let ls := span lb
  ts.eraseDups.length == 16 && (ts.filter fun t => (image t).length == 4).length == 12 &&
  ((ts.zip ls).drop 1).all (fun (t,l) => liftOK d t l)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem jordan_witness : witnessOK 22594 [33,132,1539,2831] [8,10,1,5] = true := by decide

#print axioms five_contains_line
#print axioms nine_threshold
#print axioms jordan_witness

end InputPlane92
