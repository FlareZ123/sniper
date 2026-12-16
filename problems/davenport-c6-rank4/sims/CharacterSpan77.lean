import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CharacterSpan77

def wt (m : Nat) : Nat := m / 1 % 2 + m / 2 % 2 + m / 4 % 2 + m / 8 % 2 + m / 16 % 2 + m / 32 % 2 + m / 64 % 2 + m / 128 % 2 + m / 256 % 2 + m / 512 % 2 + m / 1024 % 2 + m / 2048 % 2

def dual (w : Nat) : Nat :=
  (List.range 12).foldl (fun a j => a + (wt (w &&& (j+4)) % 2) * 2^j) 0

def ds : List Nat := [0, 2730, 3276, 1638, 3855, 1445, 963, 2409, 4080, 1370, 828, 2454, 255, 2645, 3123, 1689]

theorem dual_literal : ds = (List.range 16).map dual := by decide

def coset (m : Nat) : List Nat := ds.map (fun d => m ^^^ d)

def reps (k m : Nat) : List Nat := (coset m).filter (fun t => wt t == k)

def minimum (k m : Nat) : Bool := (coset m).all (fun t => k <= wt t)

def chooseMasks : List Nat → Nat → List Nat
  | _, 0 => [0]
  | [], _+1 => []
  | x :: xs, k+1 => (chooseMasks xs k).map (x + ·) ++ chooseMasks xs (k+1)

def masks (k : Nat) : List Nat := chooseMasks ((List.range 12).map (fun j => 2^j)) k

def classes (k : Nat) : List Nat :=
  (masks k).filter (fun m => minimum k m &&
    (reps k m).all (fun t => m <= t))

def puncture (g m : Nat) : List Nat :=
  ((reps 4 m).filter (fun t => t.testBit g)).map (fun t => t ^^^ (2^g))

def countSize (k n : Nat) : Nat := ((classes k).filter (fun m => (reps k m).length == n)).length

def countPuncture (g n : Nat) : Nat := ((classes 4).filter (fun m => (puncture g m).length == n)).length

def oldGood (g : Nat) : List Nat :=
  (classes 3).filter (fun m => !(m.testBit g) && (reps 3 m).length == 1)

def newSingleton (g : Nat) : List Nat :=
  ((classes 4).filter (fun m => (puncture g m).length == 1)).flatMap (puncture g)

theorem dual_weights : (ds.map wt).count 0 = 1 ∧ (ds.map wt).count 6 = 12 ∧ (ds.map wt).count 8 = 3 := by decide

theorem triple_classes : (classes 3).length = 116 ∧ countSize 3 1 = 28 ∧ countSize 3 2 = 72 ∧ countSize 3 3 = 16 := by decide

theorem quartic_classes : (classes 4).length = 61 ∧ countSize 4 3 = 1 ∧ countSize 4 5 = 48 ∧ countSize 4 6 = 12 := by decide

theorem puncture_distribution : countPuncture 0 1 = 21 ∧ countPuncture 0 2 = 36 ∧ countPuncture 0 3 = 4 := by decide

theorem singleton_inclusion : (oldGood 0).all (fun m => (newSingleton 0).contains m) = true ∧
  (newSingleton 0).all (fun m => (oldGood 0).contains m) = true := by decide

def avoids (g m : Nat) : Bool := (reps 3 m).all (fun t => !(t.testBit g))

theorem triple_partition : ((classes 3).filter (avoids 0)).length = 61 ∧
  ((classes 3).filter (fun m => !(avoids 0 m))).length = 55 := by decide

theorem single_contains : (classes 3).all (fun m =>
  ((reps 3 m).filter (fun t => t.testBit 0)).length <= 1) = true := by decide

#print axioms dual_literal
#print axioms triple_partition
#print axioms single_contains
#print axioms dual_weights
#print axioms triple_classes
#print axioms quartic_classes
#print axioms puncture_distribution
#print axioms singleton_inclusion

end CharacterSpan77
