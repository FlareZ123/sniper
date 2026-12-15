import Lean

/- Supporting formal checks for the support-rank discrepancy theorem.
   These check the case logic and integer/rank arithmetic. The manuscript
   proves the finite-dimensional row/column projection identities separately. -/
namespace BalancedRank80

theorem skipped_row (a b alpha beta : Nat) (d : Int)
    (ha : alpha ≤ 1) (hb : beta ≤ 1)
    (hbefore : (a : Int) - (b + beta : Nat) < d)
    (hafter : d < (a + alpha : Nat) - (b : Int)) :
    alpha = 1 ∧ beta = 1 ∧ (a : Int) - b = d := by omega

theorem axis_cases {J : Type} (R B CR CB : J → Prop)
    (hR : ∀ j, R j → ¬ CR j) (hB : ∀ j, B j → ¬ CB j) :
    (∃ j, R j ∧ B j) ∨
    (∃ j, ¬ R j ∧ ¬ CB j) ∨
    (∃ j, ¬ CR j ∧ ¬ B j) ∨
    (∀ j, ¬ R j ∧ ¬ B j ∧ CR j ∧ CB j) := by
  classical
  by_cases h1 : ∃ j, R j ∧ B j
  · exact Or.inl h1
  by_cases h2 : ∃ j, ¬ R j ∧ ¬ CB j
  · exact Or.inr (Or.inl h2)
  by_cases h3 : ∃ j, ¬ CR j ∧ ¬ B j
  · exact Or.inr (Or.inr (Or.inl h3))
  refine Or.inr (Or.inr (Or.inr ?_))
  intro j
  have nr : ¬ R j := by
    intro r
    have nb : ¬ B j := fun b => h1 ⟨j,r,b⟩
    exact h3 ⟨j,hR j r,nb⟩
  have nb : ¬ B j := by
    intro b
    exact h2 ⟨j,nr,hB j b⟩
  have cr : CR j := by
    by_cases h : CR j
    · exact h
    · exact False.elim (h3 ⟨j,h,nb⟩)
  have cb : CB j := by
    by_cases h : CB j
    · exact h
    · exact False.elim (h2 ⟨j,nr,h⟩)
  exact ⟨nr,nb,cr,cb⟩

-- The next statements use only additive closure and the displayed vector
-- identities. In a field of characteristic different from two, closure under
-- division by 2 supplies hhalf. No claim of formalized matrix rank is made.
theorem pair_split_exclusion {V : Type} [Add V] [Sub V]
    (P : V → Prop) (v x y : V)
    (hadd : ∀ {u w : V}, P u → P w → P (u+w))
    (hsub : ∀ {u w : V}, P u → P w → P (u-w))
    (hhalf : P (x+x) → P x)
    (hx : ¬ P x) (hy : ¬ P y)
    (hvx : P (v-x)) (hvy : P (v-y))
    (hdiff : (v-y)-(v-x)=x-y)
    (hsum : (x+y)+(x-y)=x+x)
    (hcompl : (v-x)-((v-x)-y)=y) :
    ¬ P (x+y) ∧ ¬ P ((v-x)-y) := by
  have hxy : P (x-y) := by rw [← hdiff]; exact hsub hvy hvx
  constructor
  · intro hp
    have hxx : P (x+x) := by rw [← hsum]; exact hadd hp hxy
    exact hx (hhalf hxx)
  · intro hp
    have hpy : P y := by rw [← hcompl]; exact hsub hvx hp
    exact hy hpy

theorem char_two_shared_pair {V : Type} [Add V] [Sub V]
    (P : V → Prop) (v x y : V)
    (hsub : ∀ {u w : V}, P u → P w → P (u-w))
    (hvx : P (v-x)) (hvy : P (v-y))
    (hdiff : (v-y)-(v-x)=x+y) : P (x+y) := by
  rw [← hdiff]
  exact hsub hvy hvx

theorem axis_projection_arithmetic (a b r : Nat) (d : Int)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hra : a ≤ r) (hrb : b ≤ r)
    (hd : (a : Int) - b = d) :
    ((a-1+1 : Nat) : Int) - (b-1+1 : Nat) = d ∧
    a-1+1 ≤ r ∧ b-1+1 ≤ r := by omega

theorem two_increments_arithmetic (a b r : Nat) (d : Int)
    (hra : a+1 ≤ r) (hrb : b+1 ≤ r) (hd : (a : Int) - b = d) :
    ((a+1 : Nat) : Int) - (b+1 : Nat) = d ∧ a+1 ≤ r ∧ b+1 ≤ r := by omega

theorem isolated_interval_cover (t s : Nat) (hs : 1 ≤ s) (d : Int)
    (hl : -((s : Int)+t) ≤ d) (hu : d ≤ (s : Int)+t) :
    ∃ z : Nat, z ≤ t ∧ -(s : Int) ≤ d - (2*(z : Int)-t) ∧
      d - (2*(z : Int)-t) ≤ s := by
  induction t generalizing d with
  | zero => exact ⟨0, by omega, by omega, by omega⟩
  | succ t ih =>
    by_cases h : d ≤ (s : Int)+t-1
    · obtain ⟨z,hz,hlo,hhi⟩ := ih (d+1) (by omega) (by omega)
      exact ⟨z, by omega, by omega, by omega⟩
    · obtain ⟨z,hz,hlo,hhi⟩ := ih (d-1) (by omega) (by omega)
      exact ⟨z+1, by omega, by omega, by omega⟩

theorem matching_odd_obstruction (t z : Nat) (ht : t % 2 = 1) (hz : z ≤ t) :
    z ≠ t-z := by omega

theorem matching_even_balance (t : Nat) (ht : t % 2 = 0) :
    t/2 = t-t/2 := by omega

theorem subadditivity_lower_bound (r k : Nat) (h : r ≤ k+k) :
    (r+1)/2 ≤ k := by omega

theorem isolated_rank_bound (a b s t z : Nat)
    (ha : a ≤ s) (hb : b ≤ s) (hz : z ≤ t) :
    a+z ≤ s+t ∧ b+(t-z) ≤ s+t := by omega

#print axioms skipped_row
#print axioms axis_cases
#print axioms pair_split_exclusion
#print axioms char_two_shared_pair
#print axioms axis_projection_arithmetic
#print axioms two_increments_arithmetic
#print axioms isolated_interval_cover
#print axioms matching_odd_obstruction
#print axioms matching_even_balance
#print axioms subadditivity_lower_bound
#print axioms isolated_rank_bound
end BalancedRank80
