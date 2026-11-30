import Lean

namespace EvenGirthParity

def demand (q d : Int) : Int := max 1 (2*q-d)

def a (q : Int) : Int := (3*q+1)/2

theorem cheap_one (q x y z : Int) (hq : q ≥ 3) (ho : q % 2 = 1)
    (hx : x ≥ q) (hy : y ≥ q) (hz : z ≥ q) (hs : x+y+z ≥ 3*q+1) :
    demand q x ≤ a q-1 ∧ demand q y ≤ a q-1 ∧ demand q z ≤ a q-1 ∧
    demand q x + demand q y + demand q z ≤ 2*(a q-1) := by
  simp only [demand, a]
  omega

theorem cheap_two (q x y z : Int) (hq : q ≥ 5) (ho : q % 2 = 1)
    (hx : x ≥ q) (hy : y ≥ q) (hz : z ≥ q) (hs : x+y+z ≥ 3*q+3) :
    demand q x ≤ a q-2 ∧ demand q y ≤ a q-2 ∧ demand q z ≤ a q-2 ∧
    demand q x + demand q y + demand q z ≤ 2*(a q-2) := by
  simp only [demand, a]
  omega

theorem cheap_two_q3 (x y z u v w : Int)
    (hx : x ≥ 1) (hy : y ≥ 1) (hz : z ≥ 1)
    (hx' : x ≤ 3) (hy' : y ≤ 3) (hz' : z ≤ 3)
    (hu : u ≥ 3) (hv : v ≥ 3) (hw : w ≥ 3)
    (hu' : u ≤ v+w) (hv' : v ≤ u+w) (hw' : w ≤ u+v)
    (hxu : x+u ≥ 6) (hyv : y+v ≥ 6) (hzw : z+w ≥ 6)
    (hpar : (x+y+z)%2=0)
    (hmis : (x+u)%2 + (y+v)%2 + (z+w)%2 ≥ 2) :
    demand 3 u ≤ 3 ∧ demand 3 v ≤ 3 ∧ demand 3 w ≤ 3 ∧
    demand 3 u+demand 3 v+demand 3 w ≤ 6 := by
  simp only [demand]
  omega

theorem cheap_slack_even (q x y z : Int) (hq : q ≥ 3) (ho : q % 2 = 1)
    (hx : x ≥ q-1) (hy : y ≥ q-1) (hz : z ≥ q-1)
    (hx' : x ≤ 2*q-1) (hy' : y ≤ 2*q-1) (hz' : z ≤ 2*q-1)
    (hs : x+y+z ≥ 3*q+1) :
    demand q x ≤ a q-1 ∧ demand q y ≤ a q-1 ∧ demand q z ≤ a q-1 ∧
    demand q x + demand q y + demand q z ≤ 2*(a q-1) := by
  simp only [demand, a]
  omega

-- c1 is the lower bound on arm 2 + arm 3, etc.
theorem tripod (T c1 c2 c3 : Int)
    (h1 : 1 ≤ c1) (h2 : 1 ≤ c2) (h3 : 1 ≤ c3)
    (hT1 : c1 ≤ T) (hT2 : c2 ≤ T) (hT3 : c3 ≤ T)
    (hs : c1+c2+c3 ≤ 2*T) :
    ∃ x y z : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ x+y+z=T ∧
      y+z ≥ c1 ∧ x+z ≥ c2 ∧ x+y ≥ c3 := by
  let x := min (T-c1) T
  let y := min (T-c2) (T-x)
  let z := T-x-y
  refine ⟨x,y,z,?_⟩
  simp only [x,y,z]
  omega

#print axioms cheap_one
#print axioms cheap_two
#print axioms cheap_two_q3
#print axioms cheap_slack_even
#print axioms tripod
end EvenGirthParity
