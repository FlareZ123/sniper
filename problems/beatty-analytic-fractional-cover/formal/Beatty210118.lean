import Std

namespace Beatty210118

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def cart {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (cart xss).map (fun ys => x :: ys))

def s0 (j : Nat) : Int := 105+2*(j:Int)
def kOptions (j : Nat) : List Int := [-1,0,1] |>.filter (fun k => decide (91 ≤ s0 j+1+210*k ∧ s0 j+210*k ≤ 329))
def cap (j : Nat) (k : Int) : Int :=
  max (min (s0 j+210*k-91) (329-s0 j-210*k))
      (min (s0 j+1+210*k-91) (328-s0 j-210*k))
def selected (m i : Nat) : Bool := (m / 2^i) % 2 == 1
def rangeSum (xs : List Int) := xs.sum
def cells := List.range 15

def lineSum (xs : List Int) (d i : Nat) : Int :=
  ((cells.filter (fun t => t%d==i)).map (fun t => xs[t]!)).sum

def totalOptions (i : Nat) (k b : Int) : List Int :=
  let h := (b/105).toNat
  ((List.range (2*h+1)).map (fun (t : Nat) => (t:Int)-(h:Int))).filter
    (fun z => decide ((z - (2*((i%2:Nat):Int)-1) + 2*k)%4=0))

def cutDemand (r c : List Int) (I H : Nat) : Int :=
  (((List.range 5).filter (selected I)).map (fun i => (105:Int)*r[i]!)).sum -
  (((List.range 3).filter (selected H)).map (fun i => (105:Int)*c[i]!)).sum

def cross (I H t : Nat) : Bool := selected I (t%5) != selected H (t%3)
def cutCapacity (bs : List Int) (I H : Nat) : Int :=
  ((cells.filter (cross I H)).map (fun t => bs[t]!)).sum

def masks : List (Nat × Nat) := (List.range 32).flatMap (fun I => (List.range 8).map (fun H => (I,H)))

structure Local where
  ks : List Int
  r : List Int
  c : List Int
  bs : List Int
  deriving DecidableEq, Repr, Inhabited

def locals (a : Nat) : List Local :=
  (cart (cells.map (fun t => kOptions (a+7*t)))).flatMap (fun ks =>
    let bs := cells.map (fun t => cap (a+7*t) ks[t]!)
    let rs := cart ((List.range 5).map (fun i => totalOptions (a+7*i) (lineSum ks 5 i) (lineSum bs 5 i)))
    let cs := cart ((List.range 3).map (fun i => totalOptions (a+7*i) (lineSum ks 3 i) (lineSum bs 3 i)))
    rs.flatMap (fun r => cs.filterMap (fun c =>
      if r.sum == c.sum && masks.all (fun (I,H) => decide ((cutDemand r c I H).natAbs ≤ (cutCapacity bs I H).toNat)) then
        some ⟨ks,r,c,bs⟩
      else none)))

def bounds (l : Local) (t : Nat) : Int × Int :=
  masks.foldl (fun (lo,hi) (I,H) =>
    if cross I H t then
      let D := if selected I (t%5) then cutDemand l.r l.c I H else -(cutDemand l.r l.c I H)
      let b := cutCapacity l.bs I H-l.bs[t]!
      (max lo (D-b),min hi (D+b))
    else (lo,hi)) (-l.bs[t]!, l.bs[t]!)

structure Prepared where
  localData : Local
  lo : List Int
  hi : List Int
  deriving DecidableEq, Repr, Inhabited

def prepare (l : Local) : Prepared := ⟨l,cells.map (fun t => (bounds l t).1),cells.map (fun t => (bounds l t).2)⟩

def preparedLocals (a : Nat) : List Prepared := (locals a).map prepare

