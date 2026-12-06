import Std

namespace PaletteThree36

def splits (n : Nat) : List (Int × Int) :=
  (List.range (n+1)).flatMap fun x => (List.range (n-x+1)).map fun y => (Int.ofNat x,Int.ofNat y)

def centerPositions : List (Int × Int) := [(0,0),(1,0),(0,1)]

-- Rows h=1,...,11; columns k=0,...,h. Sector 0,1,2 as in the proof.
def sectors : List (List Nat) := [
  [0,0], [0,0,1], [0,0,1,1], [0,0,2,1,1], [0,0,2,1,1,1],
  [0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1,1],
  [0,0,0,0,2,2,1,1,1,1], [0,0,0,0,0,2,1,1,1,1,1],
  [0,0,0,0,0,2,1,1,1,1,1,1]]

def sector (h k : Nat) : Nat := ((sectors[h-1]!).getD k 0)

-- h is minimum degree in K; c indicates the center is in the side,
-- p is number of pinned B-vertices in the side, a free A, z total B.
def D (h c p a z : Int) : Int :=
  c*(h-p) + a*max (h-z) 0 + p*max (h-a-c) (1-c) + (z-p)*max (h-a) 0

-- Analytic piecewise-affine minimization over the zero-cost vertices.
def lowerD (sec : Nat) (h c p f : Int) : Int :=
  if sec == 2 then
    min (D h c p 0 (p+f)) (min (D h c p (h-1) (p+f)) (D h c p h (p+f)))
  else min (D h c p f p) (D h c p f (max p h))

def cp (sec : Nat) (cx cy hx hy lx ly : Int) : Int :=
  if sec == 2 then 2*(cx-cy)+2*(hx-hy)-2*(lx-ly)
  else (if sec == 1 then 4 else 0)*(cx-cy)-4*(hx-hy)

-- The one equality profile requiring actual degree residues and even Z.
def exceptional (h k sec : Nat) (cx cy hx hy lx ly fx fy : Int) : Bool :=
  h == 3 && k == 2 && sec == 1 && cx == 0 && cy == 1 &&
  hx == 1 && hy == 0 && lx == 0 && ly == 0 && fx == 0 && fy == 0

def profileOK (h k sec high : Nat) (cx cy hx hy lx ly fx fy : Int) : Bool :=
  let px := hx+lx
  let py := hy+ly
  let e := cx*py+cy*px
  let dd := lowerD sec h cx px fx + lowerD sec h cy py fy
  let C := cp sec cx cy hx hy lx ly + 2*(fx+fy)
  let q3 := max dd (2*e+3) + 4*e + 3*C
  let q4 := max dd (2*e+4) + 2*e + 2*C
  let full := cx+cy==1 && hx+hy==Int.ofNat high && lx+ly==Int.ofNat (h-high) &&
              (sec==2 || fx+fy>=Int.ofNat h-1)
  let q3f := max dd (2*e) + 4*e + 3*C
  let q4f := max dd (2*e) + 2*e + 2*C
  q3 > -15 &&
  (q4 > -8 || (q4 == -8 && exceptional h k sec cx cy hx hy lx ly fx fy)) &&
  (!full || (q3f > -18 && (h%2 != 0 || h<4 || q4f > -8)))

def allProfiles (h k : Nat) : Bool :=
  let sec := sector h k
  let high := if sec == 1 then h-k else k
  centerPositions.all fun (cx,cy) =>
  (splits high).all fun (hx,hy) =>
  (splits (h-high)).all fun (lx,ly) =>
    let C0 := cp sec cx cy hx hy lx ly
    if C0 >= -3 then true else
      let budget := ((-4-C0).toNat)/2
      (List.range (budget+1)).all fun fx =>
      (List.range (budget-fx+1)).all fun fy =>
        profileOK h k sec high cx cy hx hy lx ly fx fy

