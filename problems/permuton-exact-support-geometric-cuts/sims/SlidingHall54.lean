import Std

namespace SlidingHall54
-- All weights are natural numbers; real-weight extension in the analytic proof.
def total (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total x n+x n

def run (mask : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => if mask n then run mask n+1 else 0

def curUse (mask : Nat → Bool) (s : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => if mask n then curUse mask s n+s n else 0

def wins (L : Nat) (mask : Nat → Bool) (n : Nat) : Nat :=
  total (fun j => if L < run mask (j+1) then 1 else 0) n

def used (mask : Nat → Bool) (s : Nat → Nat) (n : Nat) : Nat :=
  total (fun j => if mask j then s j else 0) n

theorem run_le (mask : Nat → Bool) (n : Nat) : run mask n≤n := by
  induction n with
  | zero => simp [run]
  | succ n ih => simp only [run]; split <;> omega

theorem run_debt (L : Nat) (mask : Nat → Bool) (a s : Nat → Nat)
    (ha : ∀ i, a i≤L) (hs : ∀ i, 1+a (i+1)≤a i+s i) (n : Nat) :
    run mask n+a n≤L+curUse mask s n := by
  induction n with
  | zero => simpa [run,curUse] using ha 0
  | succ n ih =>
    have h := hs n
    have hb := ha (n+1)
    cases hm : mask n <;> simp only [run,curUse,hm,ite_true,ite_false,Bool.false_eq_true] <;> omega

-- Completed high-run windows are charged only to completed high-run slack.
-- This formulation avoids subtraction of the current run's used mass.
theorem charge_invariant (L : Nat) (mask : Nat → Bool) (a s : Nat → Nat)
    (ha : ∀ i, a i≤L) (hs : ∀ i, 1+a (i+1)≤a i+s i) (n : Nat) :
    wins L mask n+curUse mask s n≤used mask s n+(run mask n-L) := by
  induction n with
  | zero => simp [wins,used,run,curUse,total]
  | succ n ih =>
    have hcur := run_debt L mask a s ha hs n
    unfold wins used at *
    cases hm : mask n <;> simp only [total,run,curUse,hm,ite_true,ite_false,Bool.false_eq_true] at *
    · simp at *; omega
    · by_cases h : L < run mask n+1 <;> simp only [h,ite_true,ite_false] <;> omega

theorem high_window_charge (L : Nat) (mask : Nat → Bool) (a s : Nat → Nat)
    (ha : ∀ i, a i≤L) (hs : ∀ i, 1+a (i+1)≤a i+s i) (n : Nat) :
    wins L mask n≤used mask s n := by
  have h := charge_invariant L mask a s ha hs n
  have hc := run_debt L mask a s ha hs n
  omega

def backMin (w : Nat → Nat) (j : Nat) : Nat → Nat
  | 0 => w j
  | l+1 => min (w j) (backMin w (j-1) l)

def winMin (L : Nat) (w : Nat → Nat) (j : Nat) : Nat :=
  if j<L then 0 else backMin w j L

def positive (w : Nat → Nat) (j : Nat) : Bool := decide (0<w j)

def decWeight (w : Nat → Nat) (j : Nat) : Nat := w j-1

theorem backMin_pos (w : Nat → Nat) (j L : Nat) (hj : L≤j) :
    0<backMin w j L ↔ L<run (positive w) (j+1) := by
  induction L generalizing j with
  | zero =>
    simp only [backMin,run,positive]
    by_cases h : 0<w j <;> simp [h]
  | succ l ih =>
    have hprev : l≤j-1 := by omega
    have hpos := ih (j-1) hprev
    have he : j-1+1=j := by omega
    rw [he] at hpos
    simp only [backMin,run,positive,decide_eq_true_eq]
    by_cases h : 0<w j
    · simp [h,Nat.lt_min,hpos]
    · simp [show w j=0 by omega]

theorem winMin_pos (L : Nat) (w : Nat → Nat) (j : Nat) :
    0<winMin L w j ↔ L<run (positive w) (j+1) := by
  by_cases h : j<L
  · have hr := run_le (positive w) (j+1)
    simp [winMin,h,show ¬L<run (positive w) (j+1) by omega]
  · simp [winMin,h,backMin_pos w j L (by omega)]

theorem backMin_dec (w : Nat → Nat) (j L : Nat) :
    backMin (decWeight w) j L = backMin w j L-1 := by
  induction L generalizing j with
  | zero => rfl
  | succ l ih =>
    simp only [backMin,decWeight,ih]
    omega

theorem winMin_dec (L : Nat) (w : Nat → Nat) (j : Nat) :
    winMin L (decWeight w) j=winMin L w j-1 := by
  unfold winMin
  split
  · rfl
  · exact backMin_dec w j L

theorem winMin_le (L : Nat) (w : Nat → Nat) (j : Nat) : winMin L w j≤w j := by
  unfold winMin
  split
  · omega
  · cases L with
    | zero => simp [backMin]
    | succ l => exact Nat.min_le_left _ _

def cost (w s : Nat → Nat) (n : Nat) := total (fun j => w j*s j) n

def lower (L : Nat) (w : Nat → Nat) (n : Nat) := total (winMin L w) n

theorem cost_dec (w s : Nat → Nat) (n : Nat) :
    cost w s n=cost (decWeight w) s n+used (positive w) s n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold cost used at *
    simp only [total,ih,decWeight,positive,decide_eq_true_eq]
    by_cases h : 0<w n
    · have hmul : w n*s n=(w n-1)*s n+s n := by
        calc
          w n*s n = ((w n-1)+1)*s n := congrArg (fun x => x*s n) (by omega)
          _ = (w n-1)*s n+s n := by rw [Nat.add_mul,Nat.one_mul]
      simp only [h,ite_true,hmul]
      omega
    · have hz : w n=0 := by omega
      simp [hz]

theorem lower_dec (L : Nat) (w : Nat → Nat) (n : Nat) :
    lower L w n=lower L (decWeight w) n+wins L (positive w) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold lower wins at *
    simp only [total,ih,winMin_dec]
    by_cases h : L<run (positive w) (n+1)
    · have hp := (winMin_pos L w n).mpr h
      simp [h]; omega
    · have hp : ¬0<winMin L w n := fun hp => h ((winMin_pos L w n).mp hp)
      simp [h]; omega

theorem cost_zero (w s : Nat → Nat) (n : Nat) (hw : ∀ j, j<n → w j=0) :
    cost w s n=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := hw n (by omega)
    have hi := ih (fun j hj => hw j (by omega))
    simp [cost,total,h,cost] at hi ⊢
    exact hi

theorem lower_zero (L : Nat) (w : Nat → Nat) (n : Nat) (hw : ∀ j, j<n → w j=0) :
    lower L w n=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hn : winMin L w n=0 := by have := winMin_le L w n; rw [hw n (by omega)] at this; omega
    have hi := ih (fun j hj => hw j (by omega))
    simpa [lower,total,hn] using hi

-- Exact lower bound for arbitrary nonnegative integer weights, with no
-- monotonicity assumption. Each high-weight run pays for its full windows.
theorem weighted_window_lower (B n L : Nat) (w a s : Nat → Nat)
    (hw : ∀ j, j<n → w j≤B) (ha : ∀ j, a j≤L)
    (hs : ∀ j, 1+a (j+1)≤a j+s j) : lower L w n≤cost w s n := by
  induction B generalizing w with
  | zero =>
    have hz : ∀ j, j<n → w j=0 := fun j hj => Nat.eq_zero_of_le_zero (hw j hj)
    rw [lower_zero L w n hz,cost_zero w s n hz]; omega
  | succ B ih =>
    have hd : ∀ j, j<n → decWeight w j≤B := by
      intro j hj; have h := hw j hj; simp [decWeight]; omega
    have hrec := ih (decWeight w) hd
    have hmask := high_window_charge L (positive w) a s ha hs n
    rw [lower_dec,cost_dec]
    omega

#print axioms run_debt
#print axioms high_window_charge
#print axioms winMin_pos
#print axioms backMin_dec
#print axioms cost_dec
#print axioms lower_dec
#print axioms weighted_window_lower
end SlidingHall54
