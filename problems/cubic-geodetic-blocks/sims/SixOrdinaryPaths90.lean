import Std
namespace SixOrdinaryPaths90

abbrev Edge := Nat × Nat
abbrev Tree := List Edge
abbrev Profile := Nat × Nat × Int -- type (0 G, 1 C, 2 D, 3 unset), index, height
abbrev Rows := List (List Int)
abbrev Metric := List (List Nat)
def V : List Nat := List.range 6
def ports : List Nat := List.range 5
def p6 : Tree := [(0,1),(1,2),(2,3),(3,4),(4,5)]
def fork311 : Tree := [(0,1),(1,2),(2,3),(0,4),(0,5)]
def fork221 : Tree := [(0,1),(1,2),(0,3),(3,4),(0,5)]
def doubleStar : Tree := [(0,1),(0,2),(0,3),(1,4),(1,5)]
def adj (T : Tree) (i j : Nat) : Bool := T.contains (i,j) || T.contains (j,i)
def neigh (T : Tree) (i : Nat) : List Nat := V.filter (adj T i)
def dist5 (i j : Nat) : Nat := min ((i+5-j)%5) ((j+5-i)%5)
def f (x : Profile) (j : Nat) : Int :=
  x.2.2 + if x.1 == 0 then Int.ofNat (dist5 x.2.1 j)
  else if x.1 == 1 then (if j==x.2.1 || j==(x.2.1+1)%5 then 0 else 1)
  else if j==x.2.1 then 0 else 1
def paths (T : Tree) : List (Nat × Nat × Nat × Nat) := V.flatMap fun a =>
  V.flatMap fun b => V.flatMap fun c => (V.filter fun d =>
    a < d && a != b && a != c && b != c && b != d && c != d &&
      adj T a b && adj T b c && adj T c d).map fun d => (a,b,c,d)
def seed (p : Nat × Nat × Nat × Nat) : List Profile := V.map fun v =>
  if v==p.1 || v==p.2.2.2 then (1,0,0)
  else if v==p.2.1 || v==p.2.2.1 then (2,3,0) else (3,0,0)
def assigned (A : List Profile) (i : Nat) : Bool := A[i]!.1 != 3
def opts (x : Profile) : List Profile :=
  if x.1 == 1 then [(0,x.2.1,-1),(0,(x.2.1+1)%5,-1)]
  else if x.1 == 2 then [(0,x.2.1,-1)]
  else [(0,x.2.1,x.2.2-1),(0,x.2.1,x.2.2),(0,x.2.1,x.2.2+1)]
def extend (T : Tree) (A : List Profile) : List (List Profile) :=
  match V.find? (fun i => !assigned A i && (neigh T i).any (assigned A)) with
  | none => []
  | some i => match (neigh T i).find? (assigned A) with
    | none => []
    | some j => (opts A[j]!).map (fun x => A.set i x)
def localOK (T : Tree) (A : List Profile) : Bool := V.all fun i =>
  let x := A[i]!
  let ns := neigh T i
  if x.1 == 1 then
    let gs := (ns.filter fun j => A[j]!.1 == 0).map fun j => A[j]!.2.1
    gs.length == gs.eraseDups.length
  else if x.1 == 0 then
    (ns.filter fun j => A[j]!.2.2 == x.2.2-1).length <= 1
  else true
def configs (T : Tree) : List Rows :=
  ((paths T).flatMap fun p => ((extend T (seed p)).flatMap (extend T)).filter (localOK T)).map
    fun A => ports.map fun j => A.map fun x => f x j
def initialMetric (T : Tree) : Metric := V.map fun i => V.map fun j =>
  if i==j then 0 else if adj T i j then 1 else 99
def treeMetric (T : Tree) : Metric := V.foldl (fun D k =>
  V.map fun i => V.map fun j => min D[i]![j]! (D[i]![k]!+D[k]![j]!)) (initialMetric T)
