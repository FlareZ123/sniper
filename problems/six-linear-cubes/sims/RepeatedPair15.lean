import Lean
namespace RepeatedPair15
set_option maxHeartbeats 3000000

-- The exact identity for any paired intercepts, prior to imposing cancellation.
theorem pair_cube (x y : Int) : 4*(x^3+y^3)=(x+y)^3+3*(x+y)*(x-y)^2 := by grind

-- Once C1=-b^2*t, C2=h*d, C3=h*e and h*(d+e)=a^2*t,
-- this is the exact sum of cubes of the three pair sums.
theorem cubic_sums (a b t h d e : Int) (hs : h*(d+e)=a^2*t) :
  (-b^2*t)^3+(h*d)^3+(h*e)^3=(a^6-b^6)*t^3-3*a^2*h^2*t*d*e := by
  calc
    (-b^2*t)^3+(h*d)^3+(h*e)^3 = -b^6*t^3+(h*(d+e))^3-3*h^2*(h*(d+e))*d*e := by grind
    _ = _ := by rw [hs]; grind

-- Gauge differences beta_2=a*v-b*u=e*k and beta_3=a*w-b*u=-d*k.
theorem weighted_differences (a b t h d e k u v w : Int)
  (ha : a≠0) (hs : h*(d+e)=a^2*t)
  (hv : a*v-b*u=e*k) (hw : a*w-b*u=-d*k) :
  (-b^2*t)*u^2+(h*d)*v^2+(h*e)*w^2=t*d*e*k^2 := by
  have ha2 : a*a≠0 := Int.mul_ne_zero ha ha
  apply Int.eq_of_mul_eq_mul_left ha2
  have hv' : a*v=b*u+e*k := by omega
  have hw' : a*w=b*u-d*k := by grind
  calc
    (a*a)*((-b^2*t)*u^2+(h*d)*v^2+(h*e)*w^2) =
        -(a^2*t)*b^2*u^2+h*d*(a*v)^2+h*e*(a*w)^2 := by grind
    _ = -(a^2*t)*b^2*u^2+h*(d+e)*b^2*u^2+h*(d+e)*d*e*k^2 := by rw [hv',hw']; grind
    _ = _ := by rw [hs]; grind

-- The main repeated-pair factorization.
theorem factorization (a b t h d e k u v w N : Int)
  (ha : a≠0) (hs : h*(d+e)=a^2*t)
  (hv : a*v-b*u=e*k) (hw : a*w-b*u=-d*k)
  (hN : 4*N=(-b^2*t)^3+(h*d)^3+(h*e)^3+3*((-b^2*t)*u^2+(h*d)*v^2+(h*e)*w^2)) :
  4*N=t*((a^6-b^6)*t^2+3*d*e*(k^2-a^2*h^2)) := by
  rw [cubic_sums a b t h d e hs,weighted_differences a b t h d e k u v w ha hs hv hw] at hN
  grind

-- Reduction of cube mod 9 by a nine-case residue check.
theorem cube_residue (x : Int) : x^3%9=0 ∨ x^3%9=1 ∨ x^3%9=8 := by
  have hx : x^3 = (x*x)*x := by grind
  rw [hx,Int.mul_emod,Int.mul_emod x x 9]
  have h : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨ x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem sixth_residue (x : Int) : x^6%9=0 ∨ x^6%9=1 := by
  have hx : x^6=x^3*x^3 := by grind
  rw [hx,Int.mul_emod]
  rcases cube_residue x with h|h|h <;> rw [h] <;> decide

-- A vanished residual factor cannot yield an exceptional target.
theorem degenerate_excluded (a b t N : Int) (hN : 4*N=t^3*(a^6-b^6)) :
  N%9≠4 ∧ N%9≠5 := by
  have h := congrArg (fun x : Int => x%9) hN
  change (4*N)%9=(t^3*(a^6-b^6))%9 at h
  rw [Int.mul_emod 4 N 9,Int.mul_emod (t^3) (a^6-b^6) 9,Int.sub_emod (a^6) (b^6) 9] at h
  have ht := cube_residue t
  have ha := sixth_residue a
  have hb := sixth_residue b
  constructor <;> intro hn <;> rcases ht with ht|ht|ht <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;> rw [hn,ht,ha,hb] at h <;> omega

-- Large t=lambda*p, small h, d+e=rho*p: fix k and use a binary norm form.
theorem small_h_norm (c lam p rho d e l K : Int)
  (hs : d+e=rho*p) (hK : K=c*lam^2*p^2+3*d*e*l) :
  (4*c*lam^2+3*rho^2*l)*p^2-3*l*(d-e)^2=4*K := by
  have hde : 4*d*e=(rho*p)^2-(d-e)^2 := by rw [← hs]; grind
  grind

-- Large t, large h=h0*p, d+e fixed: fix d and use another norm form.
theorem large_h_norm (a h0 c lam p d e k K : Int)
  (hK : K=c*lam^2*p^2+3*d*e*(k^2-a^2*(h0*p)^2)) :
  (c*lam^2-3*d*e*a^2*h0^2)*p^2-(-3*d*e)*k^2=K := by grind

-- The divisor reduction in the small-h regime, with e=rho*p-d.
theorem small_h_divisor (c lam p rho d e l K : Int)
  (hs : d+e=rho*p) (hK : K=c*lam^2*p^2+3*d*e*l) :
  e ∣ rho^2*K-c*lam^2*d^2 := by
  refine ⟨c*lam^2*(2*d+e)+3*d*rho^2*l,?_⟩
  rw [hK]
  have hh : rho^2*p^2=(d+e)^2 := by rw [hs]; grind
  grind

-- If the divisor constant is zero, cancel e. This gives an affine square in p.
theorem small_h_degenerate (c lam p rho d e l K : Int)
  (he : e≠0) (hs : d+e=rho*p)
  (hK : K=c*lam^2*p^2+3*d*e*l) (hD : rho^2*K-c*lam^2*d^2=0) :
  3*d*rho^2*l= -c*lam^2*(rho*p+d) := by
  apply Int.eq_of_mul_eq_mul_left he
  have hh : rho^2*p^2=(d+e)^2 := by rw [hs]; grind
  grind

-- The analogous divisor reduction and degenerate cancellation for large h.
-- q=2*sigma*a*h0, v=k-sigma*a*h0*p, w=q*p+v.
theorem large_h_divisor (c lam p q v w d e K : Int)
  (hw : w=q*p+v) (hK : K=c*lam^2*p^2+3*d*e*v*w) :
  w ∣ q^2*K-c*lam^2*v^2 := by
  refine ⟨c*lam^2*(w-2*v)+3*d*e*v*q^2,?_⟩
  rw [hK,hw]
  grind

theorem large_h_degenerate (c lam p q v w d e K : Int)
  (hw0 : w≠0) (hw : w=q*p+v)
  (hK : K=c*lam^2*p^2+3*d*e*v*w) (hD : q^2*K-c*lam^2*v^2=0) :
  3*q^2*d*e*v=c*lam^2*(v-q*p) := by
  apply Int.eq_of_mul_eq_mul_left hw0
  grind

#print axioms pair_cube
#print axioms cubic_sums
#print axioms weighted_differences
#print axioms factorization
#print axioms cube_residue
#print axioms sixth_residue
#print axioms degenerate_excluded
#print axioms small_h_norm
#print axioms large_h_norm
#print axioms small_h_divisor
#print axioms small_h_degenerate
#print axioms large_h_divisor
#print axioms large_h_degenerate
end RepeatedPair15
