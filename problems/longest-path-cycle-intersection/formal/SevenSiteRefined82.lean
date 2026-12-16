import Std

namespace SevenSiteRefined82

abbrev Edge := Nat × Nat

def e (a b : Nat) : Edge := (min a b, max a b)
def pathEdges (xs : List Nat) : List Edge := (xs.zip xs.tail).map (fun ab => e ab.1 ab.2)
def cycleEdges (xs : List Nat) : List Edge := pathEdges (xs ++ xs.take 1)
def edgeCode (ab : Edge) : Nat := 7 * ab.1 + ab.2
def counts (xs : List Edge) : List Nat := (List.range 49).map fun i => (xs.map edgeCode).count i

def red : List Edge := cycleEdges [0,1,2,3,4,5,6]
def blue : List Edge := cycleEdges [0,1,3,5,4,6,2]
def A₀ : List Edge := [e 0 1]
def A₁ : List Edge := [e 0 1]
def B₀ : List Edge := [e 1 2,e 2 3,e 0 6]
def B₁ : List Edge := [e 1 3,e 2 6,e 0 2]
def C₀ : List Edge := [e 3 4,e 5 6]
def C₁ : List Edge := [e 3 5,e 4 6]
def D₀ : List Edge := [e 4 5]
def D₁ : List Edge := [e 4 5]

def B (s : Bool) := if s then B₁ else B₀
def C (s : Bool) := if s then C₁ else C₀
def tour (s t : Bool) : List Edge := A₀ ++ B s ++ C t ++ D₀

theorem coverRed : counts (A₀ ++ B₀ ++ C₀ ++ D₀) = counts red := by decide
theorem coverBlue : counts (A₁ ++ B₁ ++ C₁ ++ D₁) = counts blue := by decide

def isSevenWord (w : List Nat) : Bool := w.length == 7 && (List.range 7).all (fun v => w.count v == 1)
def cycleWitness (s t : Bool) : List Nat :=
  match s,t with
  | false,false => [0,1,2,3,4,5,6]
  | false,true  => [0,1,2,3,5,4,6]
  | true,false  => [0,1,3,4,5,6,2]
  | true,true   => [0,1,3,5,4,6,2]

theorem allTours (s t : Bool) :
    isSevenWord (cycleWitness s t) = true ∧
    counts (tour s t) = counts (cycleEdges (cycleWitness s t)) := by
  cases s <;> cases t <;> decide

def disjointEdges (u v : Edge) : Bool :=
  u.1 != v.1 && u.1 != v.2 && u.2 != v.1 && u.2 != v.2

def disjointPairs (us vs : List Edge) : List (Edge × Edge) :=
  (us.flatMap fun u => vs.map fun v => (u,v)).filter fun uv => disjointEdges uv.1 uv.2

theorem onlyDisjointB : disjointPairs B₀ B₁ = [(e 0 6,e 1 3)] := by decide
theorem noDisjointA : disjointPairs A₀ A₁ = [] := by decide
theorem noDisjointC : disjointPairs C₀ C₁ = [] := by decide
theorem noDisjointD : disjointPairs D₀ D₁ = [] := by decide

def delRed : Edge := e 0 6
def delBlue : Edge := e 1 3
def U (t : Bool) : List Nat := if t then [0,1,2,6,4,5,3] else [0,1,2,6,5,4,3]
def V (t : Bool) : List Nat := if t then [6,4,5,3,2,0,1] else [6,5,4,3,2,0,1]
def avail (t : Bool) : List Edge := A₀ ++ (B₀.erase delRed) ++ (B₁.erase delBlue) ++ C t ++ D₀

def base (t : Bool) : List Edge := A₀ ++ C t ++ D₀

theorem pathWitnesses (t : Bool) :
    isSevenWord (U t) = true ∧ isSevenWord (V t) = true ∧
    (U t).head? = some 0 ∧ (U t).getLast? = some 3 ∧
    (V t).head? = some 6 ∧ (V t).getLast? = some 1 ∧
    ((pathEdges (U t) ++ pathEdges (V t)).all (fun ed => (avail t).contains ed)) = true := by
  cases t <;> decide

theorem exactPathPair (t : Bool) :
    counts ([delRed,delBlue] ++ pathEdges (U t) ++ pathEdges (V t)) =
    counts (tour false t ++ tour true t) := by
  cases t <;> decide

-- The numerical conclusion uses no positivity of an artificial-edge fragment.
theorem weightedContradiction (c w u v q : Int)
    (hq : 1 ≤ q) (hs : w + u + v = 2*c)
    (hcycles : w + u + v + 2*q ≤ 2*c) : False := by omega

theorem incidentContradiction (c x y q : Int)
    (hq : 1 ≤ q) (h1 : c-x+y+q ≤ c) (h2 : c-y+x+q ≤ c) : False := by omega

#print axioms coverRed
#print axioms coverBlue
#print axioms allTours
#print axioms onlyDisjointB
#print axioms noDisjointA
#print axioms noDisjointC
#print axioms noDisjointD
#print axioms pathWitnesses
#print axioms exactPathPair
#print axioms weightedContradiction
#print axioms incidentContradiction
end SevenSiteRefined82
