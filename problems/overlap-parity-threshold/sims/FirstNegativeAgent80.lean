import Std

/-! Finite algebra for the exact positivity and first-negative theorems.
The real integrals, Jacobi orthogonality and analytic limit arguments remain
in the accompanying mathematical proof. -/
namespace FirstNegativeAgent80

theorem diagonal_numerator (D j : Rat) :
    2*((j+1)^2*(D+2*j)-j^2*(D+2*j+2)) =
      (D+2*j)*(D+2*j+2)-D^2 := by grind

theorem offdiag_numerator (D j : Rat) :
    4*j*(D+j)=(D+2*j)^2-D^2 := by grind

theorem low_density_D_square (n k : Rat) :
    (n-2*k)^2=n^2-4*k*(n-k) := by grind

/-- The rational comparison bounding Jacobi off-diagonal entries strictly
    below k(n-k)/n^2. The square-root comparison is separate. -/
theorem jacobi_gap (n D t : Rat) (hn : 4 ≤ n)
    (hD : n/2 ≤ D) (ht0 : 0 ≤ t) (ht : t ≤ n-2) :
    D^2*(t^2-1) < n^2*(D^2-1) := by
  have hn0 : 0 ≤ n := by grind
  have hd0 : 0 ≤ D := by grind
  have hnpos : 0 < n := by grind
  have hn2 := Rat.mul_pos hnpos hnpos
  have hDmul := Rat.mul_nonneg (show 0 ≤ D-n/2 by grind) (show 0 ≤ D+n/2 by grind)
  have hd2 : n^2/4 ≤ D^2 := by grind
  have htmul := Rat.mul_nonneg (show 0 ≤ n-2-t by grind) (show 0 ≤ n-2+t by grind)
  have hgap : 4*n-3 ≤ n^2-t^2+1 := by grind
  have h5 : 5 ≤ n^2-t^2+1 := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hd2 (show 0 ≤ n^2-t^2+1 by grind)
  have hmul2 := Rat.mul_le_mul_of_nonneg_left h5 (show 0 ≤ n^2/4 by grind)
  grind

/-- The antiderivative of s^2(2h+b) is nonnegative, vanishing at 0,1. -/
theorem antiderivative_factor (s : Rat) :
    s^2+2*s^3-3*s^4 = s^2*(1-s)*(1+3*s) := by grind

theorem antiderivative_nonneg (s : Rat) (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    0 ≤ s^2+2*s^3-3*s^4 := by
  rw [antiderivative_factor]
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.pow_nonneg h0) (by grind)) (by grind)

/-- Adjacent phase r = 1/z - 2/(1+z), where x=Re z, y=Im z, R=|z|^2.
    Real and imaginary parts are cleared by R. -/
theorem phase_parts (x y R rr ii : Rat) (_hR : R=x*x+y*y)
    (_hn : 1+2*x+R=2) (hr : rr*R=x-(1+x)*R)
    (hi : ii*R= -y+y*R) :
    rr*R=x*(1-R)-R ∧ ii*R= -y*(1-R) := by constructor <;> grind

theorem phase_square_distance (r i : Rat) (h : r^2+i^2=1) :
    (1-(r^2-i^2))^2+(2*r*i)^2=4*i^2 := by grind

theorem phase_y_bound : (5:Rat)/7-(1:Rat)/49 > (4:Rat)^2/25 := by decide +kernel

theorem phase_real_negative (x R : Rat) (_hx0 : 0 ≤ x) (hx : x ≤ 1/7)
    (hR0 : 5/7 ≤ R) (hR1 : R ≤ 3/4) : x*(1-R)-R < 0 := by
  have h := Rat.mul_le_mul_of_nonneg_right hx (show 0 ≤ 1-R by grind)
  have h' := Rat.mul_le_mul_of_nonneg_left (show 1-R ≤ 2/7 by grind) (show (0:Rat) ≤ 1/7 by decide +kernel)
  grind

theorem phase_imag_magnitude (y R : Rat) (hy : 4/5 < y)
    (_hR0 : 5/7 ≤ R) (hR1 : R ≤ 3/4) :
    4/15*R < y*(1-R) := by
  have h := Rat.mul_lt_mul_of_pos_right hy (show 0 < 1-R by grind)
  have h' := Rat.mul_le_mul_of_nonneg_left (show 1/4 ≤ 1-R by grind) (show (0:Rat) ≤ 4/5 by decide +kernel)
  grind

