import Lean
namespace PathCutShortExtension7

inductive F3 where
  | zero | one | two
  deriving DecidableEq, Repr
open F3

def val : F3 → Nat
  | zero => 0 | one => 1 | two => 2

def ofNat (n : Nat) : F3 :=
  match n % 3 with
  | 0 => zero | 1 => one | _ => two

def add (x y : F3) : F3 := ofNat (val x + val y)
def mul (x y : F3) : F3 := ofNat (val x * val y)
def sum3 (x0 x1 x2 : F3) : F3 := add (add x0 x1) x2
def norm3 (x0 x1 x2 : F3) : F3 := sum3 (mul x0 x0) (mul x1 x1) (mul x2 x2)
def dot3 (x0 x1 x2 y0 y1 y2 : F3) : F3 :=
  sum3 (mul x0 y0) (mul x1 y1) (mul x2 y2)
def sum6 (x0 x1 x2 x3 x4 x5 : F3) : F3 :=
  add (add (add (add (add x0 x1) x2) x3) x4) x5
def dot6 (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : F3) : F3 :=
  sum6 (mul a0 b0) (mul a1 b1) (mul a2 b2)
    (mul a3 b3) (mul a4 b4) (mul a5 b5)

theorem sq_nonzero (x : F3) (h : x ≠ zero) : mul x x = one := by
  cases x <;> simp_all [mul, ofNat, val]

theorem two_squares_zero (x y : F3)
    (h : add (mul x x) (mul y y) = zero) : x = zero ∧ y = zero := by
  cases x <;> cases y <;> simp_all [add, mul, ofNat, val]

theorem product_nonzero (x y : F3) (hx : x ≠ zero) (hy : y ≠ zero) :
    mul x y ≠ zero := by
  cases x <;> cases y <;> simp_all [mul, ofNat, val]

/-- A nonzero isotropic vector in standard F3^3 has no unit vector in its
    orthogonal complement. -/
theorem isotropic_perp_not_unit
    (t0 t1 t2 y0 y1 y2 : F3)
    (ht : norm3 t0 t1 t2 = zero)
    (htne : t0 ≠ zero ∨ t1 ≠ zero ∨ t2 ≠ zero)
    (hperp : dot3 t0 t1 t2 y0 y1 y2 = zero) :
    norm3 y0 y1 y2 ≠ one := by
  cases t0 <;> cases t1 <;> cases t2 <;>
    cases y0 <;> cases y1 <;> cases y2 <;>
    simp_all [norm3, dot3, sum3, add, mul, ofNat, val]

/-- The first three rows of each recorded H4 residual matrix have rank three. -/
theorem deletion_Z_full_rank (x0 x1 x2 : F3)
    (h1 : dot3 zero one one x0 x1 x2 = zero)
    (h2 : dot3 one zero two x0 x1 x2 = zero)
    (h3 : dot3 zero one zero x0 x1 x2 = zero) :
    x0 = zero ∧ x1 = zero ∧ x2 = zero := by
  cases x0 <;> cases x1 <;> cases x2 <;>
    simp_all [dot3, sum3, add, mul, ofNat, val]

theorem addition_Z_full_rank (x0 x1 x2 : F3)
    (h1 : dot3 zero one one x0 x1 x2 = zero)
    (h2 : dot3 one zero two x0 x1 x2 = zero)
    (h3 : dot3 zero two zero x0 x1 x2 = zero) :
    x0 = zero ∧ x1 = zero ∧ x2 = zero := by
  cases x0 <;> cases x1 <;> cases x2 <;>
    simp_all [dot3, sum3, add, mul, ofNat, val]

/-- The even residual rows u2,u4,u6 in the addition seed span F3^3. -/
theorem addition_even_rows_detect (x0 x1 x2 : F3)
    (h2 : dot3 one zero two x0 x1 x2 = zero)
    (h4 : dot3 one two one x0 x1 x2 = zero)
    (h6 : dot3 zero two zero x0 x1 x2 = zero) :
    x0 = zero ∧ x1 = zero ∧ x2 = zero := by
  cases x0 <;> cases x1 <;> cases x2 <;>
    simp_all [dot3, sum3, add, mul, ofNat, val]

/-- The first new odd row has two nonzero right coordinates, so its
    norm-one equation has no solution in the one-dimensional residual. -/
theorem no_one_step_extension
    (a0 a1 z : F3) (ha0 : a0 ≠ zero) (ha1 : a1 ≠ zero)
    (hnorm : add (add (mul a0 a0) (mul a1 a1)) (mul z z) = one) :
    False := by
  have h0 := sq_nonzero a0 ha0
  have h1 := sq_nonzero a1 ha1
  rw [h0,h1] at hnorm
  cases z <;> simp_all [add, mul, ofNat, val]

/-- For a two-step rank-one connector lift, the first odd row is supported
    on all four new right coordinates and the next even row only on the first. -/
theorem no_two_step_extension
    (a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 : F3)
    (ha0 : a0 ≠ zero) (ha1 : a1 ≠ zero)
    (ha2 : a2 ≠ zero) (ha3 : a3 ≠ zero)
    (hb0 : b0 ≠ zero)
    (hb1 : b1 = zero) (hb2 : b2 = zero) (hb3 : b3 = zero)
    (hnorma : sum6 (mul a0 a0) (mul a1 a1) (mul a2 a2)
      (mul a3 a3) (mul a4 a4) (mul a5 a5) = one)
    (hnormb : sum6 (mul b0 b0) (mul b1 b1) (mul b2 b2)
      (mul b3 b3) (mul b4 b4) (mul b5 b5) = one)
    (horth : dot6 a0 a1 a2 a3 a4 a5 b0 b1 b2 b3 b4 b5 = zero) :
    False := by
  have h0 := sq_nonzero a0 ha0
  have h1 := sq_nonzero a1 ha1
  have h2 := sq_nonzero a2 ha2
  have h3 := sq_nonzero a3 ha3
  have hb := sq_nonzero b0 hb0
  rw [h0,h1,h2,h3] at hnorma
  have hza : add (mul a4 a4) (mul a5 a5) = zero := by
    cases a4 <;> cases a5 <;> simp_all [sum6, add, mul, ofNat, val]
  obtain ⟨ha4,ha5⟩ := two_squares_zero a4 a5 hza
  rw [hb,hb1,hb2,hb3] at hnormb
  have hzb : add (mul b4 b4) (mul b5 b5) = zero := by
    cases b4 <;> cases b5 <;> simp_all [sum6, add, mul, ofNat, val]
  obtain ⟨hb4,hb5⟩ := two_squares_zero b4 b5 hzb
  rw [ha4,ha5,hb4,hb5,hb1,hb2,hb3] at horth
  cases a0 <;> cases b0 <;> simp_all [dot6, sum6, add, mul, ofNat, val]

end PathCutShortExtension7
