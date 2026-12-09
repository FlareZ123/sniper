import Lean
open Lean.Grind

/-! Core identities and literal finite binary curve classification certificate.
    The companion manuscript proves polynomial UFD, rank-space reduction,
    cofactor and scalar-copy arguments. No native_decide or extra axioms. -/
namespace GapOneCurves99

-- A linear family of relation matrices M(x) with x^t M(x)=0 is
-- columnwise alternating. In three dimensions its columns are cross
-- products with fixed vectors. This identity is characteristic-free.
theorem crossAnnihilation {K : Type} [Field K]
    (v0 v1 v2 b0 b1 b2 x0 x1 x2 : K) :
    v0*(x1*b2-x2*b1) + v1*(x2*b0-x0*b2) + v2*(x0*b1-x1*b0) =
      x0*(v2*b1-v1*b2) + x1*(v0*b2-v2*b0) + x2*(v1*b0-v0*b1) := by grind

-- The three cross minors force proportionality (including zero entries).
theorem crossProportional {K : Type} [Field K]
    (v0 v1 v2 b0 b1 b2 : K) (hv : v0 ≠ 0)
    (h1 : v0*b1=v1*b0) (h2 : v0*b2=v2*b0) :
    ∃ c : K, b0=c*v0 ∧ b1=c*v1 ∧ b2=c*v2 := by
  refine ⟨b0/v0, ?_, ?_, ?_⟩ <;> grind

-- The Koszul identity prevents a 3-space of multipliers of a single cubic
-- relation. The three scalar coefficients of a nonzero f must vanish.
theorem koszulIdentity {K : Type} [Field K]
    (x y z p q r : K) : x*(z*q-y*r)-y*(z*p-x*r)+z*(y*p-x*q)=0 := by grind

-- In the binary scalar-copy obstruction the two plane relations differ
-- by the nonzero alternating pair on the quotient by the radical.
theorem binaryPlaneDifference (x y : Fin 2) :
    x=1 → y=1 → x+y=0 := by
  intro hx hy
  subst x; subst y
  decide

-- Polynomial encoding: degree-d monomials X^i Y^j Z^(d-i-j), ordered
-- by increasing i, then j, exactly as in the two independent C++ tests.
def mons (d : Nat) : List (Nat × Nat × Nat) :=
  (List.range (d+1)).flatMap fun i =>
    (List.range (d-i+1)).map fun j => (i,j,d-i-j)

def mul (d e a b : Nat) : Nat := Id.run do
  let ds := mons d
  let es := mons e
  let fs := mons (d+e)
  let mut c := 0
  for i in List.range ds.length do
    if a.testBit i then
      for j in List.range es.length do
        if b.testBit j then
          let (x,y,z) := ds[i]!
          let (u,v,w) := es[j]!
          let k := fs.findIdx fun t => t == (x+u,y+v,z+w)
          c := c ^^^ (1 <<< k)
  return c

def comb (mask : Nat) (bs : List Nat) : Nat :=
  (List.range bs.length).foldl (fun c i => if mask.testBit i then c ^^^ bs[i]! else c) 0

def dot (a b : Nat) : Bool :=
  (List.range 15).foldl (fun c i => xor c (a.testBit i && b.testBit i)) false

def syndrome (a : Nat) (rs : List Nat) : Nat :=
  (List.range rs.length).foldl (fun s i => if dot a rs[i]! then s ||| (1 <<< i) else s) 0

def rankOne (x y : Nat) : Nat :=
  (List.range 3).foldl (fun a i => if x.testBit i then a ||| (y <<< (4*i)) else a) 0

