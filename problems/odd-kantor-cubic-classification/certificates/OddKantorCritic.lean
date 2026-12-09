import Lean

/-! Actual corrected equation (14), scaled by 27. The field assumptions
are explicit. The secant criterion for the source quadric is the usual
polar-form calculation, not a surrogate finite search. -/
namespace OddKantorCritic
open Lean.Grind
variable {K : Type} [Field K]

def Q (y z : K) : K := 3*y*y+z*z
def P (C D x y z : K) : K := x+C*y+D*z

def fx (C D b a x y z : K) : K :=
  -27*x-18*Q y z-27*(2*C+b)*y-27*(2*D+a)*z

def fy (e C D b h x y z : K) : K :=
  -12*Q y z*(y+e*z)-18*C*Q y z-36*e*P C D x y z*z
    +27*(b*x-C*C*y-(2*C*D+h)*z)

def fz (e C D a h x y z : K) : K :=
  -4*Q y z*(z-3*e*y)-18*D*Q y z+36*e*P C D x y z*y
    +27*(a*x+h*y-D*D*z)

def R (e C D y z r s t : K) : K :=
  3*(r+C*s+D*t)+2*(3*y*s+z*t-e*y*t+e*z*s)+Q s t

def secant (e C D b a h x y z r s t : K) : K :=
  r*(fx C D b a (x+r) (y+s) (z+t)-fx C D b a x y z)+
  s*(fy e C D b h (x+r) (y+s) (z+t)-fy e C D b h x y z)+
  t*(fz e C D a h (x+r) (y+s) (z+t)-fz e C D a h x y z)

/-- The factorization is an identity of polynomials in all free coordinates. -/
theorem secant_identity (e C D b a h x y z r s t : K) (he : e*e=1) :
    secant e C D b a h x y z r s t = -3*(R e C D y z r s t)^2-(Q s t)^2 := by
  unfold secant fx fy fz R P Q
  grind

/-- A nonzero ratio would give a square root of -3. -/
theorem anisotropic (hn : forall v : K, v*v ≠ -3) (a b : K)
    (h : a*a+3*b*b=0) : a=0 /\ b=0 := by
  by_cases hb : b=0
  · subst b
    have ha : a*a=0 := by grind
    rcases Field.of_mul_eq_zero ha with ha | ha <;> exact And.intro ha rfl
  · have hi := Field.mul_inv_cancel hb
    have hx : (a*b⁻¹)*(a*b⁻¹) = -3 := by grind
    exact False.elim (hn (a*b⁻¹) hx)

/-- All actual differences, over any field in which -3 is nonsquare. -/
theorem corrected_zero_iff (e C D b a h x y z r s t : K)
    (he : e*e=1) (h3 : (3:K)≠0) (hn : forall v : K, v*v ≠ -3) :
    secant e C D b a h x y z r s t=0 ↔ r=0 /\ s=0 /\ t=0 := by
  rw [secant_identity e C D b a h x y z r s t he]
  constructor
  · intro hs
    have hsum : Q s t * Q s t+3*R e C D y z r s t*R e C D y z r s t=0 := by grind
    obtain ⟨hq,hr⟩ := anisotropic hn _ _ hsum
    have hsum2 : t*t+3*s*s=0 := by unfold Q at hq; grind
    obtain ⟨ht,hs⟩ := anisotropic hn _ _ hsum2
    subst s; subst t
    unfold R Q at hr
    have hprod : (3:K)*r=0 := by grind
    rcases Field.of_mul_eq_zero hprod with hh | hh
    · exact False.elim (h3 hh)
    · exact ⟨hh,rfl,rfl⟩
  · rintro ⟨rfl,rfl,rfl⟩
    unfold R Q
    grind

/-- Exact preprint f2, including its negative Z^3 and positive Y^2 Z. -/
def fyPrinted (e C D b h x y z : K) : K :=
  fy e C D b h x y z+72*e*y*y*z+36*C*z*z+72*e*C*y*z

