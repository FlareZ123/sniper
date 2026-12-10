import Std
namespace TernaryE3Onset104
abbrev V := Int × Int
def row0 (j : Nat) : V := (j, 3-Int.ofNat j)
def row1 (j : Nat) : V := (-1, j)
def row2 (j : Nat) : V := (3-Int.ofNat j, -1)
def sub (a b : V) : V := (a.1-b.1,a.2-b.2)
def det (a b : V) : Int := a.1*b.2-a.2*b.1
def smithFirst (a b : V) : Nat := Nat.gcd (Nat.gcd a.1.natAbs a.2.natAbs) (Nat.gcd b.1.natAbs b.2.natAbs)
def smithOK (i j k : Nat) : Bool :=
  let a := sub (row1 j) (row0 i)
  let b := sub (row2 k) (row0 i)
  smithFirst a b == 1 && [4,5,6,7,8,10,13].contains (det a b).natAbs
theorem smith_all : (List.range 4).all (fun i => (List.range 4).all (fun j => (List.range 4).all (smithOK i j))) = true := by decide
def ps : List Nat := [1,2,3,4,5,6,7,8,10,13]
def residuals : List Nat := [4,6,7,8,10,13]
def label (p a b : Nat) (w : V) : Nat := ((Int.ofNat a*w.1+Int.ofNat b*w.2) % Int.ofNat p).toNat
def level (p a b E : Nat) : List Nat :=
  (List.range (E+1)).flatMap fun i => (List.range (E+1-i)).map fun j => (i*a+j*b)%p
def localMax (p a b E h : Nat) : Bool :=
  (E==0 || !(level p a b (E-1)).contains h) &&
  [0,a,b].all (fun l => (level p a b E).contains ((h+l)%p))
def hasLower (p a b : Nat) : Bool :=
  (List.range 3).any (fun E => (List.range p).any (localMax p a b E))
def alignedOK (p a b i j k : Nat) : Bool :=
  let h := label p a b (row0 i)
  if label p a b (row1 j) == h && label p a b (row2 k) == h then
    hasLower p a b || (residuals.contains p && !(level p a b 2).contains h)
  else true
def labelBatch (p : Nat) : Bool := (List.range p).all fun a => (List.range p).all fun b =>
  Nat.gcd (Nat.gcd a b) p != 1 ||
    (List.range 4).all fun i => (List.range 4).all fun j => (List.range 4).all (alignedOK p a b i j)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem labels_all : ps.all labelBatch = true := by decide
-- The high quotient is Z/m, with image of (s,t) = a*s+b*t.
def image (m a b s t : Nat) : Nat := (a*s+b*t)%m
def rectangle (m a b S T : Nat) : List Nat :=
  ((List.range (S+1)).flatMap (fun s => (List.range (T+1)).map (image m a b s))).eraseDups
def triangle (m a b D : Nat) : List Nat :=
  ((List.range (D+1)).flatMap (fun s => (List.range (D+1-s)).map (image m a b s))).eraseDups
def diameter (m a b : Nat) : Nat :=
  ((List.range (2*m-1)).find? (fun D => (triangle m a b D).length==m)).getD (2*m)
def rectCover (m a b : Nat) : Bool :=
  let D := diameter m a b
  let rs := (List.range (D+1)).map (fun S => rectangle m a b S (D-S))
  (List.range m).all fun x => (List.range m).all fun y =>
    rs.any fun r => r.any fun z => r.contains ((z+x)%m) && r.contains ((z+y)%m)
def unitNorm (m a b : Nat) : Bool :=
  (List.range m).any fun r => Nat.gcd r m==1 &&
    ((r*a)%m==1 || (r*b)%m==1 ||
      (m==6 && (((r*a)%m==2 && (r*b)%m==3) || ((r*a)%m==3 && (r*b)%m==2))) ||
      (m==10 && (((r*a)%m==2 && (r*b)%m==5) || ((r*a)%m==5 && (r*b)%m==2))))
def normBatch (m : Nat) : Bool := (List.range m).all fun a => (List.range m).all fun b =>
  Nat.gcd (Nat.gcd a b) m != 1 || unitNorm m a b
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem norms_all : residuals.all normBatch = true := by decide
def coverBatch (m : Nat) : Bool := (List.range (m-1)).all (rectCover m 1)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles4 : coverBatch 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles6 : coverBatch 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles7 : coverBatch 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles8 : coverBatch 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles10 : coverBatch 10 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rectangles13 : coverBatch 13 = true := by decide
theorem nonunit6 : rectCover 6 2 3 = true := by decide
theorem nonunit10 : rectCover 10 2 5 = true := by decide
-- B = floor(2*m/3), A = ceil(B/2). For diagonal kernels,
-- whenever floor(m/2) <= r < B, 2*A*(r+1) <= r*m.
def balanceBatch (m : Nat) : Bool := (List.range (2*m/3)).all fun r =>
  r < m/2 || 2*((2*m/3+1)/2)*(r+1) <= r*m
theorem diagonal_balance : residuals.all balanceBatch = true := by decide
theorem low_cut (q : Nat) (hq : 0 < q) : 2*(2*q/3) <= 2*q-2 := by omega
#print axioms smith_all
#print axioms labels_all
#print axioms norms_all
#print axioms rectangles4
#print axioms rectangles6
#print axioms rectangles7
#print axioms rectangles8
#print axioms rectangles10
#print axioms rectangles13
#print axioms nonunit6
#print axioms nonunit10
#print axioms diagonal_balance
#print axioms low_cut
end TernaryE3Onset104