def pairs : List (Nat × Nat) := V.flatMap fun i => (V.filter (i < ·)).map fun j => (i,j)
def setDist (D : Metric) (i j v : Nat) : Metric :=
  (D.set i (D[i]!.set j v)).set j (D[j]!.set i v)
def metricOK (T : Tree) (D : Metric) : Bool :=
  (V.all fun i => V.all fun j => V.all fun k => D[i]![j]! <= D[i]![k]!+D[k]![j]!) &&
  (V.all fun i => V.all fun j =>
    ((neigh T i).filter fun k => D[k]![j]!+1==D[i]![j]!).length <= 1)
def metrics (T : Tree) : List Metric :=
  let H := treeMetric T
  let long := pairs.filter fun p => H[p.1]![p.2]! > 3
  let ds := long.foldl (fun DD p =>
    let hi := H[p.1]![p.2]!
    let lo := max 2 (7-hi)
    DD.flatMap fun D => (List.range (hi+1-lo)).map fun v => setDist D p.1 p.2 (lo+v)) [H]
  ds.filter (metricOK T)
def metricCompatible (D : Metric) (R : Rows) : Bool := R.all fun row => pairs.all fun p =>
  Int.natAbs (row[p.1]!-row[p.2]!) <= D[p.1]![p.2]!
def norm (xs : List Int) : List Int :=
  let m := xs.foldl min (xs.headD 0)
  xs.map (·-m)
def subset (m : Nat) : List Nat := V.filter (m.testBit ·)
def project (row : List Int) (m : Nat) : List Int := (subset m).map fun i => row[i]!
def shape (row : List Int) (m : Nat) : List Int := norm (project row m)
def fullDesc (R : Rows) (j m : Nat) : Bool :=
  let S := subset m
  let down := fun k => S.map fun i => decide (R[k]![i]! < R[j]![i]!)
  let d1 := down ((j+1)%5)
  let d2 := down ((j+4)%5)
  d1.all id || d2.all id || !(d1.any id || d2.any id)
def witnessOK (A : List Rows) (D : Metric) (R : Rows) (m j : Nat) : Bool :=
  let sh := shape R[j]! m
  (V.all fun v => shape (D[v]!.map Int.ofNat) m != sh) &&
  (A.all fun Q => ports.all fun k => shape Q[k]! m != sh || fullDesc Q k m)
def masks : List Nat := (List.range 64).filter fun m => (subset m).length >= 2
def pass (D : Metric) (A : List Rows) : List Rows := A.filter fun R =>
  !(masks.any fun m => ports.any fun j => witnessOK A D R m j)
def check (T : Tree) : Bool := (metrics T).all fun D =>
  let A := (configs T).filter (metricCompatible D)
  (pass D (pass D A)).isEmpty
#eval [(configs p6).length,(configs fork311).length,(configs fork221).length,(configs doubleStar).length]
#eval [(metrics p6).length,(metrics fork311).length,(metrics fork221).length,(metrics doubleStar).length]
#eval [check p6,check fork311,check fork221,check doubleStar]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts_configs : [(configs p6).length,(configs fork311).length,(configs fork221).length,(configs doubleStar).length] = [16,6,10,4] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counts_metrics : [(metrics p6).length,(metrics fork311).length,(metrics fork221).length,(metrics doubleStar).length] = [7,4,2,1] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fork311_excluded : check fork311 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fork221_excluded : check fork221 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem doubleStar_excluded : check doubleStar = true := by decide
#print axioms counts_configs
#print axioms counts_metrics
#print axioms fork311_excluded
#print axioms fork221_excluded
#print axioms doubleStar_excluded

abbrev Wit := Nat × Nat × Nat
def verifyRound (D : Metric) (C : List Rows) (A : List Nat) (W : List Wit) : Bool :=
  let active := A.map fun i => C[i]!
  W.all fun w => A.contains w.1 && masks.contains w.2.1 && ports.contains w.2.2 &&
    witnessOK active D C[w.1]! w.2.1 w.2.2
