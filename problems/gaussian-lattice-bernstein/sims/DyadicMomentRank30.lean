import Std
namespace DyadicMomentRank30

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, h + 1 => choose n h + choose n (h + 1)

def diffIter : Nat → (Nat → Int) → Nat → Int
  | 0, f, n => f n
  | j + 1, f, n => diffIter j f (n + 1) - diffIter j f n

theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem pascal_difference (n h : Nat) :
    (choose (n + 1) (h + 1) : Int) - (choose n (h + 1) : Int) =
    (choose n h : Int) := by
  simp [choose]

theorem iterated_binomial_difference (j n h : Nat) :
    diffIter j (fun x => (choose x h : Int)) n =
      if j <= h then (choose n (h-j) : Int) else 0 := by
  induction j generalizing n h with
  | zero => simp [diffIter]
  | succ j ih =>
    rw [diffIter, ih, ih]
    by_cases hj : j < h
    · have hle : j <= h := by omega
      have hs : j+1 <= h := by omega
      have he : h-j = (h-(j+1))+1 := by omega
      simp only [hle, hs, ite_true]
      rw [he]
      exact pascal_difference n (h-(j+1))
    · by_cases he : j = h
      · subst h
        simp [choose_zero]
      · have hlt : h < j := by omega
        have hn : ¬ j <= h := by omega
        have hns : ¬ j+1 <= h := by omega
        simp [hn, hns]

theorem consecutive_binomial_diagonal (n j : Nat) :
    diffIter j (fun x => (choose x j : Int)) n = 1 := by
  simp [iterated_binomial_difference, choose_zero]

theorem consecutive_binomial_below {n j h : Nat} (hh : h < j) :
    diffIter j (fun x => (choose x h : Int)) n = 0 := by
  simp [iterated_binomial_difference, Nat.not_le.mpr hh]

theorem rearrangement_swap {q r m n : Int} (hq : q < r) (hm : m < n) :
    q*n+r*m < q*m+r*n := by
  have hpos : 0 < (r-q)*(n-m) := Int.mul_pos (by omega) (by omega)
  have heq : q*m+r*n-(q*n+r*m) = (r-q)*(n-m) := by grind
  omega

theorem rearrangement_dyadic_gap {q r m n : Int} (hq : q < r) (hm : m < n) :
    2 <= (q*(2*m)+r*(2*n))-(q*(2*n)+r*(2*m)) := by
  have hpos := rearrangement_swap hq hm
  have heq : (q*(2*m)+r*(2*n))-(q*(2*n)+r*(2*m)) =
      2 * (q*m+r*n-(q*n+r*m)) := by grind
  omega

theorem sum_even (xs : List Int) (h : ∀ x ∈ xs, x % 2 = 0) : xs.sum % 2 = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x % 2 = 0 := h x (by simp)
    have ht : ∀ y ∈ xs, y % 2 = 0 := by
      intro y hy
      exact h y (by simp [hy])
    have hs := ih ht
    simp only [List.sum_cons]
    omega

theorem unique_odd_nonzero (u : Int) (xs : List Int)
    (hu : u % 2 = 1) (h : ∀ x ∈ xs, x % 2 = 0) : u + xs.sum ≠ 0 := by
  have hs := sum_even xs h
  omega

theorem higher_two_power_even {h k : Nat} (hh : h < k) : 2^(k-h) % 2 = 0 := by
  have hp : k-h = (k-h-1)+1 := by omega
  rw [hp, Nat.pow_succ, Nat.mul_mod]
  simp

theorem odd_product {x y : Int} (hx : x % 2 = 1) (hy : y % 2 = 1) :
    (x*y) % 2 = 1 := by
  rw [Int.mul_emod, hx, hy]
  decide

def oddDoubleFact : Nat → Int
  | 0 => 1
  | n+1 => (2*(n:Int)+1) * oddDoubleFact n

theorem oddDoubleFact_odd (n : Nat) : oddDoubleFact n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [oddDoubleFact]
    apply odd_product _ ih
    omega

