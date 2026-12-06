import Std

/-! Agent23: exact ordered adjacent-edge transfer arithmetic.
    Geometry, real PSD inference, and the monotonicity proof are analytic. -/
namespace ToricInteracting23
abbrev Mat := List (List Int)
def get (m : Mat) (i j : Nat) : Int := (m[i]?.getD [])[j]?.getD 0

-- Fraction-free successive Schur complements. In positive-pivot steps,
-- the next matrix is (p*M_tail - v*v^T)/d, where d is a positive previous pivot.
-- Exact divisibility is checked rather than assumed. Zero pivots must have zero row.
def schurCheck : Nat → Int → Mat → Bool → Bool
  | 0, _, _, _ => true
  | n+1, d, m, strict =>
    let p := get m 0 0
    if p < 0 then false
    else if p = 0 then
      !strict && (List.range (n+1)).all (fun j => get m 0 j = 0) &&
      schurCheck n d (m.drop 1 |>.map (·.drop 1)) strict
    else
      let a := (List.range n).map fun i =>
        (List.range n).map fun j => p * get m (i+1) (j+1) - get m (i+1) 0 * get m 0 (j+1)
      d > 0 && a.all (fun row => row.all (fun x => x % d = 0)) &&
      schurCheck n p (a.map fun row => row.map (· / d)) strict

def positiveLeading (m : Mat) : Bool := schurCheck m.length 1 m true

def allPrincipal (m : Mat) : Bool := schurCheck m.length 1 m false

def traceProd (a b : Mat) : Int :=
  ((List.range 7).map fun i => ((List.range 7).map fun j => get a i j * get b j i).sum).sum

def C (k t h r i l : Int) : Mat :=
  [[t+h-i-l,t+h+r,0,-t,0],
   [t+h+r,(k-1)*r,t+h+r,-t-h,0],
   [0,t+h+r,(k-2)*h-t-r,h,i],
   [-t,-t-h,h,t,0],
   [0,0,i,0,l]]

def edgeData (e : Nat) (k t h r i l : Int) : Int × List Int × Int :=
  let u := h-i-l
  match e with
  | 2 => (u,[0,1,0,0,0],0)
  | 3 | 13 => (-k*u+h-i+r,[1,0,0,0,1],-k)
  | 4 => (r,[1,k-1,1,0,0],k)
  | 5 => (h-i,[0,1,-1,0,1],-2)
  | 7 => (-l,[0,0,1,0,-1],0)
  | 12 => (u+t,[-1,0,0,1,0],-2)
  | 15 => (-(k-2)*h-i+r+t,[0,0,k-1,1,1],-1)
  | 16 | 46 => (-h-t,[1,0,1,-1,0],-1)
  | 17 => (-i-l,[0,0,1,0,0],-1)
  | 23 => (-k*u+h+r,[1,0,0,0,0],1-k)
  | 24 | 45 => (h+r+t,[0,k-1,0,1,0],k-1)
  | 26 => (-t,[1,1,0,-1,0],0)
  | 37 | 57 => (i,[0,0,0,0,-1],-1)
  | 56 => (h,[0,1,-1,0,0],-1)
  | _ => (0,[],0)

def D (e f : Nat) (k : Int) (p : List Int) : Mat :=
  let t := p[0]?.getD 0
  let h := p[1]?.getD 0
  let r := p[2]?.getD 0
  let i := p[3]?.getD 0
  let l := p[4]?.getD 0
  let a := p[5]?.getD 0
  let b := p[6]?.getD 0
  let (be,ve,se) := edgeData e k t h r i l
  let (bf,vf,sf) := edgeData f k t h r i l
  let we := ve.map (a * ·)
  let wf := vf.map (b * ·)
  (((C k t h r i l).zipWith (fun row x => row ++ [x]) we).zipWith
    (fun row x => row ++ [x]) wf) ++ [we ++ [se*a-be,b],wf ++ [b,(sf-1)*b-bf+a]]

def slope (e f : Nat) (p : List Int) : Mat :=
  (D e f 1 p).zipWith (fun row row0 => row.zipWith (· - ·) row0) (D e f 0 p)