def checkRow (h : Nat) : Bool := (List.range (h+1)).all (allProfiles h)

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem profile_1_0 : allProfiles 1 0 = true := by decide
theorem profile_1_1 : allProfiles 1 1 = true := by decide
theorem profile_2_0 : allProfiles 2 0 = true := by decide
theorem profile_2_1 : allProfiles 2 1 = true := by decide
theorem profile_2_2 : allProfiles 2 2 = true := by decide
theorem profile_3_0 : allProfiles 3 0 = true := by decide
theorem profile_3_1 : allProfiles 3 1 = true := by decide
theorem profile_3_2 : allProfiles 3 2 = true := by decide
theorem profile_3_3 : allProfiles 3 3 = true := by decide
theorem profile_4_0 : allProfiles 4 0 = true := by decide
theorem profile_4_1 : allProfiles 4 1 = true := by decide
theorem profile_4_2 : allProfiles 4 2 = true := by decide
theorem profile_4_3 : allProfiles 4 3 = true := by decide
theorem profile_4_4 : allProfiles 4 4 = true := by decide
theorem profile_5_0 : allProfiles 5 0 = true := by decide
theorem profile_5_1 : allProfiles 5 1 = true := by decide
theorem profile_5_2 : allProfiles 5 2 = true := by decide
theorem profile_5_3 : allProfiles 5 3 = true := by decide
theorem profile_5_4 : allProfiles 5 4 = true := by decide
theorem profile_5_5 : allProfiles 5 5 = true := by decide
theorem profile_6_0 : allProfiles 6 0 = true := by decide
theorem profile_6_1 : allProfiles 6 1 = true := by decide
theorem profile_6_2 : allProfiles 6 2 = true := by decide
theorem profile_6_3 : allProfiles 6 3 = true := by decide
theorem profile_6_4 : allProfiles 6 4 = true := by decide
theorem profile_6_5 : allProfiles 6 5 = true := by decide
theorem profile_6_6 : allProfiles 6 6 = true := by decide
theorem profile_7_0 : allProfiles 7 0 = true := by decide
theorem profile_7_1 : allProfiles 7 1 = true := by decide
theorem profile_7_2 : allProfiles 7 2 = true := by decide
theorem profile_7_3 : allProfiles 7 3 = true := by decide
theorem profile_7_4 : allProfiles 7 4 = true := by decide
theorem profile_7_5 : allProfiles 7 5 = true := by decide
theorem profile_7_6 : allProfiles 7 6 = true := by decide
theorem profile_7_7 : allProfiles 7 7 = true := by decide
theorem profile_8_0 : allProfiles 8 0 = true := by decide
theorem profile_8_1 : allProfiles 8 1 = true := by decide
theorem profile_8_2 : allProfiles 8 2 = true := by decide
theorem profile_8_3 : allProfiles 8 3 = true := by decide
theorem profile_8_4 : allProfiles 8 4 = true := by decide
theorem profile_8_5 : allProfiles 8 5 = true := by decide
theorem profile_8_6 : allProfiles 8 6 = true := by decide
theorem profile_8_7 : allProfiles 8 7 = true := by decide
theorem profile_8_8 : allProfiles 8 8 = true := by decide
theorem profile_9_0 : allProfiles 9 0 = true := by decide
theorem profile_9_1 : allProfiles 9 1 = true := by decide
theorem profile_9_2 : allProfiles 9 2 = true := by decide
theorem profile_9_3 : allProfiles 9 3 = true := by decide
theorem profile_9_4 : allProfiles 9 4 = true := by decide
theorem profile_9_5 : allProfiles 9 5 = true := by decide
theorem profile_9_6 : allProfiles 9 6 = true := by decide
theorem profile_9_7 : allProfiles 9 7 = true := by decide
theorem profile_9_8 : allProfiles 9 8 = true := by decide
theorem profile_9_9 : allProfiles 9 9 = true := by decide
theorem profile_10_0 : allProfiles 10 0 = true := by decide
theorem profile_10_1 : allProfiles 10 1 = true := by decide
theorem profile_10_2 : allProfiles 10 2 = true := by decide
theorem profile_10_3 : allProfiles 10 3 = true := by decide
theorem profile_10_4 : allProfiles 10 4 = true := by decide
theorem profile_10_5 : allProfiles 10 5 = true := by decide
theorem profile_10_6 : allProfiles 10 6 = true := by decide
theorem profile_10_7 : allProfiles 10 7 = true := by decide
theorem profile_10_8 : allProfiles 10 8 = true := by decide
theorem profile_10_9 : allProfiles 10 9 = true := by decide
theorem profile_10_10 : allProfiles 10 10 = true := by decide
theorem profile_11_0 : allProfiles 11 0 = true := by decide
theorem profile_11_1 : allProfiles 11 1 = true := by decide
theorem profile_11_2 : allProfiles 11 2 = true := by decide
theorem profile_11_3 : allProfiles 11 3 = true := by decide
theorem profile_11_4 : allProfiles 11 4 = true := by decide
theorem profile_11_5 : allProfiles 11 5 = true := by decide
theorem profile_11_6 : allProfiles 11 6 = true := by decide
theorem profile_11_7 : allProfiles 11 7 = true := by decide
theorem profile_11_8 : allProfiles 11 8 = true := by decide
theorem profile_11_9 : allProfiles 11 9 = true := by decide
theorem profile_11_10 : allProfiles 11 10 = true := by decide
theorem profile_11_11 : allProfiles 11 11 = true := by decide

