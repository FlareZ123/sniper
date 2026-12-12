import Lean

/-! Arithmetic and finite incidence obligations for the bounded-hole dual
    sparse-arc theorem.  The cyclic arc topology and harmonic estimate are
    proved in the manuscript, not asserted as kernel-formalized here. -/
namespace OuyangSparseDual73

-- For h>=1, L>=0, n>=32h(L+2) and M=6h(L+2),
-- all numerical margins used in the proof follow from one scale parameter.
theorem margins (h q n M : Nat) (hh : 1 <= h) (hq : 2*h <= q)
    (hn : 32*q <= n) (hM : M = 6*q) :
    4*h <= n ∧ 8*h+3 <= n ∧ M < n ∧
    2*M+h+4 < n ∧ M+h+3 < n ∧
    4*M+6*(h+1) < n := by omega

-- Density estimate: e cannot exceed 8(h-1) when n>=4h.
theorem density_bound (n h e : Int) (hh : 1 <= h) (hn : 4*h <= n)
    (he : (n-2*h)*e <= 4*n*(h-1)) : e <= 8*(h-1) := by
  by_cases hgoal : e <= 8*(h-1)
  · exact hgoal
  have hn2 : 0 < n-2*h := by omega
  have hlt : 8*(h-1) < e := by omega
  have hm := Int.mul_lt_mul_of_pos_left hlt hn2
  have hm2 := Int.mul_le_mul_of_nonneg_right
    (by omega : n <= 2*(n-2*h)) (by omega : 0 <= 4*(h-1))
  have heq1 : n*(4*(h-1)) = 4*n*(h-1) := by ac_rfl
  have heq2 : (2*(n-2*h))*(4*(h-1)) = (n-2*h)*(8*(h-1)) := by
    calc
      _ = (n-2*h)*((2*4)*(h-1)) := by ac_rfl
      _ = _ := by rfl
  rw [heq1, heq2] at hm2
  omega

-- The zero-incidence correction bound with a three-times-G margin.
theorem weighted_bound (n G delta cap : Nat) (hn : 2 <= n)
    (hG : G <= 3*(n-1)) (hD : (n-1)*delta <= cap*G) :
    delta <= 3*cap := by
  by_cases h : delta <= 3*cap
  · exact h
  have hh : 3*cap < delta := by omega
  have hm := Nat.mul_lt_mul_of_pos_left hh (by omega : 0 < n-1)
  have hg := Nat.mul_le_mul_left cap hG
  have heq : (n-1)*(3*cap) = cap*(3*(n-1)) := by ac_rfl
  omega

-- With e>=-4, neither zero nor at least two active components can meet
-- the necessary deficit when delta<=M<n.
theorem exclude_q_zero (n e M delta : Int) (he : -4 <= e) (hM : M < n)
    (hD : delta <= M) (hneed : n+2*e+8 <= delta) : False := by omega

theorem exclude_q_multiple (n h e M delta U : Int) (hh : 1 <= h)
    (he : -4 <= e) (hM : M < n) (hD : delta <= M)
    (hU : U <= e-2*h+4) (hneed : n+2*e+8 <= U+delta) : False := by omega

-- The single-component loss bound and exclusion of three internal gaps.
theorem one_component_loss (h e ell delta M : Int) (hh : 1 <= h)
    (he : -4 <= e) (hD : delta <= M) (hneed : h+6+e+ell <= delta) : ell < M := by omega

theorem exclude_four_edges (n h e ell delta M : Int) (hh : 1 <= h)
    (hM : M < n) (hD : delta <= M) (hneed : h+6+e+ell <= delta)
    (hInternal : 3*(n+h-2)-ell <= 2*n+e) : False := by omega

-- The swept arc has a nonempty complement; both dense arcs are longer
-- than the uniform overlap bound K.
theorem proper_sweep (n h e M s W : Int) (he : -4 <= e)
    (hs : 0 <= s) (hW : W <= M) (hn : M+h+3 < n) :
    0 < (2*n+e)-(n+h-1)+s-W := by omega

theorem long_dense_arcs (n h M s W1 W2 : Nat) (hs : s <= 3)
    (hW1 : W1 <= M) (hW2 : W2 <= M) (hn : 2*M+h+4 < n) :
    W1+W2+h+1 < n-s := by omega

-- Any segment of length K+1 in the sweep of a length-L interval by
-- shifts 0..d fits in some translate, if K+1<=L.
theorem covering_shift (u K L d : Nat) (hKL : K+1 <= L)
    (hsweep : u+K < L+d) :
    ∃ b : Nat, b <= d ∧ b <= u ∧ u+K < b+L := by
  exact ⟨u+K+1-L, by omega, by omega, by omega⟩

-- The two disjoint cross-pair families already exceed the total budget.
theorem cross_pair_contradiction (n h M m c sA sC WA WC pairs : Int)
    (hmc : 2*n+4 <= m+c) (hsA : sA <= 3) (hsC : sC <= 3)
    (hh : 1 <= h) (hWA : WA <= M) (hWC : WC <= M)
    (hn : 4*M+6*(h+1) < n)
    (hLower : m+c-(sA+sC)*(h+1)-2*(WA+WC+2) <= pairs)
    (hBudget : pairs <= n) : False := by
  have hs : sA+sC <= 6 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hs (by omega : 0 <= h+1)
  omega

#print axioms margins
#print axioms density_bound
#print axioms weighted_bound
#print axioms exclude_q_zero
#print axioms exclude_q_multiple
#print axioms one_component_loss
#print axioms exclude_four_edges
#print axioms proper_sweep
#print axioms long_dense_arcs
#print axioms covering_shift
#print axioms cross_pair_contradiction
end OuyangSparseDual73
