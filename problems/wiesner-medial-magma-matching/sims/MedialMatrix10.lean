import Std

namespace MedialMatrix10

-- All certificate arithmetic uses integers; grid=192, heights and dual
-- multipliers scaled by 10^6, step increments by 192, bounds by 1536,
-- matrices by 192000, and beta=(rhs-768)/768.
structure Row where
  kind : Nat
  ts : List Nat
  ws : List Nat
  rhs : Int
  multiplier : Int
  B : List (List Int)
  deriving Repr, DecidableEq, Inhabited

def heights : List Int := [2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840843,2840842,2805462,2805462,2700245,2700245,2663433,2663433,2663433,2663433,2624327,2477821,2409054,2409054,2409054,2409054,2210704,2208179,2208179,2208179,2076290,2076290,2076290,2076290,2045691,1984566,1984566,1929275,1929275,1929275,1929275,1816981,1816981,1795420,1795420,1743914,1703574,1703574,1627152,1627152,1627152,1627152,1627152,1627152,1627152,1598995,1560749,1517923,1507952,1507952,1507952,1507952,1507952,1470597,1450565,1450565,1450565,1394588,1394588,1394588,1394588,1390869,1370982,1370982,1357238,1357238,1355094,1327119,1327119,1327119,1319624,1319624,1263300,1232798,1232798,1232798,1232798,1173327,1173327]
def nu : Int := 5681684

def rows : List Row := [
  ⟨2,[50,92],[128,64],1152,41312,[]⟩,
  ⟨2,[51,90],[128,64],1152,39723,[]⟩,
  ⟨2,[27,42,67,85],[48,80,32,32],1283,32878,[]⟩,
  ⟨2,[32,45,70,83],[64,64,48,16],1280,12677,[]⟩,
  ⟨2,[28,41,70,83],[48,80,32,32],1283,11972,[]⟩,
  ⟨3,[39,77],[96,96],1207,39865,[[24000,11998],[11998,47997]]⟩,
  ⟨3,[40,76],[96,96],1207,35843,[[24000,11998],[11998,47997]]⟩,
  ⟨3,[35,67,92],[68,91,33],1189,47695,[[13600,6799,6799],[6799,44846,0],[6799,0,9799]]⟩,
  ⟨3,[24,48,74],[43,83,66],1247,131226,[[4414,8257,2206],[8257,15561,6050],[2206,6050,34626]]⟩,
  ⟨3,[30,53,87],[44,81,67],1197,97724,[[7327,3663,3663],[3663,23344,17166],[3663,17166,16337]]⟩,
  ⟨3,[34,57,79],[48,96,48],1201,154030,[[8000,7999,0],[7999,23999,15998],[0,15998,15999]]⟩,
  ⟨3,[29,58,82],[41,100,51],1200,35489,[[4504,9239,2251],[9239,23597,11797],[2251,11797,20362]]⟩,
  ⟨3,[28,42,71,94],[45,50,66,31],1209,80167,[[5015,5601,4358,2507],[5601,7501,645,4347],[4358,645,36555,3153],[2507,4347,3153,5281]]⟩,
  ⟨3,[29,43,55,84],[47,23,72,50],1221,185020,[[5338,3223,5810,3397],[3223,2809,0,0],[5810,0,20868,10924],[3397,0,10924,19576]]⟩,
  ⟨3,[35,63,66,95],[60,73,31,28],1186,63000,[[11994,5996,0,5996],[5996,20329,11545,0],[0,11545,8595,0],[5996,0,0,7937]]⟩,
  ⟨3,[33,46,66,81],[50,50,47,45],1221,119282,[[7211,5840,0,4735],[5840,6055,5395,2341],[0,5395,24303,0],[4735,2341,0,20787]]⟩,
  ⟨3,[38,52,72,91],[63,56,43,30],1197,94032,[[11907,5928,1488,5953],[5928,14833,0,1463],[1488,0,31910,0],[5953,1463,0,7676]]⟩,
  ⟨3,[22,47,73,91],[39,68,52,33],1228,24807,[[3794,6218,1897,1897],[6218,10485,5242,4321],[1897,5242,25760,0],[1897,4321,0,16206]]⟩,
  ⟨3,[23,39,44,65,78],[39,30,36,71,16],1266,91780,[[3762,2787,3317,1880,0],[2787,2082,2472,1846,421],[3317,2472,2959,2724,0],[1880,1846,2724,35379,0],[0,421,0,0,16683]]⟩,
  ⟨3,[21,37,62,73,90],[30,46,68,24,24],1230,66331,[[2357,3620,3079,0,1319],[3620,5601,4516,0,2585],[3079,4516,17321,8443,0],[0,0,8443,10341,299],[1319,2585,0,299,12400]]⟩,
  ⟨3,[37,53,69,83,90],[66,44,42,16,24],1195,55695,[[13200,5273,1325,2861,3265],[5273,10067,0,0,2239],[1325,0,23776,3047,3955],[2861,0,3047,2070,0],[3265,2239,3955,0,2501]]⟩,
  ⟨3,[19,44,61,89],[19,77,46,50],1211,68099,[[1526,3394,262,1261],[3394,15585,5393,5028],[262,5393,11707,11373],[1261,5028,11373,12665]]⟩,
  ⟨3,[32,44,64,94],[39,45,86,22],1209,54773,[[6215,3838,1111,38],[3838,6946,3358,5909],[1111,3358,46402,0],[38,5909,0,7839]]⟩,
  ⟨3,[21,41,70,95],[35,60,69,28],1224,46425,[[3120,4947,3120,1560],[4947,8190,7481,3386],[3120,7481,23255,4802],[1560,3386,4802,10829]]⟩,
  ⟨3,[36,41,78,83],[54,51,76,11],1227,29997,[[7868,5967,2881,2247],[5967,6316,7930,0],[2881,7930,40452,0],[2247,0,0,3301]]⟩,
  ⟨3,[27,28,45,83],[42,1,67,82],1232,20285,[[4385,33,6406,3529],[33,8,112,567],[6406,112,9990,9609],[3529,567,9609,40754]]⟩,
  ⟨3,[32,54,80,93],[42,99,9,42],1200,1558,[[4744,9111,0,2371],[9111,23969,0,11983],[0,0,10623,0],[2371,11983,0,9720]]⟩]

