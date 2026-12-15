import Std.Tactic
set_option autoImplicit false
namespace DiagonalBC25

-- Scale all possibly rational Fourier digits by a common positive integer h.
-- r1-r0 >= -3(T+16), 5*r1 <= -3*T, r0 >= 5.
theorem negative_gap (t r0 r1 h : Int) (hh : 0 < h)
    (ht : t ≤ -18) (h0 : 5*h ≤ r0)
    (h1 : 5*r1 ≤ -3*(t*h))
    (hd : -3*(t*h+16*h) ≤ r1-r0) : False := by
  have ht' : t*h ≤ -18*h := Int.mul_le_mul_of_nonneg_right ht (by omega)
  omega

theorem top_mean_gate (h a b : Int) (hh : 0 < h)
    (ha : a ≤ 9*h) (hb : b ≤ 16*h) (hd : 27*h ≤ a+b) : False := by omega

-- A mixed 3+7 two-word and its 3-duplicated word both have unit norm ratio.
theorem duplicated_unit (u v : Int) (h2 : u+v=0) (h3 : u+u+v=0) : u=0 ∧ v=0 := by constructor <;> omega

-- If the B-sheet norm ratio of the AB line is positive and the category-7
-- factor is a unit, neither possible duplicated product can have negative valuation.
theorem no_later_bc (a b c : Int) (ha : 0 < a) (hb : b=0)
    (hc : c < 0) : a+a+b ≠ c ∧ a+b+b ≠ c := by constructor <;> omega

-- With a scalar-AA 7 tail the two-free trace mean is -210; the C sheet
-- has nonnegative mean, and the N sheet has 5-digit >=5, 7-digit=15.
theorem aa_mean (h n c d5 d7 z : Int) (hh : 0<h)
    (hc : 0≤c) (ht : n+c= -210*h) (h5 : 5*h≤d5) (h7 : d7=15*h)
    (hz : 35*z=n-5*d5-7*d7) (hb : -8*h≤z) : False := by omega

-- Exact remaining integer-gap candidates after the coarse numerical gates.
def gaps : List Int := [-34,-31,-22,-19,-16,-13,-4,-1,2,8,11,17,23,26,29]
theorem finite_gap_filter : gaps.filter (fun t => decide
    (-17 ≤ t ∧ 25 ≤ (3*t).natAbs ∧ t ≤ 22)) = [-16,-13,11,17] := by decide

-- Only T=-16 needs a foreign unsafe primary at these three small gaps.
def foreignUnsafe (t : Int) : List Nat := (List.range 65).filter (fun k =>
  decide (11≤k ∧ (35-t) % (Int.ofNat k) = 0 ∧
    (List.range k).all (fun j => decide (j<2 ∨ k%j≠0))))
theorem small_gap_divisors : foreignUnsafe (-16) = [17] ∧
    foreignUnsafe (-13) = [] ∧ foreignUnsafe 11 = [] := by decide

-- Mutual containment and I5 singleton: if a K coordinate is missing from
-- both category-3 and category-7 masks in a cover, it is private to 5.
theorem cover_omit_five (a b c : Bool) (hc : (a || b || c) = true)
    (hp : ¬ (b=true ∧ a=false ∧ c=false)) : (a || c) = true := by
  cases a <;> cases b <;> cases c <;> simp_all

#print axioms negative_gap
#print axioms top_mean_gate
#print axioms duplicated_unit
#print axioms no_later_bc
#print axioms aa_mean
#print axioms finite_gap_filter
#print axioms small_gap_divisors
#print axioms cover_omit_five
end DiagonalBC25