/-- A real coordinate in [-1/4,1] cannot have too large a squared moment. -/
theorem orbit_moment_scalar (x : Rat) (h0 : -1/4 ≤ x) (h1 : x ≤ 1) :
    x^2 ≤ x+5/16 := by
  have h := Rat.mul_nonneg (show 0 ≤ x+1/4 by grind) (show 0 ≤ 5/4-x by grind)
  grind

theorem orbit_moment_list (xs : List Rat)
    (h : ∀ x ∈ xs, -1/4 ≤ x ∧ x ≤ 1) :
    (xs.map (fun x => x^2)).sum ≤ xs.sum+(5/16:Rat)*xs.length := by
  induction xs with
  | nil => simp; decide +kernel
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail := ih (fun y hy => h y (by simp [hy]))
    have hscalar := orbit_moment_scalar x hx.1 hx.2
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    grind

theorem orbit_24_contradiction : (24:Rat)/2-15/8 > 2+24*5/16 := by decide +kernel

/-- Integer-pair algebra for Q(w), w^2=d. Reductions at square roots modulo
    an odd prime are homomorphisms; no algebraic-integer theory assumed. -/
def imul (d : Int) (p q : Int × Int) : Int × Int :=
    (p.1*q.1+d*p.2*q.2,p.1*q.2+p.2*q.1)
def ipow (d : Int) (p : Int × Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => imul d (ipow d p n) p

def eval (x : Int) (p : Int × Int) : Int := p.1+x*p.2

theorem eval_mul_diff (d x : Int) (p q : Int × Int) :
    eval x (imul d p q)-eval x p*eval x q = (d-x*x)*p.2*q.2 := by
  unfold eval imul
  grind

theorem eval_mul_mod (d x ell : Int) (p q : Int × Int)
    (h : ell ∣ d-x*x) : eval x (imul d p q)%ell=(eval x p*eval x q)%ell := by
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  rw [eval_mul_diff]
  exact Int.emod_eq_zero_of_dvd (Int.dvd_trans (Int.dvd_trans h (Int.dvd_mul_right _ _)) (Int.dvd_mul_right _ _))

theorem eval_pow_mod (d x ell : Int) (p : Int × Int) (n : Nat)
    (h : ell ∣ d-x*x) : eval x (ipow d p n)%ell=(eval x p)^n%ell := by
  induction n with
  | zero => simp [ipow,eval]
  | succ n ih =>
    rw [ipow,eval_mul_mod d x ell _ _ h,Int.pow_succ]
    rw [Int.mul_emod,ih,← Int.mul_emod]

theorem trace_evals (x : Int) (p : Int × Int) :
    eval x p+eval (-x) p=2*p.1 := by unfold eval; grind

theorem trace_nonzero_mod (x ell : Int) (p : Int × Int)
    (hzero : eval x p%ell=0) (hnonzero : eval (-x) p%ell≠0) :
    (2*p.1)%ell≠0 := by
  rw [← trace_evals x p,Int.add_emod,hzero,Int.zero_add,Int.emod_emod]
  exact hnonzero

/-- Exact two-power exceptional denominator traces, d=-7. -/
def rmul (d : Rat) (p q : Rat × Rat) : Rat × Rat :=
    (p.1*q.1+d*p.2*q.2,p.1*q.2+p.2*q.1)
def rpow (d : Rat) (p : Rat × Rat) : Nat → Rat × Rat
  | 0 => (1,0)
  | n+1 => rmul d (rpow d p n) p

theorem phase_13 : rmul (-7) (rpow (-7) (5/4,1/4) 2) (-1/2,-1/2) = (13/8,-7/8) := by decide +kernel

theorem phase_15 : rmul (-7) (rpow (-7) (11/8,1/8) 4) (1/2,-1/2) = (2795/512,-287/512) := by decide +kernel

theorem phase_13_trace : (3:Rat)<13/4 ∧ (13:Rat)/4<4 := by decide +kernel

theorem phase_15_trace : (10:Rat)<2795/256 ∧ (2795:Rat)/256<11 := by decide +kernel

#print axioms diagonal_numerator
#print axioms offdiag_numerator
#print axioms jacobi_gap
#print axioms antiderivative_nonneg
#print axioms phase_parts
#print axioms phase_square_distance
#print axioms phase_real_negative
#print axioms phase_imag_magnitude
#print axioms orbit_moment_list
#print axioms orbit_24_contradiction
#print axioms eval_mul_mod
#print axioms eval_pow_mod
#print axioms trace_nonzero_mod
#print axioms phase_13
#print axioms phase_15
#print axioms phase_13_trace
#print axioms phase_15_trace
end FirstNegativeAgent80
