import Std
namespace ArchdeaconOverlapMin
abbrev Triple := List Nat
abbrev Family := List Triple

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def union4 (T U : Triple) : List Nat :=
  (List.range (1+(T++U).foldl max 0)).filter (fun v => T.contains v || U.contains v)

def relevant (F : Family) : List (List Nat) :=
  (F.flatMap fun T => F.map (union4 T)).filter (·.length == 4)

-- Source coordinate and negative sign of the A57 signed permutation P_j.
def perm (j l : Nat) : Nat × Bool :=
  ([[ (2,true), (1,false), (0,false) ],
    [ (2,false), (0,false), (1,false) ],
    [ (0,true), (2,true), (1,true) ],
    [ (0,false), (1,false), (2,false) ]] : List (List (Nat × Bool)))[j]![l]!

def selected (F : Family) (Q : List Nat) : List (Nat × Nat) :=
  (List.range 4).filterMap fun j =>
    let T := Q.erase Q[j]!
    if F.contains T then some (j,F.idxOf T) else none

def equation (F : Family) (ts : List (Nat × Nat)) (l : Nat) : Nat :=
  let bits := ts.foldl (fun acc (j,i) => acc ^^^ (1 <<< (3*i+(perm j l).1))) 0
  let neg := ts.countP (fun (j,_) => (perm j l).2)
  let rhs := (ts.length/2+neg)%2
  bits ^^^ (rhs <<< (3*F.length))

def equations (F : Family) : List Nat :=
  (relevant F).flatMap fun Q =>
    let ts := selected F Q
    if ts.length == 2 || ts.length == 4 then
      (List.range 3).map (equation F ts)
    else []

-- Exact Gaussian elimination over F_2, augmented RHS at bit 3|F|.
def consistent (rows : List Nat) : List Nat → Bool
  | [] => rows.all (· == 0)
  | j::js =>
    match rows.find? (fun v => v.testBit j) with
    | none => consistent rows js
    | some p => consistent ((rows.erase p).map (fun v => if v.testBit j then v ^^^ p else v)) js

def feasible (F : Family) : Bool :=
  consistent (equations F) (List.range (3*F.length))

def sizeUnion (F : Family) : Nat := 1 + (F.flatten.foldl max 0)

def next (F : Family) : List Family :=
  let s := sizeUnion F
  (List.range 4).flatMap fun r =>
    (choose r (List.range s)).filterMap fun old =>
      let T := old ++ List.range' s (3-r)
      if F.contains T then none else some (F++[T])

def level : Nat → List Family
  | 0 => [[[0,1,2]]]
  | k+1 => (level k).flatMap next

-- Each newly encountered label is numbered consecutively. Thus every family
-- of <=4 distinct triples has at least one ordering/relabeling in these lists.
#eval (List.range 4).map (fun k => ((level k).length, (level k).all feasible))

-- A five-cycle in the common-vertex graph; five overlaps are inconsistent.
def cycleFive : Family := [[0,1,2],[0,1,3],[0,2,4],[0,3,5],[0,4,5]]

def fiveCore : Family := [[0,1,2],[0,1,3],[0,2,4],[1,3,4],[2,3,4]]

theorem five_obstruction : feasible cycleFive = false ∧ feasible fiveCore = false := by decide

-- For the common-vertex case, all P_j signs are uniform for j>=1.
theorem uniform_sign : ∀ j : Fin 3,
    (perm (j.val+1) 0).2 = (perm (j.val+1) 1).2 ∧
    (perm (j.val+1) 1).2 = (perm (j.val+1) 2).2 := by decide

-- The finite 6328-family fourth level is cross-checked by #eval above
-- and by the standalone exact Python elimination, not kernel-certified here.

end ArchdeaconOverlapMin
#print axioms ArchdeaconOverlapMin.five_obstruction
#print axioms ArchdeaconOverlapMin.uniform_sign
