import Lean
set_option maxHeartbeats 1500000

-- K = r^2+1/4 at the translated base torus. The coefficient
-- of epsilon^2 in C=(|m|^2-|v|^2-1/4)^2+4(v.m)^2-|v|^2,
-- after subtracting the tangent that kills the z row of S,
-- is the displayed normal scalar.
theorem normal_constant (r K a2 b2 az bz : Rat)
    (hK : K = r*r+1/4) :
    4*r*r*(az*az+bz*bz)-2*K*a2+(2*K-1)*b2
      -(2*K-1)*(az*az+bz*bz-2*a2)
    = 2*K*(az*az+bz*bz)+(2*K-2)*a2+(2*K-1)*b2 := by grind

-- The quadratic coefficient B recovers S = vv^T+mm^T-2|m|^2 I
-- from B/4-(tr B)/4 I-1/4 I.
theorem recover_S_scalar (m2 v2 c : Rat) (hc : c = m2-v2-1/4) :
    c/2-(4*m2+4*v2+6*c)/4-1/4 = -2*m2 := by grind

-- Along a pure-axis imaginary variation, the normal scalar is nonzero.
theorem pure_axis_normal (r K bz : Rat) (hK : K = r*r+1/4) :
    2*K*bz*bz+(2*K-1)*bz*bz = 4*r*r*bz*bz := by grind

-- In the az=0 normal-zero case, b_h=k J a_h.
-- N=(1-k^2) aa^T + (k^2-2) |a|^2 I_2.
theorem rotation_N11 (x y k : Rat) :
    x*x+k*k*y*y-2*(x*x+y*y) =
      (1-k*k)*x*x+(k*k-2)*(x*x+y*y) := by grind

theorem rotation_N22 (x y k : Rat) :
    y*y+k*k*x*x-2*(x*x+y*y) =
      (1-k*k)*y*y+(k*k-2)*(x*x+y*y) := by grind

theorem rotation_N12 (x y k : Rat) :
    x*y+(-k*y)*(k*x)=(1-k*k)*x*y := by grind

-- Compare the quadratic coefficient with the actual null pencil
-- at the same real midpoint. The trace shift is forced.
theorem pencil_trace (T delta : Rat) (h : T-3*T/2=2*delta) :
    T = -4*delta := by grind

-- D = -delta (I+nn^T) is full rank for delta != 0, with
-- n a unit normal. This is its action on the normal direction.
theorem pencil_normal_eigenvalue (delta n2 : Rat) (hn : n2=1) :
    -delta*(1+n2)=-2*delta := by grind

-- For a null line parameter lambda=s+it, the real and imaginary
-- displacements have equal norm and are orthogonal, in orthonormal A,B coords.
theorem null_plane_lengths (s t : Rat) :
    s*s+(-t)*(-t) = (-t)*(-t)+(-s)*(-s) := by grind

theorem null_plane_orthogonality (s t : Rat) :
    s*(-t)+(-t)*(-s)=0 := by grind

#print axioms normal_constant
#print axioms recover_S_scalar
#print axioms pure_axis_normal
#print axioms rotation_N11
#print axioms rotation_N22
#print axioms rotation_N12
#print axioms pencil_trace
#print axioms pencil_normal_eigenvalue
#print axioms null_plane_lengths
#print axioms null_plane_orthogonality
