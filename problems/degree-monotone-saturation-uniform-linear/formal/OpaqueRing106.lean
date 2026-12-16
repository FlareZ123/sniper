import Lean

namespace OpaqueRing106

/-- The two neighbors in the cyclic quotient. -/
def next (m a : Nat) : List Nat := [(a+1)%m, (a+m-1)%m]

/-- All walks with given start and at most `fuel` steps. -/
def walks (m : Nat) : Nat → Nat → List (List Nat)
  | 0, a => [[a]]
  | k+1, a => [a] :: (next m a).flatMap (fun b => (walks m k b).map (a :: ·))

/-- Exact allowed adjacent-label condition on a nonempty walk. -/
def isWalk (m : Nat) : List Nat → Prop
  | [] => False
  | [_] => True
  | a :: b :: t => b ∈ next m a ∧ isWalk m (b :: t)

theorem walks_complete (m k a : Nat) (t : List Nat)
    (hlen : t.length ≤ k) (hw : isWalk m (a :: t)) :
    a :: t ∈ walks m k a := by
  induction k generalizing a t with
  | zero =>
    have ht : t = [] := List.length_eq_zero_iff.mp (by omega)
    subst t
    simp [walks]
  | succ k ih =>
    cases t with
    | nil => simp [walks]
    | cons b t =>
      have hb : b ∈ next m a := hw.1
      have hrest : isWalk m (b :: t) := hw.2
      have htlen : t.length ≤ k := by simpa using hlen
      have hmem := ih b t htlen hrest
      simp only [walks, List.mem_cons, List.mem_flatMap, List.mem_map]
      exact Or.inr ⟨b, hb, b :: t, hmem, rfl⟩

/-- Each cut between two labels is used at most twice. -/
def cutCount (w : List Nat) (a b : Nat) : Nat :=
  (w.zip w.tail).countP (fun (x,y) => (x == a && y == b) || (x == b && y == a))

/-- Conditions necessary for a spanning deletion witness rooted at label 0.
The deleted vertex and root are the two ports facing label m-1. Thus
that cut has only the root edge available; if used, it is the first step,
and label 0 must occur again to cover its other surviving vertices.
Only 0 and the final label are special. -/
def admissible (m : Nat) (w : List Nat) : Bool :=
  let e := w.getLastD 0
  (List.range m).all (fun i => w.contains i) &&
  (List.range m).all (fun i => decide (cutCount w i ((i+1)%m) ≤ 2)) &&
  ((w.zip w.tail).zip w.tail.tail).all (fun ((a,b),c) => b == 0 || b == e || a == c) &&
  (cutCount w 0 (m-1) == 0 ||
    (cutCount w 0 (m-1) == 1 && w[1]? == some (m-1) && w.tail.contains 0))

def good (m : Nat) : List (List Nat) := (walks m (2*m) 0).filter (admissible m)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem three_table : good 3 = [[0,1,2,1]] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem four_table : good 4 = [] := by decide

/-- The only possible compressed quotient walk for a three-ring witness. -/
theorem normal_three (t : List Nat) (hlen : t.length ≤ 6)
    (hw : isWalk 3 (0 :: t)) (ha : admissible 3 (0 :: t) = true) :
    0 :: t = [0,1,2,1] := by
  have h : 0 :: t ∈ good 3 := by
    apply List.mem_filter.mpr
    exact ⟨walks_complete 3 6 0 t hlen hw, ha⟩
  rw [three_table] at h
  simpa using h

/-- No compressed quotient walk for a four-ring witness. -/
theorem no_four (t : List Nat) (hlen : t.length ≤ 8)
    (hw : isWalk 4 (0 :: t)) (ha : admissible 4 (0 :: t) = true) : False := by
  have h : 0 :: t ∈ good 4 := by
    apply List.mem_filter.mpr
    exact ⟨walks_complete 4 8 0 t hlen hw, ha⟩
  rw [four_table] at h
  simp at h

#print axioms walks_complete
#print axioms three_table
#print axioms four_table
#print axioms normal_three
#print axioms no_four

end OpaqueRing106
