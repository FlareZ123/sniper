import Std

/- Exact rational formal coefficient model of the GKP operator after
   x=y/(1-y), F=(1-y)^(-u) G. A list of monomial pairs represents a
   polynomial, with duplicates permitted. The analytic passage and complex
   root arguments are supplied in the manuscript. -/
namespace GKPSpectrum112
set_option maxHeartbeats 0

abbrev Poly := List (Nat × Rat)

def rise (b : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => b * rise (b+1) n / ((n : Rat)+1)

def coeff (u : Rat) (j k : Nat) : Rat :=
  if j ≤ k then rise ((j : Rat)-u) (k-j) else 0

-- Coefficient of y^k in y^j (1-y)^(u-j).
theorem coeff_shift (u : Rat) (j k : Nat) :
    ((j : Rat)-u)*coeff u (j+1) k = ((k : Rat)-(j : Rat))*coeff u j k := by
  by_cases hj : j+1 ≤ k
  · have hj0 : j ≤ k := by omega
    have he : k-j = (k-(j+1))+1 := by omega
    have hc : ((k-(j+1) : Nat) : Rat)+1 = (k : Rat)-(j : Rat) := by
      have hh : k-(j+1)+(j+1)=k := by omega
      have hh' : ((k-(j+1) : Nat) : Rat)+((j+1 : Nat) : Rat)=(k : Rat) := by exact_mod_cast hh
      simp only [Rat.natCast_add,Rat.natCast_ofNat] at hh'
      grind
    have hd : ((k-(j+1) : Nat) : Rat)+1 ≠ 0 := by
      have hnon : 0 ≤ ((k-(j+1) : Nat) : Rat) := by exact_mod_cast (Nat.zero_le (k-(j+1)))
      grind
    simp only [coeff,ite_eq_left hj,ite_eq_left hj0,he,rise,Rat.natCast_add,Rat.natCast_ofNat]
    rw [Rat.mul_comm ((k : Rat)-(j : Rat)), ← hc]
    have hb : (j : Rat)+1-u=(j : Rat)-u+1 := by grind
    rw [hb]
    exact (Rat.div_mul_cancel hd).symm
  · by_cases hk : j ≤ k
    · have hje : j=k := by omega
      subst k
      simp [coeff,hj,Rat.sub_self]
    · simp [coeff,hj,hk]

def transform (u : Rat) (k : Nat) : Poly → Rat
  | [] => 0
  | (j,c)::xs => c*coeff u j k + transform u k xs

def step (alpha u : Rat) : Poly → Poly
  | [] => []
  | (j,c)::xs => (j,(alpha+2*(j : Rat))*c)::(j+1,(2*(j : Rat)-2*u)*c)::step alpha u xs

def eigen (alpha : Rat) (k : Nat) : Rat := alpha+2*(k : Rat)

-- M x^j=(alpha+2j)x^j+(2j-2u)x^(j+1), exactly diagonal in transformed coefficients.
theorem monomial_diagonal (alpha u c : Rat) (j k : Nat) :
    (alpha+2*(j : Rat))*c*coeff u j k+(2*(j : Rat)-2*u)*c*coeff u (j+1) k =
      eigen alpha k*(c*coeff u j k) := by
  have h := coeff_shift u j k
  unfold eigen
  grind

theorem transform_step (alpha u : Rat) (k : Nat) (p : Poly) :
    transform u k (step alpha u p)=eigen alpha k*transform u k p := by
  induction p with
  | nil => simp [step,transform]
  | cons x xs ih =>
    rcases x with ⟨j,c⟩
    simp only [step,transform,ih]
    have h := monomial_diagonal alpha u c j k
    grind

def iter (alpha u : Rat) : Nat → Poly → Poly
  | 0,p => p
  | m+1,p => step alpha u (iter alpha u m p)

theorem transform_iter (alpha u : Rat) (k m : Nat) (p : Poly) :
    transform u k (iter alpha u m p)=eigen alpha k^m*transform u k p := by
  induction m with
  | zero => simp [iter]
  | succ m ih =>
    rw [iter,transform_step,ih,Rat.pow_succ]
    grind

-- Horner application of an arbitrary input polynomial in M to the seed 1.
def polyApply (alpha u : Rat) : List Rat → Poly
  | [] => []
  | c::cs => (0,c)::step alpha u (polyApply alpha u cs)

def polyEval (x : Rat) : List Rat → Rat
  | [] => 0
  | c::cs => c+x*polyEval x cs

theorem transform_polyApply (alpha u : Rat) (k : Nat) (cs : List Rat) :
    transform u k (polyApply alpha u cs)=coeff u 0 k*polyEval (eigen alpha k) cs := by
  induction cs with
  | nil => simp [polyApply,polyEval,transform]
  | cons c cs ih =>
    simp only [polyApply,polyEval,transform,transform_step,ih]
    grind

-- The source spectrum identity, exact for every rational parameter, every
-- coefficient index k, every iterate m, and every finite input coefficient list.
theorem spectral_coeff (alpha u : Rat) (k m : Nat) (cs : List Rat) :
    transform u k (iter alpha u m (polyApply alpha u cs))=
      coeff u 0 k * eigen alpha k^m * polyEval (eigen alpha k) cs := by
  rw [transform_iter,transform_polyApply]
  grind

-- Reflection swaps v and -v and negates the operator.
theorem reflect_a (x : Rat) : 2*(-1-x)*(1+(-1-x))=2*x*(1+x) := by grind

theorem reflect_b (x u v : Rat) :
    -u-v-2*u*(-1-x)=-(-u+v-2*u*x) := by grind

-- The exact left and right source samples (in the unnormalized operator).
def rightLambda (u v : Rat) (k : Nat) : Rat := u+v-2*(k : Rat)
def leftLambda (u v : Rat) (k : Nat) : Rat := v-u+2*(k : Rat)

theorem endpoint_gap (u v : Rat) (k : Nat) :
    leftLambda u v k + rightLambda u v k = 2*v := by
  unfold leftLambda rightLambda
  grind

def p (x : Rat) : Rat := (x-9/2)^2

theorem actual_left_zero : p (leftLambda (-2) (1/2) 1)=0 := by decide +kernel

theorem actual_left_neighbors : p (leftLambda (-2) (1/2) 0)=4 ∧
    p (leftLambda (-2) (1/2) 2)=4 := by decide +kernel

theorem literal_right_nonzero (k : Nat) : p (rightLambda (-2) (1/2) k) ≠ 0 := by
  have hk : 0 ≤ (k : Rat) := by exact_mod_cast (Nat.zero_le k)
  unfold p rightLambda
  intro h
  have hh : (-2 : Rat)+1/2-2*(k : Rat)-9/2 ≠ 0 := by grind
  simp only [Rat.pow_succ,Rat.pow_zero,Rat.one_mul] at h
  rcases Rat.mul_eq_zero.mp h with hz | hz <;> exact hh hz

theorem literal_mirror_nonzero (k : Nat) : p (-rightLambda (-2) (1/2) k) ≠ 0 := by
  unfold p rightLambda
  intro h
  have hz : (2*(k : Rat)-3)=0 := by
    simp only [Rat.pow_succ,Rat.pow_zero,Rat.one_mul] at h
    grind
  have he : ((2*k : Nat) : Rat) = (3 : Rat) := by
    simp only [Rat.natCast_mul,Rat.natCast_ofNat]
    grind
  have hn : 2*k=3 := by exact_mod_cast he
  omega

-- C0=1, C1=2, C2=3 for u=-2; the deleted first sample leaves 4+12z^2.
theorem counterexample_weights : coeff (-2) 0 0=1 ∧ coeff (-2) 0 1=2 ∧
    coeff (-2) 0 2=3 := by decide +kernel

theorem limiting_binomial (z : Rat) :
    coeff (-2) 0 0*p (leftLambda (-2) (1/2) 0)+
    coeff (-2) 0 2*p (leftLambda (-2) (1/2) 2)*z^2=4+12*z^2 := by
  obtain ⟨h0,_,h2⟩ := counterexample_weights
  obtain ⟨p0,p2⟩ := actual_left_neighbors
  rw [h0,h2,p0,p2]
  grind

theorem limit_no_real_zero (z : Rat) : 0<4+12*z^2 := by
  have h : 0 ≤ z^2 := by
    by_cases hz : 0 ≤ z
    · exact Rat.pow_nonneg hz
    · have hp := Rat.mul_nonneg (show 0≤ -z by grind) (show 0≤ -z by grind)
      grind
  grind

-- All exact rational inequalities in the optional explicit Rouché bound,
-- where rho^2=5/13 and delta=f(3)/f(0).
theorem counterexample_scale_bounds :
    (17/5 : Rat)^2*(5/13)^3 < (5/6)^2 ∧
    (17/13 : Rat)^2*(5/13) < (5/6)^2 ∧
    (5/6 : Rat)^8 < 1/4 ∧
    512*(5/6 : Rat)^40 < 1 := by decide +kernel

-- Exact bounded rational jet identity at a zero of M F, using the
-- logarithmic derivative relation f*f''-(f')^2=-S*f^2.
theorem quadratic_bulk_identity (a ap b bp f f1 f2 S c h : Rat)
    (hf : f ≠ 0) (h0 : a*f1+b*f=0) (hl : f*f2-f1*f1= -S*f*f) :
    a*(ap*f1+a*f2+bp*f+b*f1)+b*(a*f1+b*f)-2*h*(a*f1+b*f)+c*f =
      f*(c+a*bp-ap*b-a*a*S) := by
  have h1 : a*f1= -b*f := by grind
  have h2 : a*a*(f*f2)=a*a*(f1*f1-S*f*f) := by grind
  have h3 : a*a*f1*f1=b*b*f*f := by grind
  have h4 : f*(a*a*f2)=f*(b*b*f-a*a*S*f) := by grind
  have h5 : a*a*f2=b*b*f-a*a*S*f := by grind
  grind

-- Specialization of the additional differential-operator term.
def a (x : Rat) : Rat := 2*x*(1+x)
def ap (x : Rat) : Rat := 2+4*x
def b (alpha u x : Rat) : Rat := alpha-2*u*x

theorem correction_identity (alpha u x : Rat) :
    a x*(-2*u)-ap x*b alpha u x = -2*alpha-4*alpha*x+4*u*x^2 := by
  unfold a ap b
  grind

theorem correction_upper (alpha u x : Rat) (ha : 0<alpha) (hu : u<0)
    (hx : -1≤x) (hx0 : x≤0) : a x*(-2*u)-ap x*b alpha u x ≤ 2*alpha := by
  rw [correction_identity]
  have hs : 0≤x^2 := by
    have h := Rat.mul_nonneg (show 0≤ -x by grind) (show 0≤ -x by grind)
    grind
  have hn := Rat.mul_nonneg (show 0≤ -u by grind) hs
  have hp := Rat.mul_nonneg (show 0≤alpha by grind) (show 0≤x+1 by grind)
  grind

theorem bulk_mass_weight (x : Rat) : 1≤2*((1+x)^2+x^2) := by
  have h : 0≤(2*x+1)^2 := by
    by_cases h0 : 0≤2*x+1
    · exact Rat.pow_nonneg h0
    · have hp := Rat.mul_nonneg (show 0≤ -(2*x+1) by grind) (show 0≤ -(2*x+1) by grind)
      grind
  grind

-- Re(1-z)^(-2) = n/d^2, for z=x+iy. For |z|≤1/10 we only
-- need the weaker coordinate bounds. This checks the strict >1/2 gate.
theorem endpoint_complex_gate (x y : Rat) (hx0 : -1/10≤x) (hx1 : x≤1/10)
    (hy0 : -1/10≤y) (hy1 : y≤1/10) :
    0 < (1-x)^2+y^2 ∧ ((1-x)^2+y^2)^2 < 2*((1-x)^2-y^2) := by
  have h1 := Rat.mul_nonneg (show 0≤1-x-9/10 by grind) (show 0≤1-x+9/10 by grind)
  have h2 := Rat.mul_nonneg (show 0≤11/10-(1-x) by grind) (show 0≤11/10+(1-x) by grind)
  have h3 := Rat.mul_nonneg (show 0≤1/10-y by grind) (show 0≤1/10+y by grind)
  have h4 : 0≤y^2 := by
    by_cases h0 : 0≤y
    · exact Rat.pow_nonneg h0
    · have hp := Rat.mul_nonneg (show 0≤ -y by grind) (show 0≤ -y by grind)
      grind
  have hlo : (81/100 : Rat)≤(1-x)^2 := by grind
  have hhi : (1-x)^2≤(121/100 : Rat) := by grind
  have hy : y^2≤(1/100 : Rat) := by grind
  have hd0 : 0<(1-x)^2+y^2 := by grind
  have hd1 : (1-x)^2+y^2≤(122/100 : Rat) := by grind
  have h5 := Rat.mul_nonneg (show 0≤122/100-((1-x)^2+y^2) by grind)
    (show 0≤122/100+((1-x)^2+y^2) by grind)
  constructor <;> grind

-- Degree budget of linear/quadratic bulk induction with two J-root clusters.
theorem degree_budget (d J : Nat) (h : 2*J≤d) :
    (d-2*J+1)+2*J=d+1 ∧ (d-2*J+2)+2*J=d+2 := by omega

#print axioms coeff_shift
#print axioms monomial_diagonal
#print axioms transform_step
#print axioms transform_iter
#print axioms transform_polyApply
#print axioms spectral_coeff
#print axioms reflect_a
#print axioms reflect_b
#print axioms endpoint_gap
#print axioms actual_left_zero
#print axioms actual_left_neighbors
#print axioms literal_right_nonzero
#print axioms literal_mirror_nonzero
#print axioms counterexample_weights
#print axioms limiting_binomial
#print axioms limit_no_real_zero
#print axioms counterexample_scale_bounds
#print axioms quadratic_bulk_identity
#print axioms correction_identity
#print axioms correction_upper
#print axioms bulk_mass_weight
#print axioms endpoint_complex_gate
#print axioms degree_budget
end GKPSpectrum112
