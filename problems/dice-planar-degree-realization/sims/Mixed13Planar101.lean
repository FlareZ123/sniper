import Std
namespace Mixed13Planar101

-- A periodic cell consists of two triangles, either diagonal may be used.
structure Pattern where
  m : Nat
  n : Nat
  flips : List Nat
  codes : List Nat
  hubs : List Nat

def vert (p : Pattern) (i j : Nat) : Nat := (i%p.m)*p.n+j%p.n

def fl (p : Pattern) (i j : Nat) : Nat := p.flips[vert p i j]!

def cd (p : Pattern) (i j a : Nat) : Nat := p.codes[2*vert p i j+a]!

def corners (p : Pattern) (i j a : Nat) : List Nat :=
  let u := vert p i j
  let v := vert p i (j+1)
  let w := vert p (i+1) j
  let z := vert p (i+1) (j+1)
  if fl p i j == 0 then
    if a==0 then [u,v,z] else [u,w,z]
  else if a==0 then [u,v,w] else [z,w,v]

def near (p : Pattern) (i j : Nat) : List (Nat × Nat) :=
  [(i,j),(i+p.m-1,j),(i,j+p.n-1),(i+p.m-1,j+p.n-1)]

def kbase (p : Pattern) (i j : Nat) : Nat :=
  6 + fl p (i+p.m-1) j + fl p i (j+p.n-1)
    - fl p i j - fl p (i+p.m-1) (j+p.n-1)

def inc (k r : Nat) : Nat := if k==1 then 1 else if r==k-2 then 3 else 2

def sumAt (p : Pattern) (i j : Nat) (f : Nat → Nat → Nat) : Nat :=
  ((near p i j).map fun (a,b) =>
    ([0,1].map fun z =>
      let cs := corners p a b z
      let k := cd p a b z
      ((List.range 3).map fun r => if cs[r]! == vert p i j then f k r else 0).sum).sum).sum

def degree (p : Pattern) (i j : Nat) : Nat := kbase p i j + sumAt p i j inc

def endpoints (p : Pattern) (i j : Nat) : Nat :=
  sumAt p i j (fun k r => if k>1 && r != k-2 then 1 else 0)

def allCells (m n : Nat) : List (Nat × Nat) :=
  (List.range m).flatMap fun i => (List.range n).map fun j => (i,j)

def profile (p : Pattern) (d h c f : Nat) : Bool :=
  p.flips.length == p.m*p.n && p.hubs.length == p.m*p.n &&
  p.codes.length == 2*p.m*p.n && p.flips.all (·<=1) && p.hubs.all (·<=1) &&
  p.codes.all (fun k => 1<=k && k<=4) && p.hubs.sum == h &&
  (p.codes.map (fun k => if k==1 then 1 else 2)).sum == c &&
  (p.codes.map (fun k => if k==1 then 0 else 1)).sum == f &&
  (allCells p.m p.n).all (fun (i,j) =>
    let target := if p.hubs[vert p i j]! == 1 then d else 13
    degree p i j == target && endpoints p i j == target%2)

def analytic (d : Nat) : Pattern :=
  let q := d-11
  let cells := allCells q q
  let residue := fun (i,j) => (i+(if d==18 then 2 else 1)*j)%q
  { m:=q, n:=q, flips:=List.replicate (q*q) 0,
    hubs:=cells.map (fun ij => if residue ij==0 then 1 else 0),
    codes:=cells.flatMap (fun ij =>
      let s := residue ij
      if d==14 then (if s==0 then [2,1] else [1,1])
      else if d==16 then (if s==0 then [1,2] else if s==3 then [4,1] else [1,1])
      else [1, if s==0 then 2 else if s==6 then 3 else if s==4 then 4 else 1]) }

def p15 : Pattern := ⟨2,4,List.replicate 8 0,
  [1,4,1,4,1,4,1,4,1,1,1,1,1,1,1,1], [0,0,0,0,1,1,1,1]⟩

def p17 : Pattern := ⟨2,4,List.replicate 8 0,
  [4,2,1,1,1,1,1,1,1,1,2,1,1,1,1,4],[1,0,0,0,0,1,0,0]⟩

def p19 : Pattern := ⟨3,4,[1,0,0,0,0,0,0,0,0,0,0,0],
  [4,4,1,1,1,1,1,4,1,1,2,1,1,1,1,1,1,1,1,3,1,1,4,1],
  [0,1,0,0,1,0,0,0,0,0,0,0]⟩

def p20 : Pattern := ⟨3,6,[0,0,0,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
  [1,1,1,1,1,4,4,1,1,1,1,4,2,1,1,1,1,1,2,1,1,1,1,1,1,3,1,1,4,1,1,1,1,1,1,4],
  [1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0]⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert14 : profile (analytic 14) 14 3 21 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert15 : profile p15 15 4 20 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert16 : profile (analytic 16) 16 5 60 10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert17 : profile p17 17 2 20 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert18 : profile (analytic 18) 18 7 119 21 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert19 : profile p19 19 2 30 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert20 : profile p20 20 2 44 8 = true := by decide

-- Critical profile realizes I,II,III simultaneously. Use doubled counts
-- to avoid fractions, with F2=2F, C2=2C.
theorem criticalRay (H D O C F : Int)
    (hD : D=12*H+2*O) (hF : 2*F=O) (hC : C=2*H+F) :
    3*C+F=D-6*H ∧ 2*C+2*F=D-8*H ∧
    6*C+8*F=3*D-24*H+O := by omega

theorem firstTriple (H D O E C F : Int)
    (h1 : E+3*C+F=D-6*H) (h2 : E+2*C+2*F=D-8*H)
    (h3 : 4*E+6*C+8*F=3*D-24*H+O) :
    E=12*H+2*O-D ∧ 2*C=D-8*H-O ∧ 2*F=D-12*H-O := by omega

theorem upperInactive (H D E C F : Int)
    (hD : D<=20*H) (hE : 0<=E)
    (h1 : E+3*C+F>=D-6*H) (h2 : E+2*C+2*F>=D-8*H) :
    2*E+4*C+3*F>=2*D-18*H := by omega

#print axioms cert14
#print axioms cert15
#print axioms cert16
#print axioms cert17
#print axioms cert18
#print axioms cert19
#print axioms cert20
#print axioms criticalRay
#print axioms firstTriple
#print axioms upperInactive
end Mixed13Planar101
