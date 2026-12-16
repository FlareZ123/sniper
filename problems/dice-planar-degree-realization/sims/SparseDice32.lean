import Lean

namespace SparseDice32

-- Coordinates 2,3,4,5,6. All profiles are vertex multiplicities.
def e (k : Nat) : List Nat := (List.range 5).map fun i => if i+2=k then 1 else 0
def U0 : List Nat := [0,0,1,0,0]
def U1 : List Nat := [0,1,0,1,0]
def U2 : List Nat := [1,0,0,0,1]
def O : List Nat := [0,2,0,0,1]
def W : List Nat := [1,0,0,2,0]
def B : List Nat := [0,4,8,2,1]
def combination (v : List (Nat × List Nat)) : List Nat :=
  (List.range 5).map fun i => v.foldl (fun s (c,w) => s+c*w[i]!) 0
def curvature (v : List Nat) : Int :=
  (List.range 5).foldl (fun (s : Int) (i : Nat) => s+(2-(Int.ofNat i))*(Int.ofNat v[i]!)) 0

theorem slopes_zero : ([U0,U1,U2,O,W,B].map curvature).all (·=0)=true := by decide

theorem outer_critical : combination [(3,U2),(2,U1),(4,U0),(1,O),(1,W)]=[4,4,4,4,4] := by decide

theorem bip_critical : combination [(15,U2),(12,U1),(8,U0),(1,B),(1,W)]=[16,16,16,16,16] := by decide

theorem bip_critical_min3 : combination [(1,U0),(1,U1)]=[0,1,1,1,0] := by decide

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, m => (List.range (n+1)).foldl (fun s j =>
      let minor := (m.drop 1).map (fun row => (row.take j) ++ (row.drop (j+1)))
      s + (if j%2=0 then 1 else -1) * (m[0]![j]!) * det n minor) 0

def matrix (rows : List Nat) (cols : List (List Nat)) : List (List Int) :=
  rows.map (fun k => cols.map (fun c => Int.ofNat c[k-2]!))

theorem rank4 : det 4 (matrix [2,3,4,5] [U0,U1,U2,W]) ≠ 0 := by decide

theorem rank2 : det 2 (matrix [3,4] [U0,U1]) ≠ 0 := by decide

-- Boundary profiles in the exact affine families from the prose proof.
def outerCaps : List (List Nat) := [[2,2,0,0,0],[2,2,0,0,0],[4,0,2,2,0],[2,2,1,0,0],[2,2,2,0,0]]
def bipCaps : List (List Nat) := [[0,8,0,0,0],[0,8,4,0,0],[4,0,8,0,0],[2,4,4,0,0],[0,12,6,0,2]]

theorem outer_boundary_curvature : (outerCaps.map curvature).all (·=6)=true := by decide

theorem bip_boundary_curvature : (bipCaps.map curvature).all (·=8)=true := by decide

-- Upper obstruction for uniform dice numbered 1,...,d, d>=7:
-- multiplying E[X+2*1_{X=1}]>4 by 2d gives this inequality.
theorem upper_threshold (d : Nat) (h : 7 ≤ d) : 8*d < d*(d+1)+4 := by
  have h1 : 8 ≤ d+1 := by omega
  have h2 := Nat.mul_le_mul_left d h1
  rw [Nat.mul_comm d 8] at h2
  omega

theorem min3_blocks (n : Nat) (h : 2 ≤ n) : ∃ a b : Nat, n=2*a+3*b := by
  by_cases hp : n%2=0
  · exact ⟨n/2,0,by omega⟩
  · exact ⟨(n-3)/2,1,by omega⟩

theorem cubic_bip_reserve (n : Nat) (hn : 42≤n) (hp : n%2=0) :
    ∃ a b : Nat, n=8*a+14*b := by
  have h : n%8<8 := Nat.mod_lt n (by decide)
  have he : n%8=0 ∨ n%8=2 ∨ n%8=4 ∨ n%8=6 := by omega
  rcases he with h0|h2|h4|h6
  · exact ⟨n/8,0,by omega⟩
  · exact ⟨(n-42)/8,3,by omega⟩
  · exact ⟨(n-28)/8,2,by omega⟩
  · exact ⟨(n-14)/8,1,by omega⟩

-- Four high-degree repair gadgets (counts of degrees 3,4,5),
-- followed by the two cubic filler sizes.
def highRepairs : List (List Nat) := [[14,2,0],[22,3,0],[12,0,2],[23,0,3]]

theorem repair_cost : highRepairs.all (fun v => v[0]! ≤ 8*(v[1]!+v[2]!)) = true := by decide
theorem repair_parity : highRepairs.all (fun v => (3*v[0]!+4*v[1]!+5*v[2]!)%2=0) = true := by decide

-- Simple exact graph-list model for the cylinder flips. Each edge stored as
-- ordered pair; the degree function counts incidences, not geometric facts.
abbrev Edge := Nat × Nat

def edge (a b : Nat) : Edge := (min a b,max a b)
def vid (w i j : Nat) : Nat := j*w+i%w

def cylinder (w h : Nat) : List Edge :=
  ((List.range (h+1)).flatMap fun j =>
      (List.range w).map fun i => edge (vid w i j) (vid w (i+1) j)) ++
  ((List.range h).flatMap fun j =>
      (List.range w).map fun i => edge (vid w i j) (vid w i (j+1))) ++
  ((List.range (w/2-2)).flatMap fun k =>
      [edge (vid w 0 0) (vid w (2*k+3) 0),edge (vid w 0 h) (vid w (2*k+3) h)])

def fl (w i j : Nat) : Edge × Edge :=
  (edge (vid w i j) (vid w i (j+1)),
   edge (vid w (i+w-1) j) (vid w (i+1) (j+1)))

def change (es : List Edge) (fs : List (Edge × Edge)) : List Edge :=
  es.filter (fun x => !(fs.map Prod.fst).contains x) ++ fs.map Prod.snd

def degree (es : List Edge) (v : Nat) : Nat :=
  (es.filter fun (a,b) => a==v || b==v).length

def graphProfile (es : List Edge) (n : Nat) : List Nat :=
  (List.range 5).map fun i => ((List.range n).map (degree es)).count (i+2)

def stripFlips (t : Nat) : List (Edge × Edge) :=
  (List.range t).flatMap fun r => (List.range 3).map fun k => fl 6 (2*k) (2*r+1)

def doubleFlips (t : Nat) : List (Edge × Edge) :=
  (List.range t).flatMap fun r => (List.range 2).flatMap fun s =>
    [fl 10 (5*s+1) (3*r+1),fl 10 (5*s+3) (3*r+2)]

-- These exact finite instances check the indexing of the parametric proof.
theorem strip_example : graphProfile (change (cylinder 6 5) (stripFlips 2)) 36 = [0,20,4,12,0] := by decide

theorem double_example : graphProfile (change (cylinder 10 7) (doubleFlips 2)) 80 = [0,28,38,8,6] := by decide

#print axioms slopes_zero
#print axioms outer_critical
#print axioms bip_critical
#print axioms bip_critical_min3
#print axioms rank4
#print axioms rank2
#print axioms outer_boundary_curvature
#print axioms bip_boundary_curvature
#print axioms upper_threshold
#print axioms min3_blocks
#print axioms cubic_bip_reserve
#print axioms repair_cost
#print axioms repair_parity
#print axioms strip_example
#print axioms double_example

end SparseDice32
