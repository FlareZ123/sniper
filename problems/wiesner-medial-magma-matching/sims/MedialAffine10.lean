import Std

namespace MedialAffine10

-- All certificate arithmetic uses integers; grid=192, heights and dual
-- multipliers scaled by 10^6, coverage increments by 192, bounds by
-- 1536, matrices, first-moment weights and affine constants by 192000.
structure Row where
  ts : List Nat
  a : List Nat
  w : List Int
  B : List (List Int)
  c : Int
  rhs : Int
  multiplier : Int
  deriving Repr, DecidableEq, Inhabited

def heights : List Int := [2940968,2940968,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2940967,2772282,2714867,2618101,2618101,2618101,2618101,2610043,2610043,2610043,2610043,2610043,2450248,2445157,2445157,2445157,2445157,2445157,2445157,2229289,2229289,2229289,2229289,2159874,2159874,2078883,2078883,2078883,2035199,2035199,1907420,1907420,1907420,1862489,1862489,1862489,1742907,1742907,1738086,1738086,1738086,1738086,1738086,1738086,1738086,1738086,1707373,1644177,1553441,1553441,1553441,1553441,1516121,1421068,1421068,1421068,1421068,1421068,1421068,1421068,1421068,1421068,1421068,1274719,1274719,1274719,1274719,1274719,1274719,1249203,1249203,1196695,1196695,1196695,1196695,1196695,1196695,1196695,917894,917894,917894]
def nu : Int := 5881934

