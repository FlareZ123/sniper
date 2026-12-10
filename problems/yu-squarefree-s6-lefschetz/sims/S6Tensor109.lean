import Std

/-! Agent 109: exact arithmetic and coefficient core of S6 stabilization,
    Jordan-center characterization, and additive support-block budgets.
    The graded module and algebra bridges are proved in the manuscript. -/
namespace S6Tensor109

def alt : Nat → Int
  | 0 => 1
  | r+1 => -alt r

def telCoeff (i r : Nat) : Int :=
  (if r < i then alt r else 0) +
  (if 0 < r ∧ r ≤ i then alt (r-1) else 0)

/-- Coefficients of (u+v) times the alternating homogeneous sum. -/
theorem telescope_coeff (i r : Nat) (hi : 0 < i) :
    telCoeff i r = (if r = 0 then 1 else if r = i then alt (i-1) else 0) := by
  by_cases h0 : r = 0
  · subst r
    simp [telCoeff, alt, hi]
  · by_cases he : r = i
    · subst r
      simp [telCoeff, hi, h0]
    · by_cases hl : r < i
      · have hp : 0 < r := by omega
        have hle : r ≤ i := by omega
        simp [telCoeff, h0, he, hl, hp, hle]
        cases r with
        | zero => omega
        | succ r => simp [alt]; omega
      · have hn : ¬ r ≤ i := by omega
        simp [telCoeff, h0, he, hl, hn]

/-- Adjoining i-1 fresh square-zero variables preserves the support
    deficit and maps the required top exponent exactly to i=1. -/
theorem stabilization_budget (k i j s : Nat) (hi : 0 < i) :
    2*(k+i-1)+1+j = (2*k+i+j)+(i-1) ∧
    2*(k+i-1)+1+2*j-(s+i-1) = 2*k+i+2*j-s := by omega

/-- One homogeneous Jordan string is safe for every relevant degree and
    exponent precisely when its endpoint sum meets the center bound. -/
theorem center_criterion (d b L j : Nat) (hdb : d ≤ b) :
    (∀ k i : Nat, d ≤ k → k ≤ b → 0 < i → 2*k+i+j ≤ L → k+i ≤ b)
      ↔ L ≤ d+b+j := by
  constructor
  · intro h
    by_cases hn : L ≤ d+b+j
    · exact hn
    · have hb := h d (b-d+1) (by omega) hdb (by omega) (by omega)
      omega
  · intro h k i hd hb hi ht
    omega

/-- Endpoint shifts on tensor strings preserve the sum of centers. -/
theorem tensor_center (d b e f r : Nat)
    (hd : d ≤ b) (he : e ≤ f) (hr : 2*r ≤ (b-d)+(f-e)) :
    (d+e+r)+(b+f-r) = (d+b)+(e+f) := by omega

/-- Tensoring certified components adds the center budgets. -/
theorem add_center_bounds (d b e f L1 L2 j1 j2 : Nat)
    (h1 : L1 ≤ d+b+j1) (h2 : L2 ≤ e+f+j2) :
    L1+L2 ≤ (d+b)+(e+f)+(j1+j2) := by omega

/-- Largest-power D5 test: degree of the input after absorbing all
    but the largest powered factor, using an integer formulation. -/
theorem dominant_budget (k i M m n : Int)
    (hm : 1 ≤ m) (_hM : m ≤ M)
    (hn : 2*k+i+M+(M-m+1) ≤ n) :
    2*(k+M-m)+i ≤ n ∧ 2*(k+M-m)+i+m+1 ≤ n := by omega

/-- Exact private-peeling budget with additive support-component cost. -/
theorem grouped_private_budget (k j i s delta r p ell cost : Int)
    (hs : s = 2*(k+j)+i-delta)
    (he : ell = k+j-r-2*p)
    (hc : delta ≤ 2*r+2*p-cost) :
    2*ell+i+2*p+cost ≤ s := by omega

theorem disjoint_private_budget (delta r p cost : Int)
    (hp : delta-r ≤ p) (hc : cost ≤ p) (hr : 0 ≤ r) :
    delta ≤ 2*r+2*p-cost := by omega

/-- A single squared block is enough when the outside deficit is one
    more than twice the maximal outside degree. -/
theorem odd_deficit_budget (delta r p : Int)
    (h : delta = 2*r+1) : delta ≤ 2*r+2*p-(2*p-1) := by omega

/-- Low-degree private obstruction at minimal support. -/
theorem minimal_low_degree (k j r p ell : Int)
    (hr : 2*r < j) (hk : 2*k ≤ j) (hp : j-r ≤ p)
    (he : ell = k+j-r-2*p) : ell < 0 := by omega

#print axioms telescope_coeff
#print axioms stabilization_budget
#print axioms center_criterion
#print axioms tensor_center
#print axioms add_center_bounds
#print axioms dominant_budget
#print axioms grouped_private_budget
#print axioms disjoint_private_budget
#print axioms odd_deficit_budget
#print axioms minimal_low_degree
end S6Tensor109
