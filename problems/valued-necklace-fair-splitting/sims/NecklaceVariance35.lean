import Lean

namespace NecklaceVariance35

def expectation (xs : List (Rat × Rat)) (f : Rat → Rat) : Rat :=
  (xs.map (fun p => p.1 * f p.2)).foldl (· + ·) 0

-- Use a recursive sum for the actual induction.
def E : List (Rat × Rat) → (Rat → Rat) → Rat
  | [], _ => 0
  | (p,x)::xs, f => p*f x + E xs f

theorem square_le_self (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) : x^2 ≤ x := by
  have h := Rat.mul_le_mul_of_nonneg_left h1 h0
  grind

theorem second_le_first (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.2 ≤ 1) :
    E xs (fun x => x^2) ≤ E xs id := by
  induction xs with
  | nil => simp [E]
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    obtain ⟨hp,h0,h1⟩ := h (p,x) (by simp)
    have hx := square_le_self x h0 h1
    have hh := Rat.mul_le_mul_of_nonneg_left hx hp
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [E, id_eq]
    grind

theorem variance_identity (xs : List (Rat × Rat)) (mu : Rat) :
    E xs (fun x => (x-mu)^2) = E xs (fun x => x^2) - 2*mu*E xs id + mu^2*E xs (fun _ => 1) := by
  induction xs with
  | nil => simp [E]; grind
  | cons a xs ih =>
    rcases a with ⟨p,x⟩
    simp only [E, id_eq] at ih ⊢
    grind

theorem mean_quarter (mu : Rat) : mu-mu^2 ≤ 1/4 := by
  have h := Rat.mul_nonneg (show 0 ≤ max (mu-1/2) (1/2-mu) by
    simp only [Rat.max_def]; split <;> grind) (show 0 ≤ max (mu-1/2) (1/2-mu) by
    simp only [Rat.max_def]; split <;> grind)
  simp only [Rat.max_def] at h
  split at h <;> grind

theorem variance_quarter (xs : List (Rat × Rat)) (mu : Rat)
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.2 ≤ 1)
    (hprob : E xs (fun _ => 1) = 1) (hmean : E xs id = mu) :
    E xs (fun x => (x-mu)^2) ≤ 1/4 := by
  have hv := variance_identity xs mu
  have hh := second_le_first xs h
  have hm := mean_quarter mu
  rw [hprob, hmean] at hv
  grind

-- Rank budget with at most d/8 protected valuation rows.
theorem free_dimension (d frozenRank f freeDim : Nat)
    (h : d ≤ frozenRank+f+freeDim) (hr : 2*frozenRank < d) (hf : 8*f ≤ d) :
    8*freeDim > 3*d := by omega

-- E squared displacement <= n/4, time T=3, free dimension >3d/8.
theorem energy_failure (d n prob : Rat) (hd : 0 < d)
    (hn : n ≤ 3*d) (h : 9*d*prob ≤ 2*n) : prob ≤ 2/3 := by
  by_cases hp : prob ≤ 2/3
  · exact hp
  · have hh := Rat.mul_lt_mul_of_pos_left (show 2/3 < prob by grind) (show 0 < 9*d by grind)
    grind

theorem protected_failure (d mean prob : Rat) (hd : 0 < d)
    (hm : 32*mean ≤ d) (h : d*prob ≤ 8*mean) : prob ≤ 1/4 := by
  by_cases hp : prob ≤ 1/4
  · exact hp
  · have hh := Rat.mul_lt_mul_of_pos_left (show 1/4 < prob by grind) hd
    grind

theorem success_probability (p q : Rat) (hp : p ≤ 2/3) (hq : q ≤ 1/4) :
    1-p-q ≥ 1/12 := by grind

-- Bounds for sqrt(18), 1/sqrt(2), sqrt(log 64) (using log 2 < 7/10).
theorem rational_roots : (18:Rat) < (17/4)^2 ∧ (1/2:Rat) < (71/100)^2 ∧
    (42/10:Rat) < (41/20)^2 := by grind

theorem exp_seven_tenths_lower : (1:Rat) + 7/10 + (7/10)^2/2 + (7/10)^3/6 > 2 := by grind

theorem series_constant : (2:Rat)*(17/4)*(41/20)*(100/29+(71/100)/(12*(29/100)^2)) < 73 := by grind

#print axioms second_le_first
#print axioms variance_identity
#print axioms variance_quarter
#print axioms free_dimension
#print axioms energy_failure
#print axioms protected_failure
#print axioms success_probability
#print axioms rational_roots
#print axioms exp_seven_tenths_lower
#print axioms series_constant
end NecklaceVariance35
