import Std

namespace ExponentThree112

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Ceiling of (m(m+2)+4)/4, written as square + integer offset.
def need (m : Nat) : Nat := (m+1)^2/4+1

theorem need_equiv (m : Nat) : need m = (m*(m+2)+7)/4 := by
  obtain ⟨b, hb⟩ : ∃ b, m=2*b ∨ m=2*b+1 := ⟨m/2, by omega⟩
  have h4 : b*(b*(2*2)) = 4*(b*b) := by
    change b*(b*4)=4*(b*b)
    ac_rfl
  rcases hb with rfl | rfl <;>
    simp only [need, Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] <;> rw [h4] <;> omega

theorem need_le_of_square_le (a b : Nat) (h : (a+1)^2 ≤ (b+1)^2) : need a ≤ need b := by
  unfold need
  omega

theorem need_mul_of_square_le (a b q : Nat)
    (hq : 0 < q) (h : (a+1)^2 ≤ q*(b+1)^2) : need a ≤ q*need b := by
  -- Avoid nonlinear division reasoning: n < 4*need(n) and
  -- 4*need(a) is the smallest multiple of four strictly above (a+1)^2.
  have hb : (b+1)^2 < 4*need b := by unfold need; omega
  have h' := Nat.mul_lt_mul_of_pos_left hb hq
  have hh : (a+1)^2 < 4*(q*need b) := by
    rw [← Nat.mul_assoc, Nat.mul_comm q 4, Nat.mul_assoc] at h'
    exact Nat.lt_of_le_of_lt h h'
  unfold need at *
  omega

theorem one_outside (a : Nat) : need (a+1) ≤ 2*need a := by
  by_cases ha : a < 2
  · have hh : a=0 ∨ a=1 := by omega
    rcases hh with rfl | rfl <;> decide
  · apply need_mul_of_square_le _ _ 2 (by decide)
    obtain ⟨t, rfl⟩ : ∃ t, a=t+2 := ⟨a-2, by omega⟩
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem three_cosets (a k : Nat) (h : 2*k ≤ a) : need (a+k) ≤ 3*need a := by
  apply need_mul_of_square_le _ _ 3 (by decide)
  have h1 : 2*(a+k+1) ≤ 3*(a+1) := by omega
  have h2 := Nat.mul_le_mul h1 h1
  have h3 : 4*(a+k+1)^2 ≤ 9*(a+1)^2 := by
    simpa only [Nat.pow_two, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h2
  omega

theorem quotient_cut (m k : Nat) (hk : 0<k) (h : k≤m/3) :
    need m ≤ min 3 (k+1)*need (m-k) := by
  by_cases h1 : k=1
  · subst k
    have hm : m-1+1=m := by omega
    rw [show min 3 (1+1)=2 by decide, ← hm]
    exact one_outside (m-1)
  · have hm : m-k+k=m := by omega
    have hh : 2*k ≤ m-k := by omega
    have hmin : min 3 (k+1)=3 := by omega
    rw [hmin]
    have ht := three_cosets (m-k) k hh
    rwa [hm] at ht

theorem triple_step (m : Nat) (hm : 18≤m) : need (m+3) ≤ 2*need m := by
  apply need_mul_of_square_le _ _ 2 (by decide)
  obtain ⟨t, rfl⟩ : ∃ t, m=t+18 := ⟨m-18, by omega⟩
  simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

theorem large_cutoff (m : Nat) (hm : 18≤m) : need m ≤ 2^(m/3+1) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hsmall : m<21
    · have h : m=18 ∨ m=19 ∨ m=20 := by omega
      rcases h with rfl | rfl | rfl <;> decide
    · have hprev : 18≤m-3 := by omega
      have hp := ih (m-3) (by omega) hprev
      have hs := triple_step (m-3) hprev
      have hm' : m-3+3=m := by omega
      have he : m/3+1=((m-3)/3+1)+1 := by omega
      rw [he, Nat.pow_succ]
      rw [hm'] at hs
      exact Nat.le_trans hs (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left 2 hp)

-- If M>u, then M/(1+(M-1)/u^2) >= u. Cross-multiplied.
theorem inversion_parseval_bridge (M u : Nat) (hu : 1≤u) (hM : u<M) :
    u*(u*u+M-1) ≤ M*u*u := by
  obtain ⟨t, rfl⟩ : ∃ t, M=u+1+t := ⟨M-u-1, by omega⟩
  have hsum : u*u+(u+1+t)-1 = u*u+u+t := by omega
  rw [hsum]
  have hcomm : t*u ≤ t*u*u := by
    simpa using Nat.mul_le_mul_left (t*u) hu
  calc
    u*(u*u+u+t) = (u+1)*u*u+t*u := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul]
      ac_rfl
    _ ≤ (u+1)*u*u+t*u*u := by omega
    _ = (u+1+t)*u*u := by simp only [Nat.add_mul, Nat.add_assoc]

-- Exact remaining rank cases, not enumeration of vector subsets.
def residualCandidate (m d a : Nat) : Prop :=
  0<m ∧ 2≤d ∧ d≤m ∧ a<m ∧ m/3 < m-a ∧
  need a < 3^(d-1) ∧ 2^d < need m ∧ 2*m < 3^d ∧
  2^(m-a) < 3^d ∧
  3^d*4^(m-a) ≤ (need m-1)*(4^(m-a)+3^d-1)

instance (m d a : Nat) : Decidable (residualCandidate m d a) := by
  unfold residualCandidate; infer_instance

theorem small_sieve : ∀ (m a : Fin 18) (d : Fin 7),
    ¬residualCandidate m.val d.val a.val := by decide

theorem rank_cutoff : ∀ m : Fin 18, need m ≤ 2^7 := by decide

theorem rank_one : ∀ m : Fin 2, need m.val ≤ 2^m.val := by decide

#print axioms need_equiv
#print axioms one_outside
#print axioms three_cosets
#print axioms quotient_cut
#print axioms triple_step
#print axioms large_cutoff
#print axioms inversion_parseval_bridge
#print axioms small_sieve
#print axioms rank_cutoff
#print axioms rank_one

end ExponentThree112