def literal0 : List Prepared := [
  ⟨⟨[0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[-1, -1, -1, 1, 1],[-1, -1, 1],[15, 0, 43, 57, 71, 85, 99, 113, 112, 98, 84, 70, 56, 42, 1]⟩,[-15, 0, 4, -49, 6, -45, -99, -113, 73, 33, -84, -45, -56, -39, -1],[15, 0, 43, 32, 71, -6, -60, -53, 112, 98, -45, -6, 4, 42, 1]⟩,
  ⟨⟨[0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],[-1, -1, -1, 1, -1],[-1, -1, -1],[15, 0, 43, 57, 71, 85, 99, 113, 112, 98, 84, 70, 56, 42, 28]⟩,[-15, 0, -43, -49, -71, -85, -99, -113, 6, -98, -84, -70, -56, -42, -28],[15, 0, 43, 57, 21, -6, -35, -6, 112, -6, -5, -6, 51, 42, 28]⟩,
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[1, 1, -1, 1, 1],[1, 1, 1],[14, 29, 43, 57, 71, 85, 99, 113, 112, 98, 84, 70, 56, 42, 1]⟩,[-14, -29, -43, -49, 6, 7, 6, -113, 6, 33, 6, -23, -56, -42, -1],[14, 29, 43, 57, 71, 85, 99, -6, 112, 98, 84, 70, 51, 42, 1]⟩,
  ⟨⟨[1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[1, -1, -1, 1, 1],[1, -1, 1],[14, 0, 43, 57, 71, 85, 99, 113, 112, 98, 84, 70, 56, 42, 1]⟩,[-14, 0, -43, -3, 6, 47, -99, -113, 52, 60, 6, -70, -29, -42, -1],[14, 0, 37, 57, 44, 85, -35, -75, 112, 98, 44, -6, 51, -4, 1]⟩,
]
theorem local0_exact : preparedLocals 0 = literal0 := by decide +kernel

def literal1 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[-1, -1, 1, -1, -1],[-1, -1, -1],[12, 31, 45, 59, 73, 87, 101, 115, 110, 96, 82, 68, 54, 40, 3]⟩,[-12, -31, -45, -59, -73, -87, -101, 6, -110, -96, -82, -68, -54, -40, -3],[12, 31, 45, 45, -6, -11, -6, 115, -6, -29, -6, 27, 54, 40, 3]⟩,
]
theorem local1_exact : preparedLocals 1 = literal1 := by decide +kernel

def literal2 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[1, 1, -1, 1, 1],[1, 1, 1],[10, 33, 47, 61, 75, 89, 103, 117, 108, 94, 80, 66, 52, 38, 5]⟩,[-10, -33, -47, -41, 6, 15, 6, -117, 6, 25, 6, -31, -52, -38, -5],[10, 33, 47, 61, 75, 89, 103, -6, 108, 94, 80, 66, 52, 38, 5]⟩,
]
theorem local2_exact : preparedLocals 2 = literal2 := by decide +kernel

def literal3 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[-1, -1, 1, -1, -1],[-1, -1, -1],[8, 35, 49, 63, 77, 91, 105, 119, 106, 92, 78, 64, 50, 36, 7]⟩,[-8, -35, -49, -63, -77, -91, -105, 6, -106, -92, -78, -64, -50, -36, -7],[8, 35, 49, 37, -6, -19, -6, 119, -6, -21, -6, 35, 50, 36, 7]⟩,
]
theorem local3_exact : preparedLocals 3 = literal3 := by decide +kernel

def literal4 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[1, 1, -1, 1, 1],[1, 1, 1],[6, 37, 51, 65, 79, 93, 107, 118, 104, 90, 76, 62, 48, 34, 9]⟩,[-6, -37, -51, -33, 6, 23, 6, -118, 6, 17, 6, -39, -48, -34, -9],[6, 37, 51, 65, 79, 93, 107, -6, 104, 90, 76, 62, 48, 34, 9]⟩,
]
theorem local4_exact : preparedLocals 4 = literal4 := by decide +kernel

def literal5 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[-1, -1, 1, -1, -1],[-1, -1, -1],[4, 39, 53, 67, 81, 95, 109, 116, 102, 88, 74, 60, 46, 32, 11]⟩,[-4, -39, -53, -67, -81, -95, -109, 6, -102, -88, -74, -60, -46, -32, -11],[4, 39, 53, 29, -6, -27, -6, 116, -6, -13, -6, 43, 46, 32, 11]⟩,
]
theorem local5_exact : preparedLocals 5 = literal5 := by decide +kernel

def literal6 : List Prepared := [
  ⟨⟨[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],[1, 1, -1, 1, 1],[1, 1, 1],[2, 41, 55, 69, 83, 97, 111, 114, 100, 86, 72, 58, 44, 30, 13]⟩,[-2, -41, -55, -25, 6, 31, 6, -114, 6, 9, 6, -47, -44, -30, -13],[2, 41, 53, 69, 83, 97, 111, -6, 100, 86, 72, 58, 44, 30, 13]⟩,
]
theorem local6_exact : preparedLocals 6 = literal6 := by decide +kernel

