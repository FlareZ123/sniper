import Std

namespace MedialFourLevel10

-- All certificate arithmetic uses integers; grid=192, heights and dual
-- multipliers scaled by 10^6, step increments by 12, bounds by 1536.
structure Row where
  kind : Nat
  ts : List Nat
  ws : List Nat
  rhs : Int
  multiplier : Int
  deriving Repr, DecidableEq

def heights : List Int := [2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2818734,2647258,2622409,2599177,2594196,2498846,2468261,2416432,2397343,2345486,2293934,2293934,2277090,2203920,2168625,2160776,2131772,2079876,2024291,1944635,1923163,1923163,1904210,1891484,1854725,1833651,1825267,1724135,1699638,1699638,1674971,1664710,1634497,1622040,1622040,1603129,1595723,1578239,1560079,1560079,1540564,1540564,1538670,1538670,1538670,1536329,1535069,1535069,1502861,1500532,1500532,1483362,1470853,1470853,1470853,1444058,1437571,1433397,1406157,1406157,1406157,1406157,1389845,1389845,1351903,1351903,1339542,1335253,1310992,1310992,1310992,1309482,1284914,1277512]
def nu : Int := 5575083

def rows : List Row := [
  ⟨0,[64],[],-384,62384⟩,
  ⟨2,[49,94],[8,4],1152,46129⟩,
  ⟨2,[50,92],[8,4],1152,45761⟩,
  ⟨2,[51,90],[8,4],1152,44001⟩,
  ⟨2,[52,88],[8,4],1152,43737⟩,
  ⟨2,[53,86],[8,4],1152,42687⟩,
  ⟨2,[54,84],[8,4],1152,42783⟩,
  ⟨2,[55,82],[8,4],1152,41922⟩,
  ⟨2,[56,80],[8,4],1152,40451⟩,
  ⟨2,[58,77],[8,4],1152,26000⟩,
  ⟨2,[59,74],[8,4],1152,38626⟩,
  ⟨2,[60,72],[8,4],1152,38253⟩,
  ⟨2,[61,71],[8,4],1152,14204⟩,
  ⟨2,[62,68],[8,4],1152,44203⟩,
  ⟨2,[31,45,71,89],[4,4,3,1],1280,60666⟩,
  ⟨2,[34,44,70,83],[4,4,3,1],1280,26247⟩,
  ⟨2,[24,37,61,95],[2,4,3,3],1248,24440⟩,
  ⟨2,[30,37,69,88],[2,4,3,3],1248,1904⟩,
  ⟨2,[27,36,63,93],[2,4,3,3],1248,33741⟩,
  ⟨2,[33,36,67,93],[5,1,3,3],1248,7852⟩,
  ⟨2,[26,38,48,81],[3,2,4,3],1296,6074⟩,
  ⟨2,[26,35,44,79],[2,2,4,4],1280,37051⟩,
  ⟨2,[26,38,63,91],[2,4,3,3],1248,41444⟩,
  ⟨2,[30,44,74,91],[4,4,3,1],1280,10643⟩,
  ⟨2,[27,42,67,85],[3,5,2,2],1283,60311⟩,
  ⟨2,[23,42,67,85],[2,4,4,2],1248,23786⟩,
  ⟨2,[33,40,74,79],[3,5,2,2],1283,31735⟩,
  ⟨2,[24,35,47,75],[2,2,4,4],1280,66366⟩,
  ⟨2,[30,48,57,87],[3,3,4,2],1248,77075⟩,
  ⟨2,[29,38,69,87],[2,4,3,3],1248,1836⟩,
  ⟨2,[33,43,73,84],[4,4,3,1],1280,36661⟩,
  ⟨2,[37,38,39,78],[2,3,3,4],1280,19573⟩,
  ⟨2,[23,34,46,78],[2,2,4,4],1280,34381⟩,
  ⟨2,[29,41,69,82],[3,5,2,2],1283,933⟩,
  ⟨2,[32,46,69,82],[4,4,3,1],1280,50402⟩,
  ⟨2,[32,45,70,83],[4,4,3,1],1280,4881⟩,
  ⟨2,[29,45,76,90],[4,4,3,1],1280,20346⟩,
  ⟨2,[29,35,66,93],[2,4,3,3],1248,19121⟩,
  ⟨2,[23,39,76,91],[2,5,3,2],1264,27571⟩,
  ⟨2,[29,37,68,89],[2,4,3,3],1248,29284⟩,
  ⟨2,[34,35,68,89],[3,3,3,3],1248,14437⟩,
  ⟨2,[32,40,72,80],[3,5,2,2],1283,38681⟩,
  ⟨2,[28,43,68,81],[3,5,2,2],1283,7108⟩,
  ⟨2,[37,38,39,77],[2,2,4,4],1280,28849⟩,
  ⟨2,[25,34,43,81],[2,2,4,4],1280,38567⟩,
  ⟨2,[26,36,46,74],[2,2,4,4],1280,2148⟩,
  ⟨2,[25,36,47,73],[2,2,4,4],1280,19576⟩,
  ⟨2,[28,38,67,88],[2,4,3,3],1248,4786⟩,
  ⟨2,[29,48,58,86],[3,3,4,2],1248,26107⟩,
  ⟨2,[31,44,73,86],[4,4,3,1],1280,14121⟩,
  ⟨2,[29,39,57,85],[3,4,2,3],1280,5989⟩,
  ⟨2,[28,41,70,83],[3,5,2,2],1283,75233⟩,
  ⟨2,[25,36,61,95],[2,4,3,3],1248,36401⟩]

