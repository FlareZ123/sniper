import Std

namespace DeficitThreeDual103

-- All quantities may have been cleared of positive rational denominators.
theorem lower_scaled (D L alpha beta gamma hprev hcur v3 u1 u2 stock tail : Int)
    (hD : 0 ≤ D) (ha : 0 ≤ alpha)
    (bad : hcur-hprev+v3 ≤ -1)
    (rec : u2=hcur-3*hprev+v3)
    (future : tail ≤ alpha*u2+beta*u1+gamma)
    (kraft : 0 ≤ D*hcur-L*hprev-stock+tail) :
    (L+2*alpha-D)*hprev + D*v3 + stock ≤ beta*u1+gamma-(D+alpha) := by
  have h := Int.mul_le_mul_of_nonneg_left (show hcur ≤ hprev-v3-1 by omega) (show 0 ≤ D+alpha by omega)
  rw [rec] at future
  simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc, Int.mul_one] at h future ⊢
  have he : alpha*(3*hprev)=3*(alpha*hprev) := by simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  rw [he] at future
  omega

theorem top_scaled (D stock tail hcur : Int) (hD : 0 ≤ D)
    (bad : hcur ≤ -1) (kraft : 0 ≤ D*hcur-stock+tail) : D+stock ≤ tail := by
  have h := Int.mul_le_mul_of_nonneg_left bad hD
  simp at h
  omega

def sumN (n : Nat) (f : Nat → Int) : Int :=
  match n with
  | 0 => 0
  | n+1 => sumN n f + f n

theorem sumN_mono (n : Nat) (f g : Nat → Int)
    (h : ∀ i, i<n → f i ≤ g i) : sumN n f ≤ sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN]
    omega

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i+g i)=sumN n f+sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN,ih]; omega

theorem sumN_left (n : Nat) (c : Int) (f : Nat → Int) :
    sumN n (fun i => c*f i)=c*sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Int.mul_add]

theorem sumN_right (n : Nat) (c : Int) (f : Nat → Int) :
    sumN n (fun i => f i*c)=sumN n f*c := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN,ih,Int.add_mul]

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih]

theorem sumN_swap (nr nc : Nat) (f : Nat → Nat → Int) :
    sumN nr (fun r => sumN nc (fun i => f r i)) =
    sumN nc (fun i => sumN nr (fun r => f r i)) := by
  induction nr with
  | zero => simp [sumN,sumN_zero]
  | succ nr ih =>
    simp only [sumN,ih]
    rw [sumN_add]

-- Signed rows are allowed, including lower-bound rows with negative RHS.
-- Nonnegative variables and multipliers suffice. No LP solver is trusted.
theorem exact_dual (nr nc : Nat) (A : Nat → Nat → Int)
    (b u x o : Nat → Int) (d target : Int) (hd : 0<d)
    (hx : ∀ i, i<nc → 0≤x i)
    (hu : ∀ r, r<nr → 0≤u r)
    (rows : ∀ r, r<nr → sumN nc (fun i => A r i*x i)≤b r)
    (cols : ∀ i, i<nc → d*o i ≤ sumN nr (fun r => u r*A r i))
    (rhs : sumN nr (fun r => u r*b r)<d*target) :
    sumN nc (fun i => o i*x i)<target := by
  have h1 := sumN_mono nc (fun i => (d*o i)*x i)
    (fun i => (sumN nr (fun r => u r*A r i))*x i)
    (fun i hi => Int.mul_le_mul_of_nonneg_right (cols i hi) (hx i hi))
  have h2 := sumN_mono nr (fun r => u r*sumN nc (fun i => A r i*x i))
    (fun r => u r*b r) (fun r hr => Int.mul_le_mul_of_nonneg_left (rows r hr) (hu r hr))
  have e1 : sumN nc (fun i => (d*o i)*x i)=d*sumN nc (fun i => o i*x i) := by
    simp only [Int.mul_assoc,sumN_left]
  have e2 : sumN nc (fun i => sumN nr (fun r => u r*A r i)*x i)=
      sumN nr (fun r => u r*sumN nc (fun i => A r i*x i)) := by
    simp only [← sumN_right,Int.mul_assoc,← sumN_left]
    exact (sumN_swap nr nc (fun r i => u r*(A r i*x i))).symm
  rw [e1,e2] at h1
  have h3 : d*sumN nc (fun i => o i*x i) < d*target := by omega
  by_cases hn : sumN nc (fun i => o i*x i)<target
  · exact hn
  · have h4 := Int.mul_le_mul_of_nonneg_left (show target≤sumN nc (fun i => o i*x i) by omega) (show 0≤d by omega)
    omega

-- At p=2/5, S=8: 1 + stock = 1257/32, tail = 30016/864.
-- (The exact numerator of tail is computed independently by the Python runner.)
theorem cutoff_eight : (1257:Int)*864 > 30016*32 := by decide

#print axioms lower_scaled
#print axioms top_scaled
#print axioms sumN_swap
#print axioms exact_dual
#print axioms cutoff_eight
end DeficitThreeDual103
