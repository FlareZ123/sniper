import Std

/-! Algebraic core of the equal-radius Hessian and high-dimensional rate profile.
The beta integration, endpoint differentiability and uniform Laplace estimates
are established in the accompanying prose proof, not postulated here. -/
namespace ConcentricSphereLocal115

def firstMoment (n : Rat) : Rat := (2*n+1)/(6*n+1)
def secondMoment (n : Rat) : Rat := (2*n+1)*(2*n+3)/((6*n+1)*(6*n+3))

theorem beta_hessian (n : Rat) (hn : 0 < n) :
    2*n-(4*n+3)*firstMoment n+(6*n+3)*secondMoment n = 8*n^2/(6*n+1) := by
  have h1 : 6*n+1 > 0 := by grind
  have h2 : 6*n+3 > 0 := by grind
  have h1ne : 6*n+1 ≠ 0 := by grind
  have hp : (6*n+1)*(6*n+3) > 0 := Rat.mul_pos h1 h2
  have hpne : (6*n+1)*(6*n+3) ≠ 0 := by grind
  have hm1 : firstMoment n*(6*n+1)=2*n+1 := by
    unfold firstMoment
    exact Rat.div_mul_cancel h1ne
  have hm2 : secondMoment n*((6*n+1)*(6*n+3))=(2*n+1)*(2*n+3) := by
    unfold secondMoment
    exact Rat.div_mul_cancel hpne
  have hr : (8*n^2/(6*n+1))*(6*n+1)=8*n^2 := Rat.div_mul_cancel h1ne
  have he : ((2*n-(4*n+3)*firstMoment n+(6*n+3)*secondMoment n))*(6*n+1) =
      (8*n^2/(6*n+1))*(6*n+1) := by grind
  have hinv : (1/(6*n+1))*(6*n+1)=1 := Rat.div_mul_cancel h1ne
  have he2 := congrArg (fun t : Rat => t*(1/(6*n+1))) he
  grind

theorem beta_hessian_positive (n : Rat) (hn : 0 < n) :
    0 < 2*n-(4*n+3)*firstMoment n+(6*n+3)*secondMoment n := by
  rw [beta_hessian n hn]
  have h1 : 0 < 6*n+1 := by grind
  have h2 : 0 < n^2 := by
    rw [Rat.pow_succ,Rat.pow_one]
    exact Rat.mul_pos hn hn
  rw [Rat.div_def]
  exact Rat.mul_pos (Rat.mul_pos (by decide) h2) (Rat.inv_pos.mpr h1)

/-- Rate derivative at the equal-radius saddle t=-1/3, along arbitrary
log-radius velocity x,y,z. The log-density derivative is computed from
F=(1-t^2)(A(B-A)-q^2 t^2)/(A(B+2qt)). -/
def rateDerivative (x y z : Rat) : Rat :=
    ((2*x*(2-2)+2*y+2*z)-2*(y+z)*(-1/3 : Rat)^2)/(1-(-1/3 : Rat)^2)
    -2*x-(2*y+2*z+2*(y+z)*(-1/3 : Rat))/(2+2*(-1/3 : Rat))

theorem rate_gradient (x y z : Rat) : rateDerivative x y z = -2*x+y+z := by
  unfold rateDerivative
  grind

theorem rate_span (x y z : Rat) (hs : x+y+z=0) :
    (rateDerivative x y z)^2+(rateDerivative y x z)^2+(rateDerivative z x y)^2 =
      9*(x^2+y^2+z^2) := by
  simp only [rate_gradient]
  grind

/-- Signed-square sum is a common threshold for all three angles. A,B,C
are the squared radii and X,Y,Z the respective inner products ab,ac,bc. -/
theorem signed_sum (A B C X Y Z : Rat) :
    (A+B+C-2*X-2*Y+2*Z < B+C-A) ↔ A-X-Y+Z < 0 := by grind

/-- In a zero-sum log-radius triple whose minimum is -m,
its squared Euclidean norm is at most 6 m^2. -/
theorem minimum_controls_norm (x y z m : Rat)
    (hm : 0 ≤ m) (hx : -m ≤ x) (hy : -m ≤ y) (hz : -m ≤ z)
    (hs : x+y+z=0) : x^2+y^2+z^2 ≤ 6*m^2 := by
  have hx' : 0 ≤ x+m := by grind
  have hy' : 0 ≤ y+m := by grind
  have hz' : 0 ≤ z+m := by grind
  have hxy := Rat.mul_nonneg hx' hy'
  have hyz := Rat.mul_nonneg hy' hz'
  have hzx := Rat.mul_nonneg hz' hx'
  have hp := Rat.add_nonneg (Rat.add_nonneg hxy hyz) hzx
  have hpoly : 2*((x+m)*(y+m)+(y+m)*(z+m)+(z+m)*(x+m)) = 6*m^2-(x^2+y^2+z^2) := by grind
  have hm2 := Rat.mul_nonneg (by decide : (0:Rat)≤2) hp
  rw [hpoly] at hm2
  grind

#print axioms beta_hessian
#print axioms beta_hessian_positive
#print axioms rate_gradient
#print axioms rate_span
#print axioms signed_sum
#print axioms minimum_controls_norm
end ConcentricSphereLocal115