-- Each step level is cumulative, so level j has value (sum of first j+1 increments)/12.
def levels (ws : List Nat) : List Nat :=
  (List.range ws.length).map (fun i => (ws.take (i+1)).sum)

def coeff (r : Row) (i : Nat) : Int :=
  if r.kind=0 then (if i<=r.ts.head! then -192 else 0)
  else if r.kind=1 then (if r.ts.head!<=i-1 then (i:Int)-1 else 0)
  else ((r.ts.zip r.ws).map (fun (t,w) => if t<=i-1 then (16:Int)*w else 0)).sum

def rowValid (r : Row) : Bool :=
  decide (0<=r.multiplier) &&
  (if r.kind=0 then decide (r.ts=[64] ∧ r.rhs= -384 ∨ r.ts=[48] ∧ r.rhs= -192)
  else if r.kind=1 then decide (r.ts.length=1 ∧ 0<r.ts.head! ∧ r.ts.head!<96 ∧ r.rhs=672-(r.ts.head!:Int))
  else decide (r.kind=2 ∧ 2<=r.ts.length ∧ r.ts.length<=4 ∧ r.ts.length=r.ws.length ∧
      23<=r.ts.head! ∧ r.ts.getLast!<96 ∧ r.ws.sum=12 ∧ 768<=r.rhs) &&
      (r.ws.all (fun w => decide (0<w))) &&
      ((r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b))))

-- All nonnegative count vectors with total <= remaining budget.
def counts : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, n => (List.range (n+1)).flatMap (fun x => (counts k (n-x)).map (fun a => x::a))

def stepCheck (r : Row) (a : List Nat) : Bool :=
  let cost := ((r.ts.zip a).map (fun (t,x) => t*x)).sum
  if cost>=192 || a.sum<2 then true else
    let va := (levels r.ws).zip a
    let S : Int := (va.map (fun (v,x) => (v:Int)*x)).sum
    let Q : Int := (va.map (fun (v,x) => (v:Int)*v*x)).sum
    let M : Int := ((va.map (fun (v,x) => if 0<x then v else 0)).foldl max 0 : Nat)
    -- (S²-Q)/(12(S-M)) <= (rhs-768)/192.
    decide (192*(S*S-Q)<=12*(r.rhs-768)*(S-M))

def rowStepValid (r : Row) : Bool :=
  if r.kind=2 then (counts r.ts.length (191/r.ts.head!)).all (stepCheck r) else true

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
    heights.length=96 ∧ rows.length=53 ∧
    (heights.all (fun w=>decide (0<=w)))=true ∧
    ((heights.zip heights.tail).all (fun (u,v)=>decide (v<=u)))=true ∧
    rows.all rowValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_step_counts : rows.all rowStepValid=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem all_dual_bins :
    ((List.range 96).all (fun i=>dualCheck (i+1)))=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem objective_values : bsum=1916378371 ∧ wsq=415434440393410 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exact_objective :
    objectiveNum*6400000000000 = 13847806641053*objectiveDen := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem strict_improvement_over_A63 :
    objectiveNum*192000000000000 > 411859638576827*objectiveDen := by decide +kernel

#print axioms certificate_data
#print axioms all_step_counts
#print axioms all_dual_bins
#print axioms objective_values
#print axioms exact_objective
#print axioms strict_improvement_over_A63

end MedialFourLevel10
