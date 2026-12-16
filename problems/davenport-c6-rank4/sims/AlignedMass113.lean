import Std
namespace AlignedMass113

def pop (x : Nat) : Nat := ((List.range 8).filter (fun i => x.testBit i)).length
def hit (w g : Nat) : Bool := pop (w &&& g) % 2 == 1
def paritySign (x : Nat) : Int := if pop x % 2 == 0 then 1 else -1
def gapI (E Q : List Nat) (w : Nat) : Int :=
  let U := (List.range 16).filter (fun g => 4 <= g && !E.contains g)
  Int.ofNat ((U.filter (hit w)).length) - 2 * Int.ofNat ((Q.filter (hit w)).length)
def restriction (E : List Nat) (w : Nat) : Nat :=
  ((E.zipIdx).map (fun (g,i) => if hit w g then 2^i else 0)).sum
def mask8 (E : List Nat) (w : Nat) : Nat :=
  let r := restriction E w
  (if r.testBit 0 then 7 else 0) + (if r.testBit 1 then 56 else 0) +
  (if r.testBit 2 then 64 else 0) + (if r.testBit 3 then 128 else 0)
def modes (E : List Nat) : List Nat :=
  (List.range 256).filter (fun j => pop j % 2 == 0 &&
    (List.range 16).any (fun w => gapI E [6,7] w + Int.ofNat (pop (j ^^^ mask8 E w)) <= 2))
def sumWeight (z : Nat) : Int :=
  (([3,3,1,-1,-1,-1,2,2] : List Int).zipIdx |>.map (fun (a,i) => if z.testBit i then a else 0)).sum

def certRow : List (Nat × Int) := [(124,1),(0,1),(1,-1),(64,1),(25,1),(66,-1),(36,-1),(65,-1),(24,-1),(68,1),(89,1),(90,1),(88,-1),(92,-1),(100,-1),(37,1),(60,1),(61,-1),(123,-1),(99,1)]
def certCross : List (Nat × Int) := [(127,1),(0,1),(31,1),(50,1),(11,1),(48,-1),(53,1),(2,-1),(35,-1),(10,-1),(29,-1),(72,-1),(58,1),(91,-1),(36,-1),(67,1),(96,1),(12,1),(89,1),(65,-1),(75,1),(100,-1),(38,1),(13,-1),(37,1),(76,1),(55,-1),(62,-1),(79,-1),(123,-1)]
def check (E : List Nat) (cert : List (Nat × Int)) : Bool :=
  (List.range 16).all (fun w => gapI E [6,7] w >= 0) &&
  (modes E).length == 77 &&
  cert.all (fun (z,_) => let x := sumWeight z - 4; z < 256 && x != 0 && x % 5 != 0 && x % 7 != 0 && -7 <= x && x <= 7) &&
  (modes E).all (fun j => (cert.map (fun (z,a) => a * paritySign (z &&& j))).sum == 0) &&
  (cert.map (fun (z,a) => if z == 0 || z == 255 then a else 0)).sum == 1

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem row_certificate : check [4,5,8,9] certRow = true := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem cross_certificate : check [4,8,5,9] certCross = true := by decide

def aligned : List Nat := [4,5,8,9]
def tieMasks : List Nat := (((List.range 16).filter (fun w => gapI aligned [6,7,14] w == 0)).map (restriction aligned)).eraseDups

theorem aligned_profile :
  (List.range 16).all (fun w => gapI aligned [6,7,14] w >= 0 && gapI aligned [6,7,14] w != 1) = true ∧
  (List.range 16).all (fun j => tieMasks.contains j == (pop j % 2 == 0)) = true := by decide

def mask6 (m : Nat) : Nat := (if m.testBit 0 then 7 else 0) + (if m.testBit 1 then 8 else 0) + (if m.testBit 2 then 16 else 0) + (if m.testBit 3 then 32 else 0)
def centers6 : List Nat := ((List.range 16).filter (fun j => pop j % 2 == 0)).map mask6

theorem unique_special_neighbor : centers6.all (fun m => (List.range 3).all (fun i =>
  (centers6.filter (fun t => pop (t ^^^ m ^^^ 2^i) <= 1)).length == 1)) = true := by decide

#print axioms row_certificate
#print axioms cross_certificate
#print axioms aligned_profile
#print axioms unique_special_neighbor
end AlignedMass113
