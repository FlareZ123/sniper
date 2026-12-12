import Std
namespace Aperiodic83

-- Multiplying the integer bound by four avoids all rounding ambiguity.
theorem imbalance_arithmetic (a b u : Nat) (h : a = b + u) :
    2 * (a * (a+1) + b * (b+1)) = (a+b)*(a+b+2) + u*u := by
  subst a
  grind

theorem enough_imbalance (a b u x y z : Nat)
    (h : a = b+u) (hu : 3 <= u)
    (hx : a*(a+1) <= 2*x) (hy : b*(b+1) <= 2*y)
    (hz : x+y <= z+1) : (a+b)*(a+b+2)+4 <= 4*z := by
  have hi := imbalance_arithmetic a b u h
  have hu2 : 9 <= u*u := Nat.mul_le_mul hu hu
  omega

-- The one-unit gap for u=1 and u=2 is closed by strict Kneser.
theorem one_unpaired_strict (a b x y z : Nat)
    (h : a = b+1)
    (hxy : a*(a+1) + b*(b+1)+2 <= 2*(x+y))
    (hz : x+y <= z) : (a+b)*(a+b+2)+4 <= 4*z := by
  have hi := imbalance_arithmetic a b 1 h
  omega

theorem two_unpaired_strict (a b x y z : Nat)
    (h : a = b+2)
    (hx : a*(a+1) <= 2*x) (hy : b*(b+1) <= 2*y)
    (hz : x+y <= z) : (a+b)*(a+b+2)+4 <= 4*z := by
  have hi := imbalance_arithmetic a b 2 h
  omega

theorem strong_halves (a b u x y z : Nat) (h : a = b+u)
    (hx : a*(a+1)+2 <= 2*x) (hy : b*(b+1)+2 <= 2*y)
    (hz : x+y <= z+1) : (a+b)*(a+b+2)+4 <= 4*z := by
  have hi := imbalance_arithmetic a b u h
  omega

theorem symmetric_strict (b x z : Nat) (hx : b*(b+1) <= 2*x)
    (hz : 2*x+1 <= z) : (2*b)*(2*b+2)+4 <= 4*z := by
  have hi := imbalance_arithmetic b b 0 (by omega)
  rw [show 2*b = b+b by omega]
  omega

-- All cyclic steps have an unambiguous lift inside an interval shorter
-- than half the cyclic order.  This is the only modular arithmetic used.
theorem no_wrap (q L x d y : Nat)
    (hq : 2*L < q) (hx : x <= L) (hd : d <= L)
    (he : y = (x+d)%q) : y = x+d := by
  have hlt : x+d < q := by omega
  rw [Nat.mod_eq_of_lt hlt] at he
  exact he

theorem path_lift (q L : Nat) (ds : List Nat) (start : Nat)
    (hq : 2*L < q) (hstart : start <= L)
    (hsteps : ∀ d ∈ ds, d <= L)
    (hwalk : ∀ k, k <= ds.length -> (start + (ds.take k).sum)%q <= L) :
    start + ds.sum <= L := by
  induction ds generalizing start with
  | nil => simpa using hstart
  | cons d ds ih =>
    have hd : d <= L := hsteps d (by simp)
    have hfirst := hwalk 1 (by simp)
    simp at hfirst
    have hl : start+d < q := by omega
    rw [Nat.mod_eq_of_lt hl] at hfirst
    have htail : ∀ k, k <= ds.length -> (start+d + (ds.take k).sum)%q <= L := by
      intro k hk
      have hw := hwalk (k+1) (by simp; omega)
      simpa [List.take_succ_cons, Nat.add_assoc] using hw
    have hstepstail : ∀ e ∈ ds, e <= L := by
      intro e he
      exact hsteps e (by simp [he])
    have hr := ih (start+d) hfirst hstepstail htail
    simpa [Nat.add_assoc] using hr

-- The k-th increasing positive step is at least k, in summed form.
theorem increasing_sum (xs : List Nat) (k : Nat)
    (hs : xs.Pairwise (· < ·)) (hk : ∀ x ∈ xs, k <= x) :
    xs.length * (2*k) + xs.length * (xs.length-1) <= 2*xs.sum := by
  induction xs generalizing k with
  | nil => simp
  | cons x xs ih =>
    have hx : k <= x := hk x (by simp)
    rw [List.pairwise_cons] at hs
    have htail : ∀ y ∈ xs, k+1 <= y := by
      intro y hy
      have hh := hs.1 y hy
      omega
    have h := ih (k+1) hs.2 htail
    simp only [List.length_cons, List.sum_cons]
    cases hn : xs.length with
    | zero => simp [hn] at *; omega
    | succ n =>
      rw [hn] at h
      simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm] at h ⊢
      omega

#print axioms imbalance_arithmetic
#print axioms enough_imbalance
#print axioms one_unpaired_strict
#print axioms two_unpaired_strict
#print axioms strong_halves
#print axioms symmetric_strict
#print axioms no_wrap
#print axioms path_lift
#print axioms increasing_sum
end Aperiodic83
