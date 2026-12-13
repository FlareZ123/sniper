import Std

-- The divisibility intersection step reduces to cancellation in a domain.
theorem orthogonality_cancel (u v z w p : Int) (hp : p ≠ 0)
  (h : u*(p*z)+v*(p*w)=0) : u*z+v*w=0 := by
  have h' : p*(u*z+v*w)=0 := by grind
  exact (Int.mul_eq_zero.mp h').resolve_left hp

-- Cross-column combination yields the desired module entries and zero exterior coordinate.
theorem cross_intersection (u v p z w : Int) (h : u*z+v*w=0) :
  (p*z, p*w, -u*z-v*w) = (p*z,p*w,0) := by
  have h' : -u*z-v*w=0 := by grind
  simp [h']

-- Base image length in the two-module join with a < b.
theorem base_length_join (n m k a b : Int) :
  (k-a)+(n-1)*(k-b)+(m-1)*(k-a) = m*(k-a)+(n-1)*(k-b) := by grind

-- Exponent remaining after summing vectors in a two-module join.
theorem join_exponent (n m k a b : Int) :
  n*(k-b)+m*(k-b)-(m*(k-a)+(n-1)*(k-b)) = k-b-m*(b-a) := by grind

-- Universal vertex: exponent after the lift multiplicity is cancelled.
theorem universal_exponent (n k a b : Int) :
  n*(k-b)-((k-a)+(n-1)*(k-b))=a-b := by grind

-- Complement transform is involutive on a pair of reciprocal evaluations.
theorem complement_involutive (x y f : Rat) (h : x*y=1) :
  x+1-x*(y+1-y*f)=f := by grind

-- The affine identities expressing isolate/universal exchange without division.
theorem complement_isolate_exchange (x y f : Rat) (h : x*y=1) :
  x+1-x*(y*f)=y*(x+1-x*f)+x-y := by grind

theorem complement_universal_exchange (x y f : Rat) (h : x*y=1) :
  x+1-x*(x*f+y-x)=x*(x+1-x*f) := by grind

#print axioms orthogonality_cancel
#print axioms cross_intersection
#print axioms base_length_join
#print axioms join_exponent
#print axioms universal_exponent
#print axioms complement_involutive
#print axioms complement_isolate_exchange
#print axioms complement_universal_exchange
