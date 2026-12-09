import Std

namespace AnnulusCritic

def ds : List (List Nat) := (List.range 81).map fun n =>
  [n % 3, n / 3 % 3, n / 9 % 3, n / 27 % 3]

def validD (d : List Nat) : Bool :=
  d.length == 4 && d.all (fun a => a < 3) && d.sum == 4 &&
  (List.range 4).all (fun i => !(d[i]! == 0 && d[(i+1)%4]! == 0))

def goodD := ds.filter validD

def flip (d : List Nat) : List Nat := [d[1]!,d[0]!,d[3]!,d[2]!]

def canonPair (a b : List Nat) : List Nat :=
  let c := flip a
  let d := flip b
  min (min (a ++ b) (b ++ a)) (min (c ++ d) (d ++ c))

def pairReps : List (List Nat) :=
  ((goodD.flatMap fun a => goodD.map fun b => canonPair a b).eraseDups)

theorem patterns_count : goodD.length = 15 := by decide

theorem flip_fixed_count : (goodD.filter fun d => flip d == d).length = 1 := by decide

theorem flip_closed : goodD.all (fun d => goodD.contains (flip d)) = true := by decide

theorem flip_involution : goodD.all (fun d => flip (flip d) == d) = true := by decide

theorem pair_count : pairReps.length = 64 := by decide

-- Bit masks of cross edges between ordered 4-cycles, row-major.
def bit (m i j : Nat) : Bool := m.testBit (4*i+j)
def cycAdj (i j : Nat) : Bool := (i+1)%4 == j || (j+1)%4 == i

def row (m i : Nat) : List Nat := (List.range 4).filter (bit m i)
def col (m j : Nat) : List Nat := (List.range 4).filter (fun i => bit m i j)

def checkLink (r l h : List Nat) : Bool :=
  let ends := fun j => (r.filter (cycAdj j)).length == 1
  let lo := r.filter (fun j => l.contains j)
  let hi := r.filter (fun j => h.contains j)
  (lo.length == 1) && (hi.length == 1) &&
  (r.length == 1 ||
    ((r.length == 2 || r.length == 3) && lo != hi &&
      lo.all ends && hi.all ends &&
      (r.filter ends).length == 2 &&
      r.all (fun j => (r.filter (cycAdj j)).length > 0)))

def validMask (m : Nat) : Bool :=
  ((List.range 4).map (fun i => (row m i).length)).sum == 8 &&
  (List.range 4).all (fun i => checkLink (row m i) (row m ((i+3)%4)) (row m ((i+1)%4))) &&
  (List.range 4).all (fun j => checkLink (col m j) (col m ((j+3)%4)) (col m ((j+1)%4)))

-- Walk once round the inner cycle; `s` marks the first vertex, `rev` its orientation.
def mask (d : List Nat) (s : Nat) (rev : Bool) : Nat :=
  ((List.range 4).flatMap fun i =>
    (List.range (d[i]!+1)).map fun k =>
      let j := (d.take i).sum + k
      2^(4*i + (if rev then (s+16-j)%4 else (s+j)%4))).sum

def masks : List Nat := goodD.flatMap fun d =>
  (List.range 4).flatMap fun s => [mask d s false, mask d s true]

theorem masks_count : masks.eraseDups.length = 120 := by decide

theorem masks_valid : masks.all validMask = true := by decide

#print axioms patterns_count
#print axioms flip_fixed_count
#print axioms flip_closed
#print axioms flip_involution
#print axioms pair_count
#print axioms masks_count
#print axioms masks_valid

end AnnulusCritic
