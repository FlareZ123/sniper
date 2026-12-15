import Std.Tactic

-- Scalar deductions conditional on the actual-host zero and tag laws.
namespace DistinctMutualImage90

theorem saturated_repeat (p z o c : Nat) (hp : 1 ≤ p) (ho : o ≤ 1)
    (hc : p+z=1+2*o+c) :
    z-1 ≤ c + (if o=1 ∧ p=1 then 1 else 0) := by
  split <;> omega

theorem unit_repeat (p z o c : Nat) (hp : 1 ≤ p) (ho : o ≤ 1)
    (hc : p+z=1+o+c) : z-1 ≤ c := by omega

theorem saturated_equality (p z o c : Nat) (hp : 1 ≤ p) (_ho : o ≤ 1)
    (hc : p+z=1+2*o+c)
    (he : z-1=c+(if o=1 ∧ p=1 then 1 else 0)) :
    (o=0 → p=1 ∧ z=0 ∧ c=0) ∧
    (o=1 → (p=1 ∧ z=2+c) ∨ (p=2 ∧ z=1+c) ∨ (p=3 ∧ z=0 ∧ c=0)) := by
  split at he <;> omega

theorem unit_equality (p z c : Nat) (hp : 1 ≤ p)
    (hc : p+z=2+c) (he : z-1=c) :
    (p=1 ∧ z=1+c) ∨ (p=2 ∧ z=0 ∧ c=0) := by omega

theorem y_repeat_equality (z : Nat) (h : z-1=z) : z=0 := by omega

-- T = distinct zero recipients, Z = zero memberships, C = sum of slack.
-- At T=2B all mutual image slots are distinct; Hall gives Z<=2B.
theorem global_bound (B n p S Du T Z C : Nat)
    (hbudget : 24+Z=2*B+n+2*S+3+Du+p+C)
    (hrepeat : Z≤T+1+C) (ht : T≤2*B)
    (hunique : T=2*B → Z≤2*B) : n+p+2*S+Du≤21 := by
  by_cases h : n+p+2*S+Du≤21
  · exact h
  · have htight : T=2*B := by omega
    have hz := hunique htight
    omega

theorem unique_shape (n p S Du o : Nat) (hn : 9≤n) (hp : 1≤p)
    (ho : o≤1) (hdu : Du≤3) (hpar : S+Du+o≥8)
    (hb : n+p+2*S+Du≤21) : n=9 ∧ p=1 ∧ S=4 ∧ Du=3 ∧ o=1 := by omega

theorem shape_counts (B T Z C : Nat) (hbudget : Z=2*B+C)
    (hrepeat : Z≤T+1+C) (ht : T≤2*B)
    (hunique : T=2*B → Z≤2*B) :
    (T=2*B ∧ C=0) ∨ (T+1=2*B ∧ Z=T+1+C) := by
  by_cases h : T=2*B
  · have hz := hunique h; omega
  · omega

theorem y_mutual_bound (m tags : Nat) (h : m≤tags) (ht : tags=2) : m≤2 := by omega

theorem remaining_slack (B Z C e : Nat) (hbudget : Z=2*B+C)
    (hcap : Z≤2*B+e) : C≤e := by omega

-- General version for s unit-charge sites plus a distinguished site,
-- at K=6,Q<=24, with at most L light odd saturated recipients.
theorem general_count (Q B n S U Du p T Z C L : Nat)
    (hbudget : Q+Z=2*B+n+2*S+U+Du+p+C)
    (hrepeat : Z≤T+L+C) (ht : T≤2*B)
    (hunique : T=2*B → Z≤2*B) :
    n+2*S+U+Du+p≤Q+L ∧
    (1≤L → n+2*S+U+Du+p≤Q+L-1) := by
  constructor
  · omega
  · intro hL
    by_cases h : n+2*S+U+Du+p≤Q+L-1
    · exact h
    · have htight : T=2*B := by omega
      have hz := hunique htight
      omega
end DistinctMutualImage90
#print axioms DistinctMutualImage90.saturated_repeat
#print axioms DistinctMutualImage90.unit_repeat
#print axioms DistinctMutualImage90.saturated_equality
#print axioms DistinctMutualImage90.unit_equality
#print axioms DistinctMutualImage90.y_repeat_equality
#print axioms DistinctMutualImage90.global_bound
#print axioms DistinctMutualImage90.unique_shape
#print axioms DistinctMutualImage90.shape_counts
#print axioms DistinctMutualImage90.y_mutual_bound
#print axioms DistinctMutualImage90.remaining_slack
#print axioms DistinctMutualImage90.general_count