def witnessCheck (d f : Nat) (ts rs : List Nat) (offset : Nat) : Bool :=
  let mod3 := if d==3 then [0,f] else [0]
  let mod4 := if d==3 then (List.range 8).map (fun h => mul 3 1 f h) else [0,f]
  let cols := (List.range 3).flatMap (fun i => ts.map (fun t => mul 1 3 (1<<<i) t))
  ts.length==4 &&
  (List.range 15).all (fun i => !(mod3.contains (comb (i+1) ts))) &&
  rs.all (fun r => mod4.contains (comb r cols)) &&
  (List.range 8).all (fun x => (List.range 16).all (fun y =>
    syndrome (rankOne x y) rs != syndrome offset rs))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cubic113 : witnessCheck 3 113 [1,2,4,8] [18,36,72,1793,2307] 22 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cubic114 : witnessCheck 3 114 [1,4,18,34] [90,158,276,540] 26 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cubic154 : witnessCheck 3 154 [1,2,20,36] [18,292,552,1190] 24 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cubic169 : witnessCheck 3 169 [2,4,17,32] [18,73,264,640,1068] 140 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quartic6438 : witnessCheck 4 6438 [2,4,16,200] [18,320,1576,2055] 74 = true := by decide

-- Elementary invertible substitutions, with literal coefficient maps.
def transform (d x y z : Nat) : List Nat :=
  (mons d).map fun (i,j,k) => Id.run do
    let mut p := 1
    let mut n := 0
    for _ in List.range i do
      p := mul n 1 p x; n := n+1
    for _ in List.range j do
      p := mul n 1 p y; n := n+1
    for _ in List.range k do
      p := mul n 1 p z; n := n+1
    return p

def swaps3 : List (List Nat) := [[1,16,128,512,2,32,256,4,64,8],
  [8,4,2,1,64,32,16,256,128,512], [1,2,4,8,18,36,72,132,264,840]]
def swaps4 : List (List Nat) := [[1,32,512,4096,16384,2,64,1024,8192,4,128,2048,8,256,16],
  [16,8,4,2,1,256,128,64,32,2048,1024,512,8192,4096,16384],
  [1,2,4,8,16,34,68,136,272,516,1032,2064,5256,10512,16400]]

theorem substitutions3 : swaps3 = [transform 3 2 4 1,transform 3 4 1 2,transform 3 6 2 1] := by decide
theorem substitutions4 : swaps4 = [transform 4 2 4 1,transform 4 4 1 2,transform 4 6 2 1] := by decide

-- Sorted unique union. The orbit closure does not require the claim that
-- the three substitutions generate GL3; each step is an invertible change.
def cubicReps : List Nat := [2,6,20,32,33,112,113,114,154,165,169]
def quarticReps : List Nat := [6,192,554,736,3936,6438]

def masks3 : List Nat := [512,8,840,1,657,15,1023]
def masks4 : List Nat := [16384,16,26896,1,21025,31,32767]
def zeros (ms : List Nat) (f : Nat) : Nat := (ms.filter (fun m => !dot f m)).length

-- All quartics vanishing on PG(2,2) are the span of these eight products
-- of the three Frobenius cubics with linears (analytic interpolation proof).
def vanishQuarticBasis : List Nat := [10240,2304,544,1088,4608,6,12,192]

def evalMask (d p : Nat) : Nat :=
  ((mons d).zipIdx).foldl (fun c ((i,j,k),l) =>
    if (i==0 || p.testBit 0) && (j==0 || p.testBit 1) && (k==0 || p.testBit 2)
    then c ||| (1 <<< l) else c) 0

theorem masksExact : masks3 = (List.range 7).map (fun i => evalMask 3 (i+1)) ∧
    masks4 = (List.range 7).map (fun i => evalMask 4 (i+1)) := by decide

theorem quarticBasisExact : vanishQuarticBasis =
    [mul 3 1 320 4,mul 3 1 320 2,mul 3 1 144 1,mul 3 1 144 2,
     mul 3 1 144 4,mul 3 1 6 1,mul 3 1 6 2,mul 3 1 6 4] := by decide

-- A short path of invertible substitutions proves membership in an orbit.
-- Each code stores the representative index mod 16 and then base-4 steps.
def reach (ts : List (List Nat)) : Nat → Nat → Nat → Nat
  | 0,f,_ => f
  | n+1,f,c => if c==0 then f else reach ts n (comb f ts[(c%4)-1]!) (c/4)

