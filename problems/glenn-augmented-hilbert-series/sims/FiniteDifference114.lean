import Std

namespace FiniteDifference114

/-- Backward finite differences at step q. -/
def diff (q : Int) (f : Int → Int) (x : Int) : Int := f x - f (x-q)

def diffN (q : Int) : Nat → (Int → Int) → Int → Int
  | 0, f => f
  | k+1, f => diff q (diffN q k f)

theorem diff_add (q : Int) (f g : Int → Int) (x : Int) :
    diff q (fun x => f x + g x) x = diff q f x + diff q g x := by
  simp [diff]; omega

theorem diff_shift (q h : Int) (f : Int → Int) (x : Int) :
    diff q (fun x => f (x-h)) x = diff q f (x-h) := by
  simp only [diff]
  rw [show x - h - q = x - q - h by omega]

theorem diff_const (q c x : Int) : diff q (fun _ => c) x = 0 := by
  simp [diff]

theorem diff_mul_x (q : Int) (f : Int → Int) (x : Int) :
    diff q (fun x => x * f x) x = x * diff q f x + q * f (x-q) := by
  simp only [diff, Int.mul_sub, Int.sub_mul]
  omega

theorem diffN_add (q : Int) (k : Nat) (f g : Int → Int) (x : Int) :
    diffN q k (fun x => f x + g x) x = diffN q k f x + diffN q k g x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => simp only [diffN, diff, ih]; omega

theorem diffN_shift (q h : Int) (k : Nat) (f : Int → Int) (x : Int) :
    diffN q k (fun x => f (x-h)) x = diffN q k f (x-h) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    simp only [diffN, diff, ih]
    rw [show x - h - q = x - q - h by omega]

theorem diffN_const (q c x : Int) (k : Nat) : diffN q (k+1) (fun _ => c) x = 0 := by
  induction k generalizing x with
  | zero => exact diff_const q c x
  | succ k ih =>
    change diffN q (k+1) (fun _ => c) x - diffN q (k+1) (fun _ => c) (x-q) = 0
    rw [ih, ih]
    rfl

/-- Discrete Leibniz identity for one linear factor. -/
theorem diffN_mul_x (q : Int) (k : Nat) (f : Int → Int) (x : Int) :
    diffN q (k+1) (fun x => x * f x) x =
      x * diffN q (k+1) f x + ((k+1 : Nat) : Int) * q * diffN q k f (x-q) := by
  induction k generalizing x with
  | zero => simp [diffN, diff_mul_x]
  | succ k ih =>
    change diffN q (k+1) (fun x => x*f x) x - diffN q (k+1) (fun x => x*f x) (x-q) =
      x * (diffN q (k+1) f x - diffN q (k+1) f (x-q)) +
        ((k+2 : Nat) : Int) * q * (diffN q k f (x-q) - diffN q k f (x-q-q))
    rw [ih, ih]
    have he : diffN q (k+1) f (x-q) = diffN q k f (x-q) - diffN q k f (x-q-q) := rfl
    rw [he]
    simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.natCast_succ, Int.one_mul]
    omega

/-- Horner form. The length of the coefficient list is one more than
    an upper bound on the degree. -/
def poly : List Int → Int → Int
  | [], _ => 0
  | c::cs, x => c + x * poly cs x

theorem diffN_poly (q : Int) (cs : List Int) (x : Int) :
    diffN q cs.length (poly cs) x = 0 := by
  induction cs generalizing x with
  | nil => rfl
  | cons c cs ih =>
    change diffN q (cs.length+1) (fun x => c+x*poly cs x) x = 0
    rw [diffN_add, diffN_const, diffN_mul_x]
    have he : diffN q (cs.length+1) (poly cs) x = 0 := by
      change diffN q cs.length (poly cs) x - diffN q cs.length (poly cs) (x-q) = 0
      rw [ih,ih]
      rfl
    rw [he, ih]
    simp

#print axioms diffN_mul_x
#print axioms diffN_poly

end FiniteDifference114
