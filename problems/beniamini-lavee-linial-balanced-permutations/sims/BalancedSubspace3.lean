import Std

/-! Independent algebraic core of Beniamini--Lavee--Linial's literal
balanced-subspace question. Coefficients here are integral, with the
uniform profile denominators cleared. The real-linear dimension and the
combinatorial pair-count identity are proved in the accompanying prose. -/
namespace BalancedSubspace3

-- N is binom(n,k)>0, q=k!, c is the identity coefficient,
-- total is the sum of all the pattern coefficients.
theorem identity_balance_iff (q N c total : Int) (hN : 0 < N) :
    q*(N*c) = N*total ↔ q*c = total := by
  constructor
  · intro h
    have h' : N*(q*c-total)=0 := by grind
    have hz := (Int.mul_eq_zero.mp h').resolve_left (by omega)
    omega
  · intro h
    grind

-- q-1 completely free coefficients: c and all entries of free.
-- The final coefficient is determined uniquely, giving an explicit
-- linear parameterization of the hyperplane over any characteristic-zero field.
def lastCoeff (c : Int) (free : List Int) : Int :=
  (Int.ofNat free.length+1)*c-free.sum

theorem parameterization_sum (c : Int) (free : List Int) :
    (c :: (free ++ [lastCoeff c free])).sum =
      (Int.ofNat free.length+2)*c := by
  simp [lastCoeff, List.sum_append]
  grind

theorem parameterization_unique (c b : Int) (free : List Int)
    (h : (c :: (free ++ [b])).sum = (Int.ofNat free.length+2)*c) :
    b = lastCoeff c free := by
  simp [lastCoeff, List.sum_append] at h ⊢
  grind

-- Independent check of the source's standard square-of-two-pattern-count
-- obstruction, after clearing denominators by 144. An actual balanced
-- k-profile would imply the left equality via counting pairs of increasing
-- two-subsets by union size 2, 3 or 4.
theorem source_count_identity (n : Int) :
    9*n^2*(n-1)^2 - (36*n*(n-1)+40*n*(n-1)*(n-2)+9*n*(n-1)*(n-2)*(n-3)) =
      -2*n*(n-1)*(2*n+5) := by grind

theorem source_count_contradiction (n : Int) (hn : 4 <= n) :
    9*n^2*(n-1)^2 ≠
      36*n*(n-1)+40*n*(n-1)*(n-2)+9*n*(n-1)*(n-2)*(n-3) := by
  intro h
  have hid := source_count_identity n
  have hpos : 0 < 2*n*(n-1)*(2*n+5) :=
    Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  grind

def bit (b : Bool) : Nat := if b then 1 else 0

def three : List Nat := (List.range 3).flatMap fun a =>
  (List.range 3).flatMap fun b => (List.range 3).flatMap fun c =>
    if a != b && a != c && b != c then
      let k := bit (a<b) + bit (a<c) + bit (b<c)
      [k*(k-1)]
    else []

def four : List Nat := (List.range 4).flatMap fun a =>
  (List.range 4).flatMap fun b => (List.range 4).flatMap fun c =>
  (List.range 4).flatMap fun d =>
    if a != b && a != c && a != d && b != c && b != d && c != d then
      [2 * (bit (a<b && c<d) + bit (a<c && b<d) + bit (a<d && b<c))]
    else []

theorem three_size : three.length = 6 := by decide
theorem three_union_count : three.sum = 10 := by decide
theorem four_size : four.length = 24 := by decide
theorem four_union_count : four.sum = 36 := by decide

end BalancedSubspace3

#print axioms BalancedSubspace3.identity_balance_iff
#print axioms BalancedSubspace3.parameterization_sum
#print axioms BalancedSubspace3.parameterization_unique
#print axioms BalancedSubspace3.source_count_identity
#print axioms BalancedSubspace3.source_count_contradiction
#print axioms BalancedSubspace3.three_size
#print axioms BalancedSubspace3.three_union_count
#print axioms BalancedSubspace3.four_size
#print axioms BalancedSubspace3.four_union_count
