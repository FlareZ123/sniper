import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PalettePathCycle83

abbrev Vec := List Nat
abbrev Profile := List Vec

def vectors : List Nat → List Vec
  | [] => [[]]
  | n :: ns => (List.range (n+1)).flatMap fun i =>
      (vectors ns).map fun v => i :: v

def fits (a b : Vec) : Bool :=
  (a.zip b).all fun (x,y) => x ≤ y

def subtract (a b : Vec) : Vec :=
  (a.zip b).map fun (x,y) => x-y

def profileAux (types : List Vec) (remaining : Vec) : Nat → List Profile
  | 0 => if remaining.all (· == 0) then [[]] else []
  | fuel+1 =>
      if remaining.all (· == 0) then [[]] else
        (types.zipIdx).flatMap fun (v,i) =>
          if fits v remaining then
            (profileAux (types.drop i) (subtract remaining v) fuel).map (v :: ·)
          else []

def profiles (rows : Vec) : List Profile :=
  profileAux ((vectors rows).filter fun v => v.sum ≥ 2) rows (rows.sum/2)

def edgeList (k : Nat) (cols : Profile) : List (Nat × Nat) :=
  ((List.range k).map fun i => (0,i+1)) ++
  (cols.zipIdx).flatMap fun (col,j) =>
    (col.zipIdx).flatMap fun (n,i) => List.replicate n (i,k+1+j)

def cutSize (edges : List (Nat × Nat)) (mask : Nat) : Nat :=
  (edges.filter fun (u,v) => mask.testBit u != mask.testBit v).length

def cutOK (k : Nat) (cols : Profile) : Bool :=
  let edges := edgeList k cols
  let n := k+1+cols.length
  (List.range (2^n)).all fun mask =>
    if mask % 2 == 1 && mask < 2^n-1 then cutSize edges mask ≥ 2 else true

def rowChoices (counts : List Nat) : List (Nat × Nat) :=
  match counts with
  | [] => [(0,0)]
  | c::cs =>
      (List.range (c+1)).flatMap fun t =>
        (rowChoices cs).map fun (r,m) => (r+t,2*m+t%2)

def rowsFor (cols : Profile) (n : Nat) : List (List (Nat × Nat)) :=
  (List.range n).map fun i => rowChoices (cols.map fun c => c[i]!)

def reach (ds : List Nat) (cols : Profile) : List Nat := Id.run do
  let k := ds.length-1
  let rows := rowsFor cols (k+1)
  let mut seen : List Nat := []
  for x in List.range (2^k) do
    let xsum := ((List.range k).filter (x.testBit ·)).length
    for (r,m) in rows[0]! do
      let r0 := r+xsum
      if r0%2 == (ds[0]!/2)%2 then
        let w := (ds[0]!+2*r0)%8
        let mut acc := [m]
        for j in List.range k do
          let i := j+1
          let xj := if x.testBit j then 1 else 0
          let vals := (rows[i]!.filter fun (r',_) =>
             (r'+xj)%2 == (ds[i]!/2)%2 &&
             (ds[i]!+2*(r'+xj))%8 != w).map Prod.snd
          acc := (acc.flatMap fun a => vals.map fun b => a ^^^ b).eraseDups
        seen := (seen ++ acc).eraseDups
  return seen

def parity (m n : Nat) : Nat :=
  ((List.range n).filter (m.testBit ·)).length % 2

def missing (ds : Vec) (cols : Profile) : List Nat :=
  let target := (ds.map (· / 2)).sum % 2
  let attainable := reach ds cols
  (List.range (2^cols.length)).filter fun m =>
     parity m cols.length == target && !(attainable.contains m)

def census (ds rows : Vec) : Nat × Nat × List (Profile × List Nat) := Id.run do
  let mut valid := 0
  let mut required := 0
  let mut bad := []
  for cols in profiles rows do
    if cutOK (ds.length-1) cols then
      valid := valid+1
      required := required+2^(cols.length-1)
      let mis := missing ds cols
      if !mis.isEmpty then bad := bad ++ [(cols,mis)]
  return (valid,required,bad)

theorem oneCubic :
  census [3,3] [2,2] = (2,3,[([[1,1],[1,1]],[0])]) := by decide

theorem oneQuintic :
  census [3,5] [2,4] = (6,13,[]) := by decide

theorem twoCubic :
  census [3,3,3] [1,2,2] =
    (4,7,[([[0,1,1],[1,1,1]],[1]),
          ([[0,1,2],[1,1,0]],[1]),
          ([[0,2,1],[1,0,1]],[1])]) := by decide

theorem mixed :
  census [3,3,5] [1,2,4] =
    (16,43,[([[0,0,2],[0,1,2],[1,1,0]],[0,3]),
            ([[0,0,3],[0,1,1],[1,1,0]],[0,3]),
            ([[0,1,4],[1,1,0]],[0])]) := by decide

theorem twoQuintic :
  census [3,5,5] [1,4,4] = (71,291,[]) := by decide

#print axioms oneCubic
#print axioms oneQuintic
#print axioms twoCubic
#print axioms mixed
#print axioms twoQuintic
end PalettePathCycle83
