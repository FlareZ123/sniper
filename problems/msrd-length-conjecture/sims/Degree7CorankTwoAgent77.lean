import Std

/-! Exact finite arithmetic certificate for the binary degree-seven
corank-two extension census. The mathematical reduction to this finite
calculation is in the companion manuscript. This file uses native_decide
for the exhaustive computations, so its trust includes the Lean compiler. -/
namespace Degree7CorankTwo

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def mulRaw (a b : Nat) : Nat := Id.run do
  let mut u := a
  let mut v := b
  let mut c := 0
  for _ in [:7] do
    if v &&& 1 != 0 then c := c ^^^ u
    v := v >>> 1
    u := u <<< 1
    if u &&& 128 != 0 then u := u ^^^ 131
  return c

def mulTable : Array (Array Nat) := (Array.range 128).map fun a =>
  (Array.range 128).map fun b => mulRaw a b

def inverseTable (M : Array (Array Nat)) : Array Nat := (Array.range 128).map fun a =>
  ((Array.range 128).find? fun b => M[a]![b]! == 1).getD 0

def fieldCheck : Bool := Id.run do
  let M := mulTable
  for a in [1:128] do
    let mut count := 0
    for b in [1:128] do
      if M[a]![b]! == 1 then count := count + 1
    if count != 1 then return false
  return true

def frobeniusTable (M : Array (Array Nat)) : Array (Array Nat) := Id.run do
  let mut P := #[Array.range 128]
  for i in [:6] do
    P := P.push ((P[i]!).map fun x => M[x]![x]!)
  return P

def threeSpaces : Array (Array Nat) := Id.run do
  let mut out := #[]
  for p0 in [:7] do
    for p1 in [p0+1:7] do
      for p2 in [p1+1:7] do
        let ps := #[p0,p1,p2]
        let mut slots : Array (Nat × Nat) := #[]
        for i in [:3] do
          for j in [ps[i]!+1:7] do
            if !ps.contains j then slots := slots.push (i,j)
        for bits in [:2^slots.size] do
          let mut rows := ps.map (fun p => 1 <<< p)
          for k in [:slots.size] do
            if (bits >>> k) &&& 1 != 0 then
              let (i,j) := slots[k]!
              rows := rows.set! i (rows[i]! ||| (1 <<< j))
          out := out.push rows
  return out

def normals (s : Nat) (M P : Array (Array Nat)) : Array (Array Nat) := Id.run do
  let E := (Array.range 7).filter fun j => j != 0 && j != s
  let mut H := #[]
  for b in threeSpaces do
    let a := b[0]!
    let x := b[1]!
    let y := b[2]!
    let A := M[x]![P[s]![y]!]! ^^^ M[y]![P[s]![x]!]!
    let B := M[a]![P[s]![y]!]! ^^^ M[y]![P[s]![a]!]!
    let C := M[a]![P[s]![x]!]! ^^^ M[x]![P[s]![a]!]!
    H := H.push (E.map fun e => M[A]![P[e]![a]!]! ^^^ M[B]![P[e]![x]!]! ^^^ M[C]![P[e]![y]!]!)
  return H

/- For c_i=c_j=1, all earlier other coordinates zero, restrict
   h.c=0 to the remaining 4-j field variables. Normalize the last
   coefficient to one when it is nonzero. -/
def restricted (i j : Nat) (M : Array (Array Nat)) (I : Array Nat)
    (H : Array (Array Nat)) : Array (Array Nat) := H.map fun h => Id.run do
  let c := h[i]! ^^^ h[j]!
  let mut a := #[c,0,0,h[4]!]
  if j == 1 then a := a.set! 1 h[2]! |>.set! 2 h[3]!
  if j == 2 then a := a.set! 1 h[3]!
  if h[4]! != 0 then
    a := a.map fun v => M[v]![I[h[4]!]!]!
  return a

/- Exact cover of each normalized chart. For each prefix, a constraint
   with zero final coefficient either covers all final values or none;
   a constraint with final coefficient one covers the single value v.
   The 128-bit mask records those covered values. -/
def coveredChart (i j : Nat) (M : Array (Array Nat)) (I : Array Nat)
    (H : Array (Array Nat)) : Bool := Id.run do
  if j == 4 then return H.any fun h => h[i]! == h[j]!
  let R := restricted i j M I H
  let all : Nat := (1 <<< 128) - 1
  for p in [:128^(3-j)] do
    let x := p % 128
    let y := p / 128
    let mut covered := 0
    for h in R do
      let v := h[0]! ^^^ M[h[1]!]![x]! ^^^ M[h[2]!]![y]!
      if h[3]! == 0 then
        if v == 0 then
          covered := all
          break
      else
        covered := covered ||| (1 <<< v)
        if covered == all then break
    if covered != all then return false
  return true

def census (s : Nat) : Nat × Array Nat × Bool := Id.run do
  let M := mulTable
  let P := frobeniusTable M
  let I := inverseTable M
  let H := normals s M P
  let E := (Array.range 7).filter fun j => j != 0 && j != s
  let mut mono := #[]
  for i in [:5] do
    if H.all (fun h => h[i]! != 0) then mono := mono.push E[i]!
  let mut ok := true
  for i in [:5] do
    for j in [i+1:5] do
      if !coveredChart i j M I H then ok := false
  return (H.size, mono, ok)

theorem field_check : fieldCheck = true := by native_decide

theorem case_one : census 1 = (11811, #[2,4,6], true) := by native_decide

theorem case_two : census 2 = (11811, #[1,4,5], true) := by native_decide

theorem case_three : census 3 = (11811, #[4,5,6], true) := by native_decide

#print axioms field_check
#print axioms case_one
#print axioms case_two
#print axioms case_three
end Degree7CorankTwo
