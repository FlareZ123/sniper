import Std

namespace TraceNine41

-- F_3[i], i^2=-1, encoding a+3b.
def add (a b : Nat) : Nat := (a % 3 + b % 3) % 3 + 3 * ((a / 3 + b / 3) % 3)
def neg (a : Nat) : Nat := (3 - a % 3) % 3 + 3 * ((3 - a / 3) % 3)
def sub (a b : Nat) : Nat := add a (neg b)
def mul (a b : Nat) : Nat :=
  (a % 3 * (b % 3) + 2 * (a / 3) * (b / 3)) % 3 +
  3 * ((a % 3 * (b / 3) + (a / 3) * (b % 3)) % 3)
def digit (a : Nat) : Nat := (2 * a) % 3

def points : List Nat := List.range 9
def encode (x y t : Nat) : Nat := x + 9*y + 81*t

def hole (x y t : Nat) : Bool :=
  (t == 0 && digit x + digit y >= 3) ||
  (t == 1 && digit (neg x) + digit (neg y) >= 3)

def holes : List Nat := points.flatMap fun t => points.flatMap fun y =>
  (points.filter fun x => hole x y t).map fun x => encode x y t

def reps : List (Nat × Nat × Nat × Nat) :=
  [(0,1,5,0),(0,2,1,4),(0,4,4,6),(0,5,7,1),
   (0,6,0,0),(0,7,2,6),(0,8,8,6),(1,6,0,7),
   (2,2,1,3),(2,5,7,0),(2,6,0,8),(2,8,4,1)]

def vx (t : Nat) := mul 3 (sub 1 t)
def vy (t : Nat) := mul 3 t

def transversals : List (List Nat) := reps.flatMap fun (x0,y0,x1,y1) =>
  (List.range 3).map fun k => points.map fun t =>
    let x := add (add (mul (sub 1 t) x0) (mul t x1)) (mul k (vx t))
    let y := add (add (mul (sub 1 t) y0) (mul t y1)) (mul k (vy t))
    encode x y t

def crows : List (List Nat) := [[0,2],[1,2],[0,3,4,5,6],[0,1,2,6,8],
  [0,3,5,7,8],[0,1,2,4,5],[0,3,5,7,8],[0,1,6,7,8],[0,1,2,4,8]]

def horizontals : List (List Nat) := points.flatMap fun t =>
  (crows[t]!).map fun c => points.flatMap fun y =>
    (points.filter fun x => sub (mul (vx t) y) (mul (vy t) x) == c).map fun x => encode x y t

def blocks := transversals ++ horizontals

def covers (n : Nat) : Nat := ((blocks.flatten ++ holes).filter (· == n)).length

def fullHorizontalHole (t a b : Nat) : Bool :=
  points.all fun x => hole x (add (mul a x) b) t

def fullVerticalHole (t b : Nat) : Bool := points.all fun y => hole b y t

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts : blocks.length = 75 ∧ holes.length = 54 ∧
  blocks.all (fun l => l.length == 9) = true := by decide +kernel

-- Stable bit partitions are genuine permutations.
def bitPass (xs : List Nat) (k : Nat) : List Nat :=
  xs.filter (fun x => x / 2^k % 2 == 0) ++ xs.filter (fun x => !(x / 2^k % 2 == 0))

def bitSort (xs : List Nat) : Nat → List Nat
  | 0 => xs
  | n+1 => bitPass (bitSort xs n) n

theorem bitSortPerm (xs : List Nat) (n : Nat) : List.Perm (bitSort xs n) xs := by
  induction n with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    exact (List.filter_append_perm (fun x => x / 2^n % 2 == 0) (bitSort xs n)).trans ih

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactCoverage : bitSort (blocks.flatten ++ holes) 10 = List.range 729 := by decide +kernel

theorem coveragePerm : List.Perm (blocks.flatten ++ holes) (List.range 729) := by
  have h := bitSortPerm (blocks.flatten ++ holes) 10
  rw [exactCoverage] at h
  exact h.symm

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noFullHorizontalHole :
  ([0,1].all fun t => points.all fun b => !fullVerticalHole t b &&
      points.all (fun a => !fullHorizontalHole t a b)) = true := by decide +kernel

#print axioms counts
#print axioms bitSortPerm
#print axioms exactCoverage
#print axioms coveragePerm
#print axioms noFullHorizontalHole
end TraceNine41
