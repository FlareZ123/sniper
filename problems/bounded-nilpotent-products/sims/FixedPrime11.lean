import Std

set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace FixedPrime11

-- The coefficient residue argument is independent of primality.
theorem residue_large (e r a Q H : Nat)
    (hr : 0 < r) (hre : r < e) (hrQ : r < Q)
    (ha : (e*a) % Q = r) (hQ : e*H ≤ Q) : H ≤ a := by
  apply Classical.byContradiction
  intro hn
  have hlt : a < H := by omega
  have he : 0 < e := by omega
  have hx : e*a < Q := Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hlt he) hQ
  rw [Nat.mod_eq_of_lt hx] at ha
  have ha0 : 0 < a := by
    apply Classical.byContradiction
    intro h
    have hzero : a = 0 := by omega
    simp [hzero] at ha
    omega
  have hx2 : e ≤ e*a := by
    simpa using Nat.mul_le_mul_left e (show 1 ≤ a by omega)
  omega

-- A nonzero digit above the threshold is enough: the chosen shift kills
-- the overshoot r while a large enough modulus protects the coefficient.
theorem coefficient_exponent (d ell B E j C : Nat)
    (hd : 1 ≤ d) (hj : j ≤ C) (hE : E = d*B)
    (hB : ell*C < B) : (d-1)*B+ell*j < E := by
  have hj' := Nat.mul_le_mul_left ell hj
  have he : (d-1)*B+B = d*B := by
    calc
      (d-1)*B+B = (d-1)*B+1*B := by simp
      _ = ((d-1)+1)*B := by rw [Nat.add_mul]
      _ = d*B := by congr 1; omega
  omega

-- Arbitrary fixed modulus exponent: E = d*q+r, B = ceil(E/d).
theorem arbitrary_exponent (d ell q r j C : Nat)
    (hd : 1 ≤ d) (hr : r < d) (hj : j ≤ C)
    (hq : ell*C+d ≤ q) :
    (d-1)*(q+(if r = 0 then 0 else 1))+ell*j < d*q+r := by
  have hj' := Nat.mul_le_mul_left ell hj
  have he : (d-1)*q+q = d*q := by
    calc
      (d-1)*q+q = (d-1)*q+1*q := by simp
      _ = ((d-1)+1)*q := by rw [Nat.add_mul]
      _ = d*q := by congr 1; omega
  split <;> simp_all [Nat.mul_add] <;> omega

-- Capacity inequality at large digit scales. No approximation is used.
theorem large_scale (d ell q u r : Nat)
    (hd : 1 ≤ d) (hell : 1 ≤ ell) (hr : 1 ≤ r)
    (hq : q = d*u+r) : (d*ell-1)*u ≤ ell*(q-1) := by
  have h1 : d*ell-1 ≤ d*ell := Nat.sub_le _ _
  have h2 := Nat.mul_le_mul_right u h1
  have h3 : d*u ≤ q-1 := by omega
  have h4 := Nat.mul_le_mul_left ell h3
  calc
    (d*ell-1)*u ≤ (d*ell)*u := h2
    _ = ell*(d*u) := by rw [Nat.mul_comm d ell, Nat.mul_assoc]
    _ ≤ ell*(q-1) := h4

-- Small digit scales: with u ≤ q/d + 1, use the one-factor slack.
-- The inequality is stated without division, so all arithmetic is exact.
theorem small_scale (d ell t q u : Nat)
    (hd : 1 ≤ d) (hell : 1 ≤ ell) (ht : t+1=d*ell)
    (hu : d*u ≤ q+d) (hq : d*(t+ell) ≤ q) : t*u ≤ ell*(q-1) := by
  have h1 := Nat.mul_le_mul_left t hu
  have h2 : d*t+d*ell ≤ q := by simpa [Nat.mul_add] using hq
  have h3 : d*ell*q = (t+1)*q := by rw [ht]
  have h4 : t*(d*u) = d*(t*u) := by rw [← Nat.mul_assoc, Nat.mul_comm t d, Nat.mul_assoc]
  have h5 : t*(q+d) = t*q+d*t := by rw [Nat.mul_add, Nat.mul_comm t d]
  have h6 : q = (q-1)+1 := by
    have hpos : 0 < d*ell := Nat.mul_pos (by omega) (by omega)
    have hqd : d*ell ≤ q := by omega
    omega
  have h7 : (d*ell)*q = (d*ell)*(q-1)+d*ell := by
    calc
      (d*ell)*q = (d*ell)*((q-1)+1) := congrArg (fun x => (d*ell)*x) h6
      _ = (d*ell)*(q-1)+d*ell := by rw [Nat.mul_add, Nat.mul_one]
  have h8 : (d*ell)*(q-1) = d*(ell*(q-1)) := by rw [Nat.mul_assoc]
  have h9 : (t+1)*q = t*q+q := by rw [Nat.add_mul, Nat.one_mul]
  have h10 : d*(t*u) ≤ d*(ell*(q-1)) := by omega
  exact Nat.le_of_mul_le_mul_left h10 (by omega)

-- Concrete older-source witness: compute literal truncated modular coefficients.
-- Build the shifted polynomial by repeated multiplication, not factorial division.
abbrev Poly := Nat → Nat
def mul (a b : Poly) (n : Nat) : Nat :=
  ((List.range (n+1)).foldl (fun s i => s + a i * b (n-i)) 0) % 729
def c27 : Poly := fun n => if n = 0 then 27 else 0
def x41 : Poly := fun n => if n = 41 then 1 else 0
-- Use a Pascal row computed once to avoid exponentially repeated recursion.
def row : Nat → List Nat
  | 0 => [1]
  | n+1 => let r := row n; List.zipWith (· + ·) (0::r) (r++[0])
def h : Poly := fun n => ((row 41)[n]?.getD 0 * 3^(41-n)) % 729
theorem c27_square : ∀ i : Fin 81, mul c27 c27 i.val = 0 := by decide
theorem x41_square : ∀ i : Fin 81, mul x41 x41 i.val = 0 := by decide
theorem h_square : ∀ i : Fin 81, mul h h i.val = 0 := by decide
theorem nonzero_product : mul (mul c27 x41) h 80 = 243 := by decide
theorem c27_ne_x41 : c27 0 ≠ x41 0 := by decide
theorem h_ne_c27 : h 41 ≠ c27 41 := by decide
theorem h_ne_x41 : h 40 ≠ x41 40 := by decide

#print axioms residue_large
#print axioms coefficient_exponent
#print axioms arbitrary_exponent
#print axioms large_scale
#print axioms small_scale
#print axioms c27_square
#print axioms x41_square
#print axioms h_square
#print axioms nonzero_product
#print axioms c27_ne_x41
#print axioms h_ne_c27
#print axioms h_ne_x41
end FixedPrime11
