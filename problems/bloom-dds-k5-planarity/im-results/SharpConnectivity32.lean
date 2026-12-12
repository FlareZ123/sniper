import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SharpConnectivity32

abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def vs (n : Nat) : List (Fin n) := List.finRange n

def edges {n : Nat} (es : List (Fin n × Fin n)) : Graph n := fun u v =>
  es.any (fun (a,b) => (u == a && v == b) || (u == b && v == a))

def simple {n : Nat} (G : Graph n) : Prop :=
  (∀ v, G v v = false) ∧ (∀ u v, G u v = G v u)

def atMost {n : Nat} (G : Graph n) (u v : Fin n) : Nat → Bool
  | 0 => u == v
  | k+1 => (u == v) || (vs n).any (fun w => G u w && atMost G w v k)

def atDist {n : Nat} (G : Graph n) (u v : Fin n) : Nat → Bool
  | 0 => u == v
  | k+1 => atMost G u v (k+1) && !(atMost G u v k)

def dds {n : Nat} (G : Graph n) (u : Fin n) : List Nat :=
  [1,2,3].map (fun d => ((vs n).filter (fun v => atDist G u v d)).length)

def smallDiameter {n : Nat} (G : Graph n) (d : Nat) : Prop :=
  ∀ u v, atMost G u v d = true

-- Graphs on seven vertices, 4-connected. P7 is the pentagonal bipyramid.
def P7 : Graph 7 := edges
  [(0,1),(1,2),(2,3),(3,4),(4,0),
   (0,5),(1,5),(2,5),(3,5),(4,5),
   (0,6),(1,6),(2,6),(3,6),(4,6)]

def N7 : Graph 7 := edges
  [(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,4),(3,4),
   (0,5),(5,1),(2,6),(6,3),(5,6),(5,2),(6,0)]

def phi7 (v : Fin 7) : Fin 7 := ([1,3,4,5,6,0,2] : List (Fin 7))[v.val]!

theorem simple7 : simple P7 ∧ simple N7 := by unfold simple; decide
theorem diameter7 : smallDiameter P7 2 ∧ smallDiameter N7 2 := by unfold smallDiameter; decide
theorem bij7 : (∀ u v, phi7 u = phi7 v → u = v) ∧ (∀ v, ∃ u, phi7 u = v) := by decide
theorem profiles7 : ∀ u, dds P7 u = dds N7 (phi7 u) := by decide

-- Graphs on eight vertices, both 4-regular and 4-connected.
-- P8 is the square antiprism; N8 subdivides three K5 edges at 0.
def P8 : Graph 8 := edges
  [(0,1),(1,2),(2,3),(3,0),(4,5),(5,6),(6,7),(7,4),
   (0,4),(0,7),(1,5),(1,4),(2,6),(2,5),(3,7),(3,6)]

def N8 : Graph 8 := edges
  [(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4),
   (0,5),(5,1),(0,6),(6,2),(0,7),(7,3),(5,6),(5,7),(6,7)]

theorem simple8 : simple P8 ∧ simple N8 := by unfold simple; decide
theorem diameter8 : smallDiameter P8 2 ∧ smallDiameter N8 2 := by unfold smallDiameter; decide
theorem profiles8 : ∀ u : Fin 8, dds P8 u = [4,3,0] ∧ dds N8 u = [4,3,0] := by decide

-- Icosahedron: two pentagons and their poles, triangular annular belt.
def P12 : Graph 12 := edges
  [(0,1),(1,2),(2,3),(3,4),(4,0),(5,6),(6,7),(7,8),(8,9),(9,5),
   (0,5),(0,9),(1,6),(1,5),(2,7),(2,6),(3,8),(3,7),(4,9),(4,8),
   (10,0),(10,1),(10,2),(10,3),(10,4),(11,5),(11,6),(11,7),(11,8),(11,9)]

-- Signed 2-cover of K6, crossed pairs 15,23,24,34.
def N12 : Graph 12 := edges
  [(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,11),
   (2,5),(2,9),(2,10),(3,5),(3,8),(3,10),(4,5),(4,8),(4,9),(5,7),
   (6,7),(6,8),(6,9),(6,10),(6,11),(7,8),(7,9),(7,10),(8,11),(9,11),(10,11)]

theorem simple12 : simple P12 ∧ simple N12 := by unfold simple; decide
theorem diameter12 : smallDiameter P12 3 ∧ smallDiameter N12 3 := by unfold smallDiameter; decide
theorem profiles12 : ∀ u : Fin 12, dds P12 u = [5,5,1] ∧ dds N12 u = [5,5,1] := by decide

-- Literal subdivision test, not just a density or nonplanarity proxy.
def edgesOfPath {n : Nat} (G : Graph n) : List (Fin n) → Bool
  | a::b::t => G a b && edgesOfPath G (b::t)
  | _ => true

