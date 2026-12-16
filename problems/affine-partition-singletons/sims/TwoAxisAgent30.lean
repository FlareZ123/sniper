import Std
open Lean.Grind

namespace TwoAxisAgent30

section Field
variable {K : Type} [Field K]

-- All fields; the nonvanishing of the two differences is the only division guard.
theorem quadratic_three_roots (a b c x y z : K)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : a*x*x+b*x+c=0) (hy : a*y*y+b*y+c=0)
    (hz : a*z*z+b*z+c=0) : a=0 ∧ b=0 ∧ c=0 := by
  have h1 : (x-y)*(a*(x+y)+b)=0 := by grind
  have h2 : (x-z)*(a*(x+z)+b)=0 := by grind
  have n1 : x-y ≠ 0 := by grind
  have n2 : x-z ≠ 0 := by grind
  have n3 : y-z ≠ 0 := by grind
  have e1 : a*(x+y)+b=0 := by
    rcases Field.of_mul_eq_zero h1 with h|h
    · contradiction
    · exact h
  have e2 : a*(x+z)+b=0 := by
    rcases Field.of_mul_eq_zero h2 with h|h
    · contradiction
    · exact h
  have h3 : a*(y-z)=0 := by grind
  have az : a=0 := by
    rcases Field.of_mul_eq_zero h3 with h|h
    · exact h
    · contradiction
  grind

-- The wedge coordinate of (a+t b) and (u+t v) is a quadratic.
theorem three_slice_wedge (a b c d u v w r x y z : K)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : (a+x*b)*(w+x*r)=(c+x*d)*(u+x*v))
    (hy : (a+y*b)*(w+y*r)=(c+y*d)*(u+y*v))
    (hz : (a+z*b)*(w+z*r)=(c+z*d)*(u+z*v)) :
    ∀ t : K, (a+t*b)*(w+t*r)=(c+t*d)*(u+t*v) := by
  have hx' : (b*r-d*v)*x*x+(a*r+b*w-c*v-d*u)*x+(a*w-c*u)=0 := by grind
  have hy' : (b*r-d*v)*y*y+(a*r+b*w-c*v-d*u)*y+(a*w-c*u)=0 := by grind
  have hz' : (b*r-d*v)*z*z+(a*r+b*w-c*v-d*u)*z+(a*w-c*u)=0 := by grind
  obtain ⟨h0,h1,h2⟩ := quadratic_three_roots _ _ _ _ _ _ hxy hxz hyz hx' hy' hz'
  intro t
  grind

-- General normalized balanced-quaternary numerator/denominator elimination.
-- K is the extension field, a and b are the two nontrivial base-field elements.
def numerator (k t beta : K) : K := 1+(1+k+k*beta)*t
def denominator (t beta : K) : K := 1+t*beta

theorem cross_product_coefficients (k a b rho beta : K) :
    numerator k a beta * denominator b beta - rho * numerator k b beta * denominator a beta =
    (k*a*b-rho*k*a*b)*beta*beta +
    ((1+(1+k)*a)*b+k*a-rho*((1+(1+k)*b)*a+k*b))*beta +
    (1+(1+k)*a-rho*(1+(1+k)*b)) := by
  unfold numerator denominator
  grind

-- Rank-one minor criterion for a nonzero vector, with arbitrary coordinate type.
theorem proportional_of_minors {I : Type} (p v : I → K)
    (hv : ∃ j, v j ≠ 0) (h : ∀ i j, p i * v j = p j * v i) :
    ∃ c : K, ∀ i, p i = c * v i := by
  obtain ⟨j,hj⟩ := hv
  refine ⟨p j * (v j)⁻¹, ?_⟩
  intro i
  have h1 := h i j
  have h2 := Field.mul_inv_cancel hj
  grind

-- All fields and all coordinate dimensions: three proportional samples force
-- proportionality on every slice of two affine vector-valued maps.
theorem three_slice_proportional {I : Type} (a b u v : I → K) (x y z : K)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : ∃ s : K, ∀ i, a i+x*b i=s*(u i+x*v i))
    (hy : ∃ s : K, ∀ i, a i+y*b i=s*(u i+y*v i))
    (hz : ∃ s : K, ∀ i, a i+z*b i=s*(u i+z*v i))
    (hnz : ∀ t : K, ∃ i, u i+t*v i ≠ 0) :
    ∀ t : K, ∃ s : K, ∀ i, a i+t*b i=s*(u i+t*v i) := by
  obtain ⟨sx,hx⟩ := hx
  obtain ⟨sy,hy⟩ := hy
  obtain ⟨sz,hz⟩ := hz
  intro t
  apply proportional_of_minors (fun i => a i+t*b i) (fun i => u i+t*v i) (hnz t)
  intro i j
  have ex : (a i+x*b i)*(u j+x*v j)=(a j+x*b j)*(u i+x*v i) := by rw [hx i,hx j]; grind
  have ey : (a i+y*b i)*(u j+y*v j)=(a j+y*b j)*(u i+y*v i) := by rw [hy i,hy j]; grind
  have ez : (a i+z*b i)*(u j+z*v j)=(a j+z*b j)*(u i+z*v i) := by rw [hz i,hz j]; grind
  exact three_slice_wedge _ _ _ _ _ _ _ _ x y z hxy hxz hyz ex ey ez t

