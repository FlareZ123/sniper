import Std

namespace OrderThreeCompression131

def keep (a v : Nat) : Nat :=
  if a = 3 ∨ (a = 2 ∧ 1 ≤ v) then 1 else 0

def gain (a v : Nat) : Nat :=
  if a + v = 0 then 2 else if a + v = 1 then 1 else 0

def admissible (a v : Nat) : Prop :=
  a ≤ 3 ∧ v ≤ 3 ∧ (a = 3 → v = 0) ∧ (v = 3 → a = 0)

theorem exact_surplus_gain (a v : Nat) (h : admissible a v) :
    a + v + gain a v = keep a v + keep v a + 2 := by
  unfold admissible at h
  unfold keep gain
  split <;> split <;> (try split) <;> (try split) <;> omega

theorem keep_majority (a v : Nat) (h : keep a v = 1) : 2 ≤ a := by
  unfold keep at h
  split at h <;> omega

theorem both_iff (a v : Nat) (h : admissible a v) :
    (keep a v = 1 ∧ keep v a = 1) ↔ a = 2 ∧ v = 2 := by
  unfold admissible at h
  unfold keep
  split <;> split <;> omega

theorem cover_preserved (a v : Nat) (h : admissible a v) (hc : 3 ≤ a+v) :
    1 ≤ keep a v + keep v a := by
  have hg := exact_surplus_gain a v h
  have hh : gain a v = 0 := by
    unfold gain
    split <;> (try split) <;> omega
  omega

-- At a selected fiber, all local matched endpoints are unavailable outside it.
-- For a mixed size-two fiber the local graph uses >=1 such endpoint.
theorem external_two_impossible (a v e b c x y : Nat)
    (_h : admissible a v) (hk : keep a v = 1)
    (hm : a = 2 → 1 ≤ e)
    (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hx : a+b ≤ 3+x) (hy : a+c ≤ 3+y)
    (hcap : e+x+y ≤ a) : False := by
  unfold keep at hk
  split at hk <;> omega

-- A double-selected fiber uses every left endpoint internally.
theorem internal_external_impossible (a v e b x : Nat)
    (h : admissible a v) (ha : keep a v = 1) (hv : keep v a = 1)
    (hm : a = 2 → v = 2 → 2 ≤ e)
    (hb : 2 ≤ b) (hx : a+b ≤ 3+x) (hcap : e+x ≤ a) : False := by
  have hab := (both_iff a v h).mp ⟨ha,hv⟩
  omega

-- Two distinct original targets are both present in the three-point fiber.
-- Inclusion-exclusion bounds on the two edge counts give the local saturation.
theorem double_fiber_saturation (a v e0 et : Nat)
    (ha : a=2) (hv : v=2)
    (h0 : a+v ≤ 3+e0) (ht : a+v ≤ 3+et)
    (hcap : e0+et ≤ a) : e0=1 ∧ et=1 := by omega

theorem mixed_fiber_has_edge (a v e : Nat) (ha : a=2) (_hv : 1 ≤ v)
    (h : 2+a ≤ 3+e) : 1 ≤ e := by omega

#print axioms exact_surplus_gain
#print axioms keep_majority
#print axioms both_iff
#print axioms cover_preserved
#print axioms external_two_impossible
#print axioms internal_external_impossible
#print axioms double_fiber_saturation
#print axioms mixed_fiber_has_edge
end OrderThreeCompression131