-- Each step level is cumulative, so level j has value (sum of first j+1 increments)/192.
def levels (ws : List Nat) : List Nat :=
  (List.range ws.length).map (fun i => (ws.take (i+1)).sum)

def coeff (r : Row) (i : Nat) : Int :=
  if r.kind=0 then (if i<=r.ts.head! then -192 else 0)
  else if r.kind=1 then (if r.ts.head!<=i-1 then (i:Int)-1 else 0)
  else ((r.ts.zip r.ws).map (fun (t,w) => if t<=i-1 then (w:Int) else 0)).sum

def rowValid (r : Row) : Bool :=
  decide (0<=r.multiplier) &&
  (if r.kind=0 then decide (r.ts=[64] ∧ r.rhs= -384 ∨ r.ts=[48] ∧ r.rhs= -192)
  else if r.kind=1 then decide (r.ts.length=1 ∧ 0<r.ts.head! ∧ r.ts.head!<96 ∧ r.rhs=672-(r.ts.head!:Int))
  else decide ((r.kind=2 ∨ r.kind=3) ∧ 2<=r.ts.length ∧ r.ts.length<=6 ∧ r.ts.length=r.ws.length ∧
      18<=r.ts.head! ∧ r.ts.getLast!<96 ∧ r.ws.sum=192 ∧ 768<=r.rhs) &&
      (r.ws.all (fun w => decide (0<w))) &&
      ((r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b))))

-- All nonnegative count vectors satisfying the exact integer budget.
-- For positive entries in threshold intervals, sum(t_j*a_j)<192.
def counts : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | t::ts, n => (List.range (n/t+1)).flatMap (fun x => (counts ts (n-x*t)).map (fun a => x::a))

def stepCheck (r : Row) (a : List Nat) : Bool :=
  if a.sum<2 then true else
    let va := (levels r.ws).zip a
    let S : Int := (va.map (fun (v,x) => (v:Int)*x)).sum
    let Q : Int := (va.map (fun (v,x) => (v:Int)*v*x)).sum
    let M : Int := ((va.map (fun (v,x) => if 0<x then v else 0)).foldl max 0 : Nat)
    -- (S²-Q)/(192(S-M)) <= (rhs-768)/192.
    decide (S*S-Q<=(r.rhs-768)*(S-M))

def tailCount (a : List Nat) (i : Nat) : Int := (a.drop i).sum