def verifyCode (ts : List (List Nat)) (reps : List Nat) (f code : Nat) : Bool :=
  code%16 < reps.length && reach ts 12 reps[code%16]! (code/16) == f

def checkCodes (ts : List (List Nat)) (reps fs codes : List Nat) : Bool :=
  fs.length==codes.length && (fs.zip codes).all (fun (f,c) => verifyCode ts reps f c)

def checkCubicBlock (block : Nat) (codes : List Nat) : Bool :=
  let fs := ((List.range 64).map (fun i => 64*block+i)).filter (fun f => f != 0 && zeros masks3 f >=4)
  checkCodes swaps3 cubicReps fs codes

def checkQuarticBlock (block : Nat) (codes : List Nat) : Bool :=
  let fs := ((List.range 32).map (fun i => 32*block+i+1)).filter (fun i => i<256)
  checkCodes swaps4 quarticReps (fs.map (fun i => comb i vanishQuarticBasis)) codes

-- Reducible representatives, given explicit nonzero homogeneous factors.
theorem cubicFactors :
    mul 1 2 1 2 = 2 ∧ mul 1 2 1 6 = 6 ∧ mul 1 2 1 12 = 20 ∧
    mul 1 2 1 16 = 32 ∧ mul 1 2 1 17 = 33 ∧ mul 1 2 4 7 = 112 ∧
    mul 1 2 1 53 = 165 := by decide

theorem quarticFactors :
    mul 1 3 1 6 = 6 ∧ mul 1 3 1 96 = 192 ∧ mul 1 3 1 154 = 554 ∧
    mul 1 3 1 240 = 736 ∧ mul 1 3 4 123 = 3936 := by decide

