import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace NilpotentProducts72

-- Exact truncated coefficient functions in (Z/729Z)[X]/(X^81).
-- For polynomial multiplication the coefficient at n<81 is the usual convolution.
abbrev P := Nat → Nat

def c27 : P := fun n => if n = 0 then 27 else 0
def x41 : P := fun n => if n = 41 then 1 else 0

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat :=
  if k ≤ n then fact n / (fact k * fact (n-k)) else 0

-- The coefficients of (3+X)^41 by the binomial theorem.
def h41 : P := fun n => if n ≤ 41 then (choose 41 n * 3^(41-n)) % 729 else 0

def mul (a b : P) (n : Nat) : Nat :=
  ((List.range (n+1)).foldl (fun s i => s + a i * b (n-i)) 0) % 729

-- All finite coefficients are checked by the kernel, not native_decide.
theorem c27_square : ∀ i : Fin 81, mul c27 c27 i.val = 0 := by decide
theorem x41_square : ∀ i : Fin 81, mul x41 x41 i.val = 0 := by decide
theorem h_square : ∀ i : Fin 81, mul h41 h41 i.val = 0 := by decide
theorem nonzero_product : mul (mul c27 x41) h41 80 = 243 := by decide
theorem c27_ne_x41 : c27 0 ≠ x41 0 := by decide
theorem h_ne_c27 : h41 41 ≠ c27 41 := by decide
theorem h_ne_x41 : h41 40 ≠ x41 40 := by decide

-- Exponent accounting in the uniform sharpness construction.
theorem residue_gap (p d a r : Nat) (hd : 2 ≤ d) (hr : 0 < r)
    (hrd : r < d) (hp : d*d < p) (hmod : (d*a) % p = r) : r < a := by
  apply Classical.byContradiction
  intro h
  have ha : a ≤ r := by omega
  have hsmall : d*a < p := calc
    d*a ≤ d*r := Nat.mul_le_mul_left d ha
    _ < d*d := Nat.mul_lt_mul_of_pos_left hrd (by omega)
    _ < p := hp
  rw [Nat.mod_eq_of_lt hsmall] at hmod
  have ha0 : 0 < a := by
    apply Classical.byContradiction
    intro h0
    have : a = 0 := by omega
    simp [this] at hmod
    omega
  have hle : d ≤ d*a := by
    simpa using Nat.mul_le_mul_left d (show 1 ≤ a by omega)
  omega

theorem exponent_slack (d ell r B : Nat) (hd : 2 ≤ d)
    (hrd : r < d) (hB : B = ell*d+1) : (d-1)*B+ell*(r+1) < d*B := by
  have h1 := Nat.mul_le_mul_left ell (show r+1 ≤ d by omega)
  have he : (d-1)*B+B = d*B := by
    calc
      (d-1)*B+B = (d-1)*B+1*B := by simp
      _ = ((d-1)+1)*B := by rw [Nat.add_mul]
      _ = d*B := by congr 1; omega
  omega

#print axioms c27_square
#print axioms x41_square
#print axioms h_square
#print axioms nonzero_product
#print axioms h_ne_x41
#print axioms residue_gap
#print axioms exponent_slack

end NilpotentProducts72
