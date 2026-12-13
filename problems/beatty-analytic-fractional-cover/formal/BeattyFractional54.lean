import Std

/-
Exact finite certificates for the degree-20 real-fibre obstruction.
The geometry and completeness of the enumeration are proved in the manuscript.
The independent standard-library Python checker also tests real-inertia paths.
-/
namespace BeattyFractional54

abbrev Vec := List Int
abbrev Mat := List Vec
abbrev Perm := List Nat

def ix5 : List Nat := List.range 5
def ix10 : List Nat := List.range 10
def ix20 : List Nat := List.range 20

def conv (c x : Vec) : Vec :=
  ix5.map fun i => (ix5.map fun j => c[(i+5-j)%5]! * x[j]!).sum

def proj (a b d : Vec) : Mat := ix10.map fun i => ix10.map fun j =>
  if i < 5 then
    if j < 5 then a[(i+10-j)%5]! else b[(j+10-i)%5]!
  else
    if j < 5 then b[(i+10-j)%5]! else d[(i+10-j)%5]!

def matvec (p : Mat) (v : Vec) : Vec := p.map fun r =>
  (ix10.map fun i => r[i]! * v[i]!).sum

def scale (k : Int) (v : Vec) : Vec := v.map (k * ·)

def basis (bal : Bool) : List Vec := (List.range (if bal then 4 else 5)).map fun i =>
  ix5.map fun j => (if j==i then 1 else 0) - (if bal && j==4 then 1 else 0)

def projectorCertificate (c : Vec) (bal : Bool) (k : Int) (p : Mat) : Bool :=
  ix10.all (fun i => ix10.all fun j => p[i]![j]! == p[j]![i]!) &&
  p.all (fun r => matvec p r == scale k r) &&
  (ix10.map fun i => p[i]![i]!).sum == k * (if bal then 4 else 5) &&
  (basis bal).all (fun x => let v := x ++ conv c x; matvec p v == scale k v)

def c1 : Vec := [1,-1,0,0,-1]
def c2 : Vec := [2,0,0,2,-1]
def c3 : Vec := [-1,-1,0,1,1]
def c4 : Vec := [-1,-1,1,0,1]
def p1 : Mat := [[6, 1, -4, -4, 1, 4, -1, -1, -1, -1], [1, 6, 1, -4, -4, -1, 4, -1, -1, -1], [-4, 1, 6, 1, -4, -1, -1, 4, -1, -1], [-4, -4, 1, 6, 1, -1, -1, -1, 4, -1], [1, -4, -4, 1, 6, -1, -1, -1, -1, 4], [4, -1, -1, -1, -1, 6, -4, 1, 1, -4], [-1, 4, -1, -1, -1, -4, 6, -4, 1, 1], [-1, -1, 4, -1, -1, 1, -4, 6, -4, 1], [-1, -1, -1, 4, -1, 1, 1, -4, 6, -4], [-1, -1, -1, -1, 4, -4, 1, 1, -4, 6]]
def p2 : Mat := [[4, 1, -3, -3, 1, 1, -1, -1, 1, 0], [1, 4, 1, -3, -3, 0, 1, -1, -1, 1], [-3, 1, 4, 1, -3, 1, 0, 1, -1, -1], [-3, -3, 1, 4, 1, -1, 1, 0, 1, -1], [1, -3, -3, 1, 4, -1, -1, 1, 0, 1], [1, 0, 1, -1, -1, 4, -3, 1, 1, -3], [-1, 1, 0, 1, -1, -3, 4, -3, 1, 1], [-1, -1, 1, 0, 1, 1, -3, 4, -3, 1], [1, -1, -1, 1, 0, 1, 1, -3, 4, -3], [0, 1, -1, -1, 1, -3, 1, 1, -3, 4]]
def p3 : Mat := [[2, 0, 1, 1, 0, -1, 0, 0, 0, 1], [0, 2, 0, 1, 1, 1, -1, 0, 0, 0], [1, 0, 2, 0, 1, 0, 1, -1, 0, 0], [1, 1, 0, 2, 0, 0, 0, 1, -1, 0], [0, 1, 1, 0, 2, 0, 0, 0, 1, -1], [-1, 1, 0, 0, 0, 2, 0, -1, -1, 0], [0, -1, 1, 0, 0, 0, 2, 0, -1, -1], [0, 0, -1, 1, 0, -1, 0, 2, 0, -1], [0, 0, 0, -1, 1, -1, -1, 0, 2, 0], [1, 0, 0, 0, -1, 0, -1, -1, 0, 2]]
def p4 : Mat := [[2, 1, 1, 1, 1, -1, -1, 1, 0, 1], [1, 2, 1, 1, 1, 1, -1, -1, 1, 0], [1, 1, 2, 1, 1, 0, 1, -1, -1, 1], [1, 1, 1, 2, 1, 1, 0, 1, -1, -1], [1, 1, 1, 1, 2, -1, 1, 0, 1, -1], [-1, 1, 0, 1, -1, 4, -1, -1, -1, -1], [-1, -1, 1, 0, 1, -1, 4, -1, -1, -1], [1, -1, -1, 1, 0, -1, -1, 4, -1, -1], [0, 1, -1, -1, 1, -1, -1, -1, 4, -1], [1, 0, 1, -1, -1, -1, -1, -1, -1, 4]]

