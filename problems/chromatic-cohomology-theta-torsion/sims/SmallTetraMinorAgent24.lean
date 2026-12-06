import Std
import Lean

namespace SmallTetraMinorAgent24

abbrev Tet := List Nat
abbrev Family := List Tet

def faces (s : Tet) : List Tet :=
  (List.range s.length).map s.eraseIdx

def ins {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y :: ys => if le x y then x :: y :: ys else y :: ins le x ys

def sortN (s : Tet) : Tet := s.foldr (ins (· ≤ ·)) []

def sortF (s : Family) : Family :=
  s.foldr (ins (fun a b => compare a b != Ordering.gt)) []

def nextLabel (f : Family) : Nat := f.flatten.foldl max 0 + 1

def extend (f : Family) : List Family :=
  ((f.flatMap faces).eraseDups.flatMap fun p =>
    ((List.range (nextLabel f + 1)).filter (fun x => !p.contains x)).map
      (fun x => sortN (x :: p))).eraseDups.filterMap fun t =>
    if f.contains t then none else some (sortF (t :: f))

def families : Nat → List Family
  | 0 => [[[0,1,2,3]]]
  | k+1 => ((families k).flatMap extend).eraseDups

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def bdEntry (s f : Tet) : Int :=
  ((List.range s.length).map (fun k =>
    if s.eraseIdx k == f then if k % 2 == 0 then (1 : Int) else -1
    else 0)).sum

def rows (fam : Family) : List (List Int) :=
  ((fam.flatMap faces).eraseDups.filter (fun f =>
    (fam.filter (fun s => (faces s).contains f)).length >= 2)).map
      (fun f => fam.map (fun s => bdEntry s f))

def det (m : List (List Int)) : Int :=
  match m with
  | [] => 1
  | r :: rs => ((List.range r.length).map fun i =>
      (if i % 2 == 0 then (1 : Int) else -1) * r[i]! *
      det (rs.map (fun row => row.eraseIdx i))).sum
termination_by m.length
decreasing_by simp

def minors (fam : Family) : List Int :=
  (choose fam.length (rows fam)).map det

def allMinors (k : Nat) : List Int := (families k).flatMap minors

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts : (List.range 4).map (fun k => (families k).length) = [1,4,34,470] := by
  native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem minor_counts : (List.range 4).map (fun k => (allMinors k).length) = [0,0,6,132] := by
  native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_small_minors_unit :
    ((List.range 4).flatMap allMinors).all (fun d => d.natAbs <= 1) = true := by
  native_decide

#print axioms counts
#print axioms all_small_minors_unit

end SmallTetraMinorAgent24
