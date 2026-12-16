import Std

set_option warningAsError true

namespace FourHitDeficit145

def capacity (xs : List (Int × Int)) : Int := (xs.map Prod.fst).sum
def chosen (xs : List (Int × Int)) : Int := (xs.map Prod.snd).sum
def cost (x : Int × Int) : Int := x.1 - x.2
def costs (xs : List (Int × Int)) : Int := (xs.map cost).sum

-- Exactly one entry for each possible modulus, with second component 0
-- for an unused modulus. This algebra makes the finite deficit pruning exact.
theorem total_cost (xs : List (Int × Int)) : costs xs = capacity xs - chosen xs := by
  induction xs with
  | nil => simp [costs, capacity, chosen]
  | cons x xs ih =>
    simp [costs, capacity, chosen, cost] at ih ⊢
    omega

theorem costs_nonneg (xs : List (Int × Int)) (h : ∀ x ∈ xs, 0 ≤ cost x) :
    0 ≤ costs xs := by
  induction xs with
  | nil => simp [costs]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ cost y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp [costs] at hi ⊢
    omega

theorem individual_cost (xs : List (Int × Int)) (h : ∀ x ∈ xs, 0 ≤ cost x)
    (x : Int × Int) (hx : x ∈ xs) : cost x ≤ costs xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ z ∈ ys, 0 ≤ cost z := by
      intro z hz
      exact h z (by simp [hz])
    have hn := costs_nonneg ys ht
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · simp [costs] at hn ⊢
      omega
    · have htail := ih ht hx
      simp [costs] at htail ⊢
      omega

theorem row_budget (xs : List (Int × Int)) (h : ∀ x ∈ xs, 0 ≤ cost x)
    (x : Int × Int) (hx : x ∈ xs) : x.1 - x.2 ≤ capacity xs - chosen xs := by
  rw [← total_cost xs]
  exact individual_cost xs h x hx

theorem mandatory_modulus (xs : List (Int × Int)) (h : ∀ x ∈ xs, 0 ≤ cost x)
    (x : Int × Int) (hx : x ∈ xs) (hm : capacity xs - chosen xs < x.1) : x.2 ≠ 0 := by
  intro hz
  have hb := row_budget xs h x hx
  omega

theorem partial_budget (used rest : List (Int × Int))
    (h : ∀ x ∈ rest, 0 ≤ cost x) :
    costs used ≤ capacity (used ++ rest) - chosen (used ++ rest) := by
  rw [← total_cost (used ++ rest)]
  have hn := costs_nonneg rest h
  simp [costs] at hn ⊢
  omega

-- The rational analytic tail inequality, multiplied by 600000*n^2.
theorem tail394 (n : Nat) (hn : 394 ≤ n) :
    7002 * n * n > 2164943 * n + 232200000 := by
  have h1 := Nat.mul_le_mul_right n hn
  have h2 : 7002 * (394 * n) ≤ 7002 * (n * n) := Nat.mul_le_mul_left 7002 h1
  have h3 : 593845 * n ≥ 593845 * 394 := Nat.mul_le_mul_left 593845 hn
  simp only [← Nat.mul_assoc] at h2
  omega

theorem continuum_ratio : (100000 : Nat)*10000 > 98833*10118 := by decide

#print axioms total_cost
#print axioms individual_cost
#print axioms mandatory_modulus
#print axioms partial_budget
#print axioms tail394
#print axioms continuum_ratio
end FourHitDeficit145
