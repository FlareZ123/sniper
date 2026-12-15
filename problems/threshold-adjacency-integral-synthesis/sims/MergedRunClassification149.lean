import Std

namespace MergedRunClassification149

-- The three-by-three quotient of J + ell C on K_k, independent c, K_d.
theorem weighted_cubic (t k c d ell : Int) :
    (t-k)*((t-((1+ell)*c-ell))*(t-d)-c*d)
    - (-(1+ell)*c)* ( (-(1+ell)*k)*(t-d)-d*k )
    + (-d)*((1+ell)*k*c+(t-((1+ell)*c-ell))*k)
    = t^3-(k+(1+ell)*c+d-ell)*t^2
      +ell*((c-1)*d-((ell+1)*c+1)*k)*t+ell^2*c*k*d := by
  grind

theorem adjacency_elimination (c g L k d : Int) :
    (c-g-1)*(L*(k+d+g+1)-c*k*d)
      -(L-c*k)*((c-g-1)*d-(L+(g+1)*(k+g)))
      = L^2+(c-1)*(g+1)*L-c*(g+1)*k*(k+g) := by
  grind

theorem adjacency_quartic (c g q k : Int) :
    (2*q+g)^4+(4*(c-1)*(g+1)-2*g^2)*(2*q+g)^2+g^2*(g+2)^2
      -4*c*(g+1)*(2*k+g)^2
      =16*((q*(q+g))^2+(c-1)*(g+1)*q*(q+g)-c*(g+1)*k*(k+g)) := by
  grind

theorem adjacency_squarefree_discriminant (c g : Int) :
    (4*(c-1)*(g+1)-2*g^2)^2-4*g^2*(g+2)^2
      =16*(g+1)*(c-g-1)*(c*g+c-1) := by
  grind

theorem distance_elimination (c g L k d : Int) :
    (g+c-1)*(L*(k+d+2*c+g-1)-c*k*d)
      -(L-c*k)*((g+c-1)*d-((2*c+1-g)*k-L-g*(2*c+g-1)))
      = -(c*(2*c+1-g)*k^2-c*(4*L+g*(2*c+g-1))*k
        +L^2-(c-1)*(2*c+g-1)*L) := by
  grind

theorem distance_quartic (c g q k : Int) :
    4*(2*c*(2*c+1-g)*k-c*(4*q*(q+g)+g*(2*c+g-1)))^2
      -c*(2*c+g-1)*((2*q+g)^4
        +(8*c^2+4*c*g-4*c-2*g^2+4*g-4)*(2*q+g)^2+g^2*(g-2)^2)
      =16*c*(2*c+1-g)*(c*(2*c+1-g)*k^2
        -c*(4*q*(q+g)+g*(2*c+g-1))*k+(q*(q+g))^2
        -(c-1)*(2*c+g-1)*q*(q+g)) := by
  grind

theorem distance_squarefree_discriminant (c g : Int) :
    (8*c^2+4*c*g-4*c-2*g^2+4*g-4)^2-4*g^2*(g-2)^2
      =16*(c+g-1)*(2*c-g+1)*(2*c^2+c*g-c-1) := by
  grind

theorem seidel_quartic (c w q : Int) :
    16*(c*(q*(q+c-2+w)+2*(c-1)*w-w*(c-w))^2
      -q*(q+c-2+w)*(c-w)*(q*(q+c-2+w)+2*(c-1)*w))
      =w*((2*q+c-2+w)^2+(c+w)^2-4-2*(c-w)*(2*q+c-2+w))
        *((2*q+c-2+w)^2+(c+w)^2-4+2*(c-w)*(2*q+c-2+w)) := by
  grind

theorem seidel_factor_discriminant (c w : Int) :
    (2*(c-w))^2-4*((c+w)^2-4)=16*(1-c*w) := by
  grind

-- Signed seeds have the right residue classes before being moved into the
-- positive chamber by congruence-preserving norm-one units.
theorem adjacency_seed (c : Int) : c^2-c*(-1)^2=c*(c-1) := by grind