-- Exact Lovasz inequality lower bounds with complementary cuts >= 3 or >= 4.
theorem cut3 (e delta tau C dX dY e0 floor : Int)
  (h1 : 3*tau <= delta) (h2 : e0 <= e) (h3 : floor <= delta)
  (h4 : dX+dY <= 2*e+delta) :
  3*(2*e+delta-2*tau+C) >= max (dX+dY) (2*e0+floor) + 4*e0 + 3*C := by
  simp [Int.max_def]
  split <;> omega

theorem cut4 (e delta tau C dX dY e0 floor : Int)
  (h1 : 4*tau <= delta) (h2 : e0 <= e) (h3 : floor <= delta)
  (h4 : dX+dY <= 2*e+delta) :
  2*(2*e+delta-2*tau+C) >= max (dX+dY) (2*e0+floor) + 2*e0 + 2*C := by
  simp [Int.max_def]
  split <;> omega

theorem round3 (eta q : Int) (he : eta%2=0) (hq : q > -12) (hb : 6*eta >= q) : eta>=0 := by omega
theorem round4 (eta q : Int) (he : eta%2=0) (hq : q > -8) (hb : 4*eta >= q) : eta>=0 := by omega
theorem special_no_equal (e delta tau C eta : Int)
  (he : eta%2=0) (h1 : 4*tau<=delta) (h2 : e>=1) (h3 : delta>=8) (h4 : C>= -8)
  (eq : 2*eta=2*e+delta-2*tau+C) : eta>=0 := by omega
theorem spin_even (d r c s : Int) (hd : d%2=0) (hr : r%2=(c-d/2)%2)
  (hs : s=2*r-d) : s%4=(2*c)%4 := by omega
theorem equal_residue_0 (d e : Int) (h : (d-e)%4=0) : (2*d)%8 ≠ (2*e+4)%8 := by omega
theorem equal_residue_1 (d e : Int) (h : (d-e)%4=0) : (2*d+4)%8 ≠ (2*e)%8 := by omega
theorem equal_residue_2 (d e : Int) (h : (d-e)%4=0) : (2*d+2)%8 ≠ (2*e-2)%8 := by omega
theorem mixed_residue (d e s : Int) (h : (d-e)%4=2) : (2*d+s)%8 ≠ (2*e+s)%8 := by omega

#print axioms profile_1_0
#print axioms profile_1_1
#print axioms profile_2_0
#print axioms profile_2_1
#print axioms profile_2_2
#print axioms profile_3_0
#print axioms profile_3_1
#print axioms profile_3_2
#print axioms profile_3_3
#print axioms profile_4_0
#print axioms profile_4_1
#print axioms profile_4_2
#print axioms profile_4_3
#print axioms profile_4_4
#print axioms profile_5_0
#print axioms profile_5_1
#print axioms profile_5_2
#print axioms profile_5_3
#print axioms profile_5_4
#print axioms profile_5_5
#print axioms profile_6_0
#print axioms profile_6_1
#print axioms profile_6_2
#print axioms profile_6_3
#print axioms profile_6_4
#print axioms profile_6_5
#print axioms profile_6_6
#print axioms profile_7_0
#print axioms profile_7_1
#print axioms profile_7_2
#print axioms profile_7_3
#print axioms profile_7_4
#print axioms profile_7_5
#print axioms profile_7_6
#print axioms profile_7_7
#print axioms profile_8_0
#print axioms profile_8_1
#print axioms profile_8_2
#print axioms profile_8_3
#print axioms profile_8_4
#print axioms profile_8_5
#print axioms profile_8_6
#print axioms profile_8_7
#print axioms profile_8_8
#print axioms profile_9_0
#print axioms profile_9_1
#print axioms profile_9_2
#print axioms profile_9_3
#print axioms profile_9_4
#print axioms profile_9_5
#print axioms profile_9_6
#print axioms profile_9_7
#print axioms profile_9_8
#print axioms profile_9_9
#print axioms profile_10_0
#print axioms profile_10_1
#print axioms profile_10_2
#print axioms profile_10_3
#print axioms profile_10_4
#print axioms profile_10_5
#print axioms profile_10_6
#print axioms profile_10_7
#print axioms profile_10_8
#print axioms profile_10_9
#print axioms profile_10_10
#print axioms profile_11_0
#print axioms profile_11_1
#print axioms profile_11_2
#print axioms profile_11_3
#print axioms profile_11_4
#print axioms profile_11_5
#print axioms profile_11_6
#print axioms profile_11_7
#print axioms profile_11_8
#print axioms profile_11_9
#print axioms profile_11_10
#print axioms profile_11_11
#print axioms cut3
#print axioms cut4
#print axioms round3
#print axioms round4
#print axioms special_no_equal
#print axioms spin_even
#print axioms equal_residue_0
#print axioms equal_residue_1
#print axioms equal_residue_2
#print axioms mixed_residue
end PaletteThree36
