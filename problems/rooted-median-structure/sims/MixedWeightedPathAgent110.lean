import Lean

def bit (b : Bool) : Nat := if b then 1 else 0

def fullExtra (w : Nat) (b : Bool) : Nat := (w - 2) * bit b

def pairBonus (w v : Nat) : Nat := if w = 2 ∧ v = 2 then 1 else 0

def pairJoin (x y : Bool) : Nat := bit (x && y)

-- A second join at a boundary is free only when both adjacent blocks
-- have length two; otherwise an extension pays for it.
theorem local_track_inequality (w v : Nat) (hw : 2 ≤ w) (hv : 2 ≤ v)
    (x y : Bool) :
    fullExtra w x + fullExtra v y + pairBonus w v ≥ pairJoin x y := by
  cases x <;> cases y <;> simp [fullExtra, pairBonus, pairJoin, bit] <;> omega

-- Cost of extending the left segment of a block and the right segment
-- of the next block. The recursion pairs x_i with y_(i+1).
def boundaryCost : List Nat → List (Bool × Bool) → Nat
  | w1 :: w2 :: ws, f1 :: f2 :: fs =>
      fullExtra w1 f1.1 + fullExtra w2 f2.2 +
        boundaryCost (w2 :: ws) (f2 :: fs)
  | _, _ => 0

def adjacentTwoCount : List Nat → Nat
  | w1 :: w2 :: ws =>
      pairBonus w1 w2 + adjacentTwoCount (w2 :: ws)
  | _ => 0

def extraJoinCount : List (Bool × Bool) → Nat
  | f1 :: f2 :: fs =>
      pairJoin f1.1 f2.2 + extraJoinCount (f2 :: fs)
  | _ => 0

-- Global arithmetic consequence for the normalized two-track model.
-- This does not itself prove that every partial-cube realization admits
-- that normal form; that graph-theoretic reduction remains open.
theorem boundary_track_inequality (ws : List Nat) (fs : List (Bool × Bool))
    (hlen : ws.length = fs.length)
    (hw : ws.Forall (fun w => 2 ≤ w)) :
    boundaryCost ws fs + adjacentTwoCount ws ≥ extraJoinCount fs := by
  induction ws generalizing fs with
  | nil =>
      cases fs <;> simp [boundaryCost, adjacentTwoCount, extraJoinCount] at hlen ⊢
  | cons w ws ih =>
      cases ws with
      | nil =>
          cases fs with
          | nil => simp [boundaryCost, adjacentTwoCount, extraJoinCount]
          | cons f fs =>
              cases fs with
              | nil => simp [boundaryCost, adjacentTwoCount, extraJoinCount]
              | cons f2 fs => simp at hlen; omega
      | cons v ws =>
          cases fs with
          | nil => simp at hlen; omega
          | cons f1 fs =>
              cases fs with
              | nil => simp at hlen; omega
              | cons f2 fs =>
                  have hW : 2 ≤ w := hw.head
                  have hWs : (v :: ws).Forall (fun z => 2 ≤ z) := hw.tail
                  have htailLen : (v :: ws).length = (f2 :: fs).length := by
                    simp at hlen
                    simp
                    omega
                  have hp := local_track_inequality w v hW hWs.head f1.1 f2.2
                  have hi := ih (f2 :: fs) htailLen hWs
                  simp [boundaryCost, adjacentTwoCount, extraJoinCount]
                  omega

def improvedRunCost (ws : List Nat) : Nat :=
  5 * ws.length + 1 - adjacentTwoCount ws

theorem adjacentTwoCount_replicate (n : Nat) :
    adjacentTwoCount (List.replicate (n + 1) 2) = n := by
  induction n with
  | zero => simp [adjacentTwoCount]
  | succ n ih => simp [adjacentTwoCount, ih]

theorem all_two_run_cost (n : Nat) :
    improvedRunCost (List.replicate (n + 1) 2) = 4 * (n + 1) + 2 := by
  simp [improvedRunCost, adjacentTwoCount_replicate]
  omega
