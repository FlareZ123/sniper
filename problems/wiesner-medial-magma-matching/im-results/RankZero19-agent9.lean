import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace RankZero19

-- The sorted rank-slot lower costs for eight colors and eleven rows.
def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def offWeights : List Nat :=
  ((List.range 11).flatMap fun i => ((List.range 11).filter (i < ·)).map (i + ·))

def allOff : List Nat := (List.replicate 8 offWeights).flatten

def allDiag : List Nat := (List.replicate 8 (List.range 11)).flatten

def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: ins x ys

def sort (xs : List Nat) : List Nat := xs.foldr ins []

theorem diagonal_cost : ((sort allDiag).take 11).sum = 3 := by decide

theorem off_cost : ((sort allOff).take 55).sum = 171 := by decide

theorem negative_off_slots : sort (offWeights.filter (· < 5)) = [1,2,3,3,4,4] := by decide

theorem rankzero_edge_penalty (t : Nat) (ht : t ≤ 4) :
    ((([1,2,3,4] : List Nat).take t).sum) = t*(t+1)/2 := by
  have h : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl <;> decide

theorem three_star_caps (s x : Nat) (hs : 7 ≤ s) (hx : 6 ≤ x) (h : s + x ≤ 9) : False := by omega

theorem two_six_star_overlap (u v : Nat) (h : u+v ≥ 26) : 6 + (u+v-21) ≥ 11 := by omega

theorem budget (M I : Nat) (hI : I ≤ 495) (hM : M + 174 ≤ I) : M ≤ 321 := by omega

-- Omitting the rank-zero heavy-column slot costs at least its multiplicity.
theorem zero_heavy_mandatory (h slack paid : Nat) (hs : slack < h)
    (hp : h ≤ paid) (hb : paid ≤ slack) : False := by omega

-- Scalar support capacity for E ≤ 12 (balanced deficits give 324).
theorem balanced_twelve : 4 * choose2 10 + 4 * choose2 9 = 324 := by decide

end RankZero19
