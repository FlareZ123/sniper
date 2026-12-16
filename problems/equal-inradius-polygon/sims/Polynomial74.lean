import Std

namespace Polynomial74

def det (u v : Int × Int) : Int := u.1 * v.2 - u.2 * v.1
def sub (u v : Int × Int) : Int × Int := (u.1-v.1,u.2-v.2)
def corner (p q s : Int × Int) := det (sub q p) (sub s p)

-- Cramer's rule: the numerator coordinates of the opposite vertex
-- are the two adjacent corner determinants (with cyclic orientation).
theorem cramer_adjacent (p q u s : Int × Int) :
    det (sub u p) (sub s p) = corner s p u ∧
    det (sub q p) (sub u p) = corner q u p := by
  rcases p with ⟨px,py⟩; rcases q with ⟨qx,qy⟩
  rcases u with ⟨ux,uy⟩; rcases s with ⟨sx,sy⟩
  simp [corner,det,sub]
  grind

-- The valuation of the corner with the larger determinant order
-- bounds the radius order; no case is lost at ties.
theorem adjacent_bound (a b m n r : Int)
    (ha : b ≤ a → r ≤ a - m) (hb : a ≤ b → r ≤ b - n)
    (hm : 0 ≤ m) (hn : 0 ≤ n) : r ≤ max a b := by
  by_cases h : a ≤ b
  · have := hb h; omega
  · have := ha (by omega); omega

theorem adjacent_at_infinity (a b m n r d : Int)
    (ha : b ≤ a → r ≤ a - m) (hb : a ≤ b → r ≤ b - n)
    (hm : -d ≤ m) (hn : -d ≤ n) : r ≤ max a b + d := by
  by_cases h : a ≤ b
  · have := hb h; omega
  · have := ha (by omega); omega

def adjacentMinMax (a b c d : Int) := min (min (max a b) (max b c)) (min (max c d) (max d a))

theorem finite_gcd_lcm_bound (a b c d r : Int)
    (hab : r ≤ max a b) (hbc : r ≤ max b c)
    (hcd : r ≤ max c d) (hda : r ≤ max d a) :
    r ≤ adjacentMinMax a b c d := by
  unfold adjacentMinMax; omega

-- At infinity negate the degrees. The same gcd/lcm order operation
-- is the negative of a max of adjacent minimum degrees.
theorem infinity_order_duality (a b c d : Int) :
    adjacentMinMax (-a) (-b) (-c) (-d) =
      -(max (max (min a b) (min b c)) (max (min c d) (min d a))) := by
  unfold adjacentMinMax; omega

-- The norm numerator divides G^e; the denominator has nonnegative degree.
-- This is the degree contradiction, independent of how the field norm is built.
theorem norm_degree_obstruction (e A B g d M : Int)
    (he : 0 < e) (hA : A ≤ e*g) (hB : 0 ≤ B)
    (hInf : B-A ≤ e*(d-M)) : M ≤ d+g := by
  have h : e * (M-d-g) ≤ 0 := by
    grind
  by_cases hn : M ≤ d+g
  · exact hn
  · have hpos : 0 < M-d-g := by omega
    have hh : 0 < e*(M-d-g) := Int.mul_pos he hpos
    omega

-- The explicit family has corners at (0,0), (A,0), (B,H*C), (0,H*D),
-- with B=A+1 and D=C+1. These identities are checked as polynomials.
theorem family_determinants (A C H : Int) :
  let p := (0,0)
  let q := (A,0)
  let u := (A+1,H*C)
  let s := (0,H*(C+1))
  corner p q s = H*A*(C+1) ∧
  corner q u p = H*A*C ∧
  corner u s q = H*(1+(A+1)*C) ∧
  corner s p u = H*(A+1)*(C+1) := by
  simp [corner,det,sub]
  grind

-- Polynomial specialization logic after removing the shared H factor.
-- At a residue root, if adjacent-pair lcm gcd vanishes then the vanishing
-- corner determinants form a vertex cover of the 4-cycle.
theorem cover_of_four (a b c d : Bool)
    (hab : a = true ∨ b = true) (hbc : b = true ∨ c = true)
    (hcd : c = true ∨ d = true) (hda : d = true ∨ a = true) :
    (a = true ∧ c = true) ∨ (b = true ∧ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

-- These algebraic vanishing alternatives cannot occur unless one of the
-- opposite-vertex degeneracies occurs; use the corresponding zero-product
-- implications at the field specialization (here an abstract Boolean model).
theorem family_cover_logic : ∀ (az cz a1z c1z kz : Bool),
    (¬ (az = true ∧ a1z = true)) →
    (¬ (cz = true ∧ c1z = true)) →
    (¬ (az = true ∧ c1z = true)) →
    (¬ (a1z = true ∧ cz = true)) →
    (az = true → kz = true → c1z = true) →
    (c1z = true → kz = true → az = true) →
    ¬ (((az || c1z) = true ∨ (az || cz) = true) ∧
       ((az || cz) = true ∨ kz = true) ∧
       (kz = true ∨ (a1z || c1z) = true) ∧
       ((a1z || c1z) = true ∨ (az || c1z) = true)) := by
  intro az cz a1z c1z kz
  cases az <;> cases cz <;> cases a1z <;> cases c1z <;> cases kz <;> decide

#print axioms cramer_adjacent
#print axioms adjacent_bound
#print axioms adjacent_at_infinity
#print axioms finite_gcd_lcm_bound
#print axioms infinity_order_duality
#print axioms norm_degree_obstruction
#print axioms family_determinants
#print axioms cover_of_four
#print axioms family_cover_logic

end Polynomial74
