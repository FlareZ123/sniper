import Std

/- Independent finite dependency and support-partition checks for White's wall.
   No native_decide, sorry, or extra axioms. The arbitrary-dimensional
   classification and boundary-count proof are mathematical, not formalized here. -/
namespace WhiteWall102

abbrev Word := List Nat
abbrev Mask := List Nat

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => [0,1,2].flatMap (fun a => (words n).map (fun w => a :: w))

def pairCovers (t x : Word) : Bool :=
  (t.zip x).all (fun (a,b) => a != b)

def nCover (T : List Word) (x : Word) : Nat :=
  (T.filter (fun t => pairCovers t x)).length

def isSkeleton (d : Nat) (T : List Word) : Bool :=
  (words d).all (fun x => nCover T x == 0 || nCover T x == 2)

def C3 : List Word := [[0,0,0],[0,1,1],[1,2,0],[1,1,2],[2,2,1],[2,0,2]]
def C4 : List Word := [[0,0,0,0],[0,1,1,1],[1,2,0,0],[1,1,2,0],[1,1,1,2],
  [2,2,1,1],[2,0,2,1],[2,0,0,2]]
def Q : List Word := (words 2).map (fun w =>
  let a := w[0]!
  let b := w[1]!
  [a,b,(a+b)%3,(a+2*b)%3])
def cutBit (m i : Nat) : Nat := m / 2^i % 2
def cutClass (m b : Nat) : List Word :=
  ((List.range 6).filter (fun i => cutBit m i == b)).map (fun i => C3[i]!)
def allowed (m : Nat) : List Word :=
  (words 3).filter (fun z => (words 3).all (fun x =>
    !pairCovers z x || (nCover (cutClass m 0) x ≤ 1 && nCover (cutClass m 1) x ≤ 1)))
def extension (m : Nat) : List Word :=
  (List.range 6).map (fun i => C3[i]! ++ [cutBit m i]) ++
  (allowed m).map (fun z => z ++ [2])
