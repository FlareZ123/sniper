import Std

/-! Integer algebra underlying the unrestricted perfect-prime obstruction.
Residue counting, orbit counting, and real geometry are in the manuscript. -/
namespace PrimePerfect115

def area (a b c d : Int) : Int := 2*a*b-c*c-d*d

theorem swap_area (a b c d : Int) : area a b d c = area a b c d := by
  unfold area
  omega

theorem complement_area (a b c d : Int) :
    area a (a+b-c-d) (a-c) (a-d) = area a b c d := by
  unfold area
  grind

theorem complement_least (a b c d : Int) (ha : 0 < a) (hab : a ≤ b)
    (hc : 0 ≤ c ∧ c ≤ a) (hd : 0 ≤ d ∧ d ≤ a) (hcd : c+d ≤ b) :
    a ≤ a+b-c-d ∧ 0 ≤ a-c ∧ a-c ≤ a ∧ 0 ≤ a-d ∧ a-d ≤ a ∧
      (a-c)+(a-d) ≤ a+b-c-d := by omega

theorem least_span_area (a b c d : Int) (ha : 0 < a) (hab : a ≤ b)
    (hc : 0 ≤ c ∧ c ≤ a) (hd : 0 ≤ d ∧ d ≤ a) (hcd : c+d ≤ b) :
    a*a ≤ area a b c d := by
  have h1 := Int.mul_le_mul_of_nonneg_left hc.2 hc.1
  have h2 := Int.mul_le_mul_of_nonneg_left hd.2 hd.1
  have h3 := Int.mul_le_mul_of_nonneg_left hcd (show 0 ≤ a by omega)
  have h4 := Int.mul_le_mul_of_nonneg_left hab (show 0 ≤ a by omega)
  unfold area
  grind

-- A shift by a preserves squared residues modulo 2a when a is even.
theorem even_shift (a c k : Int) (h : a=2*k) :
    (2*a) ∣ (c+a)^2-c^2 := by
  refine ⟨c+k, ?_⟩
  subst a
  grind

-- Reflection in an odd modulus changes parity, but preserves square mod a.
theorem reflection_square (a c : Int) : a ∣ (a-c)^2-c^2 := by
  refine ⟨a-2*c, ?_⟩
  grind

theorem odd_reflection_parity (a c : Int) (h : a%2=1) :
    (a-c)%2=1-c%2 := by omega

-- Fixed points of swap and swap-complement reduce to a one-variable
-- square congruence (the odd-modulus case is expressed as an exact identity).
theorem fixed_swap (a c K : Int) (h : (2*a) ∣ K+2*c*c) : 2 ∣ K := by
  rcases h with ⟨q,hq⟩
  refine ⟨a*q-c*c, ?_⟩
  grind

theorem fixed_swap_complement (a c K : Int) :
    K+c*c+(a-c)*(a-c)=K+2*c*c+a*a-2*a*c := by grind

-- The asymptotic upper constants (before error terms) are strictly below
-- the required shape counts for the four possible K=m*p, m|6.
theorem even_6_gap : 25*6 < (256:Nat) := by decide
theorem even_2_gap : 25*2 < 256*3 := by decide
theorem odd_3_gap : 25*3 < 128*2 := by decide
theorem odd_1_gap : 25 < 128*6 := by decide

#print axioms swap_area
#print axioms complement_area
#print axioms complement_least
#print axioms least_span_area
#print axioms even_shift
#print axioms reflection_square
#print axioms odd_reflection_parity
#print axioms fixed_swap
#print axioms fixed_swap_complement
#print axioms even_6_gap
#print axioms even_2_gap
#print axioms odd_3_gap
#print axioms odd_1_gap
end PrimePerfect115
