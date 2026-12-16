import Std

namespace SemiMagicGap5

def ps : List (List Nat) :=
  [[3,4,2,0,1],[3,2,1,0,4],[2,4,3,1,0],[2,3,1,4,0],
   [4,3,0,1,2],[0,1,3,4,2],[0,1,2,3,4],[4,2,0,3,1]]

def cell (p : List Nat) (i j : Nat) : Int := if p[i]! = j then 1 else 0

def total (cs : List Int) (i j : Nat) : Int :=
  ((ps.zip cs).map fun (p,c) => c * cell p i j).sum

def recover (m : Nat → Nat → Int) : List Int :=
  let d0 := m 0 3 + m 4 1 - m 1 2
  let d1 := 2 * m 0 3 - d0
  let d7 := 2 * m 4 1 - d0
  let d2 := 2 * m 1 4 - d0
  let d6 := 2 * m 2 2 - d0
  let d3 := 2 * m 2 1 - d1
  let d4 := 2 * m 2 0 - d7
  let d5 := 2 * m 0 0 - d6
  [d0,d1,d2,d3,d4,d5,d6,d7]

def cells : List (Nat × Nat) := (List.range 5).flatMap fun i => (List.range 5).map fun j => (i,j)

def allPerms : List (List Nat) := Id.run do
  let mut out := []
  for a in List.range 5 do
    for b in List.range 5 do
      for c in List.range 5 do
        for d in List.range 5 do
          for e in List.range 5 do
            let q := [a,b,c,d,e]
            if q.eraseDups.length = 5 then out := q :: out
  return out

def inSpan (q : List Nat) : Bool :=
  let ds := recover (cell q)
  cells.all fun (i,j) => total ds i j == 2 * cell q i j

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_check :
  allPerms.length = 120 ∧
  cells.all (fun (i,j) => total [1,1,1,1,1,1,1,1] i j % 2 == 0) = true ∧
  (allPerms.filter inSpan).length = 8 ∧
  (allPerms.filter inSpan).all (fun p => ps.contains p) = true := by decide

theorem recovery (a b c d e f g h : Int) :
  recover (total [a,b,c,d,e,f,g,h]) =
  [2*a,2*b,2*c,2*d,2*e,2*f,2*g,2*h] := by
  simp [recover,total,ps,cell,List.zip,List.sum]
  <;> omega

#print axioms literal_check
#print axioms recovery
end SemiMagicGap5
