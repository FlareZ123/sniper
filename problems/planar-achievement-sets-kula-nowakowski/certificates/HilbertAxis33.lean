import Std

namespace HilbertAxis33

-- Recursively sum a function over the 2^n sign rows, filling all positions
-- >= n with false. No sampling or finite bound on n is used.
def prepend (b : Bool) (f : Nat → Bool) : Nat → Bool
  | 0 => b
  | i+1 => f i

def sumRows : Nat → ((Nat → Bool) → Int) → Int
  | 0, F => F (fun _ => false)
  | n+1, F => sumRows n (fun f => F (prepend false f)) +
                sumRows n (fun f => F (prepend true f))

def sgn (b : Bool) : Int := if b then 1 else -1

theorem sumRows_congr (n : Nat) (F G : (Nat → Bool) → Int)
    (h : ∀ f, F f = G f) : sumRows n F = sumRows n G := by
  have hfg : F = G := funext h
  rw [hfg]

theorem sumRows_zero (n : Nat) : sumRows n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumRows,ih]

theorem sumRows_add (n : Nat) (F G : (Nat → Bool) → Int) :
    sumRows n (fun f => F f + G f) = sumRows n F + sumRows n G := by
  induction n generalizing F G with
  | zero => rfl
  | succ n ih =>
    simp only [sumRows,ih]
    omega

theorem sumRows_neg (n : Nat) (F : (Nat → Bool) → Int) :
    sumRows n (fun f => - F f) = -sumRows n F := by
  have h := sumRows_add n F (fun f => -F f)
  have hz : sumRows n (fun f => F f + -F f) = 0 := by
    rw [sumRows_congr n _ (fun _ => 0) (by intro f; omega),sumRows_zero]
  omega

theorem sumRows_one (n : Nat) : sumRows n (fun _ => 1) = (2:Int)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumRows,ih,Int.pow_succ]
    omega

theorem balanced (n i : Nat) (hi : i < n) :
    sumRows n (fun f => sgn (f i)) = 0 := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero =>
      simp only [sumRows,prepend,sgn,Bool.false_eq_true,if_false,if_true]
      have hn := sumRows_neg n (fun _ => 1)
      omega
    | succ i =>
      simp only [sumRows,prepend]
      have h := ih i (by omega)
      omega

-- Exactly half the rows have a prescribed coordinate positive, so their
-- signed sum in that coordinate is 2^(n-1).
theorem half_count (n i : Nat) (hi : i < n+1) :
    sumRows (n+1) (fun f => if f i then 1 else 0) = (2:Int)^n := by
  induction n generalizing i with
  | zero =>
    have hz : i = 0 := by omega
    subst i
    decide
  | succ n ih =>
    cases i with
    | zero =>
      change sumRows (n+1) (fun _ => 0) + sumRows (n+1) (fun _ => 1) = (2:Int)^(n+1)
      rw [sumRows_zero,sumRows_one]
      omega
    | succ i =>
      change sumRows (n+1) (fun f => if f i then 1 else 0) +
          sumRows (n+1) (fun f => if f i then 1 else 0) = (2:Int)^(n+1)
      rw [ih i (by omega),Int.pow_succ]
      omega

-- The other coordinates cancel among rows selected by a given bit.
theorem conditional_cancel (n i j : Nat) (hi : i < n) (hj : j < n)
    (hij : i ≠ j) : sumRows n (fun f => if f i then sgn (f j) else 0) = 0 := by
  induction n generalizing i j with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero =>
      cases j with
      | zero => contradiction
      | succ j =>
        simp [sumRows,prepend,sumRows_zero,balanced n j (by omega : j < n)]
    | succ i =>
      cases j with
      | zero =>
        simp only [sumRows,prepend,sgn,Bool.false_eq_true,if_false,if_true]
        have h : sumRows n (fun f => if f i then -1 else 0) =
            -sumRows n (fun f => if f i then 1 else 0) := by
          rw [← sumRows_neg]
          apply sumRows_congr
          intro f
          cases f i <;> decide
        rw [h]
        omega
      | succ j =>
        change sumRows n (fun f => if f i then sgn (f j) else 0) +
          sumRows n (fun f => if f i then sgn (f j) else 0) = 0
        rw [ih i j (by omega) (by omega) (by omega)]
        decide

theorem axis_extraction (n i j : Nat) (hi : i < n+1) (hj : j < n+1) :
    sumRows (n+1) (fun f => if f i then sgn (f j) else 0) =
      if i = j then (2:Int)^n else 0 := by
  by_cases h : i = j
  · subst j
    rw [if_pos rfl,← half_count n i hi]
    apply sumRows_congr
    intro f
    cases f i <;> decide
  · rw [if_neg h]
    exact conditional_cancel (n+1) i j hi hj h

#print axioms balanced
#print axioms half_count
#print axioms conditional_cancel
#print axioms axis_extraction
end HilbertAxis33