def printedSlice (e C D b a h x y z r : K) : K :=
  r*(fx C D b a (x+r) (y+1) z-fx C D b a x y z)+
  (fyPrinted e C D b h (x+r) (y+1) z-fyPrinted e C D b h x y z)

/-- Only f3 and f2 matter for direction (r,1,0); the missing f1 linear
term cannot repair this collision. -/
theorem printed_slice_identity (e C D b a h x y z r : K) (he : e*e=1) :
    printedSlice e C D b a h x y z r =
      -3*(3*r+3*C+6*y+2*e*z+3)^2-9+72*e*(2*y+1+C)*z := by
  unfold printedSlice fyPrinted fx fy Q P
  grind

/-- Every printed preprint parameter tuple has an explicit forbidden pair. -/
theorem printed_collision (e C D b a h x : K) (he : e*e=1)
    (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    exists y z r : K, printedSlice e C D b a h x y z r=0 := by
  have h8 : (8:K)≠0 := by
    intro h
    have hprod : (2:K)*(2*2)=0 := by grind
    rcases Field.of_mul_eq_zero hprod with hh | hh
    · exact h2 hh
    · rcases Field.of_mul_eq_zero hh with hh | hh <;> exact h2 hh
  let y : K := -C*(2:K)⁻¹
  let z : K := e*(8:K)⁻¹
  let r : K := -(3*C+6*y+2*e*z+3)*(3:K)⁻¹
  refine ⟨y,z,r,?_⟩
  rw [printed_slice_identity e C D b a h x y z r he]
  have i2 := Field.mul_inv_cancel h2
  have i3 := Field.mul_inv_cancel h3
  have i8 := Field.mul_inv_cancel h8
  dsimp [r,y,z]
  grind

/- The canonical Section 3.3 vector map, in the order paired with (x,y,z). -/
def kx (x y z : K) : K := -3*x-3*y*y-9*z*z
def ky (x y z : K) : K := 6*x*z-(y*y+3*z*z)*(y-3*z)
def kz (x y z : K) : K := -6*x*y-3*(y*y+3*z*z)*(y+z)

/-- The actual change of basis is x'=P/2, y'=y, z'=-e*z/3.
The common factor 36 is 27*(4/3). The remaining linear terms are skew. -/
theorem canonical_change (e C D b a h x y z : K) (he : e*e=1)
    (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    let X := P C D x y z * (2:K)⁻¹
    let Z := -e*z*(3:K)⁻¹
    fx C D b a x y z = 18*kx X y Z+27*(-(C+b)*y-(D+a)*z) /\
    fy e C D b h x y z = 18*C*kx X y Z+36*ky X y Z+27*((C+b)*x-(C*D+h)*z) /\
    fz e C D a h x y z = 18*D*kx X y Z-12*e*kz X y Z+27*((D+a)*x+(C*D+h)*y) := by
  have i2 := Field.mul_inv_cancel h2
  have i3 := Field.mul_inv_cancel h3
  dsimp
  unfold fx fy fz kx ky kz P Q
  constructor
  · grind
  · constructor <;> grind

/-- The displayed coordinate change has a polynomial inverse. -/
theorem coordinate_inverse (e C D x y z : K) (he : e*e=1)
    (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    let X := P C D x y z * (2:K)⁻¹
    let Z := -e*z*(3:K)⁻¹
    2*X-C*y-D*(-3*e*Z)=x /\ -3*e*Z=z := by
  have i2 := Field.mul_inv_cancel h2
  have i3 := Field.mul_inv_cancel h3
  dsimp
  unfold P
  constructor <;> grind

structure Point (K : Type) where
  s : K
  x : K
  y : K
  z : K
  vx : K
  vy : K
  vz : K
  t : K

def quadric (p : Point K) : K := p.s*p.t+p.x*p.vx+p.y*p.vy+p.z*p.vz

def polar (p q : Point K) : K :=
  p.s*q.t+q.s*p.t+p.x*q.vx+q.x*p.vx+p.y*q.vy+q.y*p.vy+p.z*q.vz+q.z*p.vz

def graph (e C D b a h x y z : K) : Point K :=
  let U := fx C D b a x y z
  let V := fy e C D b h x y z
  let W := fz e C D a h x y z
  ⟨1,x,y,z,U,V,W,-(x*U+y*V+z*W)⟩

def infinity : Point K := ⟨0,0,0,0,0,0,0,1⟩

theorem graph_on_quadric (e C D b a h x y z : K) :
    quadric (graph e C D b a h x y z)=0 := by
  unfold graph quadric
  grind

theorem infinity_on_quadric : quadric (infinity : Point K)=0 := by
  unfold quadric infinity
  grind

theorem infinity_polar (e C D b a h x y z : K) :
    polar (infinity : Point K) (graph e C D b a h x y z)=1 := by
  unfold polar infinity graph
  grind

theorem polar_eq_neg_secant (e C D b a h x y z r s t : K) :
    polar (graph e C D b a h x y z) (graph e C D b a h (x+r) (y+s) (z+t)) =
      -secant e C D b a h x y z r s t := by
  unfold polar graph secant
  grind

/-- The graph points are pairwise nonperpendicular in the actual split quadric. -/
theorem graph_polar_zero_iff (e C D b a h x y z r s t : K)
    (he : e*e=1) (h3 : (3:K)≠0) (hn : forall v : K, v*v≠ -3) :
    polar (graph e C D b a h x y z) (graph e C D b a h (x+r) (y+s) (z+t))=0
      ↔ r=0 /\ s=0 /\ t=0 := by
  rw [polar_eq_neg_secant]
  have hs := corrected_zero_iff e C D b a h x y z r s t he h3 hn
  grind

/-- The rank-two ceiling of the Gram-square identity: three nonzero
orthogonal diagonal entries would force a nonzero mixed term to vanish. -/
theorem no_three_diagonal (a b c u v : K)
    (ha : a≠0) (hb : b≠0) (hc : c≠0)
    (h2 : (2:K)≠0) (h3 : (3:K)≠0)
    (h1 : a*b=3*u*u) (h4 : a*c=3*v*v)
    (h5 : a*(b+c)=3*(u+v)*(u+v)) : False := by
  have hu : u≠0 := by
    intro h
    subst u
    have hh : a*b=0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh <;> contradiction
  have hv : v≠0 := by
    intro h
    subst v
    have hh : a*c=0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh <;> contradiction
  have hp : (2:K)*(3*(u*v))=0 := by grind
  rcases Field.of_mul_eq_zero hp with hh | hh
  · exact h2 hh
  · rcases Field.of_mul_eq_zero hh with hh | hh
    · exact h3 hh
    · rcases Field.of_mul_eq_zero hh with hh | hh <;> contradiction

/-- A square of a linear form cannot be anisotropic on a two-dimensional radical. -/
theorem linear_kernel_two (a b : K) :
    ∃ x y : K, (x≠0 ∨ y≠0) ∧ a*x+b*y=0 := by
  by_cases ha : a=0
  · refine ⟨1,0,Or.inl (Ne.symm (Field.zero_ne_one (α:=K))),?_⟩
    grind
  · refine ⟨b,-a,Or.inr ?_,?_⟩
    · grind
    · grind

#print axioms secant_identity
#print axioms anisotropic
#print axioms corrected_zero_iff
#print axioms printed_slice_identity
#print axioms printed_collision
#print axioms canonical_change
#print axioms coordinate_inverse
#print axioms graph_on_quadric
#print axioms infinity_on_quadric
#print axioms infinity_polar
#print axioms polar_eq_neg_secant
#print axioms graph_polar_zero_iff
#print axioms no_three_diagonal
#print axioms linear_kernel_two
end OddKantorCritic