def rows : List Row := [
  ⟨[24,48,74],[43,83,66],[43000,83000,66000],[[4414,8257,2206],[8257,15561,6050],[2206,6050,34626]],0,1247,124640⟩,
  ⟨[34,57,79],[48,96,48],[48000,96000,48000],[[8000,7999,0],[7999,23999,15998],[0,15998,15999]],0,1201,78372⟩,
  ⟨[29,43,55,84],[47,23,72,50],[47000,23000,72000,50000],[[5338,3223,5810,3397],[3223,2809,0,0],[5810,0,20868,10924],[3397,0,10924,19576]],0,1221,156148⟩,
  ⟨[23,39,44,65,78],[39,30,36,71,16],[39000,30000,36000,71000,16000],[[3762,2787,3317,1880,0],[2787,2082,2472,1846,421],[3317,2472,2959,2724,0],[1880,1846,2724,35379,0],[0,421,0,0,16683]],0,1266,64953⟩,
  ⟨[21,37,62,73,90],[30,46,68,24,24],[30000,46000,68000,24000,24000],[[2357,3620,3079,0,1319],[3620,5601,4516,0,2585],[3079,4516,17321,8443,0],[0,0,8443,10341,299],[1319,2585,0,299,12400]],0,1230,65346⟩,
  ⟨[32,54,89],[51,88,53],[51078,87914,131255],[[6105,10279,16093],[10279,19670,22876],[16093,22876,49979]],28,1198,45734⟩,
  ⟨[22,41,49,70,73,76,82,87],[38,39,27,48,10,2,9,19],[37917,38699,27280,48289,9784,2735,8633,78145],[[3884,3518,1850,1532,409,0,662,8715],[3518,6462,1645,6,850,13,1422,1798],[1850,1645,2157,5457,987,389,431,4357],[1532,6,5457,20482,1634,1221,731,6721],[409,850,987,1634,1490,391,20,0],[0,13,389,1221,391,144,0,0],[662,1422,431,731,20,0,402,0],[8715,1798,4357,6721,0,0,0,30947]],419,1214,192934⟩,
  ⟨[18,28,35,40,45,51,53,68,80,88,94,95],[26,20,13,11,19,7,20,30,19,15,12,0],[26366,19984,13307,11333,18629,7248,20203,29973,37222,63016,19933,26],[[1754,1113,901,625,1214,423,1558,985,1774,4330,1348,1],[1113,1592,416,963,666,182,309,548,1921,2848,972,2],[901,416,819,0,728,127,903,320,1013,1624,1394,0],[625,963,0,896,353,0,0,990,516,1292,389,2],[1214,666,728,353,919,383,1054,1176,1177,2449,1210,1],[423,182,127,0,383,1864,0,1,0,244,276,2],[1558,309,903,0,1054,0,2247,296,1578,5058,606,1],[985,548,320,990,1176,1,296,13031,4712,0,74,1],[1774,1921,1013,516,1177,0,1578,4712,7515,6962,0,0],[4330,2848,1624,1292,2449,244,5058,0,6962,16885,0,0],[1348,972,1394,389,1210,276,606,74,0,0,3697,1],[1,2,0,2,1,2,1,1,0,0,1,4]],20,1201,732701⟩,
  ⟨[17,27,38,39,44,47,51,52,63,64,67,78,86,93],[20,21,28,0,6,2,23,3,8,35,3,20,3,20],[20029,20807,28435,175,5910,2101,23323,3465,7696,34265,2821,29776,49249,34712],[[1249,1077,1468,5,481,181,1005,218,313,0,209,636,2441,2066],[1077,1247,1687,8,258,32,961,219,521,172,150,1325,3050,1636],[1468,1687,2911,0,50,10,515,375,404,349,353,2568,3515,3023],[5,8,0,16,0,0,36,0,23,0,1,0,8,7],[481,258,50,0,979,0,0,0,0,0,0,0,1461,0],[181,32,10,0,0,446,0,0,0,0,0,0,686,0],[1005,961,515,36,0,0,5459,5,887,6,1,2268,58,2377],[218,219,375,0,0,0,5,191,3,0,1,0,351,523],[313,521,404,23,0,0,887,3,574,0,3,113,1508,114],[0,172,349,0,0,0,6,0,0,23563,0,0,1774,1310],[209,150,353,1,0,0,1,1,3,0,131,4,39,620],[636,1325,2568,0,0,0,2268,0,113,0,4,11354,2758,1453],[2441,3050,3515,8,1461,686,58,351,1508,1774,39,2758,12361,523],[2066,1636,3023,7,0,0,2377,523,114,1310,620,1453,523,6007]],578,1196,230588⟩,
  ⟨[16,26,27,34,37,39,43,44,47,61,63,67,86,92,95],[20,15,1,17,6,9,11,3,11,22,21,20,19,17,0],[20127,14955,709,16505,5845,8886,10975,2829,10568,21882,23306,19595,49066,35418,10285],[[1242,882,34,887,239,434,535,181,662,822,16,1,2834,1854,316],[882,952,42,230,362,384,525,181,588,3,60,58,1968,675,271],[34,42,52,5,18,15,0,1,24,0,0,0,5,80,75],[887,230,5,1587,192,324,2,0,20,1891,4,3,2228,3408,389],[239,362,18,192,565,85,26,0,23,1,0,3,43,1223,257],[434,384,15,324,85,576,82,7,71,370,357,0,2144,7,158],[535,525,0,2,26,82,795,170,636,438,35,1072,1083,2,17],[181,181,1,0,0,7,170,145,110,16,0,112,385,0,5],[662,588,24,20,23,71,636,110,977,1,0,490,990,0,1],[822,3,0,1891,1,370,438,16,1,3467,0,1748,2774,3634,394],[16,60,0,4,0,357,35,0,0,0,11445,4457,0,137,1830],[1,58,0,3,3,0,1072,112,490,1748,4457,4899,1,70,772],[2834,1968,5,2228,43,2144,1083,385,990,2774,0,1,11645,11,1167],[1854,675,80,3408,1223,7,2,0,0,3634,137,70,11,13123,11],[316,271,75,389,257,158,17,5,1,394,1830,772,1167,11,1172]],8989,1233,190519⟩]

