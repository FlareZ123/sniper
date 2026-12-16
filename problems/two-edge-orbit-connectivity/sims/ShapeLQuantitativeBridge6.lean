import Std

/-!
Agent 6: exact arithmetic supporting the new shape-(L) strengthening.

The statements below are conditional only on the displayed natural-number
parameters.  Extraction of atom parameters from a graph, identification of a
least prime factor, and the graph-theoretic orbit-mark incidence estimate
`r ≤ 2*(t-1)` are separate analytic obligations.  No graph assertion is hidden
in a definition or assumed by a tactic.
-/

namespace ShapeLStrengthening6

/-- If both the atom size and its outside degree are at least two, the
    atom-edge count is at least twice the vertex degree minus two. -/
theorem atom_edge_two_sided_lower (a b r d : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hr : r < a) (hd : d = r+b) :
    2*d ≤ a*b+2 := by
  have hfactor := Nat.mul_le_mul_left (a-2) hb
  have hsplit : a*b = (a-2)*b + 2*b := by
    calc
      a*b = (a-2+2)*b := by rw [Nat.sub_add_cancel ha]
      _ = (a-2)*b + 2*b := by rw [Nat.add_mul]
  omega

/-- The proper divisor parameter has room for a strict two-unit gap whenever
    the composite degree is at least six.  The excluded degree four is exact. -/
theorem divisor_gap (p t d : Nat)
    (hp : 2 ≤ p) (_ht : 2 ≤ t) (hd : d = p*t) (hd6 : 6 ≤ d) :
    t+2 < d := by
  have hfactor := Nat.mul_le_mul_right t hp
  by_cases ht2 : t = 2
  · omega
  · omega

/-- The putative `κ=p+1`, `k=p` boundary forces outside degree one and fixes
    every remaining arithmetic parameter. -/
theorem next_boundary_rigidity (a b r d p t : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = p*t) (hp : 2 ≤ p) (ht : 2 ≤ t) (hd6 : 6 ≤ d)
    (hcount : a*b = (p+1)*t) :
    b = 1 ∧ a = (p+1)*t ∧ r+1 = d := by
  have hsum : a*b = d+t := by
    calc
      a*b = (p+1)*t := hcount
      _ = p*t+t := by simp only [Nat.add_mul, Nat.one_mul]
      _ = d+t := by rw [← hdegree]
  have hgap := divisor_gap p t d hp ht hdegree hd6
  have hb1 : b = 1 := by
    by_cases h : b = 1
    · exact h
    · have hb2 : 2 ≤ b := by omega
      have hlow := atom_edge_two_sided_lower a b r d ha hb2 hr hd
      omega
  subst b
  simp only [Nat.mul_one] at hcount
  exact ⟨rfl, hcount, by omega⟩

/-- The boundary's internal degree strictly exceeds the proposed analytic
    orbit-mark incidence upper bound. -/
theorem boundary_exceeds_mark_bound (p t r : Nat)
    (hp : 2 ≤ p) (ht : 2 ≤ t) (hr : r+1 = p*t) :
    2*(t-1) < r := by
  have hfactor := Nat.mul_le_mul_right t hp
  omega

/-- Arithmetic contradiction once the graph-theoretic mark bound has been
    established independently. -/
theorem next_boundary_impossible_with_mark_bound (a b r d p t : Nat)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = p*t) (hp : 2 ≤ p) (ht : 2 ≤ t) (hd6 : 6 ≤ d)
    (hcount : a*b = (p+1)*t) (hmark : r ≤ 2*(t-1)) : False := by
  have hrig := next_boundary_rigidity a b r d p t ha hb hr hd hdegree hp ht hd6 hcount
  have hlarge := boundary_exceeds_mark_bound p t r hp ht (hrig.2.2.trans hdegree)
  omega

#print atom_edge_two_sided_lower
#print divisor_gap
#print next_boundary_rigidity
#print boundary_exceeds_mark_bound
#print axioms atom_edge_two_sided_lower
#print axioms divisor_gap
#print axioms next_boundary_rigidity
#print axioms boundary_exceeds_mark_bound
#print axioms next_boundary_impossible_with_mark_bound

end ShapeLStrengthening6

/-! The preceding frozen arithmetic source has Git blob
31ad6be09e9f758058128b4a677cf46e6dd4a0d2.
The next frozen degree-classification source has Git blob
ce5bad7c66ac97389383608748462e67f1ff0fe2; only its redundant import is omitted. -/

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

