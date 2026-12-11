import Lean

namespace MasonRank90

/-- Mod 31 specialization of k = 2^(-1/4) is 2, h=k^2 is 4. -/
def k : Nat := 2
def h : Nat := k*k % 31
def half : Nat := 16

def modSub (a b : Nat) : Nat := (a + 31 - b) % 31
abbrev Point := Nat × Nat × Nat

/-- A set bit chooses an inward pyramid apex; mask=0 is all outward. -/
def signedH (mask i : Nat) : Nat := if mask / 2^i % 2 == 0 then h else 31-h

def points (mask : Nat) : List Point := [
 (half,half,0), (31-half,half,0), (31-half,31-half,0), (half,31-half,0),
 (half,half,1), (31-half,half,1), (31-half,31-half,1), (half,31-half,1),
 (0,0,(1+signedH mask 0)%31), (0,(half+signedH mask 1)%31,half),
 ((62-half-signedH mask 2)%31,0,half), (0,(62-half-signedH mask 3)%31,half),
 ((half+signedH mask 4)%31,0,half),
 (0,h,31-k), (31-h,0,31-k), (0,31-h,31-k), (h,0,31-k),
 (0,0,(62-k-signedH mask 5)%31)]

abbrev Face := Nat × Nat × Nat
abbrev Edge := Nat × Nat

def fan (ring : List Nat) (apex : Nat) : List Face := (List.range ring.length).map fun i =>
  (ring[i]!, ring[(i+1)%ring.length]!, apex)

def faces : List Face := fan [4,5,6,7] 8 ++
  (List.range 4).flatMap (fun i =>
    let j := (i+1)%4
    fan [i,j,j+4,i+4] (9+i)) ++
  (List.range 4).flatMap (fun i =>
    let j := (i+1)%4
    [(i,j,13+i),(j,13+i,13+j)]) ++ fan [13,14,15,16] 17

def mkEdge (i j : Nat) : Edge := (min i j,max i j)
def faceEdges : List Edge := faces.flatMap fun (i,j,l) => [mkEdge i j,mkEdge j l,mkEdge l i]
def edges : List Edge := (List.range 18).flatMap fun i =>
  ((List.range 18).filter fun j => i<j && faceEdges.contains (i,j)).map fun j => (i,j)

def component (p : Point) (j : Nat) := if j=0 then p.1 else if j=1 then p.2.1 else p.2.2

def squaredDist (p q : Point) : Nat :=
  ((modSub p.1 q.1)^2+(modSub p.2.1 q.2.1)^2+(modSub p.2.2 q.2.2)^2)%31

def minorCols : List Nat := List.range 47 ++ [48]

def minor (mask : Nat) : List (List Nat) := edges.map fun (i,j) => minorCols.map fun c =>
  let t := c/3
  let l := c%3
  if t=i then modSub (component (points mask)[i]! l) (component (points mask)[j]! l)
  else if t=j then modSub (component (points mask)[j]! l) (component (points mask)[i]! l)
  else 0

def inverse31 (x : Nat) : Nat := [0,1,16,21,8,25,26,9,4,7,28,17,13,12,20,29,2,11,19,18,14,3,24,27,22,5,6,23,10,15,30][x]!

def pivot : List (List Nat) → Option (Nat × List Nat × List (List Nat))
  | [] => none
  | row::rs => if row.headD 0 != 0 then some (0,row,rs) else
      match pivot rs with
      | none => none
      | some (j,p,rest) => some (j+1,p,row::rest)

def elim (p row : List Nat) : List Nat :=
  let m := row.headD 0 * inverse31 (p.headD 0) % 31
  List.zipWith (fun a b => modSub a (m*b%31)) row.tail p.tail

def det31 : Nat → List (List Nat) → Nat
  | 0,_ => 1
  | n+1,rows => match pivot rows with
    | none => 0
    | some (j,p,rs) =>
      let sign := if j%2=0 then 1 else 30
      sign * p.headD 0 * det31 n (rs.map (elim p)) % 31

theorem specialization : 2*k^4 % 31 = 1 ∧ h=4 ∧ 2*half%31=1 := by decide

theorem counts : (points 0).length=18 ∧ faces.length=32 ∧ edges.length=48 := by decide

theorem inverseTable : ∀ i ∈ (List.range 31), i ≠ 0 → i * inverse31 i % 31 = 1 := by decide

