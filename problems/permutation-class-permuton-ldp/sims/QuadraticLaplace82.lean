import Std

namespace QuadraticLaplace82

-- Weak compositions are enumerated by choosing each first part in 0..n.
def comps : Nat -> Nat -> List (List Nat)
  | 0, n => if n = 0 then [[]] else []
  | k+1, n => (List.range (n+1)).flatMap fun a => (comps k (n-a)).map (a :: ·)

-- Rows in value order: B_lo, A_lo, C_lo, A_hi, B_hi, C_hi.
def rows : List Nat := [1, 0, 2, 0, 1, 2]

def pos : List Nat := [4,7,0,3,8,10,1,2,5,6,9,11]

-- Check that the values assigned to each row occupy its prescribed column
-- and occur in increasing position order. pos lists positions in value order.
def increasing : List Nat -> Bool
  | [] => true
  | [_] => true
  | a::b::cs => (a < b) && increasing (b::cs)

def colOf (p a b : Nat) : Nat := if p < a then 0 else if p < b then 1 else 2

def validRows (a b : Nat) : List Nat -> List Nat -> List Nat -> Bool
  | [], [], ps => ps.isEmpty
  | r::rs, l::ls, ps =>
    let taken := ps.take l
    taken.length == l && taken.all (fun p => colOf p a b == r) &&
      increasing taken && validRows a b rs ls (ps.drop l)
  | _, _, _ => false

def validGrid (ls : List Nat) : Bool :=
  match ls with
  | [bl,al,cl,ah,bh,ch] =>
    let a := al + ah
    let b := a + bl + bh
    validRows a b rows ls pos
  | _ => false

def grids := (comps 6 12).filter validGrid

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem marker_unique : grids = [[2,2,2,2,2,2]] := by decide

-- Every composition of k parts totaling n is in the enumeration.
theorem comps_complete (xs : List Nat) : xs ∈ comps xs.length xs.sum := by
  induction xs with
  | nil => simp [comps]
  | cons a xs ih =>
    simp only [List.length_cons, List.sum_cons, comps, List.mem_flatMap]
    refine ⟨a, ?_, ?_⟩
    · simp only [List.mem_range]
      omega
    · rw [Nat.add_sub_cancel_left]
      exact List.mem_map.mpr ⟨xs, ih, rfl⟩

-- The cross-inversion coefficients (number of the four row choices).
def choices (a b : List Nat) : Nat :=
  ((a.flatMap fun i => b.map fun j => decide (i > j)).filter id).length

theorem cross_counts : choices [1,3] [0,4] = 2 ∧
    choices [1,3] [2,5] = 1 ∧ choices [0,4] [2,5] = 1 := by decide

#print axioms marker_unique
#print axioms comps_complete
#print axioms cross_counts
end QuadraticLaplace82
