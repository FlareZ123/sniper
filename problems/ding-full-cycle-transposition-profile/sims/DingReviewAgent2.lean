import Std

/-! Core exact identities for the independent review of Ding's profile.
No imported representation-theory or analytic theorem is formalized here.
The row/column lists use integer sizes, constrained nonnegative explicitly.
`rowSq` and `colSq` are twice the corresponding binomial sums. -/
namespace DingReviewAgent2

def rowTerm (x : Int) : Int := x * (x - 1)
def colTerm (x : Int) : Int := x * (x + 1)
def sum (xs : List Int) : Int := xs.foldr (· + ·) 0
def rowSq (xs : List Int) : Int := sum (xs.map rowTerm)
def colSq (xs : List Int) : Int := sum (xs.map colTerm)

theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sum xs := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (by intro y hy; exact h y (by simp [hy]))
    simp [sum] at *
    omega

theorem row_add (a b : Int) : rowTerm (a+b) = rowTerm a + rowTerm b + 2*a*b := by
  simp [rowTerm]
  grind

theorem col_add (a b : Int) : colTerm (a+b) = colTerm a + colTerm b + 2*a*b := by
  simp [colTerm]
  grind

theorem row_sum_bound (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : rowSq xs ≤ rowTerm (sum xs) := by
  induction xs with
  | nil => simp [rowSq, sum, rowTerm]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have hs := sum_nonneg xs ht
    have hb := ih ht
    have hp : 0 ≤ 2*x*sum xs := Int.mul_nonneg (Int.mul_nonneg (by decide) hx) hs
    change rowTerm x + rowSq xs ≤ rowTerm (x + sum xs)
    rw [row_add]
    omega

theorem col_sum_bound (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : colSq xs ≤ colTerm (sum xs) := by
  induction xs with
  | nil => simp [colSq, sum, colTerm]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := by intro y hy; exact h y (by simp [hy])
    have hs := sum_nonneg xs ht
    have hb := ih ht
    have hp : 0 ≤ 2*x*sum xs := Int.mul_nonneg (Int.mul_nonneg (by decide) hx) hs
    change colTerm x + colSq xs ≤ colTerm (x + sum xs)
    rw [col_add]
    omega

theorem row_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ rowSq xs := by
  induction xs with
  | nil => simp [rowSq, sum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    have hp : 0 ≤ rowTerm x := by
      by_cases hz : x = 0
      · simp [rowTerm, hz]
      · exact Int.mul_nonneg hx (by omega)
    change 0 ≤ rowTerm x + rowSq xs
    omega

theorem col_lower (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 2*sum xs ≤ colSq xs := by
  induction xs with
  | nil => simp [colSq, sum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    have hp : 2*x ≤ colTerm x := by
      have hr : 0 ≤ rowTerm x := by
        by_cases hz : x = 0
        · simp [rowTerm, hz]
        · exact Int.mul_nonneg hx (by omega)
      have he : colTerm x = rowTerm x + 2*x := by simp [colTerm, rowTerm]; grind
      omega
    change 2*(x+sum xs) ≤ colTerm x + colSq xs
    omega

theorem content_bounds (n j : Int) (rows cols : List Int)
    (hr : ∀ x ∈ rows, 0 ≤ x) (hc : ∀ x ∈ cols, 0 ≤ x)
    (hsr : sum rows = j) (hsc : sum cols = j) :
    n*(n-1)-2*n*j ≤ rowTerm (n-j)+rowSq rows-colSq cols ∧
    rowTerm (n-j)+rowSq rows-colSq cols ≤ n*(n-1)-2*j*(n-j+1) := by
  have h1 := row_nonneg rows hr
  have h2 := row_sum_bound rows hr
  have h3 := col_sum_bound cols hc
  have h4 := col_lower cols hc
  rw [hsr] at h2
  rw [hsc] at h3 h4
  have e1 : n*(n-1)-2*n*j = rowTerm (n-j)-colTerm j := by simp [rowTerm,colTerm]; grind
  have e2 : n*(n-1)-2*j*(n-j+1) = rowTerm (n-j)+rowTerm j-2*j := by simp [rowTerm]; grind
  constructor <;> omega

theorem max_row_bound (xs : List Int) (L : Int) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ L) :
    rowSq xs ≤ (L-1)*sum xs := by
  induction xs with
  | nil => simp [rowSq,sum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    have hp := Int.mul_nonneg hx.1 (show 0 ≤ L-x by omega)
    have e1 : (L-1)*x-rowTerm x = x*(L-x) := by simp [rowTerm]; grind
    have e2 : (L-1)*(x+sum xs) = (L-1)*x+(L-1)*sum xs := by grind
    change rowTerm x + rowSq xs ≤ (L-1)*(x+sum xs)
    omega

-- The exceptional Charlier m-coordinate identity: coefficients after dividing
-- by the exponential factor; multiplication by (u^m/m)^a/a! gives the exact
-- formal series E*(1+(m-2)u^m+u^(2m)).
theorem exceptional_charlier (m a : Int) :
    (1-m*a)^2 = 1+(m-2)*m*a+m*m*a*(a-1) := by grind

theorem exceptional_nonnegative (m a : Int) (hm : 2 ≤ m) (ha : 0 ≤ a) :
    0 ≤ (m-2)*m*a ∧ 0 ≤ m*m*a*(a-1) := by
  constructor
  · exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) ha
  · by_cases hz : a = 0
    · simp [hz]
    · exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) ha) (by omega)

-- Fixed-tail degree-two cancellation is never simultaneous.
theorem degree_two_survives (x : Int) : x-1 ≠ 0 ∨ -x ≠ 0 := by omega

theorem crossover_identity (n : Int) :
    n*(n-5) = (n-1)*(n-4)-4 := by grind

#print axioms row_sum_bound
#print axioms col_sum_bound
#print axioms row_nonneg
#print axioms col_lower
#print axioms content_bounds
#print axioms max_row_bound
#print axioms exceptional_charlier
#print axioms exceptional_nonnegative
#print axioms degree_two_survives
#print axioms crossover_identity
end DingReviewAgent2
