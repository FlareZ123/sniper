import Lean

namespace TernaryUnits146
abbrev Vec := List Int
abbrev Pt := Nat × Nat × Nat
abbrev Mat := List Vec

def pts : List Pt := [(0,0,1),(0,1,0),(0,1,1),(0,1,2),(1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(1,1,2),(1,2,0),(1,2,1),(1,2,2)]
def terms : List (Int × List Nat) := [
 (1,[2,1,0,2,2,1,1,1,0]),(-1,[2,1,0,0,1,2,1,1,0]),
 (-1,[2,1,2,1,1,2,1,0,1]),(1,[1,2,2,0,2,2,2,2,1]),
 (-1,[2,1,1,2,2,0,1,1,2]),(1,[1,2,1,2,2,0,2,0,2])]
def u : Vec := [1,0,-1,0,0,0,0,0,0,0,0,0,0]
def v : Vec := [0,0,-1,1,0,0,0,0,-1,1,0,1,-1]
def U : Vec := [0,1,0,-1,0,0,0,1,0,-1,1,-1,0]
def V : Vec := [0,0,1,-1,0,0,0,0,0,0,0,0,0]

def norm (a b c : Nat) : Pt :=
  let x := a%3; let y := b%3; let z := c%3
  let t := if x != 0 then x else if y != 0 then y else z
  (x*t%3,y*t%3,z*t%3)
def act (g : List Nat) (x : Pt) : Pt :=
  let f := fun i => g[i]! * x.1 + g[i+1]! * x.2.1 + g[i+2]! * x.2.2
  norm (f 0) (f 3) (f 6)
def pair (x y : Pt) : Nat := (x.1*y.1+x.2.1*y.2.1+x.2.2*y.2.2)%3
def C : Mat := pts.map fun y => pts.map fun x => if pair x y == 0 then 1 else 0
def dot (a b : Vec) : Int := (List.zipWith (· * ·) a b).sum
def mv (A : Mat) (x : Vec) : Vec := A.map (fun r => dot r x)
def outer (a b : Vec) : Mat := a.map fun x => b.map fun y => x*y
def evaluate (ts : List (Int × List Nat)) : Mat :=
  pts.map fun y => pts.map fun x =>
    (ts.map fun (c,g) => if act g x == y then c else 0).sum

def valid : Bool := terms.all fun (_,g) => pts.all fun x => (pts.map (act g)).contains x
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem invertible_terms : valid = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rank_one : evaluate terms = outer u v := by decide

theorem pairings : (u.sum,v.sum,dot u v,dot U V) = (0,0,1,1) := by decide

theorem incidence_vectors : (mv C u,mv C v) = (U,V.map (3*·)) := by decide

theorem link_scalar : dot u (mv (evaluate [(1,[1,0,0,0,2,0,0,0,1])]) u) = 1 := by decide

def gram : Mat := C.map fun a => C.map fun b => dot a b
def targetGram : Mat := (List.range 13).map fun i => (List.range 13).map fun j => if i==j then 4 else 1
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem incidence_gram : gram = targetGram := by decide

#print axioms invertible_terms
#print axioms rank_one
#print axioms pairings
#print axioms incidence_vectors
#print axioms link_scalar
#print axioms incidence_gram
end TernaryUnits146
