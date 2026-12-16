import Std

namespace BalancedContraction115

-- A balanced batch can be subtracted from all layouts without changing
-- numerical word synchronization. In particular a positive event remains
-- positive because its own label is outside all removed pairs.
theorem common_reduced (d a b : Nat) (hab : a=b) : d-2*a=d-2*b := by omega

theorem positive_retained (d k : Nat) (h : 2*k+1≤d) : 1≤d-2*k := by omega

theorem even_large_retained (d k : Nat) (h : 2*k+1≤d) (hp : d%2=0) :
    2≤d-2*k ∧ (d-2*k)%2=0 := by omega

theorem occupancy_shift (p k : Nat) (h : 2*k≤p) : (p-2*k+1)/2=(p+1)/2-k := by omega

def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => fall n k * (n-k)

def fac : Nat → Nat
  | 0 => 1
  | n+1 => fac n*(n+1)

theorem fall_mono (a b k : Nat) (hab : a≤b) : fall a k≤fall b k := by
  induction k with
  | zero => simp [fall]
  | succ k ih => exact Nat.mul_le_mul ih (by omega)

theorem fall_factorial (n k : Nat) (hk : k≤n) :
    fall n k * fac (n-k)=fac n := by
  induction k with
  | zero => simp [fall]
  | succ k ih =>
    have h0 : k≤n := by omega
    have h1 : n-k=(n-(k+1))+1 := by omega
    calc
      fall n (k+1) * fac (n-(k+1)) = fall n k * ((n-k)*fac (n-(k+1))) := by
        simp [fall,Nat.mul_assoc]
      _ = fall n k * fac (n-k) := by
        conv => lhs; arg 2; rw [h1]
        conv => rhs; arg 2; rw [h1]
        simp [fac,Nat.mul_comm]
      _ = fac n := ih h0

theorem factorial_contraction (P H k : Nat) (hP : P≤H) (hk : k≤H) :
    fall P k*fac (H-k)≤fac H := by
  exact Nat.le_trans (Nat.mul_le_mul_right _ (fall_mono _ _ _ hP)) (by rw [fall_factorial H k hk]; exact Nat.le_refl _)

-- If each bad batch contains at least one spoiled label, the number
-- of bad batches is bounded by the total number of spoiled labels.
def spoiled (xs : List Nat) : Nat := xs.countP (fun n => decide (0<n))

theorem spoiled_le (xs : List Nat) : spoiled xs≤xs.sum := by
  induction xs with
  | nil => simp [spoiled]
  | cons n xs ih =>
    simp only [spoiled,List.countP_cons,List.sum_cons] at *
    by_cases h : 0<n <;> simp [h] <;> omega

-- Integer, denominator-cleared form of the averaged certificate.
theorem weighted_certificate (N T W U loss rhs : Nat) (hwu : U<W)
    (hloss : U≤loss) (hs : rhs+loss=W)
    (hc : N*(W-U)≤T*rhs) : N≤T := by
  have hr : rhs≤W-U := by omega
  have h := Nat.le_trans hc (Nat.mul_le_mul_left T hr)
  exact Nat.le_of_mul_le_mul_right h (by omega)

#print axioms common_reduced
#print axioms positive_retained
#print axioms even_large_retained
#print axioms occupancy_shift
#print axioms fall_mono
#print axioms fall_factorial
#print axioms factorial_contraction
#print axioms spoiled_le
#print axioms weighted_certificate
end BalancedContraction115