theorem distance_zero_seed_norm (c : Int) :
    (3*c*(2*c-1))^2-c*(2*c-1)*(-(4*c-1))^2
      =c*(2*c-1)*(2*c+1)*(c-1) := by grind

theorem distance_zero_seed_k (c : Int) :
    2*c*(-(4*c-1))^2+(-(4*c-1))*(3*c*(2*c-1))
      =c*(2*c+1)*(4*c-1) := by grind

theorem distance_zero_seed_d (c : Int) :
    (2*c+1)*(4*c-1)-(-(4*c-1))^2=(c-1)*(-2*(4*c-1)) := by grind

theorem distance_two_seed_norm (c : Int) :
    (3*c*(2*c+1))^2-c*(2*c+1)*(-(4*c+1))^2
      =c*(2*c+1)*(2*c-1)*(c+1) := by grind

theorem distance_two_seed_k (c : Int) :
    2*c*(-(4*c+1))^2+(-(4*c+1))*(3*c*(2*c+1))
      =c*(2*c-1)*(4*c+1) := by grind

theorem distance_two_seed_d (c : Int) :
    c*(-(4*c+1))^2+(-(4*c+1))*(3*c*(2*c+1))-2*c*(c+1)
      =c*(c+1)*(-2*(4*c+2)) := by grind

theorem norm_unit (M y x u v : Int) (h : u^2-M*v^2=1) :
    (u*y+M*v*x)^2-M*(v*y+u*x)^2=y^2-M*x^2 := by grind

theorem dq_cubic (t k c d : Int) :
    (t-k-c)*((t-k-3*c+2)*(t-d)-c*d)
      -(-2*c)*((-2*k)*(t-d)-d*k)
      +(-d)*(2*k*c+(t-k-3*c+2)*k)
      =t*(t^2-(2*k+4*c-2)*t+k^2-2*k+3*c^2-2*c)
        -d*(t^2-(k+3*c-2)*t+2*c*(c-1)) := by grind

theorem dq_base_at_one (k c : Int) :
    1-(k+3*c-2)+2*c*(c-1)=(2*c-3)*(c-1)-k := by grind

theorem min_cubic (t k c d : Int) :
    (t-1)*((t-2*c+1)*(t-d)-c*d)
      -(-2*c)*((-2*k)*(t-d)-d*k)
      +(-d)*(2*k*c+(t-2*c+1)*k)
      =t*((t-1)*(t-2*c+1)-4*c*k)
        +d*((2*c-1-t)*k-(t-1)*(t-c+1)) := by grind

theorem min_divisor (c k d q : Int) :
    ((2*c-1-q)*d-4*c*q)*((2*c-1-q)*k-(q-1)*(q-c+1))
      -q*(q-1)*(q+1)^2
      =(2*c-1-q)*(q*((q-1)*(q-2*c+1)-4*c*k)
        +d*((2*c-1-q)*k-(q-1)*(q-c+1))) := by grind

theorem min_c2_q1 (t k : Int) :
    t*((t-1)*(t-3)-8*k)+4*((3-t)*k-(t-1)*(t-1))
      =(t-1)*(t^2-7*t+4-12*k) := by grind

theorem min_c3_q1 (t k : Int) :
    t*((t-1)*(t-5)-12*k)+3*((5-t)*k-(t-1)*(t-2))
      =(t-1)*(t^2-8*t+6-15*k) := by grind

#print axioms weighted_cubic
#print axioms adjacency_elimination
#print axioms adjacency_quartic
#print axioms adjacency_squarefree_discriminant
#print axioms distance_elimination
#print axioms distance_quartic
#print axioms distance_squarefree_discriminant
#print axioms seidel_quartic
#print axioms seidel_factor_discriminant
#print axioms adjacency_seed
#print axioms distance_zero_seed_norm
#print axioms distance_zero_seed_k
#print axioms distance_zero_seed_d
#print axioms distance_two_seed_norm
#print axioms distance_two_seed_k
#print axioms distance_two_seed_d
#print axioms norm_unit
#print axioms dq_cubic
#print axioms dq_base_at_one
#print axioms min_cubic
#print axioms min_divisor
#print axioms min_c2_q1
#print axioms min_c3_q1
end MergedRunClassification149
