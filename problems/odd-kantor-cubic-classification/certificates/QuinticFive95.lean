import Lean

/-! Local algebra in characteristic five for the graph-ovoid degree-five
obstruction. This is not a formalization of the finite-field PP classification,
multivariate interpolation, or polynomial UFD/radical arguments. -/
namespace QuinticFive95
open Lean.Grind
variable {K : Type} [Field K]

/-- The classical translated nonadditive normal form has no fourth term,
    and its remaining coefficients obey the cleared relation. -/
theorem translated_coefficients (h w b t : K) (h5 : (5 : K) = 0) :
    h*((t+b)^5-2*w*(t+b)^3+w^2*(t+b)) -
      h*(b^5-2*w*b^3+w^2*b) =
    h*t^5 + (-2*h*w)*t^3 + (-6*h*w*b)*t^2 +
      (h*w^2-6*h*w*b^2)*t := by
  grind

theorem quintic_coefficient_relation (h w b : K) (h5 : (5 : K) = 0) :
    let c := -2*h*w
    let d := -6*h*w*b
    let e := h*w^2-6*h*w*b^2
    c^3+h*c*e-2*h*d^2 = 0 := by
  dsimp
  grind

/-- For a homogeneous binary quadratic Q, the gradient leading map
    k Q^2 Sx has precisely the displayed line coefficients. Here q=Q(d),
    U=Q(u), s=u^T S d and G=qU-s^2. -/
theorem leading_line (k q U s t : K) (h5 : (5 : K) = 0) :
    k*(U+2*s*t+q*t^2)^2*(s+q*t) =
      k*U^2*s + k*U*(q*U-s^2)*t + k*s*(q*U-s^2)*t^2 +
      2*k*q*(q*U-s^2)*t^3 + k*q^3*t^5 := by
  grind

theorem gram_binary (a b x y r s : K) :
    (a*r^2+b*s^2)*(a*x^2+b*y^2)-(a*x*r+b*y*s)^2 =
      a*b*(x*s-y*r)^2 := by grind

/-- A nonzero diagonal pivot of a rank-three quadratic would produce a
    rank-at-least-two cubic coefficient form, contradictory to rank one. -/
theorem nonzero_minor (k a b c : K)
    (hk : k ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h2 : (2 : K) ≠ 0) :
    (2*k*a^2*b)*(2*k*a^2*c) ≠ 0 := by
  intro h
  have hleft : 2*k*a^2*b = 0 ∨ 2*k*a^2*c = 0 := Field.of_mul_eq_zero h
  rcases hleft with h | h <;>
    have hp : (2:K)*(k*(a*a)*b)=0 ∨ (2:K)*(k*(a*a)*c)=0 := by grind
  all_goals
    rcases hp with hh | hh
    · rcases Field.of_mul_eq_zero hh with hh | hh
      · exact h2 hh
      · rcases Field.of_mul_eq_zero hh with hh | hh
        · rcases Field.of_mul_eq_zero hh with hh | hh
          · exact hk hh
          · rcases Field.of_mul_eq_zero hh with hh | hh <;> exact ha hh
        · exact hb hh
    · rcases Field.of_mul_eq_zero hh with hh | hh
      · exact h2 hh
      · rcases Field.of_mul_eq_zero hh with hh | hh
        · rcases Field.of_mul_eq_zero hh with hh | hh
          · exact hk hh
          · rcases Field.of_mul_eq_zero hh with hh | hh <;> exact ha hh
        · exact hc hh

/-- If -ab is nonsquare, Q=ax^2+by^2 is anisotropic. -/
theorem binary_anisotropic (a b x y : K)
    (ha : a ≠ 0) (_hb : b ≠ 0)
    (hn : ∀ t : K, t*t ≠ -(a*b))
    (hz : a*x*x+b*y*y=0) : x=0 ∧ y=0 := by
  by_cases hy : y=0
  · subst y
    have hp : a*(x*x)=0 := by grind
    rcases Field.of_mul_eq_zero hp with hh | hh
    · exact False.elim (ha hh)
    · rcases Field.of_mul_eq_zero hh with hx | hx <;> exact ⟨hx,rfl⟩
  · have hi := Field.mul_inv_cancel hy
    have hx : (a*x*y⁻¹)*(a*x*y⁻¹)=-(a*b) := by grind
    exact False.elim (hn (a*x*y⁻¹) hx)

/-- Cleared relation after factoring H=kQ^3 and C=cQJ^2, D=JD'.
    No division by a possible zero field value is performed. -/
