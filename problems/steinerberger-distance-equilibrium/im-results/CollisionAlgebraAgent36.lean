import Std

namespace CollisionAlgebraAgent36

-- Three nodes, distances to the two old endpoints a,b; endpoint distance 1.
-- The signed mass-one stationary vector (u,t,v) has equal potentials.
theorem three_point_new_weight (a b u t v : Rat)
    (hm : u+t+v=1)
    (h01 : a*t+v = a*u+b*v)
    (h02 : a*t+v = u+b*t) :
    (4*a-(1+a-b)^2)*t = a+b-1 := by
  grind

-- Pair-addition Schur complement expressed without division.
theorem projection_energy (a b t : Rat)
    (heq : (4*a-(1+a-b)^2)*t = a+b-1) :
    (2*a-(1+a-b)^2/2)*t*t = (a+b-1)*t/2 := by
  grind

-- Exact scalar maximization identity after solving the orthogonal equation.
theorem completed_square (Q L t z : Rat) (h : Q*t=L) :
    2*L*z-Q*z*z = Q*t*t-Q*(z-t)*(z-t) := by
  grind

-- The two opposite entries of an odd perturbation average to zero.
theorem even_cluster_component (m a b : Rat) :
    ((m*a+b)+(m*a-b))/2=m*a := by
  grind

#print axioms three_point_new_weight
#print axioms projection_energy
#print axioms completed_square
#print axioms even_cluster_component
end CollisionAlgebraAgent36
