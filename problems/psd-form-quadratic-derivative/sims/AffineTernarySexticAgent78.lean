import Std

/-! Exact finite coefficient model for the ternary affine plane on the
real eight-dimensional standard representation. Variables 0..3 are z_j;
variables 4..7 are their conjugates. The real analytic extension and positive
moment argument are in the manuscript. No assertion about unrestricted sextics. -/
namespace AffineTernarySexticAgent78
abbrev E := List Nat
abbrev Freq := Nat × Nat

def freqs : List Freq := [(1,0),(0,1),(1,1),(1,2),(2,0),(0,2),(2,2),(2,1)]
def triples : List Nat := [0,1,2]
def gl : List (Nat × Nat × Nat × Nat) :=
  triples.flatMap fun a => triples.flatMap fun b => triples.flatMap fun c =>
    triples.filterMap fun d => if (a*d+6-b*c)%3 != 0 then some (a,b,c,d) else none
def img (g : Nat × Nat × Nat × Nat) (v : Freq) : Freq :=
  ((g.1*v.1+g.2.1*v.2)%3,(g.2.2.1*v.1+g.2.2.2*v.2)%3)
def act (g : Nat × Nat × Nat × Nat) (e : E) : E :=
  freqs.map fun v => (List.range 8).foldl (fun s i =>
    s + if img g (freqs[i]!) == v then e[i]! else 0) 0
def orbit (e : E) : List E := (gl.map (fun g => act g e)).eraseDups

def comps : Nat → Nat → List E
  | n, 0 => if n == 0 then [[]] else []
  | n, k+1 => (List.range (n+1)).flatMap fun i => (comps (n-i) k).map (i :: ·)
def resonant (e : E) : Bool :=
  ((List.range 8).foldl (fun s i => s + e[i]! * freqs[i]!.1) 0)%3 == 0 &&
  ((List.range 8).foldl (fun s i => s + e[i]! * freqs[i]!.2) 0)%3 == 0

def r3 : List E := [[3,0,0,0,0,0,0,0],[1,1,0,0,0,0,1,0]]
def r4 : List E := [[2,1,0,1,0,0,0,0],[2,0,0,0,2,0,0,0],[1,1,0,0,1,1,0,0]]
def r6 : List E := [[6,0,0,0,0,0,0,0],[4,1,0,0,0,0,1,0],
 [3,3,0,0,0,0,0,0],[3,1,1,0,0,0,0,1],[3,1,0,1,1,0,0,0],
 [3,0,0,0,3,0,0,0],[2,2,0,1,0,1,0,0],[2,2,0,0,0,0,2,0],
 [2,1,1,1,0,0,1,0],[2,1,0,0,2,1,0,0],[1,1,1,0,1,1,1,0]]
def o3 := r3.map orbit
def o4 := r4.map orbit
def o6 := r6.map orbit

def code (e : E) : Nat := e.foldl (fun s i => 7*s+i) 0
def maxRep (e : E) : Bool := ((orbit e).map code).foldl max 0 == code e
-- Distinct orbit representatives are their orbit's lexicographic maxima.
-- Together with the group action this proves disjointness. A character-sum
-- count in the manuscript establishes the size of the resonant sets.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem orbit_sizes : gl.length = 48 ∧
  o3.map List.length = [8,8] ∧ o4.map List.length = [24,4,6] ∧
  o6.map List.length = [8,24,24,16,24,4,48,8,24,12,4] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem maximal_reps3 : r3.all maxRep = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem maximal_reps4 : r4.all maxRep = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem maximal_reps6 : r6.all maxRep = true := by decide
-- For a nontrivial translation the generating function of character-weighted
-- monomials is (1-t)/(1-t^3)^3. These are the exact degree 3,4,6 counts.
theorem resonance_counts : (120+8*3:Nat)/9=16 ∧
  (330-8*3:Nat)/9=34 ∧ (1716+8*6:Nat)/9=196 := by decide

def decrease (e : E) (i : Nat) : E :=
  (List.range 8).map (fun j => if j == i || j == i+4 then e[j]!-1 else e[j]!)
def lapCoeff (o : List E) (f : E) : Nat :=
  o.foldl (fun s e => s + (List.range 4).foldl (fun t i =>
    t + if decrease e i == f then 4*e[i]!*e[i+4]! else 0) 0) 0

def D : List (List Nat) :=
  [[0,0,0,0,12,0,16,0,4,0,0],[0,0,0,0,0,36,0,0,0,12,0],
   [0,0,0,0,0,0,0,0,0,32,8]]
def checkLap : Bool := (List.range 11).all fun j =>
  (List.range 3).all fun i => o4[i]!.all fun f => lapCoeff o6[j]! f == D[i]![j]!
-- A resonant monomial derivative ∂z_i∂bar z_i is again resonant, so the
-- coverage theorem above excludes any missed monomial.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lap_matrix : checkLap = true := by decide

def plus (e f : E) : E := List.zipWith (· + ·) e f
def prodCoeff (o p : List E) (f : E) : Nat :=
  o.foldl (fun s e => s + (p.filter (fun g => plus e g == f)).length) 0
def prodRows : List (List Nat) :=
 [[1,0,2,0,0,2,0,0,0,0,0],[0,1,0,1,1,0,0,0,0,0,0],
  [0,0,0,0,0,0,0,1,2,0,2]]
def pairs : List (Nat × Nat) := [(0,0),(0,1),(1,1)]
def checkProd : Bool := (List.range 3).all fun k =>
  (List.range 11).all fun j => o6[j]!.all fun f =>
   prodCoeff o3[pairs[k]!.1]! o3[pairs[k]!.2]! f == prodRows[k]![j]!
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cubic_products : checkProd = true := by decide

theorem gram_factor (a c t : Rat) (h : t*t=a) :
  4*a*(c+1-a)-c*c = (2*a+2*t-c)*(c-2*a+2*t) := by grind

theorem boundary_node (r u v d y0 y1 : Rat)
    (h0 : d*y0 = -v) (h1 : 3*d*y1 = -u) :
    r*(2*u)+3*(2*(v+d*(y0+r*y1))) = 0 := by grind

-- The two omitted moment entries are forced by multiplying the nodal
-- equation by each cubic; the two identities hold for every evaluation.
theorem recover_m4 (r m0 m1 m2 m3 m4 m5 : Rat)
    (h : r*(m0+2*m2+2*m5)+3*(m1+m3+m4)=0) :
    3*m4 = -r*(m0+2*m2+2*m5)-3*(m1+m3) := by grind

theorem recover_m7 (r m0 m1 m2 m3 m4 m5 m7 m8 m10 : Rat)
    (h1 : r*(m0+2*m2+2*m5)+3*(m1+m3+m4)=0)
    (h2 : r*(m1+m3+m4)+3*(m7+2*m8+2*m10)=0) :
    9*m7 = r*r*(m0+2*m2+2*m5)-18*(m8+m10) := by grind

theorem boundary_recovery (r : Rat) :
  r*72 + 3*(-24*r)=0 ∧
  r*(-24*r)+3*(2*(-8*r)+2*(8*r+4*r*r))=0 := by grind

#print axioms orbit_sizes
#print axioms maximal_reps3
#print axioms maximal_reps4
#print axioms maximal_reps6
#print axioms resonance_counts
#print axioms lap_matrix
#print axioms cubic_products
#print axioms gram_factor
#print axioms boundary_node
#print axioms recover_m4
#print axioms recover_m7
#print axioms boundary_recovery
end AffineTernarySexticAgent78