/-! New quantitative bridge and universal κ=5 arithmetic.
All conclusions remain conditional on the explicit atom-count hypotheses;
no graph extraction or graph classification is asserted by this file. -/

namespace ShapeLQuantitativeBridge6

open ShapeLStrengthening6 ShapeLDegrees14_15Arithmetic6

theorem atom_block_double_lower (a b r d k t κ : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = k*t) (hcount : a*b = κ*t) (ht : 3 ≤ t) :
    2*k ≤ κ := by
  have hlow := atom_edge_two_sided_lower a b r d ha hb hr hd
  by_cases h : 2*k ≤ κ
  · exact h
  · have hκ : κ+1 ≤ 2*k := by omega
    have hproduct := Nat.mul_le_mul_right t hκ
    simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at hproduct
    rw [← hdegree, ← hcount] at hproduct
    omega

/-- Exact two-point fiber boundary of the same quantitative inequality. -/
theorem atom_block_double_lower_two (a b r d k t κ : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hr : r < a) (hd : d = r+b)
    (hdegree : d = k*t) (hcount : a*b = κ*t) (ht : t = 2) :
    2*k ≤ κ+1 := by
  have hlow := atom_edge_two_sided_lower a b r d ha hb hr hd
  subst t
  omega

/-- The degree-15 classification now follows from the raw atom equations;
    the formerly supplied `2*k ≤ κ` condition is derived internally. -/
theorem degree15_unique_tuple_from_raw_counts (κ k t a b r : Nat)
    (hκlo : 5 ≤ κ) (hκhi : κ ≤ 7) (hk : 2 ≤ k) (hgap : k+2 ≤ κ)
    (ht : 2 ≤ t) (hdegree : 15 = k*t)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hbκ : b ≤ κ)
    (hrd : r+b = 15) (hra : r < a) (hcount : a*b = κ*t) :
    κ = 6 ∧ k = 3 ∧ t = 5 ∧ a = 15 ∧ b = 2 ∧ r = 13 := by
  have ht3 : 3 ≤ t := by
    by_cases h2 : t = 2
    · subst t; omega
    · omega
  have hquant := atom_block_double_lower a b r 15 k t κ ha hb hra hrd.symm
    hdegree hcount ht3
  exact degree15_unique_tuple κ k t a b r hκlo hκhi hk hgap ht hdegree
    ha hb hbκ hrd hra hcount hquant

theorem degree15_handshake_impossible_from_raw_counts (κ k t a b r e : Nat)
    (hκlo : 5 ≤ κ) (hκhi : κ ≤ 7) (hk : 2 ≤ k) (hgap : k+2 ≤ κ)
    (ht : 2 ≤ t) (hdegree : 15 = k*t)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hbκ : b ≤ κ)
    (hrd : r+b = 15) (hra : r < a) (hcount : a*b = κ*t)
    (hhandshake : 2*e = a*r) : False := by
  have h := degree15_unique_tuple_from_raw_counts κ k t a b r hκlo hκhi hk hgap ht
    hdegree ha hb hbκ hrd hra hcount
  rcases h with ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  omega

/-- All-parameter classification of the κ=5, b≥3 branch for even degree
    d=2t≥10.  There is no upper cutoff on t or a. -/
theorem kappa_five_high_b_unique (t a b r : Nat)
    (ht : 5 ≤ t) (hb3 : 3 ≤ b) (hb5 : b ≤ 5) (_ha : 2 ≤ a)
    (hr : r < a) (hdegree : r+b = 2*t) (hcount : a*b = 5*t) :
    t = 6 ∧ b = 3 ∧ a = 10 ∧ r = 9 := by
  have hbcases : b = 3 ∨ b = 4 ∨ b = 5 := by omega
  rcases hbcases with rfl | rfl | rfl <;> omega

#print atom_block_double_lower
#print degree15_unique_tuple_from_raw_counts
#print kappa_five_high_b_unique
#print axioms atom_block_double_lower
#print axioms atom_block_double_lower_two
#print axioms degree15_unique_tuple_from_raw_counts
#print axioms degree15_handshake_impossible_from_raw_counts
#print axioms kappa_five_high_b_unique

end ShapeLQuantitativeBridge6
