import Std
import Lean
set_option maxHeartbeats 0
namespace GolombScale118

def window (a : Nat → Nat) (r n : Nat) : Nat :=
  ((List.range r).map (fun j => a (n-j))).sum

theorem sum_bounds (f : Nat → Nat) (r lo hi : Nat)
    (hl : ∀ j, j < r → lo ≤ f j) (hh : ∀ j, j < r → f j ≤ hi) :
    r*lo ≤ ((List.range r).map f).sum ∧
    ((List.range r).map f).sum ≤ r*hi := by
  induction r with
  | zero => simp
  | succ r ih =>
    have h := ih (fun j hj => hl j (by omega)) (fun j hj => hh j (by omega))
    have l := hl r (by omega)
    have u := hh r (by omega)
    simp only [List.range_succ, List.map_append, List.map_singleton,
      List.sum_append, List.sum_singleton, Nat.succ_mul]
    omega

theorem window_bounds (a : Nat → Nat) (r M n : Nat)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x + M) :
    window a r n ≤ r*a n ∧ r*a n ≤ window a r n + r*M := by
  have lower (j : Nat) (hj : j < r) : a n - M ≤ a (n-j) := by
    have h := mono n (n-j+r) (by omega)
    have h' := step (n-j)
    omega
  have upper (j : Nat) (hj : j < r) : a (n-j) ≤ a n := mono _ _ (by omega)
  have h := sum_bounds (fun j => a (n-j)) r (a n-M) (a n) lower upper
  unfold window
  constructor
  · exact h.2
  · have hm : a n ≤ (a n-M)+M := by omega
    have hmul := Nat.mul_le_mul_left r hm
    rw [Nat.mul_add] at hmul
    omega

theorem iterated_step (a : Nat → Nat) (r M : Nat)
    (step : ∀ x, a (x+r) ≤ a x + M) (x k : Nat) :
    a (x+r*k) ≤ a x+k*M := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := step (x+r*k)
    rw [Nat.mul_succ, Nat.succ_mul, ← Nat.add_assoc]
    omega

theorem exact_scale (a : Nat → Nat) (r M n : Nat)
    (mono : ∀ x y, x ≤ y → a x ≤ a y)
    (step : ∀ x, a (x+r) ≤ a x+M)
    (self : ∀ k, a (window a r k) = k)
    (hm : M ≤ r) :
    window a r n ≤ a (r*n) ∧
    a (r*n) ≤ window a r n + M*M ∧
    a (r*n) ≤ r*a n+r*M ∧
    r*a n ≤ a (r*n)+r*M := by
  let s := window a r n
  let t := window a r s
  have hs : a s = n := self n
  have ht : a t = s := self s
  have h0 := window_bounds a r M n mono step
  have h1 := window_bounds a r M s mono step
  change t ≤ r*a s ∧ r*a s ≤ t+r*M at h1
  rw [hs] at h1
  have l := mono t (r*n) h1.1
  have u := mono (r*n) (t+r*M) h1.2
  have h2 := iterated_step a r M step t M
  rw [ht] at l h2
  have h3 := Nat.mul_le_mul_right M hm
  change s ≤ r*a n ∧ r*a n ≤ s+r*M at h0
  change s ≤ a (r*n) ∧ a (r*n) ≤ s+M*M ∧
    a (r*n) ≤ r*a n+r*M ∧ r*a n ≤ a (r*n)+r*M
  omega


def geo (r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => r*geo r k+1

theorem geo_exact (r k : Nat) (hr : 1 ≤ r) :
    r^k = (r-1)*geo r k+1 := by
  induction k with
  | zero => simp [geo]
  | succ k ih =>
    rw [Nat.pow_succ, ih, geo, Nat.add_mul, Nat.one_mul, Nat.mul_add,
      Nat.mul_one]
    have h : (r-1)*geo r k*r = (r-1)*(r*geo r k) := by
      simp only [Nat.mul_assoc, Nat.mul_comm r (geo r k)]
    omega

theorem iterate_defect (a : Nat → Nat) (r C : Nat)
    (low : ∀ n, r*a n ≤ a (r*n)+C)
    (high : ∀ n, a (r*n) ≤ r*a n+C)
    (n k : Nat) :
    a (r^k*n) ≤ r^k*a n + C*geo r k ∧
    r^k*a n ≤ a (r^k*n)+C*geo r k := by
  induction k with
  | zero => simp [geo]
  | succ k ih =>
    have h := high (r^k*n)
    have l := low (r^k*n)
    have hu := Nat.mul_le_mul_left r ih.1
    have hl := Nat.mul_le_mul_left r ih.2
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm r (r^k)] at hu hl
    have he : r*C*geo r k = C*(r*geo r k) := by
      rw [Nat.mul_comm r C, Nat.mul_assoc]
    have hh : r*(r^k*n) = r^(k+1)*n := by
      rw [Nat.pow_succ, Nat.mul_comm (r^k) r, Nat.mul_assoc]
    rw [hh] at h l
    rw [Nat.pow_succ, geo, Nat.mul_add, Nat.mul_one]
    rw [← Nat.mul_assoc] at hu hl
    rw [he] at hu hl
    rw [Nat.pow_succ] at h l
    omega

#print axioms geo_exact
#print axioms iterate_defect

#print axioms sum_bounds
#print axioms window_bounds
#print axioms iterated_step
#print axioms exact_scale
end GolombScale118