def localLists : List (List Prepared) := [literal0,literal1,literal2,literal3,literal4,literal5,literal6]

def configIndices := cart (localLists.map (fun ls => List.range ls.length))
def config (g : List Nat) : List Prepared := (List.range 7).map (fun a => (localLists[a]!)[g[a]!]!)

def cells7 (i : Nat) := (List.range 105).filter (fun j => j%15==i)
def sum7 (ls : List Prepared) (i : Nat) (f : Prepared → Nat → Int) : Int :=
  ((cells7 i).map (fun j => f ls[j%7]! (j/7))).sum

def opts7 (ls : List Prepared) (i : Nat) : List Int :=
  let k := sum7 ls i (fun l t => l.localData.ks[t]!)
  let b := sum7 ls i (fun l t => l.localData.bs[t]!)
  let lo := sum7 ls i (fun l t => l.lo[t]!)
  let hi := sum7 ls i (fun l t => l.hi[t]!)
  (totalOptions i k b).filter (fun v => decide (lo ≤ 105*v ∧ 105*v ≤ hi))

def aggR (ls : List Prepared) (i : Nat) : Int :=
  (((List.range 35).filter (fun j => j%5==i)).map (fun j => ls[j%7]!.localData.r[j/7]!)).sum

def aggC (ls : List Prepared) (i : Nat) : Int :=
  (((List.range 21).filter (fun j => j%3==i)).map (fun j => ls[j%7]!.localData.c[j/7]!)).sum

def compatible (ls : List Prepared) (ts : List Int) : Bool :=
  (List.range 5).all (fun i => aggR ls i == lineSum ts 5 i) &&
  (List.range 3).all (fun i => aggC ls i == lineSum ts 3 i)

def globalKeys : List (Nat × List Int) := configIndices.flatMap (fun g =>
  let ls := config g
  ((cart ((List.range 15).map (opts7 ls))).filter (compatible ls)).map (fun ts => (g[0]!,ts)))
def expectedKeys : List (Nat × List Int) := [
 (1,[-1,-1,1,-1,-3,-1,1,3,-1,3,1,-1,-3,-1,1]),
 (1,[-1,-1,1,-1,1,-1,1,-1,-1,-1,1,-1,1,-1,1]),
 (2,[1,-1,1,-1,1,-1,1,1,1,-1,1,-1,1,-1,1]),
 (2,[1,-1,1,3,1,-1,-3,1,-3,-1,1,3,1,-1,1])]

-- The literal local lists are linked to exhaustive enumeration by local0_exact,...,local6_exact.
theorem local_counts : localLists.map List.length = [4,1,1,1,1,1,1] := by decide +kernel

theorem global_cases : globalKeys.length = 4 ∧
  globalKeys.all (fun k => expectedKeys.contains k) = true ∧
  expectedKeys.all (fun k => globalKeys.contains k) = true := by decide +kernel

#print axioms local0_exact
#print axioms local1_exact
#print axioms local2_exact
#print axioms local3_exact
#print axioms local4_exact
#print axioms local5_exact
#print axioms local6_exact
#print axioms local_counts
#print axioms global_cases

structure Certificate where
  localIndex : Nat
  ts : List Int
  eq : List (Nat × Int)
  ineq : List (Nat × Int)
  expectedC : Int
  expectedU : Int
  expectedRhs : Int
  deriving Repr

