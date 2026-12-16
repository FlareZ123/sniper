import Std

abbrev Edge := Nat × Nat

def edgesA : List Edge :=
  [(0,1),(1,2),(2,3),(3,4),(0,5),(1,6),(3,7),(3,8),(4,9),(4,10)]

def edgesB : List Edge :=
  [(0,1),(1,2),(2,3),(3,4),(0,5),(1,6),(1,7),(2,8),(4,9),(4,10)]

def mem (C : List Nat) (v : Nat) : Bool := C.contains v

def isCover (edges : List Edge) (C : List Nat) : Bool :=
  edges.all (fun e => mem C e.1 || mem C e.2)

def isStarCenter (edges : List Edge) (C : List Nat) (v : Nat) : Bool :=
  mem C v && edges.all (fun e =>
    !(mem C e.1 && mem C e.2) || e.1 == v || e.2 == v)

def centerCount (edges : List Edge) (C : List Nat) : Nat :=
  (C.filter (isStarCenter edges C)).length

def threeSets : List (List Nat) :=
  (List.range 11).flatMap (fun i =>
    (List.range 11).flatMap (fun j =>
      (List.range 11).filterMap (fun k =>
        if i < j && j < k then some [i,j,k] else none)))

def covers3 (edges : List Edge) : List (List Nat) :=
  threeSets.filter (isCover edges)

def fourSets : List (List Nat) :=
  (List.range 11).flatMap (fun i =>
    (List.range 11).flatMap (fun j =>
      (List.range 11).flatMap (fun k =>
        (List.range 11).filterMap (fun l =>
          if i < j && j < k && k < l then some [i,j,k,l] else none))))

def covers (edges : List Edge) : List (List Nat) :=
  fourSets.filter (isCover edges)

def totalCenters (edges : List Edge) : Nat :=
  (covers edges).foldl (fun n C => n + centerCount edges C) 0

def choose2 (n : Nat) : Nat := n * (n-1) / 2

/-- Coefficients of sum_{u<v} z^dist(u,v) for a five-spine caterpillar
with leaf counts (a,b,c,d,e), in increasing degree order. -/
def distanceFive (a b c d e : Nat) : List Nat :=
  [0,
   4+a+b+c+d+e,
   3+a+2*b+2*c+2*d+e + choose2 a+choose2 b+choose2 c+choose2 d+choose2 e,
   2+a+b+2*c+d+e + a*b+b*c+c*d+d*e,
   1+a+b+d+e + a*c+b*d+c*e,
   a+e+a*d+b*e,
   a*e]

def leavesA : List Nat := [1,1,0,2,2]
def leavesB : List Nat := [1,2,1,0,2]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem no_three_cover_A : covers3 edgesA = [] := by decide
theorem no_three_cover_B : covers3 edgesB = [] := by decide

theorem coversA_exact : covers edgesA = [[0,1,3,4],[1,3,4,5]] := by decide
theorem coversB_exact : covers edgesB = [[0,1,2,4],[1,2,4,5]] := by decide

theorem centersA_exact : totalCenters edgesA = 2 := by decide
theorem centersB_exact : totalCenters edgesB = 3 := by decide

theorem distance_A : distanceFive 1 1 0 2 2 = [0,10,14,13,9,7,2] := by decide
theorem distance_B : distanceFive 1 2 1 0 2 = [0,10,14,13,9,7,2] := by decide
theorem distance_coefficients_equal :
    distanceFive 1 1 0 2 2 = distanceFive 1 2 1 0 2 := by decide

theorem not_isomorphic_up_to_spine_reversal :
    leavesA != leavesB && leavesA != leavesB.reverse := by decide

#print axioms no_three_cover_A
#print axioms no_three_cover_B
#print axioms coversA_exact
#print axioms coversB_exact
#print axioms centersA_exact
#print axioms centersB_exact
#print axioms distance_coefficients_equal
#print axioms not_isomorphic_up_to_spine_reversal


/-- The vertex covers of the five-vertex spine path, represented by their
spine positions. -/
def spineEdges : List Edge := [(0,1),(1,2),(2,3),(3,4)]
def maskSet (m : Nat) : List Nat :=
  (List.range 5).filter (fun i => (m / 2^i) % 2 == 1)
def allSpineSubsets : List (List Nat) := (List.range 32).map maskSet
def spineCovers : List (List Nat) := allSpineSubsets.filter (isCover spineEdges)

def spineHasInducedEdge (S : List Nat) : Bool :=
  spineEdges.any (fun e => mem S e.1 && mem S e.2)
def spineStarCenter (S : List Nat) (v : Nat) : Bool :=
  mem S v && spineEdges.all (fun e =>
    !(mem S e.1 && mem S e.2) || e.1 == v || e.2 == v)
/-- If S induces no spine edge, all four vertices of the full cover (including
its isolated selected leaves) can be the color-2 vertex. Otherwise only spine
vertices can be star centers. -/
def spineCoverCenterWeight (S : List Nat) : Nat :=
  if spineHasInducedEdge S then (S.filter (spineStarCenter S)).length else 4

def spineCoverWeights : List (List Nat × Nat) :=
  spineCovers.map (fun S => (S, spineCoverCenterWeight S))

theorem spine_covers_exact : spineCovers =
  [[1,3],[0,1,3],[0,2,3],[1,2,3],[0,1,2,3],
   [0,2,4],[1,2,4],[0,1,2,4],[1,3,4],[0,1,3,4],
   [0,2,3,4],[1,2,3,4],[0,1,2,3,4]] := by decide

theorem spine_cover_weights_exact : spineCoverWeights =
  [([1,3],4),([0,1,3],2),([0,2,3],2),([1,2,3],1),
   ([0,1,2,3],0),([0,2,4],4),([1,2,4],2),([0,1,2,4],1),
   ([1,3,4],2),([0,1,3,4],0),([0,2,3,4],1),
   ([1,2,3,4],0),([0,1,2,3,4],0)] := by decide

#print axioms spine_covers_exact
#print axioms spine_cover_weights_exact


/-- A coprime positive pair cannot have its sum divide its product. -/
theorem no_sum_dvd_product (u v : Nat) (hu : 0 < u) (hv : 0 < v)
    (hcop : Nat.Coprime u v) (hdiv : u + v ∣ u * v) : False := by
  have hcop' : Nat.Coprime (u + v) u := Nat.coprime_add_self_left.mpr hcop.symm
  have hdivv : u + v ∣ v := hcop'.dvd_of_dvd_mul_left hdiv
  have hle : u + v ≤ v := Nat.le_of_dvd hv hdivv
  omega

#print axioms no_sum_dvd_product