def cuts : List Nat := (List.range 32).map (fun i => 2*i)
def validCuts : List Nat := cuts.filter (fun m => !(allowed m).isEmpty)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c3_skeleton : isSkeleton 3 C3 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cut_census : (validCuts.map (fun m => (m, (allowed m).length))) =
  [(2,1),(4,1),(8,1),(14,2),(16,1),(22,2),(26,2),(28,2),(32,1),(38,3),
   (42,2),(44,2),(50,2),(52,2),(56,2),(62,1)] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_extensions : validCuts.all (fun m => isSkeleton 4 (extension m)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem balanced_cuts : validCuts.all (fun m => (allowed m).length == 1 ||
    ((cutClass m 0).length == 3 && (cutClass m 1).length == 3)) = true := by decide

def transform (perm : List Nat) (maps : List (List Nat)) (t : Word) : Word :=
  (List.range 4).map (fun i => maps[i]![t[perm[i]!]!]!)
def sameSet (X Y : List Word) : Bool :=
  X.all (fun x => Y.contains x) && Y.all (fun y => X.contains y) && X.length == Y.length

def witnesses : List (Nat × List Nat × List (List Nat)) := [
 (14,[0,2,1,3],[[0,2,1],[0,1,2],[0,1,2],[0,1,2]]),
 (22,[0,1,3,2],[[1,2,0],[1,2,0],[1,0,2],[2,0,1]]),
 (26,[0,1,3,2],[[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (28,[0,2,1,3],[[1,2,0],[2,1,0],[0,2,1],[0,1,2]]),
 (38,[0,1,2,3],[[0,1,2],[0,1,2],[0,1,2],[0,2,1]]),
 (42,[0,1,3,2],[[1,0,2],[2,1,0],[0,1,2],[0,2,1]]),
 (44,[0,1,2,3],[[1,2,0],[1,2,0],[2,0,1],[0,1,2]]),
 (50,[0,1,2,3],[[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (52,[0,2,1,3],[[1,0,2],[1,2,0],[2,0,1],[0,1,2]]),
 (56,[0,1,2,3],[[1,0,2],[2,1,0],[0,2,1],[0,1,2]])]
def isPerm (n : Nat) (l : List Nat) : Bool :=
  l.length == n && (List.range n).all (fun i => l.contains i)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_isomorphism_witnesses :
  (witnesses.map (fun (m,_,_) => m)) = (validCuts.filter (fun m => (allowed m).length > 1)) ∧
  witnesses.all (fun (m,p,s) => isPerm 4 p && s.length == 4 && s.all (isPerm 3) &&
    sameSet ((extension m).map (transform p s)) (if m == 38 then Q else C4)) = true := by decide

-- Direct support checks: all-pair subboxes of U are exactly C3;
-- the one-missing-coordinate boundary cannot be covered by one proper mask
-- disjoint from a chosen full box. This is a finite instance of the new
-- arbitrary-dimensional support partition theorem.
def properMasks : Nat → List Mask
  | 0 => [[]]
  | n+1 => [1,2,3,4,5,6].flatMap (fun a => (properMasks n).map (fun w => a :: w))
def maskCovers (m : Mask) (x : Word) : Bool :=
  (m.zip x).all (fun (a,b) => a / 2^b % 2 == 1)
def support (T : List Word) (x : Word) : Bool := nCover T x == 2
def contained (T : List Word) (z : Word) : Bool :=
  (words 3).all (fun x => !pairCovers z x || support T x)
def inSupport (T : List Word) (m : Mask) : Bool :=
  (words 3).all (fun x => !maskCovers m x || support T x)
def face (T : List Word) (t : Word) (i : Nat) : List Word :=
  (words 3).filter (fun x => support T x && x[i]! == t[i]! &&
    (List.range 3).all (fun j => j == i || x[j]! != t[j]!))
def disjointFull (m : Mask) (t : Word) : Bool :=
  (words 3).all (fun x => !(maskCovers m x && pairCovers t x))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem full_boxes_c3 : sameSet ((words 3).filter (contained C3)) C3 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem boundary_c3 : C3.all (fun t => (List.range 3).all (fun i =>
  !(face C3 t i).isEmpty &&
  (properMasks 3).all (fun m => !(inSupport C3 m && disjointFull m t) ||
     !(face C3 t i).all (maskCovers m)))) = true := by decide

-- Generic arithmetic used in the volume/boundary lower bound. Let h=2^(d-1).
theorem volume_lower_no_full (d n h v : Nat) (hh : 0 < h)
    (hv : v = (2*d)*h) (hn : v ≤ n*h) : 2*d ≤ n := by
  have hmul : (2*d)*h ≤ n*h := hv ▸ hn
  exact Nat.le_of_mul_le_mul_right hmul hh

theorem volume_lower_one_full (d n h v : Nat) (hh : 0 < h)
    (hv : v = (2*d)*h) (hn : v ≤ (n+1)*h) : 2*d ≤ n+1 := by
  have hmul : (2*d)*h ≤ (n+1)*h := hv ▸ hn
  exact Nat.le_of_mul_le_mul_right hmul hh

theorem boundary_lower (d n : Nat) (h : 2*d ≤ n) : 2*d+1 ≤ n+1 := by omega

-- Exact integer mass monotonicity and strictness used in the propagation
-- argument after scaling weights to a common dyadic denominator.
theorem mass_step (a b x y : Nat) (hab : a ≤ b) (hxy : x ≤ y) :
    a*x ≤ b*y := Nat.mul_le_mul hab hxy

theorem strict_local (a b x y : Nat) (hab : a < b) (hxy : x ≤ y) (hy : 0 < y) :
    a*x < b*y := by
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left a hxy) (Nat.mul_lt_mul_of_pos_right hab hy)

theorem strict_child (a b x y : Nat) (hab : a ≤ b) (hxy : x < y) (hb : 0 < b) :
    a*x < b*y := by
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right x hab) (Nat.mul_lt_mul_of_pos_left hxy hb)

#print axioms c3_skeleton
#print axioms cut_census
#print axioms all_extensions
#print axioms balanced_cuts
#print axioms exact_isomorphism_witnesses
#print axioms full_boxes_c3
#print axioms boundary_c3
#print axioms volume_lower_no_full
#print axioms volume_lower_one_full
#print axioms boundary_lower
#print axioms mass_step
#print axioms strict_local
#print axioms strict_child
end WhiteWall102