def certs : List Certificate := [
  ⟨1,[-1, -1, 1, -1, -3, -1, 1, 3, -1, 3, 1, -1, -3, -1, 1],[(1, 1), (9, -1), (16, 1), (19, -1), (31, 1), (34, -1), (47, 1), (60, 1), (62, -1)],[(7, 1), (19, 1), (26, 1), (36, 1), (49, 1), (65, 1), (84, 1), (125, 1), (133, 1), (176, 1), (197, 1), (259, 1), (278, 1), (287, 1), (303, 1), (326, 1), (347, 1), (358, 1), (379, 1), (405, 1), (416, 1)],21,1,1870⟩,
  ⟨1,[-1, -1, 1, -1, 1, -1, 1, -1, -1, -1, 1, -1, 1, -1, 1],[],[(30, 1), (31, 1)],2,2,182⟩,
  ⟨2,[1, -1, 1, -1, 1, -1, 1, 1, 1, -1, 1, -1, 1, -1, 1],[(2, 1), (4, -1), (5, 1), (8, -1), (12, 1), (13, -1), (14, -1), (16, 1), (24, -1), (26, 1), (28, -1), (29, -1), (30, 1), (33, 1), (34, -1), (36, 1), (37, -1), (39, 1), (40, -1), (42, 1), (44, -1), (45, 1), (47, -1), (48, 1), (57, -1), (59, 1), (63, -1), (65, 1), (66, -1), (70, 1)],[(15, 1), (32, 1), (73, 1), (92, 1), (133, 1), (295, 1), (334, 1), (355, 1), (392, 1), (413, 1)],10,-2,912⟩,
  ⟨2,[1, -1, 1, 3, 1, -1, -3, 1, -3, -1, 1, 3, 1, -1, 1],[(0, 1), (4, -2), (5, 2), (6, -1), (9, 1), (10, 2), (11, -2), (13, -1), (14, 1), (16, 1), (18, -1), (20, 1), (22, -1), (24, 1), (26, 1), (27, -1), (30, 1), (32, -2), (33, 1), (34, -1), (36, 1), (37, -1), (39, 2), (40, -1), (41, 1), (44, -1), (48, 1), (49, -1), (50, 1), (52, -1), (53, 2), (56, -2), (58, 1), (59, -1), (60, -1), (64, 1), (66, -2)],[(2, 1), (7, 1), (14, 1), (18, 1), (23, 1), (33, 1), (44, 2), (60, 1), (65, 1), (76, 1), (81, 1), (97, 1), (120, 2), (128, 1), (136, 1), (145, 1), (164, 1), (173, 1), (192, 1), (226, 1), (247, 1), (254, 1), (275, 1), (282, 1), (290, 1), (298, 2), (323, 1), (339, 1), (342, 1), (355, 1), (358, 1), (374, 2), (387, 1), (397, 1), (400, 1), (404, 1), (413, 1), (416, 1)],42,0,3742⟩,
]

def rowMod (i : Nat) : Nat := if i<35 then 35 else if i<56 then 21 else 15
def rowIndex (i : Nat) : Nat := if i<35 then i else if i<56 then i-35 else i-56
def eqRhs (ls : List Prepared) (ts : List Int) (i : Nat) : Int :=
  let j := rowIndex i
  105 * (if i<35 then ls[j%7]!.localData.r[j/7]! else if i<56 then ls[j%7]!.localData.c[j/7]! else ts[j]!)
def cellS (ls : List Prepared) (j : Nat) : Int := s0 j+210*ls[j%7]!.localData.ks[j/7]!
def ineqRhs (ls : List Prepared) (i : Nat) : Int :=
  if i%4<2 then cellS ls (i/4) else 420-cellS ls (i/4)
def signZ (i : Nat) : Int := if i%2=0 then 1 else -1
def signU (i : Nat) : Int := if i%4<2 then -1 else 1

def verifyCert (c : Certificate) : Bool :=
  let ls := config [c.localIndex,0,0,0,0,0,0]
  let a := c.eq
  let b := c.ineq
  b.all (fun (_,w) => decide (0≤w)) &&
  (List.range 105).all (fun j =>
    ((a.filter (fun (i,_) => j%rowMod i==rowIndex i)).map Prod.snd).sum +
    ((b.filter (fun (i,_) => i/4==j)).map (fun (i,w) => signZ i*w)).sum == 0) &&
  (b.map Prod.snd).sum == c.expectedC &&
  (b.map (fun (i,w) => signU i*w)).sum == c.expectedU &&
  (a.map (fun (i,w) => eqRhs ls c.ts i*w)).sum +
  (b.map (fun (i,w) => ineqRhs ls i*w)).sum == c.expectedRhs

theorem all_dual_keys : certs.map (fun c => (c.localIndex,c.ts)) = expectedKeys := by decide +kernel
theorem all_dual_coefficients : certs.all verifyCert = true := by decide +kernel

def endpointA : Array Int := #[329,323,309,329,329,329,329,140,149,155,113,109,91,160,109,91,91,148,91,91,91,91,92,91,91,104,91,99,231,235,239,243,211,251,255,168,160,144,162,160,116,156,245,256,273,224,222,259,277,228,212,214,306,218,226,222,269,281,276,230,303,298,287,196,202,208,214,168,226,232,329,329,329,329,329,287,329,189,193,206,201,205,262,213,217,221,225,262,233,243,241,290,303,301,257,319,329,312,91,95,99,103,91,111,115,301,311,329,313,317,321,325,98,93,91,137,145,167,102,157,179,183,130,191,195,199,203,206,211,215,206,223,219,91,91,91,91,127,91,91,182,194,214,200,206,254,218,133,126,113,166,172,139,125,178,198,200,112,204,200,208,165,157,166,216,147,156,171,266,264,262,260,310,256,254,161,165,169,173,177,223,185,329,329,320,329,329,276,329,329,329,329,296,329,323,329,284,275,281,329,271,265,286,91,91,91,91,107,91,91]

