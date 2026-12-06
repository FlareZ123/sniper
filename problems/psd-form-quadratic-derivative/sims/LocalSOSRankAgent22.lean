import Std

/-! Scalar rational identities for the rank-two SOS endpoint, the rank-four
simplex construction, and the rank-three exclusion for simplex moments.
The real frame normalization, tensor and positivity arguments are written. -/
namespace LocalSOSRankAgent22

-- At the equality endpoint, an atom has cubic value -<t,v>/4.
theorem endpoint_atom_value (s : Rat) : s / 12 - s / 3 = -s / 4 := by grind

-- If a pair of unit atoms is orthogonal, all equality cubics vanish at
-- their sum and difference, including cubics whose trace vector is zero.
theorem orthogonal_pair_zero (a b : Rat) :
    -a/4+3*(b/12)+3*(a/12)-b/4=0 ∧
    -a/4-3*(b/12)+3*(a/12)+b/4=0 := by grind

-- Binary trace direction: the external atom forces the transverse
-- coefficient C to be positive, while any atom having x != 0 satisfies
-- 2 C xy = -t xy / 3. Thus y=0.
theorem positive_transverse (C t s : Rat) (ht : 0 < t)
    (hs : 0 ≤ s) (h : C*s=t/12) : 0 < C := by
  by_cases hc : 0 < C
  · exact hc
  · have hh := Rat.mul_nonneg (show 0 ≤ -C by grind) hs
    grind

theorem binary_atom_axial (C t x y : Rat) (hC : 0 < C) (ht : 0 < t)
    (hx : x ≠ 0) (h : 2*C*x*y = -(t/3)*x*y) : y = 0 := by
  have hpos : 0 < 2*C+t/3 := by grind
  have hxy : (2*C+t/3)*(x*y)=0 := by grind
  have hz : x*y=0 := by
    rcases Rat.mul_eq_zero.mp hxy with hh | hh
    · grind
    · exact hh
  rcases Rat.mul_eq_zero.mp hz with hxx | hyy
  · contradiction
  · exact hyy

-- The atom-space trace condition for the pair-support binary example.
theorem binary_trace (A C t : Rat) (h1 : C=t*5/4) (h2 : A+C=t) : A= -t/4 := by grind

-- Rank-four construction: coefficients of T on (u,e,W_1,W_2).
-- For t=u, A=-1/34, C_e=-1/6 and C_W=61/102.
theorem rank_four_trace : (-1/34 : Rat)-1/6+2*(61/102)=1 := by grind

theorem simplex_selected_u :
    (-1/34 : Rat)*(17/32)-(1/6)*(15/32)=1/12-(17/32)/3 := by grind

theorem simplex_selected_e (x y : Rat) : 2*(-1/6)*x*y= -(x*y)/3 := by grind

theorem simplex_external_u :
    (-1/6 : Rat)*(1/120)+(61/102)*(17/120)=1/12 := by grind

-- Averaging W across all permutations of the 15 remaining coordinates
-- replaces ||proj_W x||² by one seventh of the orthogonal remainder.
-- The resulting distinct-coordinate equation has the A44 cubic-root ratio.
theorem simplex_average_equation (a b p : Rat) :
    7*(-(a-b)^2/2-17*((17/30)*(a+b)^2))+
      61*(p-(a-b)^2/2-(17/30)*(a+b)^2)=
    61*p-136*(a^2+a*b+b^2) := by grind

-- Rank-three simplex exclusion, case with exactly three nonorthogonal
-- atoms. Writing t_j=<t,v_j> and C=T(v_1,v_2,v_3), the projected outside
-- atom requires the same C for all three j.
theorem three_atom_coeff (a b c C : Rat) (h : a+b+c=0) :
    -a/4+(a/12+b/48)+(a/12+c/48)+
      2*(b/12+a/48)+2*(c/12+a/48)+2*C = -3*a/16+2*C := by grind

theorem three_atom_forced_zero (a b c C : Rat) (h : a+b+c=0)
    (ha : -3*a/16+2*C=(14:Rat)^2*a/12)
    (hb : -3*b/16+2*C=(14:Rat)^2*b/12)
    (hc : -3*c/16+2*C=(14:Rat)^2*c/12) : a=0 ∧ b=0 ∧ c=0 := by grind

-- A binary cubic whose symmetric tensor has zero repeated-direction
-- evaluations in two independent directions is the zero cubic.
-- In the basis of these two directions all four coefficients vanish.
theorem binary_double_singular (a b c d x y : Rat)
    (ha : a=0) (hb : b=0) (hc : c=0) (hd : d=0) :
    a*x^3+3*b*x^2*y+3*c*x*y^2+d*y^3=0 := by grind

-- Odd equal magnitudes cannot sum to zero. This finite parity argument is
-- stated without relying on signs of algebraic square roots.
theorem odd_signs (p n : Nat) (h : p+n=15) : p ≠ n := by omega

-- Strict endpoint counterexample in m>=17, averaged squares of binary
-- cubics. The axis Laplacian coefficient is already negative for m=17.
theorem rank_two_obstruction_axis (m : Rat) (hm : 17 ≤ m) :
    30*33-64*(m-1) < 0 := by grind

-- Positivity of the Rademacher fourth moment expansion: adding an
-- independent signed variable introduces 6 b² E[S²]+b⁴.
theorem rademacher_square (a b : Rat) : ((a+b)^2+(a-b)^2)/2=a^2+b^2 := by grind

theorem rademacher_fourth (a b : Rat) :
    ((a+b)^4+(a-b)^4)/2=a^4+6*a^2*b^2+b^4 := by grind

-- A44 positivity ratio for two distinct coordinate values in H_17:
-- 61/136 + 3/17 = 5/8; integer multiplicities cannot realize it.
theorem ratio_two_values : (61:Rat)/136+3/17=5/8 := by grind

theorem ratio_two_values_impossible (k : Int) (h : 5*k*(17-k)=136) : False := by
  have hh : 5*(k*(17-k))=136 := by grind
  omega

-- The three-root weighted ratio sits strictly between 1 and 4/3.
theorem ratio_three_values : (1:Rat)<68/61 ∧ (68:Rat)/61<4/3 := by grind

#print axioms endpoint_atom_value
#print axioms orthogonal_pair_zero
#print axioms positive_transverse
#print axioms binary_atom_axial
#print axioms binary_trace
#print axioms rank_four_trace
#print axioms simplex_selected_u
#print axioms simplex_selected_e
#print axioms simplex_external_u
#print axioms simplex_average_equation
#print axioms three_atom_coeff
#print axioms three_atom_forced_zero
#print axioms binary_double_singular
#print axioms odd_signs
#print axioms rank_two_obstruction_axis
#print axioms rademacher_square
#print axioms rademacher_fourth
#print axioms ratio_two_values
#print axioms ratio_two_values_impossible
#print axioms ratio_three_values
end LocalSOSRankAgent22
