import Std
namespace AcutePriority29
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure HP where
  x : Int
  y : Int
  z : Int
  d : Int
  deriving Inhabited

def dotAt (p q r : HP) : Int :=
  (q.x*p.d-p.x*q.d)*(r.x*p.d-p.x*r.d) +
  (q.y*p.d-p.y*q.d)*(r.y*p.d-p.y*r.d) +
  (q.z*p.d-p.z*q.d)*(r.z*p.d-p.z*r.d)

def acute (p q r : HP) : Bool :=
  0 < dotAt p q r && 0 < dotAt q p r && 0 < dotAt r p q

def planar (i j : Nat) : HP :=
  let E : Int := 10000000
  let t : Int := j
  if i=0 then
    let D : Int := 100000000000000
    let d := D*D+t*t
    ⟨E*(D*D-t*t)-2*D*t,E*2*D*t+D*D-t*t,0,E*d⟩
  else if i=1 then
    let D : Int := 10000000000
    let d := D*D+t*t
    ⟨2*D*t,2*t*t,0,d⟩
  else
    let D : Int := 1000000000000
    let d := D*D+t*t
    ⟨E*d-E*(D*D-t*t)-(E-1)*2*D*t,d-E*2*D*t+(E-1)*(D*D-t*t),0,E*d⟩

def same (p q : HP) : Bool :=
  p.x*q.d=q.x*p.d && p.y*q.d=q.y*p.d && p.z*q.d=q.z*p.d
def edge (i j : Nat) : Bool := (i=0 && j=1) || (i=1 && j=2) || (i=2 && j=0)

theorem planar_pos : ∀ i : Fin 3, ∀ j : Fin 10, 0 < (planar i j).d := by decide
theorem planar_distinct : ∀ i k : Fin 3, ∀ j l : Fin 10,
    same (planar i j) (planar k l) = true → i=k ∧ j=l := by decide
theorem planar_three : ∀ a b c : Fin 10,
    acute (planar 0 a) (planar 1 b) (planar 2 c) = true := by decide
theorem planar_double : ∀ i j : Fin 3, edge i j = true →
    ∀ a b c : Fin 10, a<b →
    acute (planar i a) (planar i b) (planar j c) = true := by decide

-- Independent check of Agent102's original literal coordinates, using an
-- unordered triple enumeration rather than its Fin 1000 decoder.
def original : Array HP := #[⟨0,1,120,1⟩,⟨0,-1,120,1⟩,⟨-3,0,-122,1⟩,⟨3,0,-118,1⟩,
  ⟨160,0,-1,1⟩,⟨160,0,1,1⟩,⟨-83,118,0,1⟩,⟨-77,122,0,1⟩,
  ⟨-77,-122,0,1⟩,⟨-83,-118,0,1⟩]
def orig (i : Nat) : HP := original[i]!
def triples : List (Nat × Nat × Nat) :=
  (List.range 10).flatMap fun i =>
    (List.range 10).flatMap fun j =>
      (List.range 10).filterMap fun k => if i<j && j<k then some (i,j,k) else none
def good : List (Nat × Nat × Nat) :=
  triples.filter fun t => acute (orig t.1) (orig t.2.1) (orig t.2.2)
def mass (i : Nat) : Nat := if i=2 || i=3 then 11 else if i=4 || i=5 then 9 else 10
def weighted : Nat := (good.map fun t => 6*mass t.1*mass t.2.1*mass t.2.2).sum
theorem original_count : good.length = 100 := by decide
theorem original_weighted : weighted = 601440 := by decide
theorem original_cube_mass : ((List.range 10).map fun i => mass i ^ 3).sum = 10120 := by decide

theorem planar_probability_lower : (47:Rat)/90 > 1/2 := by grind

#print axioms planar_pos
#print axioms planar_distinct
#print axioms planar_three
#print axioms planar_double
#print axioms original_count
#print axioms original_weighted
#print axioms original_cube_mass
#print axioms planar_probability_lower
end AcutePriority29