-- Blockwise ordinary kernel checks cover every high-point cubic (0..1023)
-- and every nonzero coefficient vector of the quartic vanishing span (1..255).
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem cubicBlock0 : checkCubicBlock 0 [0, 7056, 32, 28048, 1, 105872, 26512, 16, 2960, 208, 15248, 2, 738, 50, 3810, 3, 4, 179, 740, 51, 52, 947, 3812, 36, 180, 228, 948, 435, 1764, 186852, 46707, 28276, 28275, 3507, 14052, 56164, 113124, 112244, 7012] = true := by decide
theorem cubicBlock1 : checkCubicBlock 1 [144, 34, 720, 178, 912, 226, 3792, 946, 7008, 28050, 112336, 112242, 224658, 56160, 105874, 452496, 1651, 243428, 223076, 55780, 973668, 11699, 6628, 187236, 60851, 13939, 46820, 26468, 5, 6, 7, 183, 39, 743, 230, 181, 38, 949, 231, 3815, 55, 951, 53, 54] = true := by decide
theorem cubicBlock2 : checkCubicBlock 2 [96, 11664, 18, 2962, 864, 60816, 210, 15250, 17, 114, 7906, 466, 31634, 209, 8, 56, 115, 116, 11892, 11891, 149, 9, 745, 725, 10, 746, 150, 726, 1971, 7908, 7603, 30436, 1769, 1749, 14057, 14037, 56166, 7014, 56218, 7066] = true := by decide
theorem cubicBlock3 : checkCubicBlock 3 [402, 55768, 2914, 31592, 15202, 46808, 3474, 6616, 1746, 60856, 186834, 7576, 1944, 124770, 11704, 14034, 7796, 490, 55767, 727, 151, 7015, 47594, 761460, 30324, 1898, 6615, 3799, 919, 46807, 126362, 126388, 489, 31210, 124778, 3794842, 237274, 47593, 121322, 161498, 1897, 31593, 649114, 40666] = true := by decide
theorem cubicBlock4 : checkCubicBlock 4 [400, 2912, 146, 722, 3472, 15200, 914, 3794, 98, 11666, 14040, 162664, 60818, 866, 186840, 1752, 627, 21, 22, 3700, 234, 233, 628, 42, 41, 3699, 213, 214, 40564, 161396, 23, 439, 121303, 1751, 14826, 59242, 2538, 10090, 31191, 14039, 215, 3511, 237172, 124772] = true := by decide
theorem cubicBlock5 : checkCubicBlock 5 [145, 2514, 184, 626, 40, 721, 162706, 40674, 6610, 440, 55762, 3512, 236952, 243410, 40344, 46802, 10163, 223078, 6633, 223130, 40371, 26470, 55785, 26522, 40676, 6613, 161508, 55765, 2537, 485274, 948714, 59241, 162282, 10089, 14825, 124826, 30426, 121706, 31594, 7898] = true := by decide
theorem cubicBlock6 : checkCubicBlock 6 [1744, 46800, 7010, 223074, 56162, 26466, 14032, 243408, 434, 46706, 15208, 3480, 408, 2920, 243314, 3506, 121316, 162276, 103, 1767, 407, 2919, 3595114, 499418, 31204, 948708, 871, 14055, 3479, 15207, 449386, 112362, 28083, 486, 437, 224666, 224692, 56169, 1894, 3509, 224691, 7017, 28058, 28084] = true := by decide
theorem cubicBlock7 : checkCubicBlock 7 [1650, 104, 60824, 60850, 13938, 872, 11672, 11698, 1745, 105880, 112338, 28056, 28082, 14033, 105906, 423634, 105907, 10086, 748954, 26473, 2534, 748979, 187241, 105882, 11701, 748980, 1653, 105908, 121321, 10138, 31209, 59290, 162281, 40346, 948713, 236954, 1946, 7578, 190362, 761242] = true := by decide
theorem cubicBlock8 : checkCubicBlock 8 [40336, 24, 237266, 236978, 100, 121700, 26, 55766, 224693, 154, 59316, 1754, 436, 47588, 1770, 2918, 410, 11983716, 7018, 14805] = true := by decide
theorem cubicBlock9 : checkCubicBlock 9 [7568, 126354, 121698, 152, 31584, 1890, 10082, 7016, 1652, 106, 6634, 26474, 14820, 3595108, 870, 7605, 105, 14807, 30423, 1895, 30439, 237171, 161511, 161495] = true := by decide
theorem cubicBlock10 : checkCubicBlock 10 [10128, 120, 162658, 59314, 484, 46708, 406, 121754, 124852, 2922, 3701, 112346, 1972, 2916, 1750, 2970, 730, 31189, 46810, 162660] = true := by decide
theorem cubicBlock11 : checkCubicBlock 11 [1938, 187240, 30416, 236946, 7890, 728, 761232, 7602, 7795, 471, 7607, 2535, 31591, 2921, 40663, 40679, 469, 470, 898788, 59236, 187242, 46826, 11674, 11700] = true := by decide
theorem cubicBlock12 : checkCubicBlock 12 [1936, 190386, 31586, 920, 482, 161488, 56168, 59234, 2532, 449380, 102, 1973, 13940, 874, 55786, 223082, 40563, 487, 7911, 2519, 7895, 873, 162663, 40375] = true := by decide
theorem cubicBlock13 : checkCubicBlock 13 [40658, 40370, 236944, 216, 10164, 14042, 28085, 922, 218, 6614, 868, 31588, 2517, 56170, 2995940, 3482, 2518, 14058, 190308, 3508] = true := by decide
theorem cubicBlock14 : checkCubicBlock 14 [7888, 40338, 7570, 28088, 1970, 190352, 2520, 30418, 30323, 119, 1975, 631, 112343, 15209, 237271, 10167, 112356, 10084, 117, 118, 60826, 60852, 973674, 162714] = true := by decide
theorem cubicBlock15 : checkCubicBlock 15 [10162, 161490, 472, 59280, 423652, 15210, 629, 452506, 1892, 243316, 630, 31642, 121301, 3802, 40372, 243418, 15204, 7604, 15258, 14038] = true := by decide
theorem quarticBlock0 : checkQuarticBlock 0 [400, 144, 3472, 16, 434, 28051, 126355, 17, 99, 6609, 6611, 433, 1971, 4, 112340, 96, 1744, 1938, 402, 11664, 98, 236979, 112339, 113, 483, 31187, 31185, 1969, 435, 10084, 468, 0] = true := by decide
theorem quarticBlock1 : checkQuarticBlock 1 [11667, 178, 60819, 208, 161395, 224659, 3506, 19, 2912, 223075, 722, 1763, 40338, 3812, 181, 114, 46707, 898788, 101, 18, 47587, 5, 11700, 7907, 11666, 10133, 14052, 115, 46800, 55762, 59235, 32] = true := by decide
theorem quarticBlock2 : checkQuarticBlock 2 [914, 720, 146, 50, 224692, 112243, 37, 209, 55763, 55761, 867, 14051, 949, 740, 236946, 3475, 13939, 30323, 14819, 15203, 405, 11698, 3508, 404, 3700, 2532, 1652, 3796, 56162, 486835, 11669, 28048] = true := by decide
theorem quarticBlock3 : checkQuarticBlock 3 [243411, 34, 46803, 2, 21, 113123, 28084, 211, 2514, 26467, 15200, 3505, 124772, 52, 7603, 31587, 28082, 149, 7604, 14035, 14804, 31188, 224689, 30420, 629, 31586, 28083, 1748, 60851, 13941, 2914, 1] = true := by decide
theorem quarticBlock4 : checkQuarticBlock 4 [2513, 35, 2515, 3, 645587, 7008, 1746, 145, 625, 1649, 3697, 1745, 162259, 36, 1892, 465, 121297, 121299, 1891, 467, 10083, 6610, 31584, 403, 2531, 7795, 1651, 1747, 28081, 121300, 2516, 177] = true := by decide
theorem quarticBlock5 : checkQuarticBlock 5 [20, 947, 46804, 739, 7908, 105874, 437, 721, 100, 46819, 868, 14033, 484, 228, 948691, 47571, 1764, 1973, 60818, 7601, 116, 59236, 3507, 186835, 1972, 917, 187234, 2915, 436, 60850, 3477, 49] = true := by decide
theorem quarticBlock6 : checkQuarticBlock 6 [14803, 227, 14801, 3811, 3509, 28050, 30436, 147, 3699, 6627, 627, 56163, 1941, 948, 186834, 148, 6628, 14820, 628, 14036, 15202, 1653, 11699, 864, 3474, 7570, 14032, 210, 46820, 53, 190307, 945] = true := by decide
theorem quarticBlock7 : checkQuarticBlock 7 [40660, 179, 212, 51, 14034, 56160, 124771, 723, 55764, 11697, 6612, 7011, 162658, 180, 7573, 7892, 224691, 46802, 3701, 724, 11893, 126387, 7010, 466, 117, 112356, 243315, 60816, 105907, 40371, 866] = true := by decide

#print axioms crossAnnihilation
#print axioms crossProportional
#print axioms koszulIdentity
#print axioms binaryPlaneDifference
#print axioms cubic113
#print axioms cubic114
#print axioms cubic154
#print axioms cubic169
#print axioms quartic6438
#print axioms substitutions3
#print axioms substitutions4
#print axioms cubicFactors
#print axioms quarticFactors
#print axioms masksExact
#print axioms quarticBasisExact
#print axioms cubicBlock0
#print axioms cubicBlock1
#print axioms cubicBlock2
#print axioms cubicBlock3
#print axioms cubicBlock4
#print axioms cubicBlock5
#print axioms cubicBlock6
#print axioms cubicBlock7
#print axioms cubicBlock8
#print axioms cubicBlock9
#print axioms cubicBlock10
#print axioms cubicBlock11
#print axioms cubicBlock12
#print axioms cubicBlock13
#print axioms cubicBlock14
#print axioms cubicBlock15
#print axioms quarticBlock0
#print axioms quarticBlock1
#print axioms quarticBlock2
#print axioms quarticBlock3
#print axioms quarticBlock4
#print axioms quarticBlock5
#print axioms quarticBlock6
#print axioms quarticBlock7
end GapOneCurves99
