import Std

namespace PaletteLocalDirector

-- Localized Lovasz cut estimate. Separate components meeting K from the rest.
theorem local3 (e d t d0 t0 C eta : Int)
    (h : 3*t <= d) (h0 : 2*t0 <= d0) (he : e >= 0)
    (eq : 2*eta = 2*e+d+d0-2*t-2*t0+C) :
    6*eta >= (2*e+d)+4*e+3*C := by omega

theorem local4 (e d t d0 t0 C eta : Int)
    (h : 4*t <= d) (h0 : 2*t0 <= d0) (he : e >= 0)
    (eq : 2*eta = 2*e+d+d0-2*t-2*t0+C) :
    4*eta >= (2*e+d)+2*e+2*C := by omega

theorem localFull (e d0 t0 C eta : Int)
    (h0 : 2*t0 <= d0) (eq : 2*eta=2*e+d0-2*t0+C) :
    2*eta >= 2*e+C := by omega

theorem round (eta : Int) (hp : eta%2=0) (h : 2*eta > -4) : eta>=0 := by omega

theorem proper3 (eta q r : Int) (hp : eta%2=0) (hq : q > -15)
    (hr : r>=1) (h : 6*eta>=q+3*r) : eta>=0 := by omega

theorem proper4 (eta q : Int) (hp : eta%2=0) (hq : q > -8)
    (h : 4*eta>=q) : eta>=0 := by omega

theorem special (eta e d t d0 t0 C : Int) (hp : eta%2=0)
    (he : e>=1) (hd : d>=5) (hpar : d%2=0) (ht : 4*t<=d)
    (h0 : 2*t0<=d0) (hc : C>= -8)
    (eq : 2*eta=2*e+d+d0-2*t-2*t0+C) : eta>=0 := by omega

-- A36's exact profiles, restricted to cuts containing ALL of K. Unlike the
-- global proof, arbitrary h and a cut containing zero or one odd vertices
-- are possible here. A36's existing proper-cut certificate is reused as is.
def sectors : List (List Nat) := [
  [0,0], [0,0,1], [0,0,1,1], [0,0,2,1,1], [0,0,2,1,1,1],
  [0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1,1],
  [0,0,0,0,2,2,1,1,1,1], [0,0,0,0,0,2,1,1,1,1,1],
  [0,0,0,0,0,2,1,1,1,1,1,1]]
def D (h c p a z : Int) : Int :=
  c*(h-p) + a*max (h-z) 0 + p*max (h-a-c) (1-c) + (z-p)*max (h-a) 0

def lowerD (sec : Nat) (h c p f : Int) : Int :=
  if sec == 2 then
    min (D h c p 0 (p+f)) (min (D h c p (h-1) (p+f)) (D h c p h (p+f)))
  else min (D h c p f p) (D h c p f (max p h))

def cp (sec : Nat) (cx cy hx hy lx ly : Int) : Int :=
  if sec == 2 then 2*(cx-cy)+2*(hx-hy)-2*(lx-ly)
  else (if sec == 1 then 4 else 0)*(cx-cy)-4*(hx-hy)

def exception (h k : Nat) (cx cy hx hy lx ly fx fy : Int) : Bool :=
  (h==1 && k==1 && cx==1 && cy==0 && hx==1 && hy==0 && lx==0 && ly==0 && fx==0 && fy==0) ||
  ((h==7 && k==4 || h==9 && k==5) && cx==0 && cy==1 && hx==0 && hy==Int.ofNat k && lx==0 && ly==Int.ofNat (h-k) && fx==0 && fy==0)

def checkFull (h k : Nat) : Bool :=
  let sec := (sectors[h-1]!).getD k 0
  let high := if sec == 1 then h-k else k
  ([(1,0),(0,1)] : List (Int × Int)).all fun (cx,cy) =>
  (List.range (high+1)).all fun hx =>
  (List.range (h-high+1)).all fun lx =>
    let hy := high-hx
    let ly := h-high-lx
    let C0 := cp sec cx cy hx hy lx ly
    if C0 >= -3 then true else
      let budget := ((-4-C0).toNat)/2
      (List.range (budget+1)).all fun fx =>
      (List.range (budget-fx+1)).all fun fy =>
        if sec != 2 && fx+fy<h-1 then true else
          let e0 := cx*(hy+ly)+cy*(hx+lx)
          let L := lowerD sec h cx (hx+lx) fx + lowerD sec h cy (hy+ly) fy
          let C := C0+2*(Int.ofNat fx+Int.ofNat fy)
          let B := max (2*((L+1)/2)) (2*e0)+C
          B > -4 || (B == -4 && exception h k cx cy hx hy lx ly fx fy)

def row (h : Nat) := (List.range (h+1)).all (checkFull h)
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem row1 : row 1 = true := by decide
theorem row2 : row 2 = true := by decide
theorem row3 : row 3 = true := by decide
theorem row4 : row 4 = true := by decide
theorem row5 : row 5 = true := by decide
theorem row6 : row 6 = true := by decide
theorem row7 : row 7 = true := by decide
theorem row8 : row 8 = true := by decide
theorem row9 : row 9 = true := by decide
theorem row10 : row 10 = true := by decide
theorem row11 : row 11 = true := by decide
#print axioms local3
#print axioms local4
#print axioms localFull
#print axioms round
#print axioms proper3
#print axioms proper4
#print axioms special
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
#print axioms row7
#print axioms row8
#print axioms row9
#print axioms row10
#print axioms row11
end PaletteLocalDirector
