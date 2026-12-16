import Std

/- Arithmetic certificates for the exact four-run path transfer.
   No axioms or admitted statements.  The rational-function and p-adic
   arguments are in the accompanying manuscript, not asserted here. -/

namespace ForestTwoSource74

-- The three candidate degrees are D, S, T.  Two inner arms of length
-- at least two cannot both have sums <= D.
theorem no_double_inner_min (a b S T : Nat)
    (hS : 2*a < S) (hT : 2*b < T) :
    ¬ (S ≤ a+b ∧ T ≤ a+b) := by omega

-- Every complementary-factor exponent is high in the tied S=D case.
-- The sum S includes the largest A and at least one other cut > a.
theorem tied_high_factors (a b A B c Ak Bj : Nat)
    (ha : a < A) (hb : b < B) (hba : A < b)
    (hc : 0 < c) (hAk : Ak ≤ A) (hBj : Bj ≤ B) :
    let M := A+B+c
    a+b < M+a-Ak ∧ a+b < M+b-Bj ∧ A < M-b ∧ A < M-a := by
  dsimp
  omega

theorem tied_b_large (a b A others : Nat)
    (hS : A+others = a+b) (ho : a < others) : A < b := by omega

-- If T-D is not beyond A2, both inner lengths must equal two:
-- any third left cut gives S-A2 > 2a; any third right cut
-- gives T > 3b.
theorem third_left_excludes_small_E (a b S T u v w : Nat)
    (hu : a < u) (hw : a < w) (hS : S = a+b)
    (hs : u+v+w ≤ S) (ht : 2*b < T) (hE : T-S ≤ v) : False := by omega

theorem third_right_excludes_small_E (a b S T u v : Nat)
    (hu : a < u) (hv : a < v) (hS : S = a+b)
    (hs : u+v ≤ S) (ht : 3*b < T) (hE : T-S ≤ v) : False := by omega

-- In the (2,2) inner tie, E>v-u is strict.
theorem short_tie_gap (a b u v T : Nat)
    (ha : a < u) (hD : u+v = a+b) (ht : 2*b < T) :
    v < u+(T-(u+v)) := by omega

theorem short_tie_below (u v E : Nat)
    (h : v < u+E) (hE : E < u) : v < 2*u := by omega

theorem short_tie_doubling (u v E : Nat)
    (h : v < u+E) (heq : u = 2*E) : v < 3*E := by omega

theorem short_tie_equal (u v E : Nat)
    (h : v < u+E) (heq : E = u) : v < 2*u := by omega

-- On substituting x^v=2, the -2*x^(2u) merger has degree
-- v+2u > D=u+v.  The remaining degree D is a unit.
theorem equal_gap_binary_degree (u v : Nat) (hu : 0 < u) (h : u < v) :
    2*u < u+v ∧ u+v < v+2*u ∧ u+v < 2*v := by omega

-- On substituting x^u=2, the final two exponents are 2v and
-- v+2u.  If equal, then v=2u and M=6u-a, incompatible with
-- M divisible by u when 0<a<u.
theorem last_tie_impossible (a u v M f : Nat)
    (ha : 0 < a) (hau : a < u) (hM : M+a = 2*(u+v))
    (hf : M = f*u) (heq : 2*v = v+2*u) : False := by
  have hv : v = 2*u := by omega
  have h6 : M+a = 6*u := by omega
  have hu : 0 < u := by omega
  by_cases h : f ≥ 6
  · have hm : 6*u ≤ f*u := Nat.mul_le_mul_right u h
    omega
  · have h5 : f ≤ 5 := by omega
    have hm : f*u ≤ 5*u := Nat.mul_le_mul_right u h5
    omega

-- General tied-inner-sums gap.  At least one arm has one inner
-- cut, so S=T=s with s>a and s>b.  Then D-s is below s and b.
theorem double_inner_gap (a b s : Nat)
    (ha : a < s) (hb : b < s) (hD : s < a+b) :
    0 < a+b-s ∧ a+b-s < a ∧ a+b-s < b ∧ a+b-s < s := by omega

-- Exact polynomial cancellation patterns over the integers.  `grind`
-- uses its built-in commutative ring normalizer; these are the two
-- finite polynomial identities used after substituting x^delta=2.
theorem binary_polynomial_one (y : Int) :
    (1-y)-(1-2*y)+y*(1-y)*(1-2*y)+2*y*y*(1-2*y)
      = 2*y-y*y-2*y*y*y := by grind

theorem binary_polynomial_two (y : Int) :
    (1-y)-1+y*(1-y)*(1-2*y)+2*y*y*(1-2*y)
      = -y*y-2*y*y*y := by grind

#print axioms no_double_inner_min
#print axioms tied_high_factors
#print axioms tied_b_large
#print axioms third_left_excludes_small_E
#print axioms third_right_excludes_small_E
#print axioms short_tie_gap
#print axioms short_tie_below
#print axioms short_tie_doubling
#print axioms short_tie_equal
#print axioms equal_gap_binary_degree
#print axioms last_tie_impossible
#print axioms double_inner_gap
#print axioms binary_polynomial_one
#print axioms binary_polynomial_two

end ForestTwoSource74