theorem odd_power {u : Int} (hu : u % 2 = 1) (q : Nat) : (u^q) % 2 = 1 := by
  induction q with
  | zero => simp
  | succ q ih => rw [Int.pow_succ]; exact odd_product ih hu

theorem monic_even_expectation_nonzero {u : Int} (hu : u % 2 = 1) (q : Nat)
    (lower : List Int) (hl : ∀ x ∈ lower, x % 2 = 0) :
    oddDoubleFact q * u^q + lower.sum ≠ 0 := by
  exact unique_odd_nonzero _ _ (odd_product (oddDoubleFact_odd q) (odd_power hu q)) hl

theorem minimum_membership_odd_groups (k n h : Nat) (hn : n <= k+2) (ha : h+1 <= n) : h <= k+1 := by omega

theorem reflected_component_budget (k n m : Nat) (hn : n <= 2*k+3) (hm : k+2 <= m) :
    ¬ 2*m <= n := by omega

theorem common_narrow_quadrature_obstruction (k : Nat) (hk : 2 <= k) : k+3 <= 2*k+1 := by omega

def rowEnd : Nat → List Nat → Nat
  | r, [] => r
  | r, m :: ms => rowEnd (r + (if r % 2 = 1 ∧ m % 2 = 1 then 1 else 0) + m) ms

def oddCount : List Nat → Nat
  | [] => 0
  | m :: ms => m % 2 + oddCount ms

theorem rowEnd_formula (r : Nat) (ms : List Nat) :
    rowEnd r ms = r + ms.sum + (if oddCount ms = 0 then 0 else oddCount ms - 1 + r % 2) := by
  induction ms generalizing r with
  | nil => simp [rowEnd, oddCount]
  | cons m ms ih =>
    rw [rowEnd, ih]
    simp only [List.sum_cons, oddCount]
    have hr : r % 2 = 0 ∨ r % 2 = 1 := by omega
    have hm : m % 2 = 0 ∨ m % 2 = 1 := by omega
    rcases hr with hr|hr <;> rcases hm with hm|hm <;>
      by_cases ho : oddCount ms = 0 <;> simp [hr, hm, ho] <;> omega

theorem rowEnd_from_zero (ms : List Nat) :
    rowEnd 0 ms = ms.sum + (oddCount ms - 1) := by
  rw [rowEnd_formula]
  by_cases h : oddCount ms = 0 <;> simp [h]

theorem parity_budget (n o : Nat) (hn : 1 <= n) (ho : 1 <= o) :
    n + (o-1) - 1 = n+o-2 := by omega

theorem near_minimal_odd_groups (k n o : Nat) (hn : n = k+3)
    (hmax : 2*k+2 <= n+o-2) : k+1 <= o := by omega

theorem width_budget_equivalence (n b h : Nat) :
    2*h <= n + min b n ↔ max h (2*h-b) <= n := by omega

theorem even_moment_column_scale {l h : Nat} (hl : l <= 2*h) : l/2 <= h := by omega

theorem even_row_odd_column_vanish {l h : Nat} (hl : l <= 2*h) (ho : l%2=1) :
    l/2 < h := by omega

theorem odd_row_column_scale {l h : Nat} (hl : l <= 2*h+1) : l/2 <= h := by omega

#print axioms choose_zero
#print axioms pascal_difference
#print axioms iterated_binomial_difference
#print axioms consecutive_binomial_diagonal
#print axioms consecutive_binomial_below
#print axioms rearrangement_swap
#print axioms rearrangement_dyadic_gap
#print axioms sum_even
#print axioms unique_odd_nonzero
#print axioms higher_two_power_even
#print axioms odd_product
#print axioms oddDoubleFact_odd
#print axioms odd_power
#print axioms monic_even_expectation_nonzero
#print axioms minimum_membership_odd_groups
#print axioms reflected_component_budget
#print axioms common_narrow_quadrature_obstruction
#print axioms rowEnd_formula
#print axioms rowEnd_from_zero
#print axioms parity_budget
#print axioms near_minimal_odd_groups
#print axioms width_budget_equivalence
#print axioms even_moment_column_scale
#print axioms even_row_odd_column_vanish
#print axioms odd_row_column_scale
end DyadicMomentRank30
