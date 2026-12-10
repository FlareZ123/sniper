import Std

namespace PowerHull23

-- Algebraic simplicity of every nonzero binomial root.  The identity is
-- over rational variables; the identical characteristic-zero argument
-- applies over the complex numbers in the manuscript.
theorem pow_ne_zero (x : Rat) (hx : x ≠ 0) (k : Nat) : x^k ≠ 0 := by
  induction k with
  | zero => simp [Rat.pow_zero]
  | succ k ih =>
    intro hz
    rw [Rat.pow_succ, Rat.mul_eq_zero] at hz
    exact hz.elim ih hx

theorem binomial_simple (c0 c1 x : Rat) (h : Nat) (hh : 0 < h)
    (hc0 : c0 ≠ 0) (hc1 : c1 ≠ 0) (root : c0+c1*x^h=0) :
    c1*(h:Rat)*x^(h-1) ≠ 0 := by
  have hn : (h:Rat) ≠ 0 := by
    have hp : (0:Rat) < (h:Rat) := Rat.natCast_pos.mpr hh
    grind
  have hx : x ≠ 0 := by
    intro hx
    obtain ⟨k,rfl⟩ : ∃ k, h=k+1 := ⟨h-1, by omega⟩
    rw [Rat.pow_succ, hx] at root
    simp at root
    exact hc0 (by grind)
  intro hz
  rw [Rat.mul_eq_zero, Rat.mul_eq_zero] at hz
  exact hz.elim (fun h => h.elim hc1 hn) (pow_ne_zero x hx _)

-- Endpoint block and two hull prefixes account for every degree.
theorem degree_exhaustion (n l r J K : Nat) (hl : l ≤ J) (hr : r ≤ K)
    (hn : J+K ≤ n) :
    l + (J-l) + (n-J-K) + (K-r) = n-r := by omega

-- Exact degenerate edge example.  The common on-edge polynomial has a
-- double root at +1; the first off-edge perturbation distinguishes the
-- cubic and quartic examples.  These are integer-scaled interpolation
-- polynomials (6 times the cubic, 24 times the quartic).
def B : Nat := 1000000

def cubic6 (b x : Int) : Int :=
  6 + 6*(-b-1)*x + 3*(-b^2+2*b+1)*x*(x-1) +
    (b^3+3*b^2-3*b-1)*x*(x-1)*(x-2)

def quartic24 (b x : Int) : Int :=
  4*cubic6 b x + (-5*b^3-6*b^2+4*b+1)*x*(x-1)*(x-2)*(x-3)

theorem cubic_values (b : Int) :
    cubic6 b 0 = 6 ∧ cubic6 b 1 = -6*b ∧
    cubic6 b 2 = -6*b^2 ∧ cubic6 b 3 = 6*b^3 ∧
    cubic6 b 4 = 6*(4*b^3+6*b^2-4*b-1) := by
  simp only [cubic6]; grind

theorem quartic_values (b : Int) :
    quartic24 b 0 = 24 ∧ quartic24 b 1 = -24*b ∧
    quartic24 b 2 = -24*b^2 ∧ quartic24 b 3 = 24*b^3 ∧
    quartic24 b 4 = -24*b^3 := by
  simp only [quartic24, cubic6]; grind

theorem first_off_edge_signs :
    6*(1000000:Int)^3 < cubic6 1000000 4 ∧
    cubic6 1000000 4 < 6*(1000000:Int)^4 ∧
    quartic24 1000000 4 = -24*(1000000:Int)^3 := by decide

theorem edge_factor (v : Rat) :
    1-v-v^2+v^3 = (1-v)^2*(1+v) := by grind

theorem local_edge_expansion (x t : Rat) :
    1-(1+t*x)-(1+t*x)^2+(1+t*x)^3 = t^2*(2*x^2+t*x^3) := by grind

-- Uniform strict tail bound: for every k >= 5 the interpolation envelope
-- 80*B^3*k^4 / B^k is strictly less than 1/B.  No finite cutoff scan.
theorem tail_base : 80*B^4*5^4 < B^5 := by decide

theorem tail_from5 (j : Nat) : 80*B^4*(5+j)^4 < B^(5+j) := by
  induction j with
  | zero => exact tail_base
  | succ j ih =>
    let k := 5+j
    have hk : 1 ≤ k := by omega
    have h1 : (k+1)^4 ≤ (2*k)^4 := Nat.pow_le_pow_left (by omega) 4
    change 80*B^4*(k+1)^4 < B^(k+1)
    calc
      80*B^4*(k+1)^4 ≤ 80*B^4*(2*k)^4 := Nat.mul_le_mul_left _ h1
      _ = (80*B^4*k^4)*16 := by rw [Nat.mul_pow]; change 80*B^4*(16*k^4) = _; ac_rfl
      _ < B^k*16 := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ ≤ B^k*B := Nat.mul_le_mul_left _ (by decide)
      _ = B^(k+1) := (Nat.pow_succ _ _).symm

theorem all_tail_bound (k : Nat) (h : 5 ≤ k) : 80*B^4*k^4 < B^k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
  exact tail_from5 j

#print axioms binomial_simple
#print axioms degree_exhaustion
#print axioms cubic_values
#print axioms quartic_values
#print axioms first_off_edge_signs
#print axioms edge_factor
#print axioms local_edge_expansion
#print axioms all_tail_bound

end PowerHull23
