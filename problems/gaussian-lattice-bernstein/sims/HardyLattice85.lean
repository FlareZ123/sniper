import Std

namespace HardyLattice85

def sumUpTo (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | k + 1 => sumUpTo f k + f (k + 1)

def geometric (a : Nat) (m : Nat) : Nat := sumUpTo (fun j => a ^ j) m

-- The exact finite-scale geometric budget, not an asymptotic approximation.
theorem geometric_le (a m : Nat) (ha : 2 ≤ a) : geometric a m ≤ 2 * a ^ m := by
  induction m with
  | zero => simp [geometric, sumUpTo]
  | succ m ih =>
    unfold geometric at *
    simp only [sumUpTo, Nat.pow_succ]
    have h := Nat.mul_le_mul_left (a ^ m) ha
    omega

theorem sumUpTo_mono (f g : Nat → Nat) (m : Nat)
    (h : ∀ j ≤ m, f j ≤ g j) : sumUpTo f m ≤ sumUpTo g m := by
  induction m with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ m ih =>
    simp only [sumUpTo]
    exact Nat.add_le_add (ih (fun j hj => h j (by omega))) (h (m+1) (Nat.le_refl _))

theorem sumUpTo_scale (c : Nat) (f : Nat → Nat) (m : Nat) :
    sumUpTo (fun j => c * f j) m = c * sumUpTo f m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [sumUpTo, ih, Nat.mul_add]

-- If the t-cells at each finer scale cost a factor 2^d, all intermediate
-- levels together cost at most twice the finest-level bound.
theorem intermediate_cells (d n c m : Nat) (hd : 1 ≤ d) (cells : Nat → Nat)
    (h : ∀ j ≤ m, cells j ≤ (n*c) * (2^d)^j) :
    sumUpTo cells m ≤ 2 * (n*c) * (2^d)^m := by
  have hbase : 2 ≤ 2^d := by
    cases d with
    | zero => omega
    | succ d =>
      rw [Nat.pow_succ]
      have hp : 0 < 2 ^ d := Nat.pow_pos (by decide)
      omega
  calc
    sumUpTo cells m ≤ sumUpTo (fun j => (n*c) * (2^d)^j) m := sumUpTo_mono _ _ _ h
    _ = (n*c) * geometric (2^d) m := sumUpTo_scale _ _ _
    _ ≤ (n*c) * (2 * (2^d)^m) := Nat.mul_le_mul_left _ (geometric_le _ _ hbase)
    _ = 2 * (n*c) * (2^d)^m := by ac_rfl

-- The ratio of largest compact-packet radius to finest retained wavelength
-- is O(kappa^2). Raising that dyadic ratio to dimension d gives kappa^(2d).
theorem ratio_power (d m A kappa : Nat) (h : 2^m ≤ A * kappa^2) :
    (2^d)^m ≤ A^d * kappa^(2*d) := by
  calc
    (2^d)^m = (2^m)^d := by rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm d m]
    _ ≤ (A*kappa^2)^d := Nat.pow_le_pow_left h d
    _ = A^d * kappa^(2*d) := by rw [Nat.mul_pow, ← Nat.pow_mul]

-- The retained coarse and intermediate budgets ADD. In particular no
-- product of the resonance block length and the lattice volume occurs.
theorem total_budget (d n c m A kappa L coarse : Nat) (hd : 1 ≤ d)
    (cells : Nat → Nat)
    (hcell : ∀ j ≤ m, cells j ≤ (n*c) * (2^d)^j)
    (hratio : 2^m ≤ A*kappa^2)
    (hcoarse : coarse ≤ n*c*L) :
    sumUpTo cells m + coarse ≤ n*c*(2*A^d*kappa^(2*d)+L) := by
  have h1 := intermediate_cells d n c m hd cells hcell
  have h2 := Nat.mul_le_mul_left (2*(n*c)) (ratio_power d m A kappa hratio)
  calc
    sumUpTo cells m + coarse ≤ (2*(n*c)*(2^d)^m) + n*c*L := Nat.add_le_add h1 hcoarse
    _ ≤ (2*(n*c)*(A^d*kappa^(2*d))) + n*c*L := Nat.add_le_add_right h2 _
    _ = n*c*(2*A^d*kappa^(2*d)+L) := by rw [Nat.mul_add]; congr 1; ac_rfl

#print axioms geometric_le
#print axioms sumUpTo_mono
#print axioms sumUpTo_scale
#print axioms intermediate_cells
#print axioms ratio_power
#print axioms total_budget

end HardyLattice85
