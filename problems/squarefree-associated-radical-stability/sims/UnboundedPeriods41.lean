import Std

namespace UnboundedPeriods41

/-- The arithmetic saturation argument for an arbitrary chosen triple of
C5 blocks. The other blocks have already contributed their maximal edge
costs to the positive clique test, leaving a nonnegative global slack `dlt`.
The three strict negative tests force the slack to vanish. -/
theorem triple_rigidity
    (M₀ M₁ M₂ m₀ m₁ m₂ F₀ F₁ F₂ dlt : Nat)
    (hm₀ : 2*m₀ ≤ M₀) (hm₁ : 2*m₁ ≤ M₁) (hm₂ : 2*m₂ ≤ M₂)
    (hF₀ : 4*F₀ ≤ 5*M₀+2) (hF₁ : 4*F₁ ≤ 5*M₁+2)
    (hF₂ : 4*F₂ ≤ 5*M₂+2)
    (hn₀ : dlt+1+M₀+M₁+M₂ ≤ m₀+F₁+F₂)
    (hn₁ : dlt+1+M₀+M₁+M₂ ≤ F₀+m₁+F₂)
    (hn₂ : dlt+1+M₀+M₁+M₂ ≤ F₀+F₁+m₂) :
    dlt = 0 ∧ M₀ = 2*m₀ ∧ M₁ = 2*m₁ ∧ M₂ = 2*m₂ ∧
      m₀ = m₁ ∧ m₁ = m₂ ∧ m₀ % 2 = 1 := by
  have hsum : 6*dlt+6+6*(M₀+M₁+M₂) ≤
      4*(F₀+F₁+F₂)+2*(m₀+m₁+m₂) := by omega
  have hd : dlt = 0 := by omega
  have he₀ : M₀ = 2*m₀ := by omega
  have he₁ : M₁ = 2*m₁ := by omega
  have he₂ : M₂ = 2*m₂ := by omega
  have hf₀ : 4*F₀ = 5*M₀+2 := by omega
  have hf₁ : 4*F₁ = 5*M₁+2 := by omega
  have hf₂ : 4*F₂ = 5*M₂+2 := by omega
  have heq₀ : m₀ = m₁ := by omega
  have heq₁ : m₁ = m₂ := by omega
  have ho : m₀ % 2 = 1 := by omega
  exact ⟨hd, he₀, he₁, he₂, heq₀, heq₁, ho⟩

/-- Largest positive odd f with 5f < 4N (for N≥3). -/
def cutoff (N : Nat) : Nat := 2*((2*N-3)/5)+1

theorem cutoff_spec (N : Nat) (hN : 3 ≤ N) :
    1 ≤ cutoff N ∧ cutoff N % 2 = 1 ∧ 5*cutoff N < 4*N ∧
      4*N ≤ 5*(cutoff N+2) ∧ cutoff N ≤ N := by
  unfold cutoff
  omega

theorem below_threshold_cost (N d f e i : Nat) (hN : 3 ≤ N)
    (hd : cutoff N ≤ d) (hC : 5*f+4*e+2*i < 4*N) :
    d*(5*f+4*e+2*i)+f ≤ 4*N*d := by
  obtain ⟨ht1, htodd, htupper, htnext, _⟩ := cutoff_spec N hN
  let C := 5*f+4*e+2*i
  have hCdef : C = 5*f+4*e+2*i := rfl
  have hf : f ≤ d*(4*N-C) := by
    by_cases hodd : f % 2 = 1
    · have hft : f ≤ cutoff N := by omega
      have hgap : 1 ≤ 4*N-C := by omega
      have hh := Nat.mul_le_mul_left d hgap
      simp only [Nat.mul_one] at hh
      omega
    · have hft : f ≤ cutoff N+1 := by omega
      have hgap : 2 ≤ 4*N-C := by omega
      have hh := Nat.mul_le_mul_left d hgap
      rw [Nat.mul_comm d 2] at hh
      omega
  have hsplit : 4*N = C+(4*N-C) := by omega
  have hprod : 4*N*d = d*C+d*(4*N-C) := by
    calc
      4*N*d = (C+(4*N-C))*d := congrArg (fun x => x*d) hsplit
      _ = d*C+d*(4*N-C) := by
        rw [Nat.add_mul, Nat.mul_comm C d, Nat.mul_comm (4*N-C) d]
  change d*C+f ≤ 4*N*d
  omega

/-- Complete stable squarefree test for a uniform odd demand d. The
oddness is needed in the graph cost formula, not in this arithmetic step. -/
theorem fixed_pattern (N d f e i : Nat) (hN : 3 ≤ N)
    (hd : cutoff N ≤ d) :
    d*(5*f+4*e+2*i)+f ≤ 4*N*d ↔
      5*f+4*e+2*i < 4*N ∨ (5*f+4*e+2*i = 4*N ∧ f = 0) := by
  have hdpos : 0 < d := by
    have h := (cutoff_spec N hN).1
    omega
  constructor
  · intro h
    by_cases hlt : 5*f+4*e+2*i < 4*N
    · exact Or.inl hlt
    · have hge : 4*N ≤ 5*f+4*e+2*i := by omega
      have hle : d*(4*N) ≤ d*(5*f+4*e+2*i) := Nat.mul_le_mul_left d hge
      have hcomm : d*(4*N) = 4*N*d := Nat.mul_comm _ _
      have hf : f=0 := by omega
      have heq : 5*f+4*e+2*i=4*N := by
        by_cases he : 5*f+4*e+2*i=4*N
        · exact he
        · have hs : 4*N < 5*f+4*e+2*i := by omega
          have hh := Nat.mul_lt_mul_of_pos_left hs hdpos
          omega
      exact Or.inr ⟨heq,hf⟩
  · intro h
    rcases h with h | ⟨h,hf⟩
    · exact below_threshold_cost N d f e i hN hd h
    · rw [h,hf,Nat.add_zero,Nat.mul_comm]
      exact Nat.le_refl _

/-- The sharp threshold is attained by a feasible test of type
(f,e,i) with C=4N-1 and f=cutoff N. -/
theorem sharp_test (N : Nat) (hN : 3 ≤ N) :
    ∃ e i : Nat, cutoff N+e+i ≤ N ∧ 5*cutoff N+4*e+2*i = 4*N-1 := by
  obtain ⟨ht1, htodd, htupper, _, htn⟩ := cutoff_spec N hN
  let h := (4*N-1-5*cutoff N)/2
  have hh : 2*h = 4*N-1-5*cutoff N := by dsimp [h]; omega
  refine ⟨h/2,h%2,?_,?_⟩ <;> omega

theorem sharp_failure (N d : Nat) (hN : 3 ≤ N) (hd : d < cutoff N) :
    ∃ f e i : Nat, f+e+i ≤ N ∧ 5*f+4*e+2*i < 4*N ∧
      4*N*d < d*(5*f+4*e+2*i)+f := by
  obtain ⟨e,i,hfe,hC⟩ := sharp_test N hN
  refine ⟨cutoff N,e,i,hfe,by omega,?_⟩
  rw [hC]
  have hs : 4*N = (4*N-1)+1 := by omega
  have hp : 4*N*d = d*(4*N-1)+d := by
    calc
      4*N*d = ((4*N-1)+1)*d := congrArg (fun x => x*d) hs
      _ = d*(4*N-1)+d := by rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (4*N-1) d]
  omega

#print axioms triple_rigidity
#print axioms cutoff_spec
#print axioms below_threshold_cost
#print axioms fixed_pattern
#print axioms sharp_test
#print axioms sharp_failure

end UnboundedPeriods41