def coeff (r : Row) (i : Nat) : Int :=
  ((r.ts.zip r.a).map (fun (t,w) => if t<=i-1 then (w:Int) else 0)).sum

def rowValid (r : Row) : Bool :=
  let k := r.ts.length
  decide (0<=r.multiplier ∧ 0<=r.c ∧ 768<=r.rhs ∧ 1<=k ∧
      1<=r.ts.head! ∧ r.ts.getLast!<96 ∧ k=r.a.length ∧ k=r.w.length ∧ r.a.sum=192) &&
  ((r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b)))

-- All nonnegative count vectors satisfying the exact integer budget.
def counts : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | t::ts, n => (List.range (n/t+1)).flatMap (fun x => (counts ts (n-x*t)).map (fun a => x::a))

-- Precompute cumulative bucket coefficients, then exploit the sparse count
-- vector. Bucket i means precisely the first i+1 thresholds are passed.
def cumulative (B : List (List Int)) : List (List Int) :=
  (List.range B.length).map (fun i => (List.range B.length).map
    (fun j => ((B.take (i+1)).map (fun b=>(b.take (j+1)).sum)).sum))

def prefixes (w : List Int) : List Int :=
  (List.range w.length).map (fun i=>(w.take (i+1)).sum)

def countsCheck (r : Row) (P : List (List Int)) (W A : List Int) (xs : List Nat) : Bool :=
  let nz := xs.zipIdx.filter (fun (v,_)=>0<v)
  let quad := (nz.map (fun (v,i)=> (nz.map (fun (u,j)=>
      (v:Int)*((u:Int)-(if i=j then 1 else 0))*P[i]![j]!)).sum)).sum
  let moment := (nz.map (fun (v,i)=>(v:Int)*W[i]!)).sum
  let actual := (nz.map (fun (_,i)=>A[i]!)).foldl max 0
  decide (quad-moment+1000*actual<=r.c)

def rowSliceValid (r : Row) (x : Nat) : Bool :=
  if x*r.ts.head!>191 then true else
    let P := cumulative r.B
    let W := prefixes r.w
    let A := prefixes (r.a.map Int.ofNat)
    (counts r.ts.tail (191-x*r.ts.head!)).all (fun a=>countsCheck r P W A (x::a))

def rowStepValid (r : Row) : Bool :=
  (List.range (191/r.ts.head!+1)).all (rowSliceValid r)

-- Scaled Schur complements; all pivots are checked strictly positive.
-- At each step the integer matrix is a positive scaling of the Schur
-- complement of the previous matrix. Exact division is verified.
def schur : Nat → Int → List (List Int) → Bool
  | 0, _, _ => true
  | k+1, d, m =>
    let p := m.head!.head!
    if p<=0 || d<=0 then false else
      let a := m.head!.tail
      let raw := m.tail.map (fun row =>
        ((row.tail.zip a).map (fun (x,y)=>p*x-row.head!*y)))
      raw.all (fun row=>row.all (fun x=>decide (x%d=0))) &&
      schur k p (raw.map (fun row=>row.map (fun x=>x/d)))

def block (r : Row) : List (List Int) :=
  (r.B.zip r.w).map (fun (row,w) => (row.map (fun x=>2*x)) ++ [w]) ++
    [r.w ++ [500*(r.rhs-768)-2*r.c]]

def matrixValid (r : Row) : Bool :=
  let k := r.ts.length
  decide (r.B.length=k) && r.B.all (fun row => decide (row.length=k) && row.all (fun x=>decide (0<=x))) &&
  (List.range k).all (fun i => (List.range k).all (fun j => decide (r.B[i]![j]! = r.B[j]![i]!))) &&
  schur (k+1) 1 (block r)

def dualCheck (i : Nat) : Bool :=
  let W := (heights.take i).sum
  let A := (rows.map (fun r => r.multiplier*coeff r i)).sum
  decide (2*192*W+(i:Int)*A >= (i:Int)*192*nu)

