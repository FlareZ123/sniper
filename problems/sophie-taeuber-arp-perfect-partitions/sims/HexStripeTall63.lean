import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexStripeTall63

-- Exact finite averaging: one strip has energy no greater than the mean.
theorem sum_ge_of_all_ge (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, m ≤ x) : xs.length*m ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (by intro x hx; exact h x (by simp [hx]))
    simp [List.length_cons,Nat.add_mul,List.sum_cons]
    omega

theorem some_below_average (xs : List Nat) (hne : xs ≠ []) :
    ∃ x ∈ xs, xs.length*x ≤ xs.sum := by
  apply Classical.byContradiction
  intro hn
  let n := xs.length
  have hpos : 0<n := by cases xs <;> simp [n] at *
  let m := xs.sum / n + 1
  have hmul : xs.sum < n*m := by
    have h := Nat.mod_add_div xs.sum n
    have h' := Nat.mod_lt xs.sum hpos
    dsimp [m]
    rw [Nat.mul_add,Nat.mul_one]
    omega
  have hall : ∀ x ∈ xs, m ≤ x := by
    intro x hx
    have hh : ¬ xs.length*x≤xs.sum := fun hle => hn ⟨x,hx,hle⟩
    apply Classical.byContradiction
    intro hneg
    have hle : x ≤ xs.sum/n := by dsimp [m] at hneg; omega
    have hprod := Nat.mul_le_mul_left n hle
    have hd := Nat.mod_add_div xs.sum n
    have hh' : xs.sum < n*x := by simpa [n] using Nat.lt_of_not_ge hh
    omega
  have hs := sum_ge_of_all_ge xs m hall
  change n*m ≤ xs.sum at hs
  omega

-- Exponents represented by integer logarithmic units, with 2*l=r.
-- At k=7, sqrt(A)/(L^6)*sqrt(L/R) has strictly negative
-- exponent for R >= A^(1/6) and L ~ sqrt(R).
theorem seventh_difference_decay (a r l : Int) (ha : 0<a)
    (hr : a≤6*r) (hl : 2*l=r) : 2*a-24*l+2*l-2*r<0 := by omega

-- R^3*L^(m-2) <= sqrt(AK), m=2,4,6 respectively.

theorem tall_sextic (r l a k : Int) (h : 2*l=r)
    (hr : 6*r+4*l≤a+k) : 8*r≤a+k := by omega

theorem tall_octic (r l a k : Int) (h : 2*l=r)
    (hr : 6*r+8*l≤a+k) : 10*r≤a+k := by omega

-- r <= (b+1) [A log A]^(1/3), and A*r <= 6 n^2.
-- Constants absorbed separately; this checks the cleared exponent relation.
theorem population_square_root (r b a n k : Int)
    (h1 : 3*r≤3*b+a+k) (h2 : a+r≤2*n) :
    4*r≤3*b+2*n+k := by omega

theorem critical_mixed_count (r b a n k : Int)
    (h1 : 3*r≤3*b+a+k) (hr : 3*r=2*n) (ha : 3*a=4*n) :
    2*n≤9*b+3*k := by omega

#print axioms sum_ge_of_all_ge
#print axioms some_below_average
#print axioms seventh_difference_decay
#print axioms tall_sextic
#print axioms tall_octic
#print axioms population_square_root
#print axioms critical_mixed_count
end HexStripeTall63
