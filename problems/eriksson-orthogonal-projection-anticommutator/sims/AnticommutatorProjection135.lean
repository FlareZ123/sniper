import Std

/- Exact algebra supporting the analytic Pfaffian/Jacobi crossing proof.
   No Haar integration, Pfaffian identity or spectral theorem formalized. -/
namespace AnticommutatorProjection135

def f (x u : Int) : Int := x^2-2*u*x-u*(1-u)

theorem quadratic_parameter (t u : Int) :
    (t^2-u)*((1-t)^2-u) = f (t*(t-1)) u := by
  unfold f
  grind

theorem negative_edge (u : Int) :
    1+8*u-16*u*(1-u)=(4*u-1)^2 := by grind

theorem positive_edge (u : Int) :
    f 2 u = (1-u)*(4-u) := by unfold f; grind

theorem spectral_gap (m a : Int) :
    (m+1)*(m+1+a)-m*(m+a)=2*m+a+1 := by grind

theorem telescoping_weight (m i a : Int) :
    (m+1)*(m+1+a)-i*(i+a)=(m-i+1)*(m+i+a+1) := by grind

theorem residue_laplacian (z w a b : Int) :
    ((z-b)-(z-a))*((w-b)-(w-a))=(a-b)^2 := by grind

theorem monotone_cleared (x y u phi : Int) :
    (y^2-2*u*y-phi)*x-(x^2-2*u*x-phi)*y =
      (y-x)*(x*y+phi) := by grind

theorem monotone_positive (x y phi : Int)
    (hxy : x<y) (hp : 0<phi) (hprod : 0<x*y) :
    0 < (y-x)*(x*y+phi) := by
  exact Int.mul_pos (by omega) (by omega)

theorem distinct_root_sum (x u v : Int) (hu : f x u = 0)
    (hv : f x v = 0) (hne : u ≠ v) : u+v=2*x+1 := by
  have h : (u-v)*(u+v-2*x-1)=f x u-f x v := by unfold f; grind
  rw [hu,hv,Int.sub_self] at h
  rcases Int.mul_eq_zero.mp h with h | h
  · omega
  · omega

theorem at_most_two (x u v w : Int) (hu : f x u = 0)
    (hv : f x v = 0) (hw : f x w = 0) (hne : u ≠ v) :
    w=u ∨ w=v := by
  by_cases h : w=u
  · exact Or.inl h
  · have h1 := distinct_root_sum x u v hu hv hne
    have h2 := distinct_root_sum x w u hw hu h
    exact Or.inr (by omega)

#print axioms quadratic_parameter
#print axioms negative_edge
#print axioms positive_edge
#print axioms spectral_gap
#print axioms telescoping_weight
#print axioms residue_laplacian
#print axioms monotone_cleared
#print axioms monotone_positive
#print axioms distinct_root_sum
#print axioms at_most_two
end AnticommutatorProjection135