def removeRound (A : List Nat) (W : List Wit) : List Nat :=
  A.filter fun i => !(W.any fun w => w.1==i)
def verifyRounds (D : Metric) (C : List Rows) (A : List Nat) : List (List Wit) → Bool
  | [] => A.isEmpty
  | W::Ws => verifyRound D C A W && verifyRounds D C (removeRound A W) Ws
def p6Certs : List (List (List Wit)) := [[[(1,50,0),(2,50,0),(4,50,1),(5,50,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(11,11,0),(12,19,0),(14,11,1),(15,19,1)],[(0,7,3),(3,7,3),(10,44,3),(13,44,3)]],[[(0,19,0),(1,19,0),(2,19,0),(3,19,1),(4,19,1),(5,19,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,35,0),(11,11,0),(12,19,0),(13,35,1),(14,11,1),(15,19,1)]],[[(0,19,0),(1,19,0),(2,19,0),(3,19,1),(4,19,1),(5,19,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,35,0),(11,11,0),(12,19,0),(13,35,1),(14,11,1),(15,19,1)]],[[(0,18,0),(1,18,0),(2,18,0),(3,18,1),(4,18,1),(5,18,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,33,0),(11,11,0),(12,19,0),(13,33,1),(14,11,1),(15,19,1)]],[[(0,33,0),(1,19,0),(2,19,0),(3,33,1),(4,19,1),(5,19,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,17,0),(11,18,0),(12,18,0),(13,17,1),(14,18,1),(15,18,1)]],[[(0,33,0),(1,18,0),(2,18,0),(3,33,1),(4,18,1),(5,18,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,17,0),(11,18,0),(12,18,0),(13,17,1),(14,18,1),(15,18,1)]],[[(0,33,0),(1,18,0),(2,18,0),(3,33,1),(4,18,1),(5,18,1),(6,21,0),(7,21,0),(8,21,1),(9,21,1),(10,17,0),(11,18,0),(12,18,0),(13,17,1),(14,18,1),(15,18,1)]]]
def p6CertCheck : Bool :=
  let ms := metrics p6
  ms.length == p6Certs.length && (ms.zip p6Certs).all fun p =>
    let C := (configs p6).filter (metricCompatible p.1)
    verifyRounds p.1 C (List.range C.length) p.2
#eval p6CertCheck
def p6Rows : List Rows := [[[0,1,1,0,-1,-2],[0,1,1,0,0,-1],[1,1,1,1,1,0],[1,0,0,1,1,0],[1,1,1,1,0,-1]],[[0,1,1,0,-1,-1],[0,1,1,0,0,0],[1,1,1,1,1,1],[1,0,0,1,1,1],[1,1,1,1,0,0]],[[0,1,1,0,-1,0],[0,1,1,0,0,1],[1,1,1,1,1,2],[1,0,0,1,1,2],[1,1,1,1,0,1]],[[0,1,1,0,0,-1],[0,1,1,0,-1,-2],[1,1,1,1,0,-1],[1,0,0,1,1,0],[1,1,1,1,1,0]],[[0,1,1,0,0,0],[0,1,1,0,-1,-1],[1,1,1,1,0,0],[1,0,0,1,1,1],[1,1,1,1,1,1]],[[0,1,1,0,0,1],[0,1,1,0,-1,0],[1,1,1,1,0,1],[1,0,0,1,1,2],[1,1,1,1,1,2]],[[-1,0,1,1,0,-1],[0,0,1,1,0,0],[1,1,1,1,1,1],[1,1,0,0,1,1],[0,1,1,1,1,0]],[[-1,0,1,1,0,0],[0,0,1,1,0,-1],[1,1,1,1,1,0],[1,1,0,0,1,1],[0,1,1,1,1,1]],[[0,0,1,1,0,-1],[-1,0,1,1,0,0],[0,1,1,1,1,1],[1,1,0,0,1,1],[1,1,1,1,1,0]],[[0,0,1,1,0,0],[-1,0,1,1,0,-1],[0,1,1,1,1,0],[1,1,0,0,1,1],[1,1,1,1,1,1]],[[-2,-1,0,1,1,0],[-1,0,0,1,1,0],[0,1,1,1,1,1],[0,1,1,0,0,1],[-1,0,1,1,1,1]],[[-1,-1,0,1,1,0],[0,0,0,1,1,0],[1,1,1,1,1,1],[1,1,1,0,0,1],[0,0,1,1,1,1]],[[0,-1,0,1,1,0],[1,0,0,1,1,0],[2,1,1,1,1,1],[2,1,1,0,0,1],[1,0,1,1,1,1]],[[-1,0,0,1,1,0],[-2,-1,0,1,1,0],[-1,0,1,1,1,1],[0,1,1,0,0,1],[0,1,1,1,1,1]],[[0,0,0,1,1,0],[-1,-1,0,1,1,0],[0,0,1,1,1,1],[1,1,1,0,0,1],[1,1,1,1,1,1]],[[1,0,0,1,1,0],[0,-1,0,1,1,0],[1,0,1,1,1,1],[2,1,1,0,0,1],[2,1,1,1,1,1]]]
def p6Metrics : List Metric := [[[0,1,2,3,3,2],[1,0,1,2,3,3],[2,1,0,1,2,3],[3,2,1,0,1,2],[3,3,2,1,0,1],[2,3,3,2,1,0]],[[0,1,2,3,3,3],[1,0,1,2,3,3],[2,1,0,1,2,3],[3,2,1,0,1,2],[3,3,2,1,0,1],[3,3,3,2,1,0]],[[0,1,2,3,3,4],[1,0,1,2,3,3],[2,1,0,1,2,3],[3,2,1,0,1,2],[3,3,2,1,0,1],[4,3,3,2,1,0]],[[0,1,2,3,3,4],[1,0,1,2,3,4],[2,1,0,1,2,3],[3,2,1,0,1,2],[3,3,2,1,0,1],[4,4,3,2,1,0]],[[0,1,2,3,4,4],[1,0,1,2,3,3],[2,1,0,1,2,3],[3,2,1,0,1,2],[4,3,2,1,0,1],[4,3,3,2,1,0]],[[0,1,2,3,4,4],[1,0,1,2,3,4],[2,1,0,1,2,3],[3,2,1,0,1,2],[4,3,2,1,0,1],[4,4,3,2,1,0]],[[0,1,2,3,4,5],[1,0,1,2,3,4],[2,1,0,1,2,3],[3,2,1,0,1,2],[4,3,2,1,0,1],[5,4,3,2,1,0]]]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_rows_complete : configs p6 = p6Rows := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metrics_complete : metrics p6 = p6Metrics := by decide
def verifyP6At (i : Nat) : Bool :=
  let D := p6Metrics[i]!
  let C := p6Rows.filter (metricCompatible D)
  verifyRounds D C (List.range C.length) p6Certs[i]!
#eval (List.range 7).map verifyP6At
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_0 : verifyP6At 0 = true := by decide
#print axioms p6_metric_0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_1 : verifyP6At 1 = true := by decide
#print axioms p6_metric_1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_2 : verifyP6At 2 = true := by decide
#print axioms p6_metric_2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_3 : verifyP6At 3 = true := by decide
#print axioms p6_metric_3
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_4 : verifyP6At 4 = true := by decide
#print axioms p6_metric_4
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_5 : verifyP6At 5 = true := by decide
#print axioms p6_metric_5
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p6_metric_6 : verifyP6At 6 = true := by decide
#print axioms p6_metric_6
end SixOrdinaryPaths90