theorem projectorIdentities :
  projectorCertificate c1 true 15 p1 = true ∧
  projectorCertificate c2 true 10 p2 = true ∧
  projectorCertificate c3 false 4 p3 = true ∧
  projectorCertificate c4 false 6 p4 = true := by decide

def signedEntry (p : Mat) (i j : Nat) : Int :=
  if i%2 == j%2 then p[i/2]![j/2]! else -p[i/2]![j/2]!

def extend (p : Mat) (xs : Perm) (y : Nat) : Bool :=
  let i := xs.length
  p[i]![i]! == signedEntry p y y &&
  (xs.all fun x => x/2 != y/2) &&
  (List.range i).all (fun j => p[i]![j]! == signedEntry p y xs[j]!)

-- Signed images of the ten positive coordinate labels, checked incrementally.
def autPrefixes (p : Mat) : Nat → Perm → List Perm
  | 0, xs => [xs]
  | n+1, xs => (ix20.filter (extend p xs)).flatMap fun y => autPrefixes p n (xs ++ [y])

def signedPerm (xs : Perm) : Perm := ix20.map fun i =>
  if i%2 == 0 then xs[i/2]! else xs[i/2]! ^^^ 1

def autos (p : Mat) : List Perm := (autPrefixes p 10 []).map signedPerm

def ident : Perm := ix20

def mul (g h : Perm) : Perm := h.map fun i => g[i]!

def involutions (gs : List Perm) : List Perm := gs.filter fun g => mul g g == ident

def orbit0 (gs : List Perm) : List Nat := (gs.map fun g => g[0]!).eraseDups

-- An exact stabilizer of label 0 and one representative per image label.
-- The manuscript uses orbit-stabilizer to obtain all signed symmetries.
def validPrefix (p : Mat) : Perm → Perm → Bool
  | _, [] => true
  | xs, y::ys => extend p xs y && validPrefix p (xs ++ [y]) ys

def repCheck (p : Mat) (rs : List Perm) : Bool :=
  rs.map (fun x => x[0]!) == ix20 && rs.all (fun r => r.length == 10 && validPrefix p [] r)

def groupFrom (rs ss : List Perm) : List Perm :=
  rs.flatMap fun r => ss.map (fun t => mul (signedPerm r) (signedPerm t))

def stab1 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [0, 2, 11, 6, 13, 5, 9, 18, 16, 14], [0, 8, 6, 4, 2, 10, 18, 16, 14, 12], [0, 8, 11, 4, 19, 7, 3, 12, 14, 16], [0, 13, 4, 11, 15, 7, 3, 9, 18, 16], [0, 13, 6, 11, 2, 5, 14, 16, 18, 9], [0, 15, 6, 4, 17, 10, 12, 3, 9, 18], [0, 15, 11, 4, 13, 7, 16, 18, 9, 3], [0, 17, 4, 6, 15, 10, 18, 9, 3, 12], [0, 17, 11, 6, 19, 5, 14, 12, 3, 9], [0, 19, 4, 11, 8, 7, 16, 14, 12, 3], [0, 19, 6, 11, 17, 5, 9, 3, 12, 14]]
def reps1 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [1, 3, 5, 7, 9, 11, 13, 15, 17, 19], [2, 0, 8, 6, 4, 12, 10, 18, 16, 14], [3, 1, 9, 7, 5, 13, 11, 19, 17, 15], [4, 2, 0, 8, 6, 14, 12, 10, 18, 16], [5, 3, 1, 9, 7, 15, 13, 11, 19, 17], [6, 4, 2, 0, 8, 16, 14, 12, 10, 18], [7, 5, 3, 1, 9, 17, 15, 13, 11, 19], [8, 0, 2, 4, 6, 18, 10, 12, 14, 16], [9, 1, 3, 5, 7, 19, 11, 13, 15, 17], [10, 3, 1, 12, 7, 19, 8, 4, 15, 17], [11, 2, 0, 13, 6, 18, 9, 5, 14, 16], [12, 1, 3, 10, 7, 15, 4, 8, 19, 17], [13, 0, 2, 11, 6, 14, 5, 9, 18, 16], [14, 1, 12, 5, 10, 17, 6, 2, 8, 19], [15, 0, 13, 4, 11, 16, 7, 3, 9, 18], [16, 1, 14, 7, 5, 19, 11, 13, 2, 8], [17, 0, 15, 6, 4, 18, 10, 12, 3, 9], [18, 1, 9, 10, 5, 17, 6, 2, 13, 15], [19, 0, 8, 11, 4, 16, 7, 3, 12, 14]]
def group1 : List Perm := groupFrom reps1 stab1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group1Stabilizer : autPrefixes p1 9 [0] = stab1 := by decide