theorem unitEdges : edges.all (fun (i,j) => squaredDist (points 0)[i]! (points 0)[j]! == 1) = true := by decide

theorem minorShape : (minor 0).length = 48 ∧ (minor 0).all (fun row => row.length==48)=true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rankCertificate : det31 48 (minor 0) = 6 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case0 : det31 48 (minor 0) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case1 : det31 48 (minor 1) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case2 : det31 48 (minor 2) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case3 : det31 48 (minor 3) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case4 : det31 48 (minor 4) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case5 : det31 48 (minor 5) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case6 : det31 48 (minor 6) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case7 : det31 48 (minor 7) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case8 : det31 48 (minor 8) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case9 : det31 48 (minor 9) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case10 : det31 48 (minor 10) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case11 : det31 48 (minor 11) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case12 : det31 48 (minor 12) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case13 : det31 48 (minor 13) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case14 : det31 48 (minor 14) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case15 : det31 48 (minor 15) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case16 : det31 48 (minor 16) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case17 : det31 48 (minor 17) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case18 : det31 48 (minor 18) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case19 : det31 48 (minor 19) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case20 : det31 48 (minor 20) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case21 : det31 48 (minor 21) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case22 : det31 48 (minor 22) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case23 : det31 48 (minor 23) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case24 : det31 48 (minor 24) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case25 : det31 48 (minor 25) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case26 : det31 48 (minor 26) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case27 : det31 48 (minor 27) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case28 : det31 48 (minor 28) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case29 : det31 48 (minor 29) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case30 : det31 48 (minor 30) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case31 : det31 48 (minor 31) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case32 : det31 48 (minor 32) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case33 : det31 48 (minor 33) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case34 : det31 48 (minor 34) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case35 : det31 48 (minor 35) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case36 : det31 48 (minor 36) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case37 : det31 48 (minor 37) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case38 : det31 48 (minor 38) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case39 : det31 48 (minor 39) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case40 : det31 48 (minor 40) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case41 : det31 48 (minor 41) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case42 : det31 48 (minor 42) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case43 : det31 48 (minor 43) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case44 : det31 48 (minor 44) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case45 : det31 48 (minor 45) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case46 : det31 48 (minor 46) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case47 : det31 48 (minor 47) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case48 : det31 48 (minor 48) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case49 : det31 48 (minor 49) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case50 : det31 48 (minor 50) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case51 : det31 48 (minor 51) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case52 : det31 48 (minor 52) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case53 : det31 48 (minor 53) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case54 : det31 48 (minor 54) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case55 : det31 48 (minor 55) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case56 : det31 48 (minor 56) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case57 : det31 48 (minor 57) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case58 : det31 48 (minor 58) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case59 : det31 48 (minor 59) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case60 : det31 48 (minor 60) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case61 : det31 48 (minor 61) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case62 : det31 48 (minor 62) != 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem case63 : det31 48 (minor 63) != 0 := by decide

#print axioms specialization
#print axioms counts
#print axioms inverseTable
#print axioms unitEdges
#print axioms minorShape
#print axioms rankCertificate
#print axioms case0
#print axioms case1
#print axioms case2
#print axioms case3
#print axioms case4
#print axioms case5
#print axioms case6
#print axioms case7
#print axioms case8
#print axioms case9
#print axioms case10
#print axioms case11
#print axioms case12
#print axioms case13
#print axioms case14
#print axioms case15
#print axioms case16
#print axioms case17
#print axioms case18
#print axioms case19
#print axioms case20
#print axioms case21
#print axioms case22
#print axioms case23
#print axioms case24
#print axioms case25
#print axioms case26
#print axioms case27
#print axioms case28
#print axioms case29
#print axioms case30
#print axioms case31
#print axioms case32
#print axioms case33
#print axioms case34
#print axioms case35
#print axioms case36
#print axioms case37
#print axioms case38
#print axioms case39
#print axioms case40
#print axioms case41
#print axioms case42
#print axioms case43
#print axioms case44
#print axioms case45
#print axioms case46
#print axioms case47
#print axioms case48
#print axioms case49
#print axioms case50
#print axioms case51
#print axioms case52
#print axioms case53
#print axioms case54
#print axioms case55
#print axioms case56
#print axioms case57
#print axioms case58
#print axioms case59
#print axioms case60
#print axioms case61
#print axioms case62
#print axioms case63
end MasonRank90