def interior {n : Nat} (p : List (Fin n)) : List (Fin n) := p.drop 1 |>.dropLast

def endpoints {n : Nat} (p : List (Fin n)) (a b : Fin n) : Bool :=
  (p.head? == some a && p.getLast? == some b) || (p.head? == some b && p.getLast? == some a)

def subdivisionCheck {n : Nat} (G : Graph n) (B : List (Fin n)) (paths : List (List (Fin n))) : Bool :=
  decide B.Nodup && (B.length == 5) && (paths.length == 10) &&
  paths.all (fun p => decide p.Nodup && (p.length ≥ 2) && edgesOfPath G p &&
    B.any (fun a => B.any (fun b => a != b && endpoints p a b)) &&
    (interior p).all (fun v => !(B.contains v))) &&
  decide (paths.flatMap interior).Nodup &&
  B.all (fun a => B.all (fun b => (a == b) || paths.any (fun p => endpoints p a b)))

def paths7 : List (List (Fin 7)) :=
  [[0,5,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,6,3],[2,4],[3,4]]

def paths8 : List (List (Fin 8)) :=
  [[0,5,1],[0,6,2],[0,7,3],[0,4],[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]]

def paths12 : List (List (Fin 12)) :=
  [[0,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,9,6,10,3],[2,5,4],[3,8,4]]

theorem subdivision7 : subdivisionCheck N7 [0,1,2,3,4] paths7 = true := by decide
theorem subdivision8 : subdivisionCheck N8 [0,1,2,3,4] paths8 = true := by decide
theorem subdivision12 : subdivisionCheck N12 [0,1,2,3,4] paths12 = true := by decide

-- Exact exterior-neighborhood condition. Checking all nonempty sets of size
-- <= n/2 suffices for k-connectivity: a smallest component after a cut has
-- size <= n/2 and all its exterior neighbors are deleted.
def size {n : Nat} (S : Nat) : Nat := ((vs n).filter (fun v => S.testBit v.val)).length

def boundarySize {n : Nat} (G : Graph n) (S : Nat) : Nat :=
  ((vs n).filter (fun v => !(S.testBit v.val) &&
    (vs n).any (fun w => S.testBit w.val && G v w))).length

def boundaryCheck {n : Nat} (G : Graph n) (k : Nat) : Bool :=
  (List.range (2^n)).all (fun S => let s := size (n := n) S;
    (s == 0) || (s > n/2) || (boundarySize G S ≥ k))

theorem connP7 : boundaryCheck P7 4 = true := by decide
theorem connN7 : boundaryCheck N7 4 = true := by decide
theorem connP8 : boundaryCheck P8 4 = true := by decide
theorem connN8 : boundaryCheck N8 4 = true := by decide

-- K4-free 2-cover check, with exact finite antipodes; the manuscript gives
-- a universal connectivity proof using these predicates.
def noK4 {n : Nat} (G : Graph n) : Prop :=
  ∀ a b c d : Fin n, ¬ (G a b = true ∧ G a c = true ∧ G a d = true ∧
    G b c = true ∧ G b d = true ∧ G c d = true)

def antiN (v : Fin 12) : Fin 12 := ⟨(v.val+6)%12, by omega⟩
def antiP (v : Fin 12) : Fin 12 := ([7,8,9,5,6,3,4,0,1,2,11,10] : List (Fin 12))[v.val]!

def antipodalCover (G : Graph 12) (a : Fin 12 → Fin 12) : Prop :=
  (∀ v, a (a v) = v ∧ a v ≠ v ∧ G v (a v) = false) ∧
  (∀ u v, u ≠ v → u ≠ a v → (G u v = !(G u (a v))) ∧ atMost G u v 2 = true)

theorem coverP12 : antipodalCover P12 antiP := by unfold antipodalCover; decide
theorem coverN12 : antipodalCover N12 antiN := by unfold antipodalCover; decide
-- Direct K4 search, excluding loops by the adjacency predicate.
theorem noK4P12 : noK4 P12 := by unfold noK4; decide
theorem noK4N12 : noK4 N12 := by unfold noK4; decide

#print axioms simple7
#print axioms diameter7
#print axioms bij7
#print axioms profiles7
#print axioms simple8
#print axioms diameter8
#print axioms profiles8
#print axioms simple12
#print axioms diameter12
#print axioms profiles12
#print axioms subdivision7
#print axioms subdivision8
#print axioms subdivision12
#print axioms connP7
#print axioms connN7
#print axioms connP8
#print axioms connN8
#print axioms coverP12
#print axioms coverN12
#print axioms noK4P12
#print axioms noK4N12
end SharpConnectivity32
