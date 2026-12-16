import Std

namespace Series106

/-- Cross-multiplied balancing of the two ratios a/(Q-a), b/(Q-b),
    with Q = a+b+d. Integer identity, no division. -/
theorem pair_identity (a b d : Int) :
  (a+b)^2 * ((a+d)*(b+d)) - a*b*(a+b+2*d)^2 =
    (a+b+d)*d*(a-b)^2 := by
  grind

theorem pair_bound (a b d : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d) :
    a*b*(a+b+2*d)^2 ≤ (a+b)^2*((a+d)*(b+d)) := by
  have hs : 0 ≤ a+b+d := by omega
  have hsq : 0 ≤ (a-b)^2 := by
    rw [Int.pow_succ, Int.pow_one]
    by_cases h : 0 <= a-b
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hp := Int.mul_nonneg (Int.mul_nonneg hs hd) hsq
  rw [← pair_identity] at hp
  omega

/-- The factor |q-1| is bounded by Q+1. With pair budget k<=4,
    Q>=2k, its product with the squared balanced ratio is at most 1.
    Here Q=2k+d, and 2Q-k=3k+2d. -/
theorem circle_bound (k d : Int) (hk : 0 ≤ k) (hk4 : k ≤ 4) (hd : 0 ≤ d) :
    (2*k+d+1)*k^2 ≤ (3*k+2*d)^2 := by
  have h1 := Int.mul_nonneg (by omega : 0 ≤ 8-2*k) (Int.mul_nonneg hk hk)
  have h2 := Int.mul_nonneg (Int.mul_nonneg hk hd) (by omega : 0 ≤ 12-k)
  have h3 := Int.mul_nonneg hd hd
  have hi : (3*k+2*d)^2 - (2*k+d+1)*k^2 =
      (8-2*k)*(k*k) + (k*d)*(12-k) + 4*(d*d) := by grind
  omega

/-- Strict circle bound for positive excess radius. -/
theorem circle_strict (k d : Int) (hk : 0 ≤ k) (hk4 : k ≤ 4) (hd : 0 < d) :
    (2*k+d+1)*k^2 < (3*k+2*d)^2 := by
  have h1 := Int.mul_nonneg (by omega : 0 ≤ 8-2*k) (Int.mul_nonneg hk hk)
  have h2 := Int.mul_nonneg (Int.mul_nonneg hk (by omega : 0 ≤ d)) (by omega : 0 ≤ 12-k)
  have h3 := Int.mul_pos hd hd
  have hi : (3*k+2*d)^2 - (2*k+d+1)*k^2 =
      (8-2*k)*(k*k) + (k*d)*(12-k) + 4*(d*d) := by grind
  omega

/-- Sum of products over all choices of a subset of a block. -/
def allSubsets : List Rat → Rat
  | [] => 1
  | a::xs => allSubsets xs + a * allSubsets xs

def fullSubset : List Rat → Rat
  | [] => 1
  | a::xs => a * fullSubset xs

/-- Proper subsets: either omit the first member, or include it but omit
    some member of the tail. This recurrence counts each subset once. -/
def properSubsets : List Rat → Rat
  | [] => 0
  | a::xs => allSubsets xs + a * properSubsets xs

theorem all_product (xs : List Rat) :
    allSubsets xs = (xs.map (fun x => 1+x)).prod := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp [allSubsets, ih, List.prod_cons]
    grind

theorem full_product (xs : List Rat) : fullSubset xs = xs.prod := by
  induction xs <;> simp [fullSubset, *]

theorem split_full_proper (xs : List Rat) :
    allSubsets xs = properSubsets xs + fullSubset xs := by
  induction xs with
  | nil => simp [allSubsets, properSubsets, fullSubset]; grind
  | cons a xs ih =>
    simp only [allSubsets, properSubsets, fullSubset]
    have he : a * allSubsets xs = a * properSubsets xs + a * fullSubset xs := by
      rw [ih]
      grind
    grind

theorem proper_product (xs : List Rat) :
    properSubsets xs = (xs.map (fun x => 1+x)).prod - xs.prod := by
  have h := split_full_proper xs
  rw [all_product, full_product] at h
  grind

#print axioms pair_identity
#print axioms pair_bound
#print axioms circle_bound
#print axioms circle_strict
#print axioms all_product
#print axioms full_product
#print axioms split_full_proper
#print axioms proper_product

end Series106
