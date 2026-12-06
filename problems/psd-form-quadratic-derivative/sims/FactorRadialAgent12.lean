import Std

/- Scalar algebra of the CP-factor and radial-wreath moment lifts.
   The cone separation, nonnegative factorization, cubature construction,
   and analytic positivity arguments are proved in the accompanying note. -/

theorem pair_cube (x y : Rat) :
    (x+y)^3 = x^3+y^3+3*x*x*y+3*x*y*y := by grind

theorem triple_factor_cubes (x y z : Rat) :
    3*(x*x+y*y+z*z)*(x+y+z) =
      x^3+y^3+z^3+(x+y)^3+(x+z)^3+(y+z)^3 := by grind

theorem four_factor_cubes (a b c d : Rat) :
    3*(a*a+b*b+c*c+d*d)*(a+b+c+d) =
      (a+b)^3+(a+c)^3+(a+d)^3+(b+c)^3+(b+d)^3+(c+d)^3 := by grind

theorem noise_cube (w v : Rat) :
    ((w+v)^3+(w-v)^3)/2 = w^3+3*w*v*v := by grind

theorem noise_square (w v : Rat) :
    ((w+v)^2+(w-v)^2)/2 = w*w+v*v := by grind

theorem pair_variance_bound (x y : Rat) : (x+y)^2-4*x*y=(x-y)^2 := by grind

theorem variance_row_identity (a b c x y z : Rat) :
    a*a*x+b*b*y+c*c*z+a*b*(x+y)+a*c*(x+z)+b*c*(y+z) =
      (a+b+c)*(a*x+b*y+c*z) := by grind

theorem simplex_ratio_bound (m x : Rat) :
    3*(m*m+x*x+(1-m-x)^2)-2*m =
      (9*m-5)^2/18+3*(x-(1-m-x))^2/2+1/9 := by grind

theorem rank_one_pure (a b c : Rat) :
    2*(a+b+c)+2*(1-b)+2*(1-c)+2*(1-a)=6 := by grind

theorem rank_one_repeat (a b c : Rat) :
    2*(a+b+c)+2*(1-c)=2*(1+a+b) := by grind

theorem wreath_axis (d k a b : Rat) :
    6*(d+4)*a+2*d*(k-1)*b =
      2*(d*(4-k)+12)*a+2*d*(k-1)*(a+b) := by grind

theorem wreath_obstruction (d k e : Rat) :
    6*(d+4)*(2+e)-4*d*(k-1) =
      4*(d*(4-k)+12)+6*(d+4)*e := by grind

theorem uniform_schur (j : Rat) :
    j^3-5*j*j+6*j=j*(j-2)*(j-3) := by grind

#print axioms triple_factor_cubes
#print axioms four_factor_cubes
#print axioms noise_cube
#print axioms noise_square
#print axioms pair_variance_bound
#print axioms variance_row_identity
#print axioms simplex_ratio_bound
#print axioms rank_one_pure
#print axioms rank_one_repeat
#print axioms wreath_axis
#print axioms wreath_obstruction
#print axioms uniform_schur
