import Std

namespace LeafCycle103

def psum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => psum f n + f n

theorem sum_le (f : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ 1) : psum f n ≤ n := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
    rw [psum]
    have hb := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    omega

theorem saturation (f : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ 1)
    (hs : psum f n = n) : ∀ i, i < n → f i = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hb := sum_le f n (fun i hi => h i (by omega))
    have hn := h n (by omega)
    rw [psum] at hs
    have hlast : f n = 1 := by omega
    have hprefix : psum f n = n := by omega
    intro i hi
    by_cases he : i = n
    · simpa [he] using hlast
    · exact ih (fun j hj => h j (by omega)) hprefix i (by omega)

theorem cycle_constant (n : Nat) (a b : Nat → Nat)
    (hu : ∀ i, i < n → a i + b i = 1)
    (hv : ∀ i, i+1 < n → a i + b (i+1) = 1) :
    ∀ i, i < n → a i = a 0 ∧ b i = b 0 := by
  intro i
  induction i with
  | zero => intro _; exact ⟨rfl,rfl⟩
  | succ i ih =>
    intro hi
    have hp := ih (by omega)
    have h1 := hu i (by omega)
    have h2 := hu (i+1) (by omega)
    have h3 := hv i (by omega)
    exact ⟨by omega, by omega⟩

theorem sum_constant (f : Nat → Nat) (n c : Nat)
    (h : ∀ i, i < n → f i = c) : psum f n = n*c := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
    rw [psum, ih (fun i hi => h i (by omega)), h n (by omega), Nat.succ_mul]

-- A has r heavy x^2 edges and 2r light x^0 edges. B has 3r x^1 edges.
-- At x-capacity 2r+s, 0<s<r, B is impossible. A needs at least 2r-s fresh edges.
theorem no_integer_packing (r s : Nat) (hr : 0 < s) (hs : s < r)
    (a b : Nat → Nat) (t : Nat)
    (hu : ∀ i, i < 3*r → a i + b i = 1)
    (hv : ∀ i, i+1 < 3*r → a i + b (i+1) = 1)
    (ht : t ≤ psum a (3*r) - psum a r)
    (hcost : 2*psum a r + psum b (3*r) + (psum a (3*r) - psum a r) ≤ 2*r+s+t) :
    2*r-s ≤ t := by
  have hc := cycle_constant (3*r) a b hu hv
  have hA := sum_constant a (3*r) (a 0) (fun i hi => (hc i hi).1)
  have hAh := sum_constant a r (a 0) (fun i hi => (hc i (by omega)).1)
  have hB := sum_constant b (3*r) (b 0) (fun i hi => (hc i hi).2)
  rw [hA, hAh] at ht
  rw [hA, hAh, hB] at hcost
  have h0 := hu 0 (by omega)
  have ha : a 0 = 0 ∨ a 0 = 1 := by omega
  rcases ha with ha | ha
  · have hb : b 0 = 1 := by omega
    simp [ha, hb] at ht hcost
    omega
  · have hb : b 0 = 0 := by omega
    simp [ha, hb] at hcost
    omega

-- At rational weight s/r on B and (r-s)/r on A, all light A edges use y^ell.
-- Multiplying through by r gives a literal r-th-power factorization certificate.
theorem root_cost (r s : Nat) (hs : s ≤ r) :
    (r-s)*(2*r) + s*(3*r) = r*(2*r+s) := by
  have h : r-s+s = r := by omega
  calc
    (r-s)*(2*r) + s*(3*r) = ((r-s)+s)*(2*r) + s*r := by
      rw [show 3*r = 2*r+r by omega, Nat.mul_add, ← Nat.add_assoc, ← Nat.add_mul]
    _ = r*(2*r+s) := by rw [h, Nat.mul_add, Nat.mul_comm s r]

theorem root_fresh (r s ell : Nat) :
    (r-s)*(2*r)*ell = r*(2*(r-s)*ell) := by
  simp [Nat.mul_comm, Nat.mul_left_comm]

-- The integer and rational fresh-exponent thresholds differ by s*ell.
theorem gap (r s ell : Nat) (hr : 0 < s) (hs : s < r) (he : 0 < ell) :
    2*(r-s)*ell < (2*r-s)*ell := by
  apply Nat.mul_lt_mul_of_pos_right _ he
  omega

#print axioms saturation
#print axioms cycle_constant
#print axioms sum_constant
#print axioms no_integer_packing
#print axioms root_cost
#print axioms root_fresh
#print axioms gap

end LeafCycle103
