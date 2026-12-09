import Std

namespace HouseProfile4

theorem root_identity (k : Int) :
    (k*k-1)*(k*k-k-1) - (k+1)*k*k = (k+1)*(k*k*k-3*k*k+1) := by
  grind

theorem crossing_identity (k v : Int) :
    (k^4*v^2 - 2*k^3*v^2 - 2*k^3*v + 3*k^2*v + k^2 - 2*k*v^3 + k*v^2 + 2*k*v - k - v^3 + v^2 - 1)
    - (k-v)*((2*k+1)*v^2-k*(k-1)*v+k^2-2*k-1)
    = (k*v^2 + v^2 - v - 1)*(k^3-3*k^2+1) := by
  grind

end HouseProfile4

#print axioms HouseProfile4.root_identity
#print axioms HouseProfile4.crossing_identity