def bsum : Int := (rows.map (fun r => r.multiplier*r.rhs)).sum

def wsq : Int := (heights.map (fun w=>w*w)).sum

def objectiveNum : Int := nu*1000000*1536-bsum*1000000-8*wsq

def objectiveDen : Int := 1536*1000000^2

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem certificate_data :
    heights.length=96 ∧ rows.length=10 ∧
    (heights.all (fun w=>decide (0<=w)))=true ∧
    ((heights.zip heights.tail).all (fun (u,v)=>decide (v<=u)))=true ∧
    rows.all rowValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_matrix_pd : rows.all matrixValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_0 : rowSliceValid rows[0]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_1 : rowSliceValid rows[0]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_2 : rowSliceValid rows[0]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_3 : rowSliceValid rows[0]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_4 : rowSliceValid rows[0]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_5 : rowSliceValid rows[0]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_6 : rowSliceValid rows[0]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0_7 : rowSliceValid rows[0]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_0 : rowSliceValid rows[1]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_1 : rowSliceValid rows[1]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_2 : rowSliceValid rows[1]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_3 : rowSliceValid rows[1]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_4 : rowSliceValid rows[1]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1_5 : rowSliceValid rows[1]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_0 : rowSliceValid rows[2]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_1 : rowSliceValid rows[2]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_2 : rowSliceValid rows[2]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_3 : rowSliceValid rows[2]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_4 : rowSliceValid rows[2]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_5 : rowSliceValid rows[2]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2_6 : rowSliceValid rows[2]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_0 : rowSliceValid rows[3]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_1 : rowSliceValid rows[3]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_2 : rowSliceValid rows[3]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_3 : rowSliceValid rows[3]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_4 : rowSliceValid rows[3]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_5 : rowSliceValid rows[3]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_6 : rowSliceValid rows[3]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_7 : rowSliceValid rows[3]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3_8 : rowSliceValid rows[3]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_0 : rowSliceValid rows[4]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_1 : rowSliceValid rows[4]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_2 : rowSliceValid rows[4]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_3 : rowSliceValid rows[4]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_4 : rowSliceValid rows[4]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_5 : rowSliceValid rows[4]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_6 : rowSliceValid rows[4]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_7 : rowSliceValid rows[4]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_8 : rowSliceValid rows[4]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4_9 : rowSliceValid rows[4]! 9 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_0 : rowSliceValid rows[5]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_1 : rowSliceValid rows[5]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_2 : rowSliceValid rows[5]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_3 : rowSliceValid rows[5]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_4 : rowSliceValid rows[5]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5_5 : rowSliceValid rows[5]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_0 : rowSliceValid rows[6]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_1 : rowSliceValid rows[6]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_2 : rowSliceValid rows[6]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_3 : rowSliceValid rows[6]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_4 : rowSliceValid rows[6]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_5 : rowSliceValid rows[6]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_6 : rowSliceValid rows[6]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_7 : rowSliceValid rows[6]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6_8 : rowSliceValid rows[6]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_0 : rowSliceValid rows[7]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_1 : rowSliceValid rows[7]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_2 : rowSliceValid rows[7]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_3 : rowSliceValid rows[7]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_4 : rowSliceValid rows[7]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_5 : rowSliceValid rows[7]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_6 : rowSliceValid rows[7]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_7 : rowSliceValid rows[7]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_8 : rowSliceValid rows[7]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_9 : rowSliceValid rows[7]! 9 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7_10 : rowSliceValid rows[7]! 10 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_0 : rowSliceValid rows[8]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_1 : rowSliceValid rows[8]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_2 : rowSliceValid rows[8]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_3 : rowSliceValid rows[8]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_4 : rowSliceValid rows[8]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_5 : rowSliceValid rows[8]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_6 : rowSliceValid rows[8]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_7 : rowSliceValid rows[8]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_8 : rowSliceValid rows[8]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_9 : rowSliceValid rows[8]! 9 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_10 : rowSliceValid rows[8]! 10 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8_11 : rowSliceValid rows[8]! 11 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_0 : rowSliceValid rows[9]! 0 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_1 : rowSliceValid rows[9]! 1 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_2 : rowSliceValid rows[9]! 2 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_3 : rowSliceValid rows[9]! 3 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_4 : rowSliceValid rows[9]! 4 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_5 : rowSliceValid rows[9]! 5 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_6 : rowSliceValid rows[9]! 6 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_7 : rowSliceValid rows[9]! 7 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_8 : rowSliceValid rows[9]! 8 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_9 : rowSliceValid rows[9]! 9 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_10 : rowSliceValid rows[9]! 10 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9_11 : rowSliceValid rows[9]! 11 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_dual_bins :
    ((List.range 96).all (fun i=>dualCheck (i+1)))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem objective_values : bsum=2282491922 ∧ wsq=422009992657418 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exact_objective :
    objectiveNum*32000000000000 = 70334974182097*objectiveDen := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_improvement_over_A10 :
    objectiveNum*192000000000000 > 417745952671619*objectiveDen := by decide +kernel

