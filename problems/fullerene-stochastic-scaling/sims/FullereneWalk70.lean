import Std

set_option warningAsError true

namespace FullereneWalk70

/-- Integer coordinates (2 physical x, 2 sqrt(3) physical y)
    of the three unit-mesh center-to-center moves. -/
def moves : List (Int × Int) := [(1,1),(-1,1),(0,-2)]

def sx (x s : Int) : Int := ((moves.map fun p => x+s*p.1).sum)
def sy (y s : Int) : Int := ((moves.map fun p => y+s*p.2).sum)
def sxx (x s : Int) : Int := ((moves.map fun p => (x+s*p.1)*(x+s*p.1)).sum)
def syy (y s : Int) : Int := ((moves.map fun p => (y+s*p.2)*(y+s*p.2)).sum)
def sxy (x y s : Int) : Int := ((moves.map fun p => (x+s*p.1)*(y+s*p.2)).sum)

theorem mean_x (x s : Int) : sx x s = 3*x := by
  simp [sx,moves]
  omega

theorem mean_y (y s : Int) : sy y s = 3*y := by
  simp [sy,moves]
  omega

theorem square_x (x s : Int) : sxx x s = 3*(x*x)+2*(s*s) := by
  simp [sxx,moves,Int.mul_add,Int.add_mul,Int.mul_neg,Int.neg_mul]
  omega

theorem square_y (y s : Int) : syy y s = 3*(y*y)+6*(s*s) := by
  simp [syy,moves,Int.mul_add,Int.add_mul,Int.mul_neg,Int.neg_mul]
  have h : s*2=s+s := by omega
  rw [h]
  simp only [Int.mul_add,Int.add_mul]
  omega

theorem cross (x y s : Int) : sxy x y s = 3*(x*y) := by
  simp [sxy,moves,Int.mul_add,Int.add_mul,Int.mul_neg,Int.neg_mul]
  have h : s*2=s+s := by omega
  rw [h]
  simp only [Int.mul_add]
  omega

/-- For either orientation, the physical covariance after dividing by
    three choices and rescaling coordinates is diag(1/6,1/6). -/
theorem covariance_numerators (s : Int) (h : s=1 ∨ s = -1) :
    sxx 0 s=2 ∧ syy 0 s=6 ∧ sxy 0 0 s=0 := by
  rcases h with rfl | rfl <;> decide

/-- The factor 3 in the y coordinate converts its integer variance
    numerator to the same physical variance as in the x coordinate. -/
theorem physical_isotropy : (2:Int)*3=6 := by decide

#print axioms mean_x
#print axioms mean_y
#print axioms square_x
#print axioms square_y
#print axioms cross
#print axioms covariance_numerators
#print axioms physical_isotropy

end FullereneWalk70
