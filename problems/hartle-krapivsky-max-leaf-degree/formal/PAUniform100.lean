import Std
namespace PAUniform100

theorem jump_drift (a w l s : Rat) (_ha : a + 1 ≠ 0) (_hs : s ≠ 0) :
    (w / s) * (a / (a + 1)) - (a*l)/s =
      -(a / s) * (l - w/(a+1)) := by
  grind

theorem square_telescope (q p : Rat) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hp0 : 0 ≤ p) :
    q * (p*p) ≤ p*p - ((1-q)*p)*((1-q)*p) := by
  have hn : 0 ≤ q*(1-q) := Rat.mul_nonneg hq0 (by grind)
  have hp : 0 ≤ p*p := Rat.mul_nonneg hp0 hp0
  have hh : 0 ≤ (q*(1-q))*(p*p) := Rat.mul_nonneg hn hp
  grind

def decayProduct : List Rat → Rat
  | [] => 1
  | q :: qs => (1-q) * decayProduct qs

def varianceBudget : List Rat → Rat
  | [] => 0
  | q :: qs => q * (decayProduct qs * decayProduct qs) + varianceBudget qs

def Admissible (qs : List Rat) := ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1

theorem decay_nonneg (qs : List Rat) (h : Admissible qs) : 0 ≤ decayProduct qs := by
  induction qs with
  | nil => decide
  | cons q qs ih =>
    have hq : 0 ≤ q ∧ q ≤ 1 := h q (by simp)
    have ht : Admissible qs := by
      intro z hz
      exact h z (by simp [hz])
    have hp := ih ht
    simp only [decayProduct]
    exact Rat.mul_nonneg (by grind) hp

theorem budget_bound (qs : List Rat) (h : Admissible qs) :
    varianceBudget qs ≤ 1 - decayProduct qs * decayProduct qs := by
  induction qs with
  | nil => simp [varianceBudget, decayProduct] <;> grind
  | cons q qs ih =>
    have hq : 0 ≤ q ∧ q ≤ 1 := h q (by simp)
    have ht : Admissible qs := by
      intro z hz
      exact h z (by simp [hz])
    have hb := ih ht
    have hp := decay_nonneg qs ht
    have hs := square_telescope q (decayProduct qs) hq.1 hq.2 hp
    simp only [varianceBudget, decayProduct]
    grind

theorem variance_bound (qs : List Rat) (h : Admissible qs) :
    varianceBudget qs ≤ 1 := by
  have hb := budget_bound qs h
  have hp := decay_nonneg qs h
  have hh := Rat.mul_nonneg hp hp
  grind


def weightedDecayProduct (qs : List (Rat × Rat)) : Rat :=
  decayProduct (qs.map Prod.fst)

def weightedBudget : List (Rat × Rat) → Rat
  | [] => 0
  | (q,w) :: qs =>
    q * w * (weightedDecayProduct qs * weightedDecayProduct qs) +
      weightedBudget qs

def WeightAdmissible (qs : List (Rat × Rat)) (W : Rat) :=
  ∀ p ∈ qs, 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ W

theorem weighted_budget (qs : List (Rat × Rat)) (W : Rat)
    (hW : 0 ≤ W) (h : WeightAdmissible qs W) :
    weightedBudget qs ≤ W * (1 - weightedDecayProduct qs * weightedDecayProduct qs) := by
  induction qs with
  | nil => simp [weightedBudget, weightedDecayProduct, decayProduct] <;> grind
  | cons p qs ih =>
    rcases p with ⟨q,w⟩
    have hq : 0 ≤ q ∧ q ≤ 1 ∧ 0 ≤ w ∧ w ≤ W := h (q,w) (by simp)
    have ht : WeightAdmissible qs W := by
      intro z hz
      exact h z (by simp [hz])
    have hm : Admissible (qs.map Prod.fst) := by
      intro z hz
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
      exact ⟨(ht x hx).1,(ht x hx).2.1⟩
    have hp : 0 ≤ weightedDecayProduct qs := decay_nonneg _ hm
    have hs := square_telescope q (weightedDecayProduct qs) hq.1 hq.2.1 hp
    have hb := ih ht
    have hsW := Rat.mul_le_mul_of_nonneg_left hs hW
    have hqw := Rat.mul_le_mul_of_nonneg_left hq.2.2.2 hq.1
    have hpp := Rat.mul_nonneg hp hp
    have hqwp := Rat.mul_le_mul_of_nonneg_right hqw hpp
    simp only [weightedBudget, weightedDecayProduct, List.map_cons, decayProduct]
    unfold weightedDecayProduct at hsW hb hqwp
    grind

theorem weighted_variance_bound (qs : List (Rat × Rat)) (W : Rat)
    (hW : 0 ≤ W) (h : WeightAdmissible qs W) :
    weightedBudget qs ≤ W := by
  have hb := weighted_budget qs W hW h
  have hm : Admissible (qs.map Prod.fst) := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    exact ⟨(h x hx).1,(h x hx).2.1⟩
  have hp := decay_nonneg _ hm
  have hpp := Rat.mul_nonneg hp hp
  have hn := Rat.mul_nonneg hW hpp
  unfold weightedDecayProduct at hb
  grind

end PAUniform100
#print axioms PAUniform100.jump_drift
#print axioms PAUniform100.square_telescope
#print axioms PAUniform100.decay_nonneg
#print axioms PAUniform100.budget_bound
#print axioms PAUniform100.variance_bound

#print axioms PAUniform100.weighted_budget
#print axioms PAUniform100.weighted_variance_bound
