import Std

-- All inputs are integer counts, except s and t are represented by their
-- numerators over c.  This verifies the nonnegative cross-product core.
theorem branchDeficit (m a c f : Int) (hm : 1 ≤ m) (ha : 1 ≤ a)
    (hc : 0 ≤ c) (hf : a-1 ≤ f) (hn : m+1 ≤ a+c) :
    m*a-c ≤ (m+1)*f := by
  have h1 : 0 ≤ (m+1)*(f-(a-1)) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem crossCore (s t d m a c l e b : Int)
    (hs : 1 ≤ s) (ht : 0 ≤ t) (hts : t ≤ s)
    (hm : 1 ≤ m) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hl : 0 ≤ l) (hla : a-1 ≤ l) (he : 0 ≤ e) (hb : 0 ≤ b)
    (hn : m+1 ≤ a+c) :
    0 ≤ t*(b+c-m*a)+(s+m)*(s*l+e) := by
  have hsml : 0 ≤ s*l+e := by
    have := Int.mul_nonneg (show 0 ≤ s by omega) hl
    omega
  by_cases h : m*a ≤ c
  · have h1 := Int.mul_nonneg ht (show 0 ≤ b+c-m*a by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ s+m by omega) hsml
    omega
  · have ha1 : 1 ≤ a := by
      by_cases az : a=0
      · simp [az] at h
        omega
      · omega
    have h0 := branchDeficit m a c l hm ha1 hc hla hn
    have h1 : 0 ≤ (s-1)*l := Int.mul_nonneg (by omega) hl
    have h2 : 0 ≤ (s-t)*(m*a-c) := Int.mul_nonneg (by omega) (by omega)
    have h3 : 0 ≤ s*((s+m)*l-(m*a-c)) := by
      apply Int.mul_nonneg (by omega)
      grind
    have h4 : 0 ≤ t*b := Int.mul_nonneg ht hb
    have h5 : 0 ≤ (s+m)*e := Int.mul_nonneg (by omega) he
    grind

-- Actual rational-normalized core with s,t scaled by positive c0:
-- s=S/c0 and t=T/c0.  After multiplying the expression by c0^2,
-- this is the exact integer sign needed in the proof.
theorem scaledCrossCore (S T c0 m a c l e b : Int)
    (hc0 : 0 < c0) (hs : c0 ≤ S) (ht : 0 ≤ T) (hts : T ≤ S)
    (hm : 1 ≤ m) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hl : 0 ≤ l) (hla : a-1 ≤ l) (he : 0 ≤ e) (hb : 0 ≤ b)
    (hn : m+1 ≤ a+c) :
    0 ≤ T*(b+c0*(c-m*a))+(S+m*c0)*(S*l+c0*e) := by
  have hS : 0 ≤ S := by omega
  have hSc : 0 ≤ S+m*c0 := by
    have := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ c0 by omega)
    omega
  have hSl : 0 ≤ S*l+c0*e := by
    have := Int.mul_nonneg hS hl
    have := Int.mul_nonneg (show 0 ≤ c0 by omega) he
    omega
  by_cases h : m*a ≤ c
  · have h1 := Int.mul_nonneg ht (show 0 ≤ b+c0*(c-m*a) by
      have := Int.mul_nonneg (show 0 ≤ c0 by omega) (show 0 ≤ c-m*a by omega)
      omega)
    have h2 := Int.mul_nonneg hSc hSl
    omega
  · have ha1 : 1 ≤ a := by
      by_cases az : a=0
      · simp [az] at h
        omega
      · omega
    have h0 := branchDeficit m a c l hm ha1 hc hla hn
    have h1 : 0 ≤ (S-c0)*l := Int.mul_nonneg (by omega) hl
    have h2 : 0 ≤ c0*(S-T)*(m*a-c) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    have h0c : 0 ≤ c0*((m+1)*l-(m*a-c)) := Int.mul_nonneg (by omega) (by omega)
    have h3 : 0 ≤ S*((S+m*c0)*l-c0*(m*a-c)) := by
      apply Int.mul_nonneg hS
      grind
    have h4 : 0 ≤ T*b := Int.mul_nonneg ht hb
    have h5 : 0 ≤ (S+m*c0)*(c0*e) := Int.mul_nonneg hSc (Int.mul_nonneg (by omega) he)
    grind

#print axioms branchDeficit
#print axioms crossCore
#print axioms scaledCrossCore