def endpointB : Array Int := #[1315,1303,1239,1315,1315,1287,1315,559,605,621,457,539,365,631,365,365,365,589,365,365,365,365,465,365,365,377,389,389,925,867,957,973,989,1005,1021,669,649,577,645,637,427,621,981,1035,1089,903,993,1097,1101,843,851,859,1217,875,899,891,1147,1135,1101,923,1211,1215,1147,785,735,833,857,817,905,929,1315,1315,1315,1315,1315,1141,1315,759,775,821,807,823,1109,855,871,887,903,1045,935,967,967,1231,1127,1201,1031,1315,1315,1255,365,381,397,413,365,445,461,1207,1235,1315,1255,1271,1315,1303,395,365,365,545,479,669,419,701,717,733,525,765,781,797,813,729,845,861,865,869,885,365,439,365,365,365,365,365,733,769,857,805,829,1055,877,533,495,457,659,585,497,509,783,791,799,457,815,807,831,591,619,669,863,591,603,687,1065,1131,1049,1041,1097,1025,1017,647,663,679,695,711,901,743,1315,1315,1285,1315,1315,1045,1315,1315,1315,1315,1189,1315,1299,1315,1067,1187,1129,1315,1047,1063,1139,365,365,365,365,429,365,365]

def endpointD : Array Int := #[1643,1643,1557,1643,1643,1643,1643,701,763,783,587,655,457,785,457,457,457,731,457,457,457,457,621,457,457,501,457,481,1163,1071,1203,1223,1199,1263,1283,831,821,725,801,791,559,771,1233,1305,1359,1149,1227,1313,1377,1059,1069,1079,1507,1099,1129,1119,1433,1433,1371,1159,1519,1485,1433,991,909,1051,1081,981,1141,1171,1643,1643,1643,1643,1643,1421,1643,957,977,1021,1017,1037,1331,1077,1097,1117,1137,1301,1177,1217,1217,1541,1387,1499,1297,1623,1643,1577,463,483,503,523,457,563,583,1517,1537,1643,1577,1597,1617,1637,499,457,457,673,625,843,535,883,903,923,669,963,983,1003,1023,879,1063,1083,1059,1123,1119,457,569,457,457,501,457,457,929,959,1075,1019,1049,1301,1109,667,615,581,811,753,687,643,981,991,1001,593,1021,1011,1041,747,767,849,1081,741,795,867,1329,1431,1309,1299,1419,1279,1269,817,837,857,877,897,1139,937,1643,1643,1619,1643,1643,1369,1643,1643,1643,1643,1499,1643,1623,1643,1339,1513,1421,1643,1337,1337,1423,457,457,457,457,543,457,457]

def cyc (v : Array Int) (p j : Nat) : Int := ((List.range p).map (fun l => v[j+l*(210/p)]!)).sum
def liftA (p j : Nat) : Int := (cyc endpointA p j-2*(p:Int)*(j:Int)-210*((p:Int)-1))/420

def checkEndpoint (v : Array Int) (den offsetNum cutoffNum : Int) : Bool :=
  v.size == 210 &&
  (List.range 210).all (fun j => decide (cutoffNum≤v[j]! ∧ v[j]!≤210*den-cutoffNum)) &&
  ([2,3,5,7] : List Nat).all (fun p => (List.range (210/p)).all (fun j =>
    cyc v p j == den*(p:Int)*(j:Int)+offsetNum*(p:Int)+den*105*((p:Int)-1)+den*210*liftA p j))

theorem endpointA_exact : checkEndpoint endpointA 2 0 91 = true := by decide +kernel
theorem endpointB_exact : checkEndpoint endpointB 8 1 365 = true := by decide +kernel
theorem endpointD_exact : checkEndpoint endpointD 10 5 457 = true := by decide +kernel

#print axioms all_dual_keys
#print axioms all_dual_coefficients
#print axioms endpointA_exact
#print axioms endpointB_exact
#print axioms endpointD_exact
end Beatty210118
