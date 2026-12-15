import Std

namespace HubCapture71

/-- The probability-free literal 2-domination predicate, with distinct witnesses. -/
def TwoNbr {V : Type} (adj : V → V → Prop) (D : V → Prop) (v : V) : Prop :=
  ∃ x y, x ≠ y ∧ adj v x ∧ adj v y ∧ D x ∧ D y

/-- 2-domination is monotone in the selected set. -/
theorem twoNbr_mono {V : Type} {adj : V → V → Prop} {A B : V → Prop}
    {v : V} (hab : ∀ w, A w → B w) (h : TwoNbr adj A v) : TwoNbr adj B v := by
  obtain ⟨x, y, hxy, hvx, hvy, hx, hy⟩ := h
  exact ⟨x, y, hxy, hvx, hvy, hab x hx, hab y hy⟩

/-- Force D0, sample Seed, and repair only deficient high vertices. -/
def Final {V : Type} (adj : V → V → Prop) (Low D0 Seed : V → Prop) (v : V) : Prop :=
  D0 v ∨ Seed v ∨ (¬Low v ∧ ¬TwoNbr adj (fun w => D0 w ∨ Seed w) v)

/-- Exact domination bridge: every omitted low vertex is captured by D0;
    every other omitted vertex has two distinct neighbors in the initial set. -/
theorem capture_alteration {V : Type} (adj : V → V → Prop) (Low D0 Seed : V → Prop)
    (hcap : ∀ v, Low v → ¬D0 v → TwoNbr adj D0 v) :
    ∀ v, ¬Final adj Low D0 Seed v → TwoNbr adj (Final adj Low D0 Seed) v := by
  classical
  intro v hv
  have hD0 : ¬D0 v := fun h => hv (Or.inl h)
  by_cases hl : Low v
  · exact twoNbr_mono (fun _ hw => Or.inl hw) (hcap v hl hD0)
  · have hb : TwoNbr adj (fun w => D0 w ∨ Seed w) v := by
      by_cases hh : TwoNbr adj (fun w => D0 w ∨ Seed w) v
      · exact hh
      · exact False.elim (hv (Or.inr (Or.inr ⟨hl, hh⟩)))
    exact twoNbr_mono (fun _ hw => hw.elim Or.inl (fun hs => Or.inr (Or.inl hs))) hb

/-- The count inequality in the forced-residual max-cut construction. -/
theorem residual_cut_count (s d f k : Nat) (hs : 3 ≤ d + 2*s)
    (hf : f ≤ d) (hk : d - f ≤ 2*k) : 2 ≤ s + f + k := by omega

/-- Quartile-nine counting: high vertices and low-histogram deficit. -/
theorem high_count (m l h : Nat) (hl : l ≤ 4*m) (hq : l+h ≤ 4*(l+3*m)) :
    h + 3*(4*m-l) ≤ 24*m := by omega

/-- For p=6/25, f_d=t^d(t+dp)=fnum(d)/25^(d+1). -/
def fnum (d : Nat) : Nat := 19^d * (19+6*d)

/-- Exact consecutive decrement in the original high-degree repair envelope. -/
theorem repair_diff_scaled (d : Nat) :
    25 * fnum d = fnum (d+1) + 36*d*19^d := by
  unfold fnum
  rw [Nat.pow_succ]
  calc
    25 * (19^d * (19+6*d)) = 19^d * (25*(19+6*d)) := by ac_rfl
    _ = 19^d * (19*(19+6*(d+1)) + 36*d) := by
      congr 1
      omega
    _ = 19^d * 19 * (19+6*(d+1)) + 36*d*19^d := by
      rw [Nat.mul_add]
      ac_rfl

/-- The exact maximum of k*(19/25)^k is attained at k=4.
    Integer cross multiplication avoids floating-point and real-number axioms. -/
