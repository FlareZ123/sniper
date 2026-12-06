import Std

/- Finite checks for the two private mixed-graph blocks. Edges are listed in
   their chosen orientations. General gluing, degree bounds and matroid
   arguments are in the manuscript, not asserted to be formalized here. -/
abbrev Arc := Nat × Nat

def containsArc (es : List Arc) (e : Arc) : Bool := es.contains e
def residual (es t : List Arc) : List Arc := es.filter (fun e => !(containsArc t e))
def step (es : List Arc) (und : Bool) (seen : List Nat) : List Nat :=
  seen ++ (es.filterMap fun (u,v) =>
    if seen.contains u then some v else if und && seen.contains v then some u else none)
def walk (es : List Arc) (und : Bool) (seen : List Nat) : Nat → List Nat
  | 0 => seen
  | k+1 => walk es und (step es und seen) k

def reached (n : Nat) (es : List Arc) (und : Bool) (roots : List Nat) : Bool :=
  let s := walk es und roots n
  (List.range n).all s.contains

def topo (es : List Arc) : Bool := es.all (fun (u,v) => u < v)
def indeg (es : List Arc) (v : Nat) : Nat := (es.filter fun e => e.2 == v).length
def outdeg (es : List Arc) (v : Nat) : Nat := (es.filter fun e => e.1 == v).length
def degree (es : List Arc) (v : Nat) : Nat := indeg es v + outdeg es v
def heightOne (n : Nat) (es : List Arc) : Bool :=
  (List.range n).all fun v => indeg es v == 0 || outdeg es v == 0

def seedF : List Arc := [(0,1),(0,3),(2,3),(2,5),(2,6),(2,7),(2,8),
  (4,5),(4,6),(4,7),(4,8)]
def seedE : List Arc := [(1,2),(1,5),(3,4),(3,6),(7,8)]
def seedT : List Arc := [(0,1),(1,2),(2,3),(3,4),(2,5),(4,6),(2,7),(4,8)]
def seedA := seedF ++ seedE

theorem seed_certificate :
    seedT.length = 8 ∧ (seedT.all (containsArc seedA)) = true ∧
    topo seedA = true ∧ reached 9 seedT false [0] = true ∧
    (residual seedA seedT).length = 8 ∧
    reached 9 (residual seedA seedT) true [0] = true ∧
    heightOne 9 seedF = true ∧
    (List.range 9).all (fun v => indeg seedF v <= 2) = true ∧
    (List.range 9).map (degree seedA) = [2,3,6,4,5,3,3,3,3] := by decide

/- Extension with old boundary p=0, q=1; new a=2, w=3, c=4, y=5,
   b=6, d=7. The forest rooted at p spans the six new vertices. The residual
   reaches all new vertices from the two old boundary vertices. -/
def extF : List Arc := [(0,2),(1,2),(0,4),(3,4),(3,6),(5,6),(3,7),(5,7)]
def extE : List Arc := [(2,3),(2,6),(4,5),(4,7)]
def extT : List Arc := [(0,2),(2,3),(3,4),(4,5),(5,6),(3,7)]
def extA := extF ++ extE

theorem extension_certificate :
    extT.length = 6 ∧ (extT.all (containsArc extA)) = true ∧
    topo extA = true ∧ reached 8 extT false [0,1] = true ∧
    indeg extT 1 = 0 ∧ outdeg extT 1 = 0 ∧
    (residual extA extT).length = 6 ∧
    reached 8 (residual extA extT) true [0,1] = true ∧
    heightOne 8 extF = true ∧
    (List.range 8).all (fun v => indeg extF v <= 2) = true ∧
    (List.range 8).map (degree extA) = [2,1,4,4,4,3,3,3] := by decide

theorem degree_budget (incoming : Nat) (h : incoming ≤ 2) :
    2 + incoming + 2 ≤ 6 ∧ 5 + 1 ≤ 6 ∧
    3 + 2 + 1 ≤ 6 ∧ 4 + 1 + 1 ≤ 6 := by omega

#print axioms seed_certificate
#print axioms extension_certificate
#print axioms degree_budget
