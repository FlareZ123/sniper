import Lean

/- The exact top-width identity transports a derivative of order k of U
   directly to order k+1 of Z, without a transverse row sum. -/
namespace HexTopWidth16

def fd (f : Int -> Int) : Nat -> Int -> Int
  | 0, i => f i
  | k+1, i => fd f k (i+1) - fd f k i

theorem fd_succ_first (f : Int -> Int) (k : Nat) (i : Int) :
    fd f (k+1) i = fd (fun t => f (t+1) - f t) k i := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    change fd f (k+1) (i+1) - fd f (k+1) i =
      fd (fun t => f (t+1) - f t) k (i+1) -
      fd (fun t => f (t+1) - f t) k i
    rw [ih (i+1), ih i]

theorem fd_shift (f : Int -> Int) (k : Nat) (i s : Int) :
    fd (fun t => f (t+s)) k i = fd f k (i+s) := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    change fd (fun t => f (t+s)) k (i+1) - fd (fun t => f (t+s)) k i =
      fd f k (i+s+1) - fd f k (i+s)
    rw [ih (i+1), ih i]
    have he : i+1+s = i+s+1 := by omega
    rw [he]

theorem fd_neg (f : Int -> Int) (k : Nat) (i : Int) :
    fd (fun t => -f t) k i = -fd f k i := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    change fd (fun t => -f t) k (i+1) - fd (fun t => -f t) k i =
      -(fd f k (i+1) - fd f k i)
    rw [ih (i+1), ih i]
    omega

theorem fd_sub (f g : Int -> Int) (k : Nat) (i : Int) :
    fd (fun t => f t-g t) k i = fd f k i-fd g k i := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    change fd (fun t => f t-g t) k (i+1) - fd (fun t => f t-g t) k i =
      (fd f k (i+1)-fd f k i)-(fd g k (i+1)-fd g k i)
    rw [ih (i+1), ih i]
    omega

theorem top_width_gain (z u : Int -> Int)
    (h : forall i, u i = z (i-1) - z i) (k : Nat) (i : Int) :
    fd z (k+1) i = -fd u k (i+1) := by
  have he : (fun t => z (t+1)-z t) = (fun t => -u (t+1)) := by
    funext t
    rw [h (t+1)]
    have ht : t+1-1 = t := by omega
    rw [ht]
    omega
  rw [fd_succ_first, he]
  rw [fd_neg (fun t => u (t+1)), fd_shift]

theorem interior_width_gain (q u v : Int -> Int)
    (h : forall i, fd q 2 i = u (i+1)-v (i+1)) (k : Nat) (i : Int) :
    fd q (k+2) i = fd u k (i+1)-fd v k (i+1) := by
  induction k generalizing i with
  | zero => exact h i
  | succ k ih =>
    change fd q (k+2) (i+1)-fd q (k+2) i =
      (fd u k (i+1+1)-fd u k (i+1))-(fd v k (i+1+1)-fd v k (i+1))
    rw [ih (i+1), ih i]
    omega

/- Ratio of the normalized factorial majorants (k+1) versus (k+2).
   This is exactly the integer-cleared inequality (k+1)^2/(k+2)^2 >= 4/9. -/
theorem majorant_ratio (k : Int) (hk : 1 <= k) :
    4*(k+2)*(k+2) <= 9*(k+1)*(k+1) := by
  have h : 0 <= (k-1)*(5*k+7) := Int.mul_nonneg (by omega) (by omega)
  grind

/- Exact finite-interval telescoping identity with an explicit triangular
   sum. The second difference is applied to an already known derivative. -/
def pref (v : Int -> Int) (i : Int) : Nat -> Int
  | 0 => 0
  | n+1 => pref v i n + v (i+(n : Int))

def triangle (v : Int -> Int) (i : Int) : Nat -> Int
  | 0 => 0
  | n+1 => triangle v i n + pref v i n

theorem prefix_fd (v : Int -> Int) (i : Int) (n : Nat) :
    pref (fun t => fd v 1 t) i n = v (i+(n : Int))-v i := by
  induction n with
  | zero => simp [pref]
  | succ n ih =>
    rw [pref, ih]
    simp only [fd]
    have hn : ((n+1 : Nat) : Int) = (n : Int) + 1 := by omega
    rw [hn]
    have he : i+(n : Int)+1 = i+((n : Int)+1) := by omega
    rw [he]
    omega

theorem smoothing_identity (v : Int -> Int) (i : Int) (n : Nat) :
    v (i+(n : Int))-v i = (n : Int)*fd v 1 i +
      triangle (fun t => fd v 2 t) i n := by
  induction n with
  | zero => simp [triangle]
  | succ n ih =>
    rw [triangle]
    have hp : pref (fun t => fd v 2 t) i n =
        fd v 1 (i+(n : Int))-fd v 1 i := by
      exact prefix_fd (fun t => fd v 1 t) i n
    rw [hp]
    have hn : ((n+1 : Nat) : Int) = (n : Int) + 1 := by omega
    rw [hn]
    simp only [Int.add_mul, Int.one_mul]
    have he : i+((n : Int)+1) = i+(n : Int)+1 := by omega
    rw [he]
    have hs : fd v 1 (i+(n : Int)) = v (i+(n : Int)+1)-v (i+(n : Int)) := rfl
    omega

#print axioms top_width_gain
#print axioms interior_width_gain
#print axioms majorant_ratio
#print axioms smoothing_identity

end HexTopWidth16
