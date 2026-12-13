import Std

set_option maxHeartbeats 0

namespace BelowMass13

-- A large cumulative surplus cannot disappear during a nonnegative block.
theorem buffer_starts (p b : Nat → Int) (k m : Nat)
    (step : ∀ n, p (n+1) = p n + b (n+1) - 1)
    (hp : (m : Int) ≤ p k)
    (hb : ∀ i, i ≤ k+m → 0 ≤ b i) :
    ∀ j, j ≤ m → (m : Int) - (j : Int) ≤ p (k+j) := by
  intro j
  induction j with
  | zero => intro _; simpa using hp
  | succ j ih =>
    intro hj
    have hj0 : j ≤ m := by omega
    have hbj := hb (k+j+1) (by omega)
    have h := ih hj0
    change (m : Int) - ((j+1 : Nat) : Int) ≤ p (k+j+1)
    rw [step]
    omega

-- The integrated literal Brown recurrence gives the hypothesis `tail`:
-- if the preceding m+1 cumulative surpluses are nonnegative then b_n>=1.
theorem buffer_propagates (p b : Nat → Int) (k m : Nat)
    (step : ∀ n, p (n+1) = p n + b (n+1) - 1)
    (tail : ∀ n, m+1 ≤ n →
      (∀ j, n-(m+1) ≤ j → j < n → 0 ≤ p j) → 1 ≤ b n)
    (hp : (m : Int) ≤ p k)
    (hb : ∀ i, i ≤ k+m → 0 ≤ b i) :
    ∀ n, k ≤ n → 0 ≤ p n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hkn
    by_cases hn : n ≤ k+m
    · have h := buffer_starts p b k m step hp hb (n-k) (by omega)
      have heq : k+(n-k) = n := by omega
      rw [heq] at h
      omega
    · have hprev : ∀ j, n-(m+1) ≤ j → j<n → 0 ≤ p j := by
        intro j hj hjn
        exact ih j hjn (by omega)
      have hbn := tail n (by omega) hprev
      have hpred := ih (n-1) (by omega) (by omega)
      have h := step (n-1)
      have hn' : n-1+1=n := by omega
      rw [hn'] at h
      omega

theorem buffer_complete (p b : Nat → Int) (k m : Nat)
    (step : ∀ n, p (n+1) = p n + b (n+1) - 1)
    (tail : ∀ n, m+1 ≤ n →
      (∀ j, n-(m+1) ≤ j → j < n → 0 ≤ p j) → 1 ≤ b n)
    (hp : (m : Int) ≤ p k)
    (hb : ∀ i, i ≤ k+m → 0 ≤ b i) :
    ∀ n, 0 ≤ b n := by
  intro n
  by_cases hn : n ≤ k+m
  · exact hb n hn
  · have h := tail n (by omega) (by
      intro j hj hjn
      exact buffer_propagates p b k m step tail hp hb j (by omega))
    omega

-- New necessary bound for every delayed counterexample (any root).
theorem delayed_prefix_mass (p b total : Nat → Int) (k m : Nat)
    (hk : k ≤ m)
    (step : ∀ n, p (n+1) = p n + b (n+1) - 1)
    (tail : ∀ n, m+1 ≤ n →
      (∀ j, n-(m+1) ≤ j → j < n → 0 ≤ p j) → 1 ≤ b n)
    (pdef : ∀ n, p n = total n - ((n : Int)+1))
    (pass : ∀ i, i ≤ 2*m → 0 ≤ b i)
    (bad : ∃ n, b n < 0) :
    total k ≤ (m : Int)+(k : Int) := by
  by_cases h : total k ≤ (m : Int)+(k : Int)
  · exact h
  · have hp : (m : Int) ≤ p k := by rw [pdef]; omega
    have hb : ∀ i, i ≤ k+m → 0 ≤ b i := by
      intro i hi; exact pass i (by omega)
    obtain ⟨n, hn⟩ := bad
    have hnon := buffer_complete p b k m step tail hp hb n
    omega

-- Weighted doubling recurrence: bound by the unweighted remaining gap mass.
private theorem double_step (p x y s b : Int)
    (hp : 1 ≤ p) (hb : 0 ≤ b) (h : p*(2*y-s) ≤ 2*x) :
    (2*p)*(2*y-(s+b)) ≤ 2*(2*x-b) := by
  have hpb : b ≤ p*b := by
    have h0 := Int.mul_nonneg (show 0 ≤ p-1 by omega) hb
    simp [Int.sub_mul] at h0
    omega
  have heq : (2*p)*(2*y-(s+b)) = 2*(p*(2*y-s))-2*(p*b) := by
    simp [Int.mul_sub, Int.mul_add, Int.mul_assoc]
    omega
  rw [heq]
  omega

theorem doubling_mass (T S b : Nat → Int) (a d : Nat)
    (hT : ∀ n, T (n+1) = 2*T n-b n)
    (hS : ∀ n, S (n+1) = S n+b n)
    (hb : ∀ n, a ≤ n → 0 ≤ b n) :
    (2:Int)^d * (2*T a-(S (a+d)-S a)) ≤ 2*T (a+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hp : (1:Int) ≤ 2^d := by
      have hpos : (0:Int) < 2^d := Int.pow_pos (by decide : (0:Int) < 2)
      omega
    have h := double_step (2^d) (T (a+d)) (T a)
      (S (a+d)-S a) (b (a+d)) hp (hb _ (by omega)) ih
    change (2:Int)^(d+1) * (2*T a-(S (a+d+1)-S a)) ≤ 2*T (a+d+1)
    rw [hT, hS, Int.pow_succ, Int.mul_comm ((2:Int)^d) 2]
    have hs : S (a+d)+b (a+d)-S a = S (a+d)-S a+b (a+d) := by omega
    rw [hs]
    exact h

-- Integer mass budget yields the concrete exponential lower bound.
theorem doubling_budget (T S b : Nat → Int) (a d : Nat) (M : Int)
    (hT : ∀ n, T (n+1) = 2*T n-b n)
    (hS : ∀ n, S (n+1) = S n+b n)
    (hb : ∀ n, a ≤ n → 0 ≤ b n)
    (mass : S (a+d)-S a ≤ 2*M) :
    (2:Int)^d*(T a-M) ≤ T (a+d) := by
  have h := doubling_mass T S b a d hT hS hb
  have hpos : (0:Int) ≤ 2^d := Int.pow_nonneg (by decide : (0:Int) ≤ 2)
  have hmul := Int.mul_le_mul_of_nonneg_left (show 2*(T a-M) ≤ 2*T a-(S (a+d)-S a) by omega) hpos
  have heq : (2:Int)^d*(2*(T a-M)) = 2*((2:Int)^d*(T a-M)) := by
    rw [← Int.mul_assoc, Int.mul_comm ((2:Int)^d) 2, Int.mul_assoc]
  rw [heq] at hmul
  omega

-- Necessary scalar residual bound, using positive dyadic residual delta.
theorem residual_scale (m e M ell s N delta R T : Int)
    (hm : 1 ≤ m) (he : 2 ≤ e) (hM : 1 ≤ M) (hell : 1 ≤ ell)
    (hs : 1 ≤ s) (hN : N ≤ s) (hd : 1 ≤ delta)
    (hsm : s ≤ M*(m+e))
    (hR : R = m+e+N+delta-1)
    (_hT : 0 ≤ T) (h : delta*T ≤ ell*s*R) :
    T ≤ ell*M*(M+1)*(m+e)*(m+e) := by
  have hscale : R ≤ delta*((M+1)*(m+e)) := by
    have h0 : R ≤ (M+1)*(m+e)+delta-1 := by
      simp [Int.add_mul] at *
      omega
    have h1 := Int.mul_nonneg (show 0 ≤ delta-1 by omega)
      (show 0 ≤ (M+1)*(m+e)-1 by
        have hh := Int.mul_le_mul_of_nonneg_right (show (1:Int) ≤ M+1 by omega) (show 0 ≤ m+e by omega)
        simp at hh
        omega)
    simp [Int.sub_mul, Int.mul_sub] at h1
    omega
  have h1 := Int.mul_le_mul_of_nonneg_left hscale (show 0 ≤ ell*s by exact Int.mul_nonneg (by omega) (by omega))
  have h2 := Int.mul_le_mul_of_nonneg_left hsm (show 0 ≤ ell by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ delta*((M+1)*(m+e)) by
      exact Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (by omega)))
  have h4 : delta*T ≤ delta*(ell*M*(M+1)*(m+e)*(m+e)) := by
    calc
      delta*T ≤ ell*s*R := h
      _ ≤ ell*s*(delta*((M+1)*(m+e))) := h1
      _ ≤ (ell*(M*(m+e)))*(delta*((M+1)*(m+e))) := h3
      _ = delta*(ell*M*(M+1)*(m+e)*(m+e)) := by ac_rfl
  exact Int.le_of_mul_le_mul_left h4 (by omega)

#print axioms buffer_starts
#print axioms buffer_propagates
#print axioms buffer_complete
#print axioms delayed_prefix_mass
#print axioms doubling_mass
#print axioms doubling_budget
#print axioms residual_scale

end BelowMass13
