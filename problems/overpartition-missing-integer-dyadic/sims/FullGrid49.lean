import Std

namespace FullGrid49

-- The zero-before-birth convention is f(-1)=0.
def diff (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | n+1 => f (n+1) - f n

def pref (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref f n + f n

theorem prefix_diff (f : Nat → Int) (n : Nat) : pref (diff f) (n+1) = f n := by
  induction n with
  | zero => simp [pref, diff]
  | succ n ih => simp only [pref, diff] at ih ⊢; omega

theorem vertical_telescoping (f : Nat → Int) (n : Nat) :
    2 * pref (diff f) (n+1) + diff f (n+1) = f n + f (n+1) := by
  rw [prefix_diff]
  simp [diff]
  omega

-- 5^n = 1 mod 4, for all n (not a table of bounded powers).
theorem pow5_mod4 (n : Nat) : (5 : Int)^n % 4 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ, Int.mul_emod, ih]; decide

-- The even coefficient makes 5-power weighting invisible modulo 8.
theorem pow5_even_weight (k d : Int) (n : Nat) :
    (2*k*5^n*d) % 8 = (2*k*d) % 8 := by
  have h : (5 : Int)^n = 1+4*((5 : Int)^n/4) := by
    have := pow5_mod4 n
    omega
  rw [h]
  rw [Int.mul_add, Int.add_mul, Int.mul_one]
  rw [show 2*k*(4*((5 : Int)^n/4))*d = 8*(k*((5 : Int)^n/4)*d) by
    calc
      2*k*(4*((5 : Int)^n/4))*d = (2*4)*(k*((5 : Int)^n/4)*d) := by ac_rfl
      _ = 8*(k*((5 : Int)^n/4)*d) := by rw [show (2 : Int)*4=8 by decide]]
  rw [Int.add_emod]
  simp

-- Weighted telescope after multiplying by any even H.
theorem weighted_prefix (f : Nat → Int) (k : Int) (n : Nat) :
    pref (fun v => 2*k*5^v*diff f v) n % 8 = pref (fun v => 2*k*diff f v) n % 8 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pref]
    rw [Int.add_emod, Int.add_emod (pref (fun v => 2*k*diff f v) n), ih, pow5_even_weight]

theorem prefix_linear (f : Nat → Int) (k : Int) (n : Nat) :
    pref (fun v => k*f v) n = k*pref f n := by
  induction n with
  | zero => simp [pref]
  | succ n ih => simp only [pref, ih, Int.mul_add]

-- Four sign cases become two independent parity bits in the old prime box.
def pm (b : Bool) : Int := if b then -1 else 1

def bit (b : Bool) : Int := if b then 1 else 0

theorem old_prime_box : ∀ (l h g c : Bool),
  (pm l * (pm h - 1 + pm g * (pm h * pm c - 1))) % 8 =
  (4 * bit (h && !g) - 2*pm l*pm h*pm g*bit c) % 8 := by decide

-- At genus rank two the lower-corner and horizontal signs disappear.
theorem old_semiprime_box : ∀ (l h g c : Bool),
  (2 * pm l * (pm h - 1 + pm g * (pm h * pm c - 1))) % 8 = (4*bit c) % 8 := by decide

theorem old_semiprime_birth : ∀ (l g : Bool),
  (2*pm l*(1+pm g)) % 8 = (4*(1+bit g)) % 8 := by decide

theorem new_semiprime_step : ∀ (l c : Bool),
  (2*pm l*(pm c-1)) % 8 = (4*bit c) % 8 := by decide

theorem old_triple_box : ∀ (l h g c : Bool),
  (4*pm l*(pm h-1+pm g*(pm h*pm c-1))) % 8 = 0 := by decide

theorem old_triple_birth : ∀ (l g : Bool),
  (4*pm l*(1+pm g)) % 8 = 0 := by decide

theorem new_triple_birth : ∀ (l : Bool), (4*pm l) % 8 = 4 := by decide

#print axioms vertical_telescoping
#print axioms pow5_mod4
#print axioms pow5_even_weight
#print axioms weighted_prefix
#print axioms prefix_linear
#print axioms old_prime_box
#print axioms old_semiprime_box
#print axioms old_semiprime_birth
#print axioms new_semiprime_step
#print axioms old_triple_box
#print axioms old_triple_birth
#print axioms new_triple_birth

end FullGrid49
