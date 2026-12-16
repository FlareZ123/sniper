import Lean

/-! Concrete exact polynomial recurrence, no mathlib and no tactics beyond
    kernel reduction. The example is a non-cospectral pair which defeats
    a tempting *weaker* aggregate-invariant injectivity conjecture. -/
namespace ThresholdNearCollision140

def coeff (p : List Int) (i : Nat) : Int := (p[i]?).getD 0

def add (p q : List Int) : List Int :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)

def scale (k : Int) (p : List Int) : List Int := p.map (fun v => k*v)

def shift (p : List Int) : List Int := 0::p

def append (bit : Bool) (pair : List Int × List Int) : List Int × List Int :=
  let p := pair.1
  let q := pair.2
  let w : Int := if bit then 2 else 0
  (add (shift p) (scale (-(w*w)) q),
   add p (add (shift q) (scale (2*w) q)))

def core (word : List Bool) : List Int × List Int :=
  word.foldl (fun pair bit => append bit pair) ([1],[0])

def first : List Bool := [false,false,true,true,false,false,false,true,true]
def second : List Bool := [false,true,false,false,false,true,true,false,true]

def diffs (i : Nat) : Int × Int :=
  (coeff (core first).1 i - coeff (core second).1 i,
   coeff (core first).2 i - coeff (core second).2 i)

def R : List Int := [0,0,768,1152,576,96,0,0,0,0]

theorem all_P_diff : (List.range 10).map (fun i => (diffs i).1) = R := by decide

theorem all_Q_diff : (List.range 10).map (fun i => (diffs i).2) = scale (-1) R := by decide

theorem finite_degree_P : (core first).1.length <= 10 ∧ (core second).1.length <= 10 := by decide

theorem finite_degree_Q : (core first).2.length <= 10 ∧ (core second).2.length <= 10 := by decide

#print axioms all_P_diff
#print axioms all_Q_diff
#print axioms finite_degree_P
#print axioms finite_degree_Q
end ThresholdNearCollision140
