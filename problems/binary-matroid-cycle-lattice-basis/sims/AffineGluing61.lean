import Std

namespace AffineGluing61

def ib (b : Bool) : Int := if b then 1 else 0

def det2 (a b c d : Int) : Int := a*d-b*c

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

-- The small binary simplex fact used in the arbitrary-size independent-slice lemma.
theorem binary_det2_odd : ∀ a b c d : Bool,
    (det2 (ib a) (ib b) (ib c) (ib d)) % 2 = 1 →
    det2 (ib a) (ib b) (ib c) (ib d) = 1 ∨
    det2 (ib a) (ib b) (ib c) (ib d) = -1 := by decide

theorem binary_det3_odd : ∀ a b c d e f g h i : Bool,
    (det3 (ib a) (ib b) (ib c) (ib d) (ib e) (ib f) (ib g) (ib h) (ib i)) % 2 = 1 →
    det3 (ib a) (ib b) (ib c) (ib d) (ib e) (ib f) (ib g) (ib h) (ib i) = 1 ∨
    det3 (ib a) (ib b) (ib c) (ib d) (ib e) (ib f) (ib g) (ib h) (ib i) = -1 := by decide

-- For an affine simplex, flipping coordinates according to the base vertex
-- changes each difference column by a fixed sign and makes all entries binary.
theorem flip_difference (base vertex : Bool) :
    ib (vertex != base) = (if base then -1 else 1) * (ib vertex - ib base) := by
  cases base <;> cases vertex <;> decide

-- Literal opposite-sign rows produce a doubled kernel generator.
theorem opposite_sign (a b : Int) : (-b) - b = -2*b := by omega

theorem sign_parity (b : Int) : (-b) % 2 = b % 2 := by omega

#print axioms binary_det2_odd
#print axioms binary_det3_odd
#print axioms flip_difference
#print axioms opposite_sign
#print axioms sign_parity
end AffineGluing61
