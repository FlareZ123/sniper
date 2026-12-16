import Std
namespace BankCutoff100

-- The three-coordinate dyadic block majorant used in the cutoff certificate.
theorem block2 (x y z : Int) (hx : x ≤ 2*y) (hy : y ≤ 2*z) :
    10*(x+y+z) ≤ 7*(x+2*y+2*z) := by omega

theorem block3 (x y z : Int) (hx : x ≤ 2*y) (hy : y ≤ 2*z) :
    11*(x+y+z) ≤ 7*(x+2*y+3*z) := by omega

def sumI (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumI f n + f n

theorem sumI_sub (f g : Nat → Int) (n : Nat) :
    sumI (fun i => f i - g i) n = sumI f n - sumI g n := by
  induction n with
  | zero => simp [sumI]
  | succ n ih => simp only [sumI, ih]; omega

theorem sumI_const (a : Int) (n : Nat) :
    sumI (fun _ => a) n = (n:Int)*a := by
  induction n with
  | zero => simp [sumI]
  | succ n ih => simp [sumI, ih, Int.natCast_succ, Int.add_mul]

-- Exact moment identity W=sum_(j=1)^(m-1) P_j-P_m+2.
-- Here P_j is cumulative r mass, M_j cumulative c mass, P_1=2.
theorem first_moment (P M r : Nat → Int) (m : Nat)
    (hP : P 1 = 2)
    (hp : ∀ i, P (i+1) = P i + r (i+1))
    (hm : ∀ i, 1 ≤ i → M (i+1) = P i + 1 - r (i+1)) :
    sumI (fun j => M (j+2)-1) m = sumI (fun j => P (j+1)) m - P (m+1)+2 := by
  induction m with
  | zero => simp [sumI, hP]
  | succ m ih =>
    simp only [sumI, ih]
    have h1 := hp (m+1)
    have h2 := hm (m+1) (by omega)
    rw [show m+1+1=m+2 by omega] at h1 h2 ⊢
    omega

-- Weighted-buffer inequality with retained positive source term H.
-- If A=P_m-delta and W<=sum_upper-A+1, the exact mass cap follows.
theorem retained_mass (A W t H S delta : Int)
    (hw : t*A+H ≤ W) (hupper : W ≤ S-A-delta+2) (hd : 1 ≤ delta) :
    (t+1)*A ≤ S+1-H := by
  rw [Int.add_mul, Int.one_mul]
  omega

-- The signed negative-gap predecessor dual bound is sharpened by retaining
-- the exact s+delta*T residual.  This scalar lemma is the final exclusion.
theorem dual_exclusion (Q s T delta W w0 sup : Int)
    (hq : 0 < Q) (hT : 0 ≤ T) (hd : 1 ≤ delta)
    (hs : s ≤ sup) (hW : Q ≤ W)
    (h : Q*(s+delta*T) ≤ s*W-w0) :
    Q*T ≤ sup*(W-Q)-w0 := by
  have hdt := Int.mul_le_mul_of_nonneg_right hd hT
  simp only [Int.one_mul] at hdt
  have h1 := Int.mul_le_mul_of_nonneg_left hdt (Int.le_of_lt hq)
  have h2 := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ W-Q by omega)
  rw [Int.mul_add, ← Int.mul_assoc] at h
  rw [Int.mul_comm Q s] at h
  rw [Int.mul_comm Q delta, Int.mul_assoc, Int.mul_comm delta (Q*T)] at h
  -- commute the product in h1 to the same parenthesization
  rw [← Int.mul_assoc, Int.mul_comm Q delta, Int.mul_assoc, Int.mul_comm delta (Q*T)] at h1
  rw [Int.mul_sub, Int.mul_sub] at h2
  rw [Int.mul_sub]
  omega

end BankCutoff100
#print axioms BankCutoff100.block2
#print axioms BankCutoff100.block3
#print axioms BankCutoff100.first_moment
#print axioms BankCutoff100.retained_mass
#print axioms BankCutoff100.dual_exclusion
