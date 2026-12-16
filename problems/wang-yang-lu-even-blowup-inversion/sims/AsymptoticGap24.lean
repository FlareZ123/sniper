import Std
namespace AsymptoticGap24
set_option maxHeartbeats 0

-- A fixed row matrix with two disjoint bases loses at most half the
-- deleted rows' total as a guaranteed rank lower bound.
theorem two_basis_rank (s a b r : Nat) (ha : a ≤ s) (hb : b ≤ s)
    (hr : s - min a b ≤ r) : 2*s - (a+b) ≤ 2*r := by omega

-- In the Schur-complement decomposition, residual corank equals the
-- column deficiency t plus the corank v of the remaining symmetric form.
theorem corank_identity (p q d c a v k : Nat)
    (hc : c ≤ q) (_hca : c ≤ p) (ha : a+c=p) (hv : v ≤ a)
    (hk : k=d+2*c+(a-v)) : p+q+d-k = (q-c)+v := by omega

-- Algebra for the optimized exponent. The two polynomial inequalities
-- are the cases t>=v and v>=t; simp expands the products and omega
-- checks the resulting nonnegative linear combinations.
theorem exponent_case_left (v u : Nat) :
    3*(v+u+v)*(v+u+v) ≤ 8*(v+u)*(v+u)+4*v*v := by
  grind

theorem exponent_case_right (t u : Nat) :
    3*(t+(t+u))*(t+(t+u)) ≤ 8*t*(t+u)+4*(t+u)*(t+u) := by
  grind

theorem exponent_bound (t v l : Nat) (hv : v ≤ l+t) :
    3*(t+v)*(t+v) ≤ 8*t*(l+t)+4*v*v := by
  by_cases h : v ≤ t
  · obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le h
    subst t
    have h' := exponent_case_left v u
    have hm : 8*(v+u)*(v+u) ≤ 8*(v+u)*(l+(v+u)) :=
      Nat.mul_le_mul_left _ (by omega)
    omega
  · have hh : t ≤ v := by omega
    obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le hh
    subst v
    have h' := exponent_case_right t u
    have hm : 8*t*(t+u) ≤ 8*t*(l+t) := Nat.mul_le_mul_left _ hv
    omega

-- 8 times the probability exponent t(l+t)+v(v-1)/2
-- is at least 3(t+v)^2-4(t+v), avoiding rational division.
theorem optimized_exponent (t v l : Nat) (hv : v ≤ l+t) :
    3*(t+v)*(t+v) ≤ 8*t*(l+t)+4*v*v := exponent_bound t v l hv

def bx (a b : Bool) := Bool.xor a b
def hp (z1 z2 b1 b2 z1' z2' b1' b2' : Bool) : Bool :=
  bx (bx (z1 && b1') (z2 && b2')) (bx (b1 && z1') (b2 && z2'))
theorem apex_transition_one : ∀ b1 b2 z1 z2 c1 c2 : Bool,
    hp true true (!b1) b2 z1 z2 c1 c2 =
      bx (hp true true b1 b2 z1 z2 c1 c2) z1 := by decide

theorem apex_transition_two : ∀ b1 b2 z1 z2 c1 c2 : Bool,
    hp true true b1 (!b2) z1 z2 c1 c2 =
      bx (hp true true b1 b2 z1 z2 c1 c2) z2 := by decide

theorem apex_internal : ∀ b1 b2 : Bool,
    hp true true b1 b2 true true (!b1) b2 = true ∧
    hp true true (!b1) b2 true true (!b1) (!b2) = true ∧
    hp true true b1 b2 true true (!b1) (!b2) = false := by decide

theorem regular_internal : ∀ z1 z2 b1 b2 : Bool,
    hp z1 z2 b1 b2 z1 z2 b1 b2 = false := by decide

theorem leading_gap (n m h rho u : Nat)
    (hn : n=4*m) (hr : n ≤ rho+h) (hu : u ≤ n+3*m) :
    m ≤ (n+rho-u)+h := by omega

#print axioms two_basis_rank
#print axioms corank_identity
#print axioms exponent_case_left
#print axioms exponent_case_right
#print axioms exponent_bound
#print axioms optimized_exponent
#print axioms apex_transition_one
#print axioms apex_transition_two
#print axioms apex_internal
#print axioms regular_internal
#print axioms leading_gap
end AsymptoticGap24