-- Characteristic-three normalized midpoint: the two possible axes for the
-- exceptional singleton slice are U and N U.  The same sign choices apply
-- to all coordinates, so the vector version follows by function extensionality.
theorem ternary_midpoint {I : Type} (p d u v : I → K) (r s : K)
    (h2 : (1:K)+1 ≠ 0)
    (hr : r = 1 ∨ r = -1) (hs : s = 1 ∨ s = -1)
    (hp : ∀ i, p i+d i=r*(u i+v i))
    (hm : ∀ i, p i-d i=s*(u i-v i)) :
    (∀ i, p i=u i) ∨ (∀ i, p i= -u i) ∨
    (∀ i, p i=v i) ∨ (∀ i, p i= -v i) := by
  have hcan (i : I) (w : K) (e : (1+1:K)*(p i-w)=0) : p i=w := by
    rcases Field.of_mul_eq_zero e with h|h
    · contradiction
    · grind
  rcases hr with hr|hr <;> rcases hs with hs|hs
  · left; intro i; apply hcan; have h := hp i; have h' := hm i; grind
  · right; right; left; intro i; apply hcan; have h := hp i; have h' := hm i; grind
  · right; right; right; intro i; apply hcan; have h := hp i; have h' := hm i; grind
  · right; left; intro i; apply hcan; have h := hp i; have h' := hm i; grind

-- F4 embedded in any extension field: a,b are the two nontrivial elements.
-- The four displayed quadratics are the only possible balanced-switch obstructions.
theorem quaternary_obstructions (a b k rho beta : K)
    (hchar : (1:K)+1=0) (ha : a*a=b) (hb : b*b=a)
    (_hab : a*b=1) (hs : a+b=1) (ha0 : a≠0) (hb0 : b≠0)
    (hk : k=a ∨ k=b) (hr : rho=1 ∨ rho=a ∨ rho=b)
    (hbeta : beta≠1)
    :
    (numerator k a beta * denominator b beta = rho * numerator k b beta * denominator a beta) ↔
    (k=a ∧ rho=a ∧ beta*beta+b*beta+1=0) ∨
    (k=a ∧ rho=b ∧ beta*beta+beta+b=0) ∨
    (k=b ∧ rho=a ∧ beta*beta+a*beta+1=0) ∨
    (k=b ∧ rho=b ∧ beta*beta+beta+a=0) := by
  have e := cross_product_coefficients k a b rho beta
  rcases hk with hk|hk <;> rcases hr with hr|hr|hr
  all_goals subst k; subst rho; grind

-- A different nonzero axis in one more slice excludes a hole-only line.
theorem mixed_three_slice_no_line {I : Type} (a b u v w d : I → K)
    (x y z t : K) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : ∃ s : K, ∀ i, a i+x*b i=s*(u i+x*v i))
    (hy : ∃ s : K, ∀ i, a i+y*b i=s*(u i+y*v i))
    (hz : ∃ s : K, ∀ i, a i+z*b i=s*(u i+z*v i))
    (hnz : ∀ t : K, ∃ i, u i+t*v i ≠ 0)
    (hother : ∃ s : K, s ≠ 0 ∧ ∀ i, a i+t*b i=s*(w i+t*d i))
    (hdisj : ∀ r s : K, (∀ i, r*(u i+t*v i)=s*(w i+t*d i)) → s=0) : False := by
  obtain ⟨r,hr⟩ := three_slice_proportional a b u v x y z hxy hxz hyz hx hy hz hnz t
  obtain ⟨s,hs,hs'⟩ := hother
  apply hs
  apply hdisj r s
  intro i
  exact (hr i).symm.trans (hs' i)

end Field

-- A proper span in a k-flat has at most q^(k-1) points; two axes
-- cannot make up the difference for k>=2 and q>=3.
theorem two_axis_count (q p : Nat) (hq : 3 ≤ q) (hp : q ≤ p) :
    p+2*q-1 < q*p := by
  have h := Nat.mul_le_mul_right p hq
  omega

-- Each of two injective direction families can hit a fixed direction at
-- most once, so they cannot cover three pairwise distinct slices.
theorem two_families_three_slices {T : Type} (P Q : T → Prop) (x y z : T)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hP : ∀ s t, P s → P t → s=t) (hQ : ∀ s t, Q s → Q t → s=t)
    (hx : P x ∨ Q x) (hy : P y ∨ Q y) (hz : P z ∨ Q z) : False := by
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> rcases hz with hz|hz <;> grind

#print axioms quadratic_three_roots
#print axioms three_slice_wedge
#print axioms cross_product_coefficients
#print axioms proportional_of_minors
#print axioms three_slice_proportional
#print axioms ternary_midpoint
#print axioms quaternary_obstructions
#print axioms mixed_three_slice_no_line
#print axioms two_axis_count
#print axioms two_families_three_slices
end TwoAxisAgent30
