import Std

/-! Exact exponent arithmetic and finite divisor-degree inequalities for the
uniform four-mark theorem. The algebraic geometry is in the proof manuscript. -/
namespace UniformAnchor27

-- All exponents are scaled by a common denominator divisible by
-- 71, 10, 13, 15, 197, 17, 79 and all products needed below.
def den : Int := 10*13*15*197*17*71*79
def m : Int := (den/71)*18
def t : Int := (den/71)*14
def R : Int := (den/10)*7
def target : Int := (den/71)*176

theorem balance : 4*den+m-9*t=target ∧ 4*den-6*m=target ∧ 12*(den/5)+2*(t/5)=target := by decide

theorem removal_and_links :
  37*(den/13)-7*(R/13)<target ∧ 7*(den/3)-R/3<target ∧ 3*den-R<target ∧
  34*(den/15)+14*(t/15)<target ∧ 3*den-3*t<target ∧
  2*den-t/2<target ∧ den+3*(t/2)<target ∧ 369*(den/197)<target := by decide

theorem small_classes : 3*den-4*m<target ∧ den<target := by decide

theorem large_nondegenerate_spheres :
  4*den+7*(R/2)-19*m<target ∧ 2*den+7*R-19*m<target ∧
  4*den-9*m<target ∧ 2*den+R-4*m<target ∧ 2*den-2*m<target := by decide

theorem large_degenerate_spheres :
  4*den+5*(R/2)-19*m<target ∧ 3*den+5*R-19*m<target ∧
  2*den+7*R-19*m<target ∧ 4*den-11*m<target ∧ 3*den-6*m<target ∧
  2*den+R-4*m<target ∧ 2*den-2*m<target := by decide

theorem large_planes :
  3*den+5*R-19*m<target ∧ 2*den+7*R-19*m<target ∧
  3*den-5*m<target ∧ 2*den+R-4*m<target ∧ 3*den-4*m<target ∧
  2*den-2*m<target := by decide

theorem comparison : 42*(den/17)<target ∧ target<196*(den/79) := by decide

-- A zero divisor of degree 4a with at least six odd points leaves an
-- effective half-divisor of degree at most 2a-3. A ratio of degree at
-- least 2a-2 cannot have its divisor given by a difference of these.
theorem incompatible_degree (a o h d : Nat) (ho : o>=6)
    (hs : 4*a = o+2*h) (hu : d<=h) (hl : d+2>=2*a) : False := by omega

-- The degree bound for a nonplanar projective tangent image: if its
-- map degree is >=3, its image is a conic. Genus-zero forces equality.
theorem tangent_conic (d e : Nat) (hd : d>=3) (he : e>=2) (h : d*e<=8) : e=2 := by
  by_cases hn : e=2
  · exact hn
  · have h3 : e>=3 := by omega
    have h9 : 9<=d*e := Nat.mul_le_mul hd h3
    omega

theorem rational_tangent_degree (d e : Nat) (hd : d>=3) (he : e>=2) (h : d*e<=6) : d=3 ∧ e=2 := by
  have h8 : d*e<=8 := by omega
  have h2 := tangent_conic d e hd he h8
  subst e
  omega

theorem rational_isotropic_fiber (b : Nat) : 2*b≠3 := by omega

#print axioms balance
#print axioms removal_and_links
#print axioms small_classes
#print axioms large_nondegenerate_spheres
#print axioms large_degenerate_spheres
#print axioms large_planes
#print axioms comparison
#print axioms incompatible_degree
#print axioms tangent_conic
#print axioms rational_tangent_degree
#print axioms rational_isotropic_fiber
end UniformAnchor27
