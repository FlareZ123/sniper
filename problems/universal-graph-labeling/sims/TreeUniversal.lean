import Lean.Elab.Tactic.Omega

theorem three_type_gap (k q r a b c : Int)
    (hk : 0 < k) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hrk : r ≤ k)
    (ha : a = 0 ∨ a = 2 ∨ a = 5)
    (hb : b = 0 ∨ b = 2 ∨ b = 5)
    (hc : c = 0 ∨ c = 2 ∨ c = 5)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    (q = 0 ∧ k = r) ∨
    k ≤ 4 * (q * (c-a) - (k-r) * (b-a)) ∨
    4 * (q * (c-a) - (k-r) * (b-a)) ≤ -k := by
  have hq : q = 0 ∨ q = 1 := by omega
  have hr : r = 0 ∨ r = 1 := by omega
  rcases hq with hq | hq <;> rcases hr with hr | hr <;>
    subst q <;> subst r <;>
    rcases ha with ha | ha | ha <;>
    rcases hb with hb | hb | hb <;>
    rcases hc with hc | hc | hc <;>
    subst a <;> subst b <;> subst c <;> omega

#print axioms three_type_gap

set_option maxHeartbeats 3000000 in
theorem five_type_gap (k q r a b c : Int)
    (hk : 0 < k) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hrk : r ≤ k)
    (ha : a = 0 ∨ a = 3 ∨ a = 7 ∨ a = 13 ∨ a = 17)
    (hb : b = 0 ∨ b = 3 ∨ b = 7 ∨ b = 13 ∨ b = 17)
    (hc : c = 0 ∨ c = 3 ∨ c = 7 ∨ c = 13 ∨ c = 17)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    (q = 0 ∧ k = r) ∨
    k ≤ 7 * (q * (c-a) - (k-r) * (b-a)) ∨
    7 * (q * (c-a) - (k-r) * (b-a)) ≤ -k := by
  have hq : q = 0 ∨ q = 1 := by omega
  have hr : r = 0 ∨ r = 1 := by omega
  rcases hq with hq | hq <;> rcases hr with hr | hr <;>
    subst q <;> subst r <;>
    rcases ha with ha | ha | ha | ha | ha <;>
    rcases hb with hb | hb | hb | hb | hb <;>
    rcases hc with hc | hc | hc | hc | hc <;>
    subst a <;> subst b <;> subst c <;> omega

#print axioms five_type_gap