theorem group1Transitive : repCheck p1 reps1 = true := by decide

def stab2 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [0, 8, 6, 4, 2, 16, 14, 12, 10, 18]]
def reps2 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [1, 3, 5, 7, 9, 11, 13, 15, 17, 19], [2, 0, 8, 6, 4, 18, 16, 14, 12, 10], [3, 1, 9, 7, 5, 19, 17, 15, 13, 11], [4, 2, 0, 8, 6, 10, 18, 16, 14, 12], [5, 3, 1, 9, 7, 11, 19, 17, 15, 13], [6, 4, 2, 0, 8, 12, 10, 18, 16, 14], [7, 5, 3, 1, 9, 13, 11, 19, 17, 15], [8, 0, 2, 4, 6, 18, 10, 12, 14, 16], [9, 1, 3, 5, 7, 19, 11, 13, 15, 17], [10, 14, 18, 12, 16, 7, 1, 5, 9, 3], [11, 15, 19, 13, 17, 6, 0, 4, 8, 2], [12, 16, 10, 14, 18, 9, 3, 7, 1, 5], [13, 17, 11, 15, 19, 8, 2, 6, 0, 4], [14, 10, 16, 12, 18, 3, 9, 5, 1, 7], [15, 11, 17, 13, 19, 2, 8, 4, 0, 6], [16, 10, 14, 18, 12, 3, 7, 1, 5, 9], [17, 11, 15, 19, 13, 2, 6, 0, 4, 8], [18, 12, 16, 10, 14, 5, 9, 3, 7, 1], [19, 13, 17, 11, 15, 4, 8, 2, 6, 0]]
def group2 : List Perm := groupFrom reps2 stab2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group2Stabilizer : autPrefixes p2 9 [0] = stab2 := by decide

theorem group2Transitive : repCheck p2 reps2 = true := by decide

def stab3 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [0, 2, 18, 6, 13, 10, 9, 14, 16, 4], [0, 3, 4, 11, 12, 7, 8, 14, 17, 18], [0, 3, 18, 11, 9, 7, 13, 14, 17, 4], [0, 8, 6, 4, 2, 19, 17, 15, 13, 11], [0, 8, 11, 4, 16, 19, 3, 15, 13, 6], [0, 9, 6, 18, 17, 5, 2, 15, 12, 11], [0, 9, 11, 18, 3, 5, 16, 15, 12, 6], [0, 12, 6, 4, 17, 19, 2, 15, 9, 11], [0, 12, 11, 4, 3, 19, 16, 15, 9, 6], [0, 13, 6, 18, 2, 5, 17, 15, 8, 11], [0, 13, 11, 18, 16, 5, 3, 15, 8, 6], [0, 16, 4, 11, 8, 7, 12, 14, 2, 18], [0, 16, 18, 11, 13, 7, 9, 14, 2, 4], [0, 17, 4, 6, 12, 10, 8, 14, 3, 18], [0, 17, 18, 6, 9, 10, 13, 14, 3, 4]]
def reps3 : List Perm := [[0, 2, 4, 6, 8, 10, 12, 14, 16, 18], [1, 2, 5, 10, 13, 6, 9, 15, 16, 19], [2, 0, 8, 6, 4, 11, 19, 17, 15, 13], [3, 0, 9, 11, 18, 6, 5, 16, 15, 12], [4, 2, 0, 8, 6, 13, 11, 19, 17, 15], [5, 2, 1, 13, 10, 8, 7, 18, 17, 14], [6, 4, 2, 0, 8, 15, 13, 11, 19, 17], [7, 4, 3, 15, 12, 0, 9, 10, 19, 16], [8, 0, 2, 4, 6, 18, 10, 12, 14, 16], [9, 0, 3, 18, 11, 4, 7, 13, 14, 17], [10, 4, 2, 15, 8, 0, 13, 7, 19, 17], [11, 4, 3, 0, 12, 15, 9, 6, 19, 16], [12, 0, 3, 4, 11, 18, 7, 8, 14, 17], [13, 0, 2, 18, 6, 4, 10, 9, 14, 16], [14, 2, 5, 6, 13, 10, 9, 0, 16, 19], [15, 2, 4, 10, 8, 6, 12, 1, 16, 18], [16, 0, 8, 11, 4, 6, 19, 3, 15, 13], [17, 0, 9, 6, 18, 11, 5, 2, 15, 12], [18, 2, 0, 13, 6, 8, 11, 5, 17, 15], [19, 2, 1, 8, 10, 13, 7, 4, 17, 14]]
def group3 : List Perm := groupFrom reps3 stab3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group3Stabilizer : autPrefixes p3 9 [0] = stab3 := by decide