theorem reduced_relation (k q c j dp e : K)
    (hq : q ≠ 0) (hj : j ≠ 0)
    (h : (c*q*j^2)^3+(k*q^3)*(c*q*j^2)*e-2*(k*q^3)*(j*dp)^2=0) :
    c^3*j^4+k*c*q*e-2*k*dp^2=0 := by
  have hf : q^3*j^2*(c^3*j^4+k*c*q*e-2*k*dp^2)=0 := by grind
  rcases Field.of_mul_eq_zero hf with hf | hf
  · rcases Field.of_mul_eq_zero hf with hf | hf
    · have hp : q*(q*q)=0 := by grind
      rcases Field.of_mul_eq_zero hp with hh | hh
      · exact False.elim (hq hh)
      · rcases Field.of_mul_eq_zero hh with hh | hh <;> exact False.elim (hq hh)
    · have hp : j*j=0 := by grind
      rcases Field.of_mul_eq_zero hp with hh | hh <;> exact False.elim (hj hh)
  · exact hf

/-- Formal z^2 coefficient on a radical slice, given the polynomial relation
    at every z. This uses the values at 0,1,-1 (no interpolation beyond them). -/
theorem slice_square (h c d0 d1 e0 e1 e2 : K)
    (hh : h ≠ 0) (h2 : (2 : K) ≠ 0)
    (id : ∀ z : K, c^3+h*c*(e0+e1*z+e2*z^2)-2*h*(d0+d1*z)^2=0) :
    c*e2=2*d1^2 := by
  have h0 := id 0
  have hp := id 1
  have hm := id (-1)
  have he : (2:K)*h*(c*e2-2*d1^2)=0 := by grind
  rcases Field.of_mul_eq_zero he with he | he
  · rcases Field.of_mul_eq_zero he with he | he
    · exact False.elim (h2 he)
    · exact False.elim (hh he)
  · grind

/-- An additive leading map cannot hide a nonzero affine slope: the
    value E=-H produces an actual line collision at parameters 0 and 1. -/
theorem additive_collision (h e0 e1 : K) (he : e1 ≠ 0) :
    ∃ z : K, h + (e0+e1*z)=0 := by
  refine ⟨(-h-e0)*e1⁻¹, ?_⟩
  have hi := Field.mul_inv_cancel he
  grind

/-- Direct odd-cubic canonical secant (coordinate order f3,f2,f1).
    This is also the actual canonical model in the independent P5.4 review. -/
def kx (x y z : K) : K := -3*x-3*(y*y+3*z*z)
def ky (x y z : K) : K := 6*x*z-(y*y+3*z*z)*(y-3*z)
def kz (x y z : K) : K := -6*x*y-3*(y*y+3*z*z)*(y+z)
def secant (x y z r s t : K) : K :=
    r*(kx (x+r) (y+s) (z+t)-kx x y z) +
    s*(ky (x+r) (y+s) (z+t)-ky x y z) +
    t*(kz (x+r) (y+s) (z+t)-kz x y z)

theorem kantor_secant (x y z r s t : K) :
    -4*secant x y z r s t =
    3*(2*(r+y*(s+t)+z*(3*t-s))+(s*s+3*t*t))^2+
      (s*s+3*t*t)^2 := by
  unfold secant kx ky kz
  grind

/-- Universal canonical nonvanishing, with the exact field square-class
    hypothesis which holds iff q=2 mod 3 in characteristic >3. -/
theorem kantor_nonvanishing (hn : ∀ v : K, v*v ≠ -3)
    (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (x y z r s t : K) (hd : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) :
    secant x y z r s t ≠ 0 := by
  intro hs
  have hi := kantor_secant x y z r s t
  let q := s*s+3*t*t
  let j := 2*(r+y*(s+t)+z*(3*t-s))+q
  have hz : (1:K)*q*q+3*j*j=0 := by dsimp [q,j]; grind
  have han : ∀ v : K, v*v ≠ -((1:K)*3) := by intro v; have hh := hn v; grind
  have h1 : (1:K)≠0 := Ne.symm Field.zero_ne_one
  obtain ⟨hq,hj⟩ := binary_anisotropic 1 3 q j h1 h3 han hz
  have hst : (1:K)*s*s+3*t*t=0 := by dsimp [q] at hq; grind
  obtain ⟨h_s,h_t⟩ := binary_anisotropic 1 3 s t h1 h3 han hst
  subst s; subst t
  have hr : (2:K)*r=0 := by dsimp [j,q] at hj; grind
  rcases Field.of_mul_eq_zero hr with hh | hh
  · exact h2 hh
  · exact hd.elim (fun h => h hh) (fun h => h.elim (fun h => h rfl) (fun h => h rfl))

#print axioms translated_coefficients
#print axioms quintic_coefficient_relation
#print axioms leading_line
#print axioms gram_binary
#print axioms nonzero_minor
#print axioms binary_anisotropic
#print axioms reduced_relation
#print axioms slice_square
#print axioms additive_collision
#print axioms kantor_secant
#print axioms kantor_nonvanishing
end QuinticFive95
