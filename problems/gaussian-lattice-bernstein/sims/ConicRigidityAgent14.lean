import Std

namespace A14

-- The exact norm-form completion used for arbitrary nonparabolic conics.
theorem conic_norm_identity (A B C D E F x y : Int) :
  let delta := B*B - 4*A*C
  let b := 2*B*D - 4*A*E
  let c := D*D - 4*A*F
  let u := 2*A*x+B*y+D
  let v := 2*delta*y+b
  let w := 2*u
  let M := b*b-4*delta*c
  v*v-delta*w*w-M = -16*A*delta*(A*x*x+B*x*y+C*y*y+D*x+E*y+F) := by
  dsimp
  grind

-- Dimension calculation for two coprime binary homogeneous generators.
theorem coprime_span_dimension (l k : Nat) (hk : k>=1) (hl : l+1>=2*k) :
    2*(l-k+1) - (l+1-2*k) = l+1 := by
  omega

-- For d=floor(m/2), the gcd ideal span always reaches degree m.
theorem half_degree_reaches (m g : Nat) (hg : g<=m/2) :
    let d := m/2
    m >= d ∧ m + g + 1 >= 2*d ∧ m-g+1 >= 2*(d-g) := by
  dsimp
  omega

-- Greedy rich-curve cover: small cover costs exactly b in the gcd,
-- while large cover costs are bounded by twice b even without a separator.
theorem multiplicity_bound (d b r : Nat) (hr : r<=d)
    (small : 2*b<=d → r<=b) : r<=2*b := by
  by_cases h : 2*b<=d
  · have := small h
    omega
  · omega

-- Integer primitive direction width after at least ell points, with
-- strictly increasing integer coordinates along the primitive direction.
theorem primitive_width (ell span u H : Nat) (hspan : span >= (ell-1)*u)
    (hbox : span <= 2*H) : (ell-1)*u <= 2*H := by
  omega

#print axioms conic_norm_identity
#print axioms coprime_span_dimension
#print axioms half_degree_reaches
#print axioms multiplicity_bound
#print axioms primitive_width
end A14