theorem group3Transitive : repCheck p3 reps3 = true := by decide

-- A cycle mask in a permutation on twenty directed labels.
def orbitMask (g : Perm) : Nat → Nat → Nat → Nat
  | 0, _, m => m
  | n+1, i, m => if m.testBit i then m else orbitMask g n g[i]! (m ||| (2^i))

def cycleMasks (g : Perm) : List Nat :=
  ix20.foldl (fun ms i => if ms.any (fun m => m.testBit i) then ms else orbitMask g 20 i 0 :: ms) []

def index (g : Perm) : Nat := 20 - (cycleMasks g).length

def words (a : List Int) : Nat → List Vec
  | 0 => [[]]
  | n+1 => a.flatMap fun i => (words a n).map fun w => i::w

def rows (c : Vec) (bal : Bool) : List Vec :=
  ((words [-1,0,1] 5).filter (fun a => (!bal || a.sum == 0) && a.any (· != 0))).filterMap fun a =>
    let b := conv c a
    if b.all (fun i => i.natAbs <= 1) then some (a++b) else none

def rowMask (v : Vec) : Nat := ix10.foldl (fun m i =>
  if v[i]! == 0 then m else m ||| (2^(2*i+(if v[i]! < 0 then 1 else 0)))) 0

def flipMask (m : Nat) : Nat := ix20.foldl (fun r i => if m.testBit i then r ||| (2^(i ^^^ 1)) else r) 0

def permits (g : Perm) (rs : List Nat) : Bool :=
  let cs := cycleMasks g
  rs.any fun m => cs.contains m && cs.contains (flipMask m)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem secondNoInertia :
  group2.all (fun g => !permits g ((rows c2 true).map rowMask)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lowerNonrealCosts :
  group1.all (fun g => g == ident || index g >= 6) = true ∧
  group3.all (fun g => g == ident || index g >= 4) = true := by decide

theorem fourthUnequalProjectorDiagonal : p4[0]![0]! ≠ p4[5]![5]! := by decide

-- Weight-five ternary lifts of K4 three-colour differences (one zero edge).
def edges4 : List (Nat×Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def lifts : List Vec := (words [0,1,2] 3).map fun a =>
  let b := a++[0]; edges4.map fun (i,j) => (b[i]! - b[j]! + 1)%3 - 1

def weight5 : List Vec := lifts.filter (fun v => (v.filter (·==0)).length == 1)
def reps5 : List Vec := (List.range 6).map fun j => (weight5.find? (fun v => v[j]! == 0)).getD []

def rowSignClasses : Bool := (List.range 6).all fun j =>
  let v := reps5[j]!; v.length==6 && (weight5.filter (fun w => w[j]! == 0)).all (fun w => w==v || w==scale (-1) v)

-- determinant via exact Leibniz expansion recursively on the first row.
def det : Nat → Mat → Int
  | 0, _ => 1
  | n+1, m => ((List.range (n+1)).map fun j =>
      (if j%2==0 then 1 else -1) * m[0]![j]! * det n (m.drop 1 |>.map fun r => r.take j ++ r.drop (j+1))).sum

theorem weight5Rank : rowSignClasses = true ∧ (det 6 reps5)%5 ≠ 0 := by decide

#print axioms projectorIdentities
#print axioms weight5Rank
#print axioms group1Stabilizer
#print axioms group1Transitive
#print axioms group2Stabilizer
#print axioms group2Transitive
#print axioms group3Stabilizer
#print axioms group3Transitive
#print axioms secondNoInertia
#print axioms lowerNonrealCosts
#print axioms fourthUnequalProjectorDiagonal
end BeattyFractional54
