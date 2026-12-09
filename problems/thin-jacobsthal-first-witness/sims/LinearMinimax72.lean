import Lean

/- Integer inequalities used by the linear minimax proof. The analytic
   Fourier and matching arguments and finite-field proof are written in prose. -/

theorem switchForwardBound (k b i : Int) (hk : 0 <= k)
    (hb : 0 <= b) (hi : 64*i <= b) (hik : b <= k) :
    k*b <= 2*(k-2*i)*(b-2*i) := by
  have h1 : 4*(k-2*i) >= 3*k := by omega
  have h2 : 4*(b-2*i) >= 3*b := by omega
  have hn1 : 0 <= k-2*i := by omega
  have hn2 : 0 <= b-2*i := by omega
  have hm1 := Int.mul_le_mul_of_nonneg_right h1 hn2
  have hm2 := Int.mul_le_mul_of_nonneg_left h2 (show 0 <= 3*k by omega)
  have hm1' : 3*(k*(b-2*i)) <= 4*((k-2*i)*(b-2*i)) := by
    simpa only [Int.mul_assoc] using hm1
  have hm2' : 9*(k*b) <= 12*(k*(b-2*i)) := by
    calc
      9*(k*b) = (3*k)*(3*b) := by
        rw [show (9 : Int) = 3*3 by decide]
        ac_rfl
      _ <= (3*k)*(4*(b-2*i)) := hm2
      _ = 12*(k*(b-2*i)) := by
        rw [show (12 : Int) = 3*4 by decide]
        ac_rfl
  have hp := Int.mul_nonneg hk hb
  have heq : 2*(k-2*i)*(b-2*i) = 2*((k-2*i)*(b-2*i)) := Int.mul_assoc _ _ _
  omega

theorem switchRatio (b l i : Int) (hb : b = 128*l)
    (hl : 1 <= l) (hi : i <= 2*l) : 32*(i+2) <= b := by omega

theorem halfFejerDegree (m p : Int) (hp : 2*p >= m)
    (hp' : 2*p <= m+1) : 2*p-1 <= m := by omega

theorem halfFejerNumerator (m p : Int) (hm : 0 <= m)
    (hp : 2*p >= m) : 16*p*p-3*m*m >= m*m := by
  have hn : 0 <= 2*p-m := by omega
  have hn' : 0 <= 2*p+m := by omega
  have h := Int.mul_nonneg hn hn'
  have heq : (2*p-m)*(2*p+m) = 4*(p*p)-m*m := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add]
    have heq1 : (2*p)*(2*p) = 4*(p*p) := by
      rw [show (4 : Int) = 2*2 by decide]
      ac_rfl
    rw [heq1, Int.mul_comm m (2*p)]
    omega
  have h2 : 0 <= 4*(p*p)-m*m := heq ▸ h
  simp only [Int.mul_assoc]
  omega

theorem residualBudget (b s r ell q : Int)
    (hs : s <= b+r-1) (he : ell <= b-1+s)
    (hr : r <= q-2*b) : ell <= q := by omega

theorem splitCellSkip (b s h : Int) (hs : b <= s)
    (hh : 2*h <= b-1+s) : h <= s := by omega

theorem splitCellGap (i h w d g c : Int) (hd : 0 <= d)
    (hw : w <= i+h) (hg : i*d <= g) (hc : h*d <= c) :
    w*d <= g+c := by
  have h := Int.mul_le_mul_of_nonneg_right hw hd
  rw [Int.add_mul] at h
  omega

theorem primeSlopeNotOpposite (q h i l : Int)
    (hh : 2*h <= q-1) (hi : 1 <= i) (hi' : i <= h)
    (hl : 1 <= l) (hl' : l <= h) : 0 < i+l ∧ i+l < q := by omega

theorem weightPairBudget (m b q j k l : Int)
    (hm : 2 <= m) (hl : 1 <= l) (hb : b=128*l)
    (hq : m+2*b <= q) (hj : q <= j+1) (hk : k=2*j+1) :
    32*l <= k ∧ 2*m <= k ∧ b+1 <= k := by omega

theorem dirichletRemaining (k t : Int) (ht : 16*t <= k) :
    9*(2*k+3*t) <= 21*(k-t) := by omega

theorem bernoulliDecay : (5 : Nat)^4 * 2 < 6^4 := by decide

#print axioms switchForwardBound
#print axioms switchRatio
#print axioms halfFejerDegree
#print axioms halfFejerNumerator
#print axioms residualBudget
#print axioms splitCellSkip
#print axioms splitCellGap
#print axioms primeSlopeNotOpposite
#print axioms weightPairBudget
#print axioms dirichletRemaining
#print axioms bernoulliDecay
