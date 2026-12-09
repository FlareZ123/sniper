import Std

/-! Exact rational identities underlying the one-long-cycle ODE and moment
recurrence. This file does not formalize differentiation/integration, root
location, Rolle's theorem or complex analytic nonrationality. -/
namespace DesaiLongCycleAgent26

-- Coefficient at y^m in the twice-integrated ODE.
theorem recurrence_low (m b : Rat) :
    (m+1)*(m+2)+2*b*(m+1)+b*(b+1)=(m+b+1)*(m+b+2) := by grind

-- Coefficient at y^(m+2) in the twice-integrated ODE.
theorem recurrence_high (m N : Rat) :
    (m+3)*(m+4)+2*(N-1)*(m+3)+N*(N-1)=(m+N+2)*(m+N+3) := by grind

-- Conjugating F_L by multiplication by y^b combines all y^2 terms.
theorem conjugated_coefficient (b L : Rat) :
    b*(b+1)+2*b*(L-1)+L*(L-1)=(b+L)*(b+L-1) := by grind

-- Four unknowns N^2,N,b^2,b appear linearly in the recurrence.
theorem linearized (m N b I J : Rat) :
    (m+N+2)*(m+N+3)*J-(m+b+1)*(m+b+2)*I-2*(N-b)=
    N*N*J+N*((2*m+5)*J-2)-b*b*I+b*(2-(2*m+3)*I)
      +(m+2)*(m+3)*J-(m+1)*(m+2)*I := by grind

-- Residues of (r+s*z)*z/(z+a) have at most one sign switch as a varies.
-- The polynomial-plus-simple-pole decomposition is exact.
theorem simple_pole (r s z a : Rat) (h : z+a ≠ 0) :
    (r+s*z)*z/(z+a)=s*z+(r-s*a)-a*(r-s*a)/(z+a) := by
  grind [Rat.div_def]

#print axioms recurrence_low
#print axioms recurrence_high
#print axioms conjugated_coefficient
#print axioms linearized
#print axioms simple_pole
end DesaiLongCycleAgent26
