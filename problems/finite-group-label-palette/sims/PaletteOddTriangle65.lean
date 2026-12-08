import Std.Tactic

namespace PaletteOddTriangle65

-- All-negative active pair: after gauging by the original middle coloring,
-- equal root flip bits mean no defect; unequal ones mean a routed comparison.
def xorB (a b : Bool) : Bool := a != b

theorem signGauge (a b : Bool) : xorB (xorB (not (xorB a b)) a) b = true := by
  cases a <;> cases b <;> decide

def spin (c a : Bool) : Int := (if c then 1 else -1) + (if a then 4 else 0)

theorem highGauge (c a : Bool) : (-spin c a - spin (!c) a) % 8 = 0 := by
  cases c <;> cases a <;> decide

theorem forbiddenParity (ell a b : Bool) (h : xorB a b = ell) :
    xorB a (!b) != ell := by
  cases ell <;> cases a <;> cases b <;> simp_all [xorB]

def middle (r : Nat) : Bool := (r+1)%2 == 1
def high (r : Nat) : Bool := r == 0 || r == 3

def row (m : List Nat) (i : Nat) : Nat := (List.range 3).foldl (fun s j => s + m[3*i+j]!) 0
def col (m : List Nat) (j : Nat) : Nat := (List.range 3).foldl (fun s i => s + m[3*i+j]!) 0

def matrixOK (m : List Nat) (k : Nat) : Bool :=
  (List.range 3).all fun i => (List.range 3).all fun j =>
    middle (row m i) != middle (col m j) ||
    xorB (high (row m i)) (high (col m j)) != (i == j && i < k)

theorem cubicK33Small : (List.range 3).all (fun k => matrixOK [0,0,0,0,0,0,1,1,1] k) = true := by decide

theorem cubicK33Perfect : matrixOK [1,1,1,1,1,0,1,0,0] 3 = true := by decide

-- Complete arithmetic profile enumeration, with triangle-free edge cap.
def splits (n : Int) : List (Int × Int) :=
  (List.range (n+1).toNat).flatMap fun (x : Nat) =>
    (List.range (n+1-(x:Int)).toNat).map fun (y : Nat) => (Int.ofNat x,Int.ofNat y)
def upto (n : Int) : List Int := (List.range (n+1).toNat).map Int.ofNat
def cap (p f : Int) : Int := if p >= f then p*f else (p+f)*(p+f)/4

def tau (c p d : Int) : Int := if c = 1 then d/3 else min (d/3) (1+(d-max 3 p)/3)

def profileOK (h a k extra cx cy hx hy lx ly fx fy : Int) : Bool := Id.run do
  let c := cx+cy
  let px := hx+lx
  let py := hy+ly
  let p := px+py
  let C := a*(cx-cy)+3*(hx-hy)-(lx-ly)+3*fx+fy
  let z := c+p+fx+fy
  let dz := h*z + (if p == h then extra else 0)
  let M := cap p (fx+fy)+c*p
  let e0 := cx*py+cy*px
  let same := cap px fx + cap py fy + cx*px+cy*py
  let B0 := dz-2*same
  let delta := max 3 (max (dz-2*M) (if c == 1 then h-p else p))
  let b := max delta (B0-2*e0)
  let q := C+2*e0+min (b-2*tau c p b) (min (b+1-2*tau c p (b+1)) (b+2-2*tau c p (b+2)))
  let ex2 := h == 2 && a == -3 && k == 0 && cx == 1 && cy == 0 && hx == 0 && hy == 0 && lx == 2 && ly == 0 && fx == 0 && fy == 0
  let ex3 := h == 3 && a == -3 && extra == 0 && cx == 1 && cy == 0 && hx == 0 && hy == k && lx == 3-k && ly == 0 && fx == 0 && fy == 0 && k <= 1
  let full := c == 1 && p == h && z%2 == 0 && z >= 2*h
  let both := cx+px+fx > 0 && cy+py+fy > 0
  let qfull := C+max B0 (max (2*e0) (if both then 2 else 0))
  return (q > -4 || ex2 || ex3) && (!full || qfull > -4)

def sectorOK (h a k extra : Int) : Bool :=
  ([(0,0),(1,0),(0,1)] : List (Int × Int)).all fun (cx,cy) =>
    (splits k).all fun (hx,hy) => (splits (h-k)).all fun (lx,ly) =>
      let cp := a*(cx-cy)+3*(hx-hy)-(lx-ly)
      (upto ((-4-cp)/3)).all fun fx =>
        (upto (-4-cp-3*fx)).all fun fy => profileOK h a k extra cx cy hx hy lx ly fx fy

def chosenOK (h : Int) : Bool := (upto h).all fun m =>
  let a := if 2*m <= h && !((h == 4 || h == 6) && 2*m == h) then 1 else -3
  let k := if a == 1 then m else h-m
  sectorOK h a k (if h == 3 then 1 else 0)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem smallProfiles : (chosenOK 2 && chosenOK 3 && chosenOK 4 && chosenOK 5) = true := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem regularCubicProfiles : (sectorOK 3 1 0 0 && sectorOK 3 1 1 0 && sectorOK 3 (-3) 0 0 && sectorOK 3 (-3) 1 0) = true := by decide

#print axioms signGauge
#print axioms highGauge
#print axioms forbiddenParity
#print axioms cubicK33Small
#print axioms cubicK33Perfect
#print axioms smallProfiles
#print axioms regularCubicProfiles

end PaletteOddTriangle65