theorem decrement_kernel_max (k : Nat) : k * 19^k * 25^4 ≤ 4 * 19^4 * 25^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    by_cases hk : k < 4
    · have hcases : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
      rcases hcases with h | h | h | h <;> subst k <;> decide
    · have hm : (k+1)*19 ≤ k*25 := by omega
      calc
        (k+1)*19^(k+1)*25^4 = ((k+1)*19)*(19^k*25^4) := by rw [Nat.pow_succ]; ac_rfl
        _ ≤ (k*25)*(19^k*25^4) := Nat.mul_le_mul_right _ hm
        _ = (k*19^k*25^4)*25 := by ac_rfl
        _ ≤ (4*19^4*25^k)*25 := Nat.mul_le_mul_right _ ih
        _ = 4*19^4*25^(k+1) := by rw [Nat.pow_succ 25 k]; ac_rfl

/-- Common denominator 25^31; 24p plus the 24 degree bins 7,...,30. -/
def den : Nat := 25^31

def baseNum : Nat := 24*6*25^30 + ((List.range 24).map (fun i => fnum (i+7)*25^(23-i))).sum

def lambdaNum : Nat := 18766224*25^25

def hubNum : Nat := 19*25^30

theorem exact_base_bound : 2500*baseNum < 19263*den := by decide

theorem exact_lambda : 18766224 = 4*36*19^4 := by decide

/-- The graph-facing sufficient budget with exact arithmetic, after multiplying
    the expected-cost inequality by the positive common denominator. -/
theorem scalar_budget (m b d c : Nat) (hm : 0 < m)
    (hb : 2500*b < 19263*d) (hc : 2500*c ≤ 3237*(d*m)) :
    b*m+c < 9*(d*m) := by
  have hh := Nat.mul_lt_mul_of_pos_right hb hm
  rw [Nat.mul_assoc, Nat.mul_assoc] at hh
  omega

theorem hub_budget (m s b c : Nat) (hm : 0 < m)
    (hc : 2500*(hubNum*s+den*b+lambdaNum*c) ≤ 3237*(den*m)) :
    baseNum*m + (hubNum*s+den*b+lambdaNum*c) < 9*(den*m) :=
  scalar_budget m baseNum den _ hm exact_base_bound hc

/-- Two simple unbounded all-order corollaries in the normalized budget. -/
theorem small_hub (m s c : Nat) (hm : 0 < m) (hs : 2*s ≤ m) (hc : c ≤ 10*m) :
    baseNum*m + hubNum*s + lambdaNum*c < 9*(den*m) := by
  have h : 2500*(hubNum*s+den*0+lambdaNum*c) ≤ 3237*(den*m) := by
    unfold hubNum den lambdaNum
    omega
  have hb := hub_budget m s 0 c hm h
  simp at hb
  omega

theorem one_hub_class (m s c : Nat) (hm : 0 < m) (hs : s ≤ m) (hc : c ≤ 6*m) :
    baseNum*m + hubNum*s + lambdaNum*c < 9*(den*m) := by
  have h : 2500*(hubNum*s+den*0+lambdaNum*c) ≤ 3237*(den*m) := by
    unfold hubNum den lambdaNum
    omega
  have hb := hub_budget m s 0 c hm h
  simp at hb
  omega

theorem all_exposure_captured (m s : Nat) (hm : 0 < m) (hs : 10*s ≤ 17*m) :
    baseNum*m + hubNum*s < 9*(den*m) := by
  have h : 2500*(hubNum*s+den*0+lambdaNum*0) ≤ 3237*(den*m) := by
    unfold hubNum den lambdaNum
    omega
  have hb := hub_budget m s 0 0 hm h
  simpa using hb

#print axioms capture_alteration
#print axioms residual_cut_count
#print axioms high_count
#print axioms repair_diff_scaled
#print axioms decrement_kernel_max
#print axioms exact_base_bound
#print axioms exact_lambda
#print axioms scalar_budget
#print axioms hub_budget
#print axioms small_hub
#print axioms one_hub_class
#print axioms all_exposure_captured

end HubCapture71