def matrixCheck (r : Row) (a : List Nat) : Bool :=
  let is := List.range r.ts.length
  let n := tailCount a
  let lhs := (is.map (fun i => (is.map (fun j =>
    r.B[i]![j]! * (n i * n j - n (max i j)))).sum)).sum
  let rhs := (is.map (fun i => (Int.ofNat r.ws[i]!)*(n i - if 0<n i then 1 else 0))).sum
  decide (lhs <= 1000*rhs)

def rowStepValid (r : Row) : Bool :=
  if r.kind=2 then (counts r.ts 191).all (stepCheck r)
  else if r.kind=3 then (counts r.ts 191).all (matrixCheck r) else true

-- Direct cofactor expansion is small: dimensions at most 7.
def minor (m : List (List Int)) (j : Nat) : List (List Int) :=
  m.tail.map (fun row => row.take j ++ row.drop (j+1))

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, m => ((List.range (n+1)).map (fun j =>
      (if j%2=0 then 1 else -1) * m.head![j]! * det n (minor m j))).sum

def block (r : Row) : List (List Int) :=
  (r.B.zip r.ws).map (fun (row,w) => row ++ [500*(w:Int)]) ++
    [(r.ws.map (fun (w : Nat) => 500*Int.ofNat w)) ++ [250*(r.rhs-768)]]

def matrixValid (r : Row) : Bool :=
  if r.kind != 3 then decide (r.B=[]) else
  let k := r.ts.length
  let b := block r
  decide (r.B.length=k) && r.B.all (fun row => decide (row.length=k) && row.all (fun x=>decide (0<=x))) &&
  (List.range k).all (fun i => (List.range k).all (fun j => decide (r.B[i]![j]! = r.B[j]![i]!))) &&
  (List.range (k+1)).all (fun i => decide (0<det (i+1) ((b.take (i+1)).map (fun row=>row.take (i+1)))))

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
    heights.length=96 ∧ rows.length=27 ∧
    (heights.all (fun w=>decide (0<=w)))=true ∧
    ((heights.zip heights.tail).all (fun (u,v)=>decide (v<=u)))=true ∧
    rows.all rowValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_matrix_pd : rows.all matrixValid=true := by decide +kernel

-- Split per-row finite arithmetic so kernel reduction remains small.
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_0 : rowStepValid rows[0]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_1 : rowStepValid rows[1]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_2 : rowStepValid rows[2]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_3 : rowStepValid rows[3]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_4 : rowStepValid rows[4]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_5 : rowStepValid rows[5]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_6 : rowStepValid rows[6]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_7 : rowStepValid rows[7]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_8 : rowStepValid rows[8]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_9 : rowStepValid rows[9]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_10 : rowStepValid rows[10]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_11 : rowStepValid rows[11]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_12 : rowStepValid rows[12]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_13 : rowStepValid rows[13]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_14 : rowStepValid rows[14]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_15 : rowStepValid rows[15]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_16 : rowStepValid rows[16]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_17 : rowStepValid rows[17]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_18 : rowStepValid rows[18]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_19 : rowStepValid rows[19]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_20 : rowStepValid rows[20]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_21 : rowStepValid rows[21]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_22 : rowStepValid rows[22]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_23 : rowStepValid rows[23]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_24 : rowStepValid rows[24]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_25 : rowStepValid rows[25]! = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem row_26 : rowStepValid rows[26]! = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_dual_bins :
    ((List.range 96).all (fun i=>dualCheck (i+1)))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem objective_values : bsum=2043129386 ∧ wsq=417746202078381 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exact_objective :
    objectiveNum*192000000000000 = 417745952671619*objectiveDen := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_improvement_over_A10 :
    objectiveNum*6400000000000 > 13847806641053*objectiveDen := by decide +kernel

#print axioms certificate_data
#print axioms all_matrix_pd
#print axioms row_0
#print axioms row_1
#print axioms row_2
#print axioms row_3
#print axioms row_4
#print axioms row_5
#print axioms row_6
#print axioms row_7
#print axioms row_8
#print axioms row_9
#print axioms row_10
#print axioms row_11
#print axioms row_12
#print axioms row_13
#print axioms row_14
#print axioms row_15
#print axioms row_16
#print axioms row_17
#print axioms row_18
#print axioms row_19
#print axioms row_20
#print axioms row_21
#print axioms row_22
#print axioms row_23
#print axioms row_24
#print axioms row_25
#print axioms row_26

#print axioms all_dual_bins
#print axioms objective_values
#print axioms exact_objective
#print axioms strict_improvement_over_A10

end MedialMatrix10
