import Std

namespace FlowTradeoff93

/-- Integer-scale local capacity or demand payoff bound. -/
theorem capped_payoff (a b v d : Int) (ha : 0 ≤ a) (hab : a ≤ b) :
    a * (v-d) ≤ b * max 0 (v-d) := by
  by_cases h : 0 ≤ v-d
  · rw [Int.max_eq_right h]
    exact Int.mul_le_mul_of_nonneg_right hab h
  · rw [Int.max_eq_left (by omega : v-d ≤ 0), Int.mul_zero]
    exact Int.mul_nonpos_of_nonneg_of_nonpos ha (by omega)

/-- A finite collection of independently capped signed payoffs. -/
def actualPayoff : List (Int × Int × Int) → Int
  | [] => 0
  | (a,_,c)::xs => a*c + actualPayoff xs

def upperPayoff : List (Int × Int × Int) → Int
  | [] => 0
  | (_,b,c)::xs => b*max 0 c + upperPayoff xs

theorem total_capped_payoff (xs : List (Int × Int × Int))
    (h : ∀ q ∈ xs, 0 ≤ q.1 ∧ q.1 ≤ q.2.1) :
    actualPayoff xs ≤ upperPayoff xs := by
  induction xs with
  | nil => simp [actualPayoff, upperPayoff]
  | cons q qs ih =>
    rcases q with ⟨a,b,c⟩
    have hh := h (a,b,c) (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    have hp := capped_payoff a b c 0 hh.1 hh.2
    simp only [Int.sub_zero] at hp
    simp only [actualPayoff, upperPayoff]; omega

/-- The aggregate weak-duality bridge: delivered metric cost is bounded
    by routed metric cost, and the two independently capped excess payoffs. -/
theorem benefit_bound (dv dd ld lw dp cp : Int)
    (hpath : dd ≤ ld) (hd : dv-dd ≤ dp) (hc : ld-lw ≤ cp) :
    dv-lw ≤ dp+cp := by omega

/-- Scaled convexity of the positive part under reversal averaging. -/
theorem symmetric_penalty (a b w : Int) :
    max 0 (a+b-2*w) ≤ max 0 (a-w)+max 0 (b-w) := by omega

/-- The integer-scaled product-retention calculation. Each pair is
    (number of possible outcomes, number of retained outcomes). -/
def outcomes : List (Int × Int) → Int
  | [] => 1
  | (t,_)::xs => t*outcomes xs

def retained : List (Int × Int) → Int
  | [] => 1
  | (_,g)::xs => g*retained xs

def unionBudget : List (Int × Int) → Int
  | [] => 0
  | (t,g)::xs => (t-g)*outcomes xs + t*unionBudget xs

def Valid (xs : List (Int × Int)) : Prop :=
  ∀ q ∈ xs, 0 ≤ q.2 ∧ q.2 ≤ q.1

theorem outcomes_nonneg (xs : List (Int × Int)) (h : Valid xs) :
    0 ≤ outcomes xs := by
  induction xs with
  | nil => simp [outcomes]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    have hh := h (t,g) (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    exact Int.mul_nonneg (by omega) ht

theorem retained_nonneg (xs : List (Int × Int)) (h : Valid xs) :
    0 ≤ retained xs := by
  induction xs with
  | nil => simp [retained]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    have hh := h (t,g) (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    exact Int.mul_nonneg hh.1 ht

theorem retained_le_outcomes (xs : List (Int × Int)) (h : Valid xs) :
    retained xs ≤ outcomes xs := by
  induction xs with
  | nil => simp [retained, outcomes]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    have hh := h (t,g) (by simp)
    have hv : Valid qs := fun z hz => h z (by simp [hz])
    have ht := ih hv
    have ho := outcomes_nonneg qs hv
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_left ht hh.1)
      (Int.mul_le_mul_of_nonneg_right hh.2 ho)

theorem budget_nonneg (xs : List (Int × Int)) (h : Valid xs) :
    0 ≤ unionBudget xs := by
  induction xs with
  | nil => simp [unionBudget]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    have hh := h (t,g) (by simp)
    have hv : Valid qs := fun z hz => h z (by simp [hz])
    have ht := ih hv
    have ho := outcomes_nonneg qs hv
    have h1 := Int.mul_nonneg (by omega : 0 ≤ t-g) ho
    have h2 := Int.mul_nonneg (by omega : 0 ≤ t) ht
    simp only [unionBudget]; omega

/-- Exact product-union bound, with independent integer denominators.
    Divide by the total number of outcomes to obtain
    1 - product p_i <= sum (1-p_i), for positive denominators. -/
theorem product_loss_le_union (xs : List (Int × Int)) (h : Valid xs) :
    outcomes xs-retained xs ≤ unionBudget xs := by
  induction xs with
  | nil => simp [outcomes, retained, unionBudget]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    have hh := h (t,g) (by simp)
    have hv : Valid qs := fun z hz => h z (by simp [hz])
    have ht := ih hv
    have hb := budget_nonneg qs hv
    have h1 := Int.mul_le_mul_of_nonneg_left ht hh.1
    have h2 := Int.mul_le_mul_of_nonneg_right hh.2 hb
    change g * (outcomes qs - retained qs) ≤ g * unionBudget qs at h1
    change g * unionBudget qs ≤ t * unionBudget qs at h2
    simp only [outcomes, retained, unionBudget]
    rw [Int.mul_sub] at h1
    rw [Int.sub_mul]
    omega

theorem retained_append (xs ys : List (Int × Int)) :
    retained (xs++ys) = retained xs * retained ys := by
  induction xs with
  | nil => simp [retained]
  | cons q qs ih =>
    rcases q with ⟨t,g⟩
    simp only [List.cons_append, retained, ih, Int.mul_assoc]

/-- Path retention is bounded by the chosen edge's success fraction times
    the possible outcomes on all other edges. -/
theorem selected_edge_bound (pre post : List (Int × Int)) (t g : Int)
    (hpre : Valid pre) (hpost : Valid post) (hg : 0 ≤ g) :
    retained (pre++(t,g)::post) ≤ outcomes pre * g * outcomes post := by
  rw [retained_append]
  simp only [retained]
  have h1 := retained_le_outcomes pre hpre
  have h2 := retained_le_outcomes post hpost
  have hg1 := Int.mul_nonneg hg (retained_nonneg post hpost)
  have hp := outcomes_nonneg pre hpre
  calc
    retained pre * (g * retained post) ≤ outcomes pre * (g * retained post) :=
      Int.mul_le_mul_of_nonneg_right h1 hg1
    _ ≤ outcomes pre * (g * outcomes post) :=
      Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_left h2 hg) hp
    _ = outcomes pre * g * outcomes post := (Int.mul_assoc _ _ _).symm

#print axioms capped_payoff
#print axioms total_capped_payoff
#print axioms benefit_bound
#print axioms symmetric_penalty
#print axioms outcomes_nonneg
#print axioms retained_nonneg
#print axioms retained_le_outcomes
#print axioms budget_nonneg
#print axioms product_loss_le_union
#print axioms retained_append
#print axioms selected_edge_bound
end FlowTradeoff93