#print axioms certificate_data
#print axioms all_matrix_pd
#print axioms row_0_0
#print axioms row_0_1
#print axioms row_0_2
#print axioms row_0_3
#print axioms row_0_4
#print axioms row_0_5
#print axioms row_0_6
#print axioms row_0_7
#print axioms row_1_0
#print axioms row_1_1
#print axioms row_1_2
#print axioms row_1_3
#print axioms row_1_4
#print axioms row_1_5
#print axioms row_2_0
#print axioms row_2_1
#print axioms row_2_2
#print axioms row_2_3
#print axioms row_2_4
#print axioms row_2_5
#print axioms row_2_6
#print axioms row_3_0
#print axioms row_3_1
#print axioms row_3_2
#print axioms row_3_3
#print axioms row_3_4
#print axioms row_3_5
#print axioms row_3_6
#print axioms row_3_7
#print axioms row_3_8
#print axioms row_4_0
#print axioms row_4_1
#print axioms row_4_2
#print axioms row_4_3
#print axioms row_4_4
#print axioms row_4_5
#print axioms row_4_6
#print axioms row_4_7
#print axioms row_4_8
#print axioms row_4_9
#print axioms row_5_0
#print axioms row_5_1
#print axioms row_5_2
#print axioms row_5_3
#print axioms row_5_4
#print axioms row_5_5
#print axioms row_6_0
#print axioms row_6_1
#print axioms row_6_2
#print axioms row_6_3
#print axioms row_6_4
#print axioms row_6_5
#print axioms row_6_6
#print axioms row_6_7
#print axioms row_6_8
#print axioms row_7_0
#print axioms row_7_1
#print axioms row_7_2
#print axioms row_7_3
#print axioms row_7_4
#print axioms row_7_5
#print axioms row_7_6
#print axioms row_7_7
#print axioms row_7_8
#print axioms row_7_9
#print axioms row_7_10
#print axioms row_8_0
#print axioms row_8_1
#print axioms row_8_2
#print axioms row_8_3
#print axioms row_8_4
#print axioms row_8_5
#print axioms row_8_6
#print axioms row_8_7
#print axioms row_8_8
#print axioms row_8_9
#print axioms row_8_10
#print axioms row_8_11
#print axioms row_9_0
#print axioms row_9_1
#print axioms row_9_2
#print axioms row_9_3
#print axioms row_9_4
#print axioms row_9_5
#print axioms row_9_6
#print axioms row_9_7
#print axioms row_9_8
#print axioms row_9_9
#print axioms row_9_10
#print axioms row_9_11

#print axioms all_dual_bins
#print axioms objective_values
#print axioms exact_objective
#print axioms strict_improvement_over_A10

end MedialAffine10