def upperIndex (i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  a * 7 - a * (a-1) / 2 + b-a

def symmetric (u : List Int) : Mat :=
  (List.range 7).map fun i => (List.range 7).map fun j => u[upperIndex i j]?.getD 0

def zeroTraces (e f : Nat) (k : Int) (s : Mat) : Bool :=
  (List.range 7).all fun i =>
    traceProd s (D e f k ((List.range 7).map fun j => if i=j then 1 else 0)) == 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0
def p03_02 : List Int := [3, 4, 11, -2, 3, -2, -12]
theorem primal03_02 : positiveLeading (D 3 2 11 p03_02) = true := by decide
theorem slope03_02 : allPrincipal (slope 3 2 p03_02) = true := by decide
def s03_02 : Mat := symmetric [2350, -1108, 1336, -1205, -336, -1370, -4802, 664, -804, 926, 322, 768, 2674, 1106, -1234, -352, -994, -3392, 2022, 546, 1114, 3628, 342, 366, 1222, 1046, 3560, 12468]
theorem dual03_02 : positiveLeading s03_02 = true := by decide
theorem trace03_02 : zeroTraces 3 2 10 s03_02 = true := by decide
def p04_02 : List Int := [2, 2, 6, 0, 1, 1, -1]
theorem primal04_02 : positiveLeading (D 4 2 10 p04_02) = true := by decide
theorem slope04_02 : allPrincipal (slope 4 2 p04_02) = true := by decide
def p04_05 : List Int := [6, 7, 17, -1, 4, 3, -3]
theorem primal04_05 : positiveLeading (D 4 5 10 p04_05) = true := by decide
theorem slope04_05 : allPrincipal (slope 4 5 p04_05) = true := by decide
def p04_24 : List Int := [4, 4, 19, 0, 1, 2, 4]
theorem primal04_24 : positiveLeading (D 4 24 16 p04_24) = true := by decide
theorem slope04_24 : allPrincipal (slope 4 24 p04_24) = true := by decide
def s04_24 : Mat := symmetric [2940, -3220, 5166, -12719, 994, 4011, 8694, 5222, -7490, 19747, -378, -5824, -12885, 11494, -29120, 1470, 8526, 19278, 77238, -3052, -22036, -50148, 2940, 420, 2114, 6986, 14686, 33208]
theorem dual04_24 : positiveLeading s04_24 = true := by decide
theorem trace04_24 : zeroTraces 4 24 15 s04_24 = true := by decide
def p04_45 : List Int := [4, 4, 19, 0, 1, 2, 4]
theorem primal04_45 : positiveLeading (D 4 45 16 p04_45) = true := by decide
theorem slope04_45 : allPrincipal (slope 4 45 p04_45) = true := by decide
def s04_45 : Mat := symmetric [2940, -3220, 5166, -12719, 994, 4011, 8694, 5222, -7490, 19747, -378, -5824, -12885, 11494, -29120, 1470, 8526, 19278, 77238, -3052, -22036, -50148, 2940, 420, 2114, 6986, 14686, 33208]
theorem dual04_45 : positiveLeading s04_45 = true := by decide
theorem trace04_45 : zeroTraces 4 45 15 s04_45 = true := by decide
def p07_05 : List Int := [32, 33, 277, -187, 197, -191, -275]
theorem primal07_05 : positiveLeading (D 7 5 25 p07_05) = true := by decide
theorem slope07_05 : allPrincipal (slope 7 5 p07_05) = true := by decide
def s07_05 : Mat := symmetric [53986, -4730, 1408, 43579, -36810, -38468, -54354, 426, -122, -3799, 3270, 3418, 4834, 94, 1094, -1075, -1146, -1616, 35372, -29566, -30878, -43616, 25778, 26922, 37980, 28208, 39774, 56136]
theorem dual07_05 : positiveLeading s07_05 = true := by decide
theorem trace07_05 : zeroTraces 7 5 24 s07_05 = true := by decide
def p13_12 : List Int := [5, 2, 6, 0, 1, -1, -5]
theorem primal13_12 : positiveLeading (D 13 12 15 p13_12) = true := by decide
theorem slope13_12 : allPrincipal (slope 13 12 p13_12) = true := by decide
def s13_12 : Mat := symmetric [1592, -583, 1022, -2987, -250, -873, -3609, 266, -448, 1336, 110, 364, 1528, 836, -2432, -217, -654, -2738, 7310, 530, 1950, 8124, 126, 140, 626, 560, 2226, 9306]
theorem dual13_12 : positiveLeading s13_12 = true := by decide
theorem trace13_12 : zeroTraces 13 12 14 s13_12 = true := by decide
def p15_56 : List Int := [2, 2, 5, 0, 1, 0, -2]
theorem primal15_56 : positiveLeading (D 15 56 11 p15_56) = true := by decide
theorem slope15_56 : allPrincipal (slope 15 56 p15_56) = true := by decide
def s15_56 : Mat := symmetric [297, -261, 423, -702, -90, -45, -729, 342, -603, 999, -9, 108, 1008, 1269, -2007, 108, -221, -1989, 3375, -270, 369, 3231, 297, -18, -63, 81, 360, 3357]
theorem dual15_56 : positiveLeading s15_56 = true := by decide
theorem trace15_56 : zeroTraces 15 56 10 s15_56 = true := by decide
def p16_12 : List Int := [6, 2, 8, 0, 1, -2, -6]
theorem primal16_12 : allPrincipal (D 16 12 16 p16_12) = true := by decide
theorem slope16_12 : allPrincipal (slope 16 12 p16_12) = true := by decide
def s16_12 : Mat := symmetric [9018, -1515, 1458, -1422, 282, -2964, -8919, 272, -252, 261, -42, 506, 1518, 274, -290, 34, -494, -1482, 412, -4, 514, 1530, 68, -86, -252, 1006, 2976, 8950]
theorem dual16_12 : positiveLeading s16_12 = true := by decide
theorem trace16_12 : zeroTraces 16 12 15 s16_12 = true := by decide
def p16_56 : List Int := [3, 3, 7, 0, 1, -2, -5]
theorem primal16_56 : positiveLeading (D 16 56 12 p16_56) = true := by decide
theorem slope16_56 : allPrincipal (slope 16 56 p16_56) = true := by decide
def s16_56 : Mat := symmetric [358, -41, -30, 242, -126, -69, 34, 378, -836, 1138, -56, 786, 1882, 2026, -2814, 179, -1816, -4566, 4416, -278, 2582, 6426, 358, -60, -208, 1766, 4252, 10700]
theorem dual16_56 : positiveLeading s16_56 = true := by decide
theorem trace16_56 : zeroTraces 16 56 11 s16_56 = true := by decide
def p23_02 : List Int := [5, 5, 13, -1, 1, 0, -12]
theorem primal23_02 : positiveLeading (D 23 2 11 p23_02) = true := by decide
theorem slope23_02 : allPrincipal (slope 23 2 p23_02) = true := by decide
def s23_02 : Mat := symmetric [160, -85, 102, -116, 68, -106, -378, 60, -74, 95, -26, 78, 261, 104, -136, 33, -104, -350, 220, -26, 150, 494, 66, -30, -122, 118, 376, 1274]
theorem dual23_02 : positiveLeading s23_02 = true := by decide
theorem trace23_02 : zeroTraces 23 2 10 s23_02 = true := by decide
def p23_12 : List Int := [5, 2, 6, 0, 1, -1, -5]
theorem primal23_12 : positiveLeading (D 23 12 15 p23_12) = true := by decide
theorem slope23_12 : allPrincipal (slope 23 12 p23_12) = true := by decide
def s23_12 : Mat := symmetric [1584, -636, 1112, -3270, 286, -919, -3822, 274, -448, 1321, -82, 378, 1558, 808, -2316, 166, -656, -2708, 6950, -488, 1952, 8084, 332, -110, -572, 586, 2278, 9456]
theorem dual23_12 : positiveLeading s23_12 = true := by decide
theorem trace23_12 : zeroTraces 23 12 14 s23_12 = true := by decide
def p24_02 : List Int := [4, 3, 13, 0, 1, 3, 0]
theorem primal24_02 : positiveLeading (D 24 2 15 p24_02) = true := by decide
theorem slope24_02 : allPrincipal (slope 24 2 p24_02) = true := by decide
def p24_04 : List Int := [2, 2, 10, -1, 1, 2, 1]
theorem primal24_04 : positiveLeading (D 24 4 16 p24_04) = true := by decide
theorem slope24_04 : allPrincipal (slope 24 4 p24_04) = true := by decide
def s24_04 : Mat := symmetric [4102, -3927, 5810, -14287, 672, 9730, 4984, 5432, -7616, 19719, -1722, -12988, -7000, 11354, -28490, 2051, 18886, 10066, 73402, -6062, -48272, -26096, 4102, 3486, 2744, 32200, 17094, 9408]
theorem dual24_04 : positiveLeading s24_04 = true := by decide
theorem trace24_04 : zeroTraces 24 4 15 s24_04 = true := by decide
def p24_26 : List Int := [4, 3, 15, -1, 1, 3, 0]
theorem primal24_26 : positiveLeading (D 24 26 15 p24_26) = true := by decide
theorem slope24_26 : allPrincipal (slope 24 26 p24_26) = true := by decide
def p24_46 : List Int := [8, 5, 19, 0, 1, 5, -1]
theorem primal24_46 : positiveLeading (D 24 46 15 p24_46) = true := by decide
theorem slope24_46 : allPrincipal (slope 24 46 p24_46) = true := by decide
def p26_12 : List Int := [40, 7, 57, -11, 14, -37, -55]
theorem primal26_12 : positiveLeading (D 26 12 30 p26_12) = true := by decide
theorem slope26_12 : allPrincipal (slope 26 12 p26_12) = true := by decide
def s26_12 : Mat := symmetric [8194534, -641201, 559128, 1146773, 7082, -5238211, -8190613, 50292, -43726, -89312, -558, 410222, 641256, 38322, 77878, 390, -357774, -559320, 167538, 1408, -731112, -1140630, 780, -3822, -5796, 3354780, 5240648, 8193754]
theorem dual26_12 : positiveLeading s26_12 = true := by decide
theorem trace26_12 : zeroTraces 26 12 29 s26_12 = true := by decide
def p26_24 : List Int := [25, 18, 91, 0, 11, -8, 20]
theorem primal26_24 : positiveLeading (D 26 24 16 p26_24) = true := by decide
theorem slope26_24 : allPrincipal (slope 26 24 p26_24) = true := by decide
def s26_24 : Mat := symmetric [39776, -23510, 29100, -60974, 23040, -26550, 63000, 16636, -20016, 43388, -17592, 16924, -42555, 28136, -57000, 19888, -22624, 52900, 136004, -35712, 49232, -121400, 39776, -17496, 36004, 21952, -47984, 117716]
theorem dual26_24 : positiveLeading s26_24 = true := by decide
theorem trace26_24 : zeroTraces 26 24 15 s26_24 = true := by decide
def p45_04 : List Int := [2, 2, 10, -1, 1, 2, 1]
theorem primal45_04 : positiveLeading (D 45 4 16 p45_04) = true := by decide
theorem slope45_04 : allPrincipal (slope 45 4 p45_04) = true := by decide
def s45_04 : Mat := symmetric [4102, -3927, 5810, -14287, 672, 9730, 4984, 5432, -7616, 19719, -1722, -12988, -7000, 11354, -28490, 2051, 18886, 10066, 73402, -6062, -48272, -26096, 4102, 3486, 2744, 32200, 17094, 9408]
theorem dual45_04 : positiveLeading s45_04 = true := by decide
theorem trace45_04 : zeroTraces 45 4 15 s45_04 = true := by decide
def p45_05 : List Int := [5, 5, 20, 0, 3, 4, -1]
theorem primal45_05 : positiveLeading (D 45 5 15 p45_05) = true := by decide
theorem slope45_05 : allPrincipal (slope 45 5 p45_05) = true := by decide
def p45_46 : List Int := [8, 5, 19, 0, 1, 5, -1]
theorem primal45_46 : positiveLeading (D 45 46 15 p45_46) = true := by decide
theorem slope45_46 : allPrincipal (slope 45 46 p45_46) = true := by decide
def p45_56 : List Int := [3, 2, 8, 0, 1, 2, -13]
theorem primal45_56 : positiveLeading (D 45 56 15 p45_56) = true := by decide
theorem slope45_56 : allPrincipal (slope 45 56 p45_56) = true := by decide
def p46_24 : List Int := [4, 3, 15, 0, 1, -1, 3]
theorem primal46_24 : positiveLeading (D 46 24 16 p46_24) = true := by decide
theorem slope46_24 : allPrincipal (slope 46 24 p46_24) = true := by decide
def s46_24 : Mat := symmetric [1048, -855, 1200, -2862, 448, -531, 2338, 808, -1086, 2563, -326, 408, -2127, 1570, -3578, 524, -638, 2958, 9100, -1484, 1478, -7028, 1048, -54, 922, 566, -1284, 5860]
theorem dual46_24 : positiveLeading s46_24 = true := by decide
theorem trace46_24 : zeroTraces 46 24 15 s46_24 = true := by decide
def p46_45 : List Int := [4, 3, 15, 0, 1, -1, 3]
theorem primal46_45 : positiveLeading (D 46 45 16 p46_45) = true := by decide
theorem slope46_45 : allPrincipal (slope 46 45 p46_45) = true := by decide
def s46_45 : Mat := symmetric [1048, -855, 1200, -2862, 448, -531, 2338, 808, -1086, 2563, -326, 408, -2127, 1570, -3578, 524, -638, 2958, 9100, -1484, 1478, -7028, 1048, -54, 922, 566, -1284, 5860]
theorem dual46_45 : positiveLeading s46_45 = true := by decide
theorem trace46_45 : zeroTraces 46 45 15 s46_45 = true := by decide
def p46_56 : List Int := [3, 3, 7, 0, 1, -2, -5]
theorem primal46_56 : positiveLeading (D 46 56 12 p46_56) = true := by decide
theorem slope46_56 : allPrincipal (slope 46 56 p46_56) = true := by decide
def s46_56 : Mat := symmetric [358, -41, -30, 242, -126, -69, 34, 378, -836, 1138, -56, 786, 1882, 2026, -2814, 179, -1816, -4566, 4416, -278, 2582, 6426, 358, -60, -208, 1766, 4252, 10700]
theorem dual46_56 : positiveLeading s46_56 = true := by decide
theorem trace46_56 : zeroTraces 46 56 11 s46_56 = true := by decide
def p56_15 : List Int := [5, 6, 18, -1, 3, -12, 0]
theorem primal56_15 : positiveLeading (D 56 15 15 p56_15) = true := by decide
theorem slope56_15 : allPrincipal (slope 56 15 p56_15) = true := by decide
def p56_16 : List Int := [10, 7, 23, -1, 4, -13, 0]
theorem primal56_16 : positiveLeading (D 56 16 15 p56_16) = true := by decide
theorem slope56_16 : allPrincipal (slope 56 16 p56_16) = true := by decide
def p56_45 : List Int := [4, 3, 20, 0, 1, -9, 3]
theorem primal56_45 : positiveLeading (D 56 45 24 p56_45) = true := by decide
theorem slope56_45 : allPrincipal (slope 56 45 p56_45) = true := by decide
def s56_45 : Mat := symmetric [3828, -55, -264, 4455, -1408, 1320, -88, 1760, -4136, 9933, -660, 14157, -5967, 9966, -23958, 1914, -33946, 14146, 63668, -6094, 82852, -34276, 3828, -7194, 2222, 116578, -48356, 20372]
theorem dual56_45 : positiveLeading s56_45 = true := by decide
theorem trace56_45 : zeroTraces 56 45 23 s56_45 = true := by decide
def p56_46 : List Int := [10, 7, 23, -1, 4, -13, 0]
theorem primal56_46 : positiveLeading (D 56 46 15 p56_46) = true := by decide
theorem slope56_46 : allPrincipal (slope 56 46 p56_46) = true := by decide
def p57_05 : List Int := [6, 8, 34, -23, 28, -17, -33]
theorem primal57_05 : positiveLeading (D 57 5 20 p57_05) = true := by decide
theorem slope57_05 : allPrincipal (slope 57 5 p57_05) = true := by decide
def s57_05 : Mat := symmetric [4044, -626, 1000, 1781, -3992, -3022, -5754, 102, -158, -263, 630, 476, 907, 268, 422, -1022, -774, -1478, 828, -1720, -1306, -2474, 4044, 3044, 5820, 2314, 4398, 8402]
theorem dual57_05 : positiveLeading s57_05 = true := by decide
theorem trace57_05 : zeroTraces 57 5 19 s57_05 = true := by decide
#print axioms primal03_02
#print axioms slope03_02
#print axioms dual03_02
#print axioms trace03_02
#print axioms primal04_02
#print axioms slope04_02
#print axioms primal04_05
#print axioms slope04_05
#print axioms primal04_24
#print axioms slope04_24
#print axioms dual04_24
#print axioms trace04_24
#print axioms primal04_45
#print axioms slope04_45
#print axioms dual04_45
#print axioms trace04_45
#print axioms primal07_05
#print axioms slope07_05
#print axioms dual07_05
#print axioms trace07_05
#print axioms primal13_12
#print axioms slope13_12
#print axioms dual13_12
#print axioms trace13_12
#print axioms primal15_56
#print axioms slope15_56
#print axioms dual15_56
#print axioms trace15_56
#print axioms primal16_12
#print axioms slope16_12
#print axioms dual16_12
#print axioms trace16_12
#print axioms primal16_56
#print axioms slope16_56
#print axioms dual16_56
#print axioms trace16_56
#print axioms primal23_02
#print axioms slope23_02
#print axioms dual23_02
#print axioms trace23_02
#print axioms primal23_12
#print axioms slope23_12
#print axioms dual23_12
#print axioms trace23_12
#print axioms primal24_02
#print axioms slope24_02
#print axioms primal24_04
#print axioms slope24_04
#print axioms dual24_04
#print axioms trace24_04
#print axioms primal24_26
#print axioms slope24_26
#print axioms primal24_46
#print axioms slope24_46
#print axioms primal26_12
#print axioms slope26_12
#print axioms dual26_12
#print axioms trace26_12
#print axioms primal26_24
#print axioms slope26_24
#print axioms dual26_24
#print axioms trace26_24
#print axioms primal45_04
#print axioms slope45_04
#print axioms dual45_04
#print axioms trace45_04
#print axioms primal45_05
#print axioms slope45_05
#print axioms primal45_46
#print axioms slope45_46
#print axioms primal45_56
#print axioms slope45_56
#print axioms primal46_24
#print axioms slope46_24
#print axioms dual46_24
#print axioms trace46_24
#print axioms primal46_45
#print axioms slope46_45
#print axioms dual46_45
#print axioms trace46_45
#print axioms primal46_56
#print axioms slope46_56
#print axioms dual46_56
#print axioms trace46_56
#print axioms primal56_15
#print axioms slope56_15
#print axioms primal56_16
#print axioms slope56_16
#print axioms primal56_45
#print axioms slope56_45
#print axioms dual56_45
#print axioms trace56_45
#print axioms primal56_46
#print axioms slope56_46
#print axioms primal57_05
#print axioms slope57_05
#print axioms dual57_05
#print axioms trace57_05

/-! Full round: the first six edges form a dual perfect matching. The remaining
    twelve are disjoint after that batch. The parent lists follow by incidence. -/
def fullOrder : List Nat := [16,23,24,37,45,57,2,3,4,5,7,12,13,15,17,26,46,56]
def fullParents : List (List Nat) := [[],[],[],[],[],[],[1,2],[1,3],[2,4],[4,5],[3,5],[1,0],[1,3],[0,5],[3,5],[0,2],[2,4],[0,4]]
def fullLambda : List Int := [-4,-1,6,0,6,-1,0,-3,3,-1,0,-12,-6,0,0,1,0,-2]
def fullEdge (k : Int) (e : Nat) : Int × List Int × Int := edgeData e k 16 6 46 (-1) 3

def fullD (k : Int) : Mat :=
  let c := C k 16 6 46 (-1) 3
  let ds := fullOrder.map (fullEdge k)
  let lam := fun j => fullLambda[j]?.getD 0
  let par := fun j => fullParents[j]?.getD []
  let datum := fun j => ds[j]?.getD (0,[],0)
  let w := fun i j => lam j * ((datum j).2.1[i]?.getD 0)
  (List.range 23).map fun i => (List.range 23).map fun j =>
    if i < 5 then
      if j < 5 then get c i j else w i (j-5)
    else if j < 5 then w j (i-5)
    else
      let a := i-5
      let b := j-5
      if a=b then
        ((datum a).2.2 - (par a).length) * lam a - (datum a).1 + ((par a).map lam).sum
      else if (par (max a b)).contains (min a b) then lam (max a b) else 0

def fullSlope : Mat := (fullD 1).zipWith (fun row row0 => row.zipWith (· - ·) row0) (fullD 0)

theorem fullPrimal24 : positiveLeading (fullD 24) = true := by decide

theorem fullSlopePSD : allPrincipal fullSlope = true := by decide

#print axioms fullPrimal24
#print axioms fullSlopePSD

end ToricInteracting23
