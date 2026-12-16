import Std

/-! Exact finite-difference algebra for sparse-decomposition obstruction.
The Lp analytic estimates and finite-dimensional conditioning are proved in
its companion manuscript; this file checks the all-order discrete core. -/
namespace CircuitDifference43

def D : Nat → (Int → Int) → Int → Int
  | 0, f, x => f x
  | n+1, f, x => D n f (x+1) - D n f x

theorem D_comp (a b : Nat) (f : Int → Int) (x : Int) :
    D (a+b) f x = D b (D a f) x := by
  induction b generalizing x with
  | zero => rfl
  | succ b ih =>
    change D (a+b) f (x+1) - D (a+b) f x = _
    rw [ih, ih]
    rfl

theorem D_shift (n : Nat) (f : Int → Int) (t x : Int) :
    D n (fun y => f (y+t)) x = D n f (x+t) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [D, ih]
    rw [show x+1+t = x+t+1 by omega]

theorem D_add (n : Nat) (f g : Int → Int) (x : Int) :
    D n (fun y => f y + g y) x = D n f x + D n g x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [D, ih]; omega

theorem D_sub (n : Nat) (f g : Int → Int) (x : Int) :
    D n (fun y => f y - g y) x = D n f x - D n g x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [D, ih]; omega

theorem D_smul (n : Nat) (c : Int) (f : Int → Int) (x : Int) :
    D n (fun y => c*f y) x = c*D n f x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [D, ih, Int.mul_sub]

theorem D_const (n : Nat) (c x : Int) : D (n+1) (fun _ => c) x = 0 := by
  induction n generalizing x with
  | zero => simp [D]
  | succ n ih =>
    change D (n+1) (fun _ => c) (x+1) - D (n+1) (fun _ => c) x = 0
    rw [ih, ih]
    decide

theorem D_zero_of_prev (n : Nat) (f : Int → Int)
    (h : ∀ x, D n f x = 0) : ∀ a x, D (n+a) f x = 0 := by
  intro a x
  rw [D_comp]
  have he : D n f = (fun _ => 0) := funext h
  rw [he]
  cases a with
  | zero => rfl
  | succ a => exact D_const a 0 x

-- The exact discrete Leibniz rule for a linear factor.
theorem D_mul_x (n : Nat) (f : Int → Int) (x : Int) :
    D (n+1) (fun y => y*f y) x =
      x*D (n+1) f x + (Int.ofNat (n+1))*D n f (x+1) := by
  induction n generalizing x with
  | zero =>
    simp only [D, Nat.zero_add, Int.ofNat_eq_natCast, Int.natCast_one, Int.one_mul,
      Int.add_mul, Int.mul_sub]
    omega
  | succ n ih =>
    -- Unfold only the outer difference, retaining the lower iterates.
    change D (n+1) (fun y => y*f y) (x+1) - D (n+1) (fun y => y*f y) x = _
    rw [ih, ih]
    change (x+1)*D (n+1) f (x+1) + (Int.ofNat (n+1))*D n f (x+1+1) -
      (x*D (n+1) f x + (Int.ofNat (n+1))*D n f (x+1)) =
      x*(D (n+1) f (x+1)-D (n+1) f x) + (Int.ofNat (n+2))*D (n+1) f (x+1)
    have he : D (n+1) f (x+1) = D n f (x+1+1) - D n f (x+1) := rfl
    rw [show Int.ofNat (n+2) = Int.ofNat (n+1)+1 by rfl]
    simp only [Int.add_mul, Int.mul_sub, Int.one_mul]
    -- Use the defining identity only for the extra term from (x+1).
    have hh : (Int.ofNat (n+1))*D (n+1) f (x+1) =
        (Int.ofNat (n+1))*D n f (x+1+1) - (Int.ofNat (n+1))*D n f (x+1) := by
      rw [he, Int.mul_sub]
    omega

theorem D_pow_zero (j : Nat) (x : Int) : D (j+1) (fun y => y^j) x = 0 := by
  induction j generalizing x with
  | zero => simp [D]
  | succ j ih =>
    have he : (fun y : Int => y^(j+1)) = (fun y => y * y^j) := by
      funext y
      rw [Int.pow_succ, Int.mul_comm]
    rw [he, D_mul_x]
    rw [ih, show D (j+1+1) (fun y : Int => y^j) x = 0 from
      D_zero_of_prev (j+1) _ ih 1 x]
    simp

theorem moment_null (r j : Nat) (h : j < r) (x : Int) :
    D r (fun y => y^j) x = 0 := by
  have he : r = (j+1)+(r-(j+1)) := by omega
  rw [he]
  exact D_zero_of_prev (j+1) _ (D_pow_zero j) _ x

-- Every high-order difference is a sum of translates of a lower-order
-- difference, by repeated application of the defining signed difference.
-- This is the operator identity used for the sharp upper construction.
theorem sparse_decompose (n m : Nat) (h : m ≤ n) (f : Int → Int) (x : Int) :
    D n f x = D (n-m) (D m f) x := by
  rw [show n=m+(n-m) by omega, D_comp]
  congr 1 <;> omega

-- Independent finite checks of the first nontrivial three-point case.
example (f : Int → Int) (x : Int) :
    D 2 f x = f (x+2) - 2*f (x+1) + f x := by
  simp only [D]; rw [show x+1+1=x+2 by omega]; omega

#print axioms D_comp
#print axioms D_shift
#print axioms D_mul_x
#print axioms D_pow_zero
#print axioms moment_null
#print axioms sparse_decompose
end CircuitDifference43
