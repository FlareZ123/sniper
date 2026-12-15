import Std

/-! Arithmetic lemmas for Agent 28's candidate solution of WOWII 299.
The graph and hypergraph arguments are mathematical proofs in the manuscript;
this file checks their numerical bridges, not a full graph formalization. -/
namespace Wowii299

-- Combine 2/3 of the first transversal bound and 1/3 of the second.
theorem domination_bound (n ell s r b ell0 s0 t g : Nat)
    (hn : n = ell + s + r) (hs : s ≤ ell)
    (hl0 : ell0 ≤ ell) (hs0 : s0 ≤ s)
    (hA : 4*g + b ≤ 4*s + 2*r + ell0 + s0 + t)
    (hB : 4*g ≤ 4*s + 2*r + 2*b + t) :
    12*g ≤ 6*n + 4*ell + 3*t := by omega

-- The high-degree prefix index, chosen without division by a variable.
theorem high_prefix_budget (ell t h Q : Nat)
    (hQ : 3*h ≤ Q) (hbudget : ell + 2*t ≤ Q) :
    2*((3*h - (ell + 2*t))/6)*Q + h*(ell+2*t) ≤ h*Q := by
  let k := (3*h - (ell+2*t))/6
  change 2*k*Q + h*(ell+2*t) ≤ h*Q
  by_cases hc : ell+2*t ≤ 3*h
  · have hk : 6*k + (ell+2*t) ≤ 3*h := by
      dsimp [k]
      omega
    have h1 : 6*(k*Q) + (ell+2*t)*Q ≤ 3*(h*Q) := by
      simpa only [Nat.add_mul, Nat.mul_assoc] using (Nat.mul_le_mul_right Q hk)
    have h2 : 3*(h*(ell+2*t)) ≤ (ell+2*t)*Q := by
      calc
        3*(h*(ell+2*t)) = (ell+2*t)*(3*h) := by ac_rfl
        _ ≤ (ell+2*t)*Q := Nat.mul_le_mul_left _ hQ
    rw [Nat.mul_assoc]
    omega
  · have hk : k = 0 := by
      dsimp [k]
      omega
    simp only [hk, Nat.mul_zero, Nat.zero_mul, Nat.zero_add]
    exact Nat.mul_le_mul_left _ hbudget

-- If the high-prefix selection fits, its size implies the stronger lower bound.
theorem high_case_index (n ell t h a : Nat) (hn : n = ell+t+h)
    (ha : ell+t+(3*h-(ell+2*t))/6 ≤ a) :
    (3*n+2*ell+t)/6 ≤ a := by omega

-- If the degree budget is exhausted among degree-one and degree-two vertices,
-- the low-degree prefix gives the required lower bound.
theorem low_case_index (n ell t h Q m a : Nat)
    (hn : n = ell+t+h) (hm : 2*m = ell+2*t+Q)
    (hc : n ≤ m+1) (hq : 3*h ≤ Q) (hl : ell ≤ m)
    (ha : ell+(m-ell)/2 ≤ a)
    (hcases : ell ≤ 3*h ∨ 3 ≤ ell) :
    (3*n+2*ell)/6 ≤ a := by omega

-- The only exceptional low-degree case is a path (two leaves, no high degrees).
theorem path_case_index (n m a : Nat) (hn : 3 ≤ n)
    (hm : m+1=n) (ha : 2+(m-2)/2 ≤ a) :
    (3*n+4)/6 ≤ a := by omega

-- All floors and ceilings are integer-exact.
theorem strengthened_conjecture (n ell t g a : Nat)
    (hg : 12*g ≤ 6*n+4*ell+3*t)
    (ha : (3*n+2*ell)/6 ≤ a) : g ≤ a+(t+3)/4 := by omega

theorem original_conjecture (n ell t g a : Nat)
    (hg : 12*g ≤ 6*n+4*ell+3*t)
    (ha : (3*n+2*ell)/6 ≤ a) : g ≤ a+t := by
  have h := strengthened_conjecture n ell t g a hg ha
  omega

-- Extra high-degree-budget consequence (ceil(t/12)).
theorem high_budget_improvement (n ell t g a : Nat)
    (hg : 12*g ≤ 6*n+4*ell+3*t)
    (ha : (3*n+2*ell+t)/6 ≤ a) : g ≤ a+(t+11)/12 := by omega

#print axioms domination_bound
#print axioms high_prefix_budget
#print axioms high_case_index
#print axioms low_case_index
#print axioms path_case_index
#print axioms strengthened_conjecture
#print axioms original_conjecture
#print axioms high_budget_improvement
end Wowii299
