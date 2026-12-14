import Std

/-!
Agent 6: exact finite arithmetic for the degree-14 and degree-15 shape-(L)
frontier.  All atom and connectivity assumptions are explicit hypotheses.
These are universal bounded-parameter arithmetic classifications, not graph
enumerations.  Graph extraction, elimination of the b=1 branch, and the
degree-14 surviving graph obstruction remain separate analytic obligations.
-/

namespace ShapeLDegrees14_15Arithmetic6

theorem degree14_unique_tuple (κ k t a b r : Nat)
    (hκlo : 4 ≤ κ) (hκhi : κ ≤ 5) (hk : 2 ≤ k) (hgap : k+2 ≤ κ)
    (ht : 2 ≤ t) (hdegree : 14 = k*t)
    (_ha : 2 ≤ a) (hb : 2 ≤ b) (hbκ : b ≤ κ)
    (hrd : r+b = 14) (hra : r < a) (hcount : a*b = κ*t) :
    κ = 4 ∧ k = 2 ∧ t = 7 ∧ a = 14 ∧ b = 2 ∧ r = 12 := by
  have hkcases : k = 2 ∨ k = 3 := by omega
  rcases hkcases with rfl | rfl
  · have ht7 : t = 7 := by omega
    subst t
    have hbcases : b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 := by omega
    rcases hbcases with rfl | rfl | rfl | rfl <;> omega
  · omega

theorem degree15_unique_tuple (κ k t a b r : Nat)
    (hκlo : 5 ≤ κ) (hκhi : κ ≤ 7) (hk : 2 ≤ k) (hgap : k+2 ≤ κ)
    (ht : 2 ≤ t) (hdegree : 15 = k*t)
    (_ha : 2 ≤ a) (hb : 2 ≤ b) (hbκ : b ≤ κ)
    (hrd : r+b = 15) (hra : r < a) (hcount : a*b = κ*t)
    (hquant : 2*k ≤ κ) :
    κ = 6 ∧ k = 3 ∧ t = 5 ∧ a = 15 ∧ b = 2 ∧ r = 13 := by
  have hkcases : k = 2 ∨ k = 3 := by omega
  rcases hkcases with rfl | rfl
  · omega
  · have ht5 : t = 5 := by omega
    subst t
    have hbcases : b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 ∨ b = 6 ∨ b = 7 := by omega
    rcases hbcases with rfl | rfl | rfl | rfl | rfl | rfl <;> omega

/-- The unique numerical degree-15 survivor violates the exact handshake
    identity of a finite undirected graph. -/
theorem degree15_handshake_impossible (κ k t a b r e : Nat)
    (hκlo : 5 ≤ κ) (hκhi : κ ≤ 7) (hk : 2 ≤ k) (hgap : k+2 ≤ κ)
    (ht : 2 ≤ t) (hdegree : 15 = k*t)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hbκ : b ≤ κ)
    (hrd : r+b = 15) (hra : r < a) (hcount : a*b = κ*t)
    (hquant : 2*k ≤ κ) (hhandshake : 2*e = a*r) : False := by
  have h := degree15_unique_tuple κ k t a b r hκlo hκhi hk hgap ht hdegree
    ha hb hbκ hrd hra hcount hquant
  rcases h with ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  omega

/-- Independent b=1 local-partition exclusion requested for the source
    argument.  No admissible factorization of 7 or 14 has these two bounds. -/
theorem small_partition_impossible (n l s : Nat)
    (hn : n = 7 ∨ n = 14) (hl1 : 1 ≤ l) (hl6 : l ≤ 6)
    (hs1 : 1 ≤ s) (hs5 : s ≤ 5) (hprod : n = l*s) : False := by
  have hlcases : l = 1 ∨ l = 2 ∨ l = 3 ∨ l = 4 ∨ l = 5 ∨ l = 6 := by omega
  rcases hlcases with rfl | rfl | rfl | rfl | rfl | rfl <;> omega

#print degree14_unique_tuple
#print degree15_unique_tuple
#print small_partition_impossible
#print axioms degree14_unique_tuple
#print axioms degree15_unique_tuple
#print axioms degree15_handshake_impossible
#print axioms small_partition_impossible

end ShapeLDegrees14_15Arithmetic6
