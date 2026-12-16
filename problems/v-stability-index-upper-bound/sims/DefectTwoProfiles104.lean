import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace DefectTwoProfiles104
abbrev Pair := Nat × Nat
abbrev Ideal := List Pair

def rowPairs (d : Nat) : List Pair := (List.range d).flatMap fun a => (List.range d).filterMap fun b => if a+b>0 then some (a,b) else none

def idealsAux (ps : List Pair) : Nat → Nat → Nat → List Ideal
  | 0, s, t => if s==0 && t==0 then [[]] else []
  | k+1, s, t => if s+t<k+1 then [] else
      (List.range ps.length).flatMap fun i =>
        let (a,b) := ps.getD i (0,0)
        if a<=s && b<=t then (idealsAux (ps.drop i) k (s-a) (t-b)).map ((a,b)::·) else []

def ideals (n d : Nat) : List Ideal :=
  (idealsAux (rowPairs d) n d d).filter fun U => U.any fun (a,b) => a != b

def residue (d n j k : Nat) : List Nat :=
  (List.range n).map fun i => ((if i==0 then d-1 else 0)+(if i==j then 1 else 0)+(if i==k then 1 else 0))%d

def slacks (d : Nat) (U : Ideal) (r : List Nat) (i s t : Nat) : Bool :=
  let z := (List.range U.length).map fun l =>
    let (a,b) := U.getD l (0,0)
    (r.getD l 0 + (if i==l then 1 else 0) + 2*d*d - s*a - t*b)%d
  z.getD i 0 == 0 && z.foldl (·+·) 0 == 2

def aligned (d : Nat) (U : Ideal) (r : List Nat) : Bool :=
  (List.range U.length).all fun i => (List.range d).any fun s => (List.range d).any fun t => slacks d U r i s t

def hasAlignment (d : Nat) (U : Ideal) : Bool :=
  ((List.range U.length).drop 1).any fun j => ((List.range U.length).drop j).any fun k => aligned d U (residue d U.length j k)

def noAlignment (n d : Nat) : Bool := (ideals n d).all fun U => !hasAlignment d U

theorem no36 : noAlignment 6 3 = true := by decide
#print axioms no36
theorem no45 : noAlignment 5 4 = true := by decide
#print axioms no45
theorem no46 : noAlignment 6 4 = true := by decide
#print axioms no46
theorem no55 : noAlignment 5 5 = true := by decide
#print axioms no55

-- Explicit list of the two degree-three, five-coordinate possibilities,
-- including both orders of the mixed columns.
theorem list35 : ideals 5 3 = [[(0,1),(0,1),(0,1),(1,0),(2,0)],[(0,1),(0,1),(1,0),(1,0),(1,1)],[(0,1),(0,2),(1,0),(1,0),(1,0)]] := by decide
#print axioms list35
end DefectTwoProfiles104
