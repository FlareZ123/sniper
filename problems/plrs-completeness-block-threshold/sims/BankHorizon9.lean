import Std
namespace BankHorizon9
theorem noLargeBuffer (P b : Nat → Int) (m k q : Nat)
    (hk : k + m ≤ q) (hbad : b (q+1) < 0)
    (hstep : ∀ n, P (n+1) = P n + b (n+1) - 1)
    (hpass : ∀ n, n ≤ q → 0 ≤ b n)
    (hheal : ∀ n, m+1 ≤ n →
      (∀ j, n-(m+1) ≤ j → j < n → 0 ≤ P j) → 1 ≤ b n) :
    P k < (m : Int) := by
  apply Int.lt_of_not_ge
  intro h0
  have hprefix : ∀ t, t ≤ m → (m : Int) - (t : Int) ≤ P (k+t) := by
    intro t
    induction t with
    | zero => simpa using h0
    | succ t ih =>
      intro ht
      have hp := ih (by omega)
      have hb := hpass (k+t+1) (by omega)
      have hs := hstep (k+t)
      have hh : (m:Int) - (t:Int) - 1 ≤ P (k+t+1) := by omega
      simpa [Nat.add_assoc, Int.sub_sub] using hh
  have hnonneg : ∀ t, t ≤ q+1-k → 0 ≤ P (k+t) := by
    intro t
    induction t using Nat.strongRecOn with
    | ind t ih =>
      intro ht
      by_cases hm : t ≤ m
      · have := hprefix t hm
        omega
      · have hb : 1 ≤ b (k+t) := by
          apply hheal _ (by omega)
          intro j hj hj'
          have hjk : k ≤ j := by omega
          have he : k+(j-k) = j := by omega
          rw [← he]
          exact ih (j-k) (by omega) (by omega)
        have hp := ih (t-1) (by omega) (by omega)
        have hs := hstep (k+(t-1))
        have he : k+(t-1)+1 = k+t := by omega
        rw [he] at hs
        omega
  have hlast : 1 ≤ b (q+1) := by
    apply hheal _ (by omega)
    intro j hj hj'
    have he : k+(j-k) = j := by omega
    rw [← he]
    exact hnonneg (j-k) (by omega)
  omega

theorem bankStep (T Tnext Eprev E K : Int)
    (h : Tnext = 2*T - (1+E-Eprev)) (hcap : E ≤ K) :
    2*(2*(T-1)+Eprev-K) ≤ 2*(Tnext-1)+E-K := by omega

theorem bankGrowth (Z : Nat → Int) (n : Nat)
    (hs : ∀ j, j < n → 2*Z j ≤ Z (j+1)) :
    (2:Int)^n * Z 0 ≤ Z n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun j hj => hs j (by omega))
    have hmul := Int.mul_le_mul_of_nonneg_left hp (show (0:Int) ≤ 2 by decide)
    rw [Int.pow_succ]
    have hstep := hs n (by omega)
    grind

theorem horizonBudget (a delta u v M K : Int)
    (ha : 0 < a) (hd : 1 ≤ delta) (hu : 0 < u) (hv : 0 < v)
    (hM : M < v) (hK : 0 < K)
    (h : a^4*delta*(v*u) ≤ K*M) :
    a^4*u < K := by
  have hpow : 0 ≤ a^4 := Int.pow_nonneg (by omega)
  have h1 := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ a^4*v*u from Int.mul_nonneg (Int.mul_nonneg hpow (by omega)) (by omega))
  have h2 := Int.mul_lt_mul_of_pos_left hM hK
  have h3 : (a^4*u)*v < K*v := by grind
  exact Int.lt_of_mul_lt_mul_right h3 (by omega)
end BankHorizon9
#print axioms BankHorizon9.noLargeBuffer
#print axioms BankHorizon9.bankStep
#print axioms BankHorizon9.bankGrowth
#print axioms BankHorizon9.horizonBudget
