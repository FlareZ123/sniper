import Std

/-!
Independent kernel audit of the eleven-probe test used to certify oddness of a
degree-at-most-three centred moment polynomial over F5 in four variables.

After the substitution q(c+v)+q(c-v), all odd powers of v cancel, so the even
part is a quadratic polynomial. The theorem below checks that its constant,
four square, and six mixed coefficients are recovered by the eleven tests at
0, the four coordinate units, and the six pairwise sums. It does NOT prove the
moment-polynomial/Fourier reduction, nor enumerate the 966 singleton tuples.
-/

private def q31 (c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 : Fin 5)
    (x0 x1 x2 x3 : Fin 5) : Fin 5 :=
  c + a0 * x0 * x0 + a1 * x1 * x1 + a2 * x2 * x2
    + a3 * x3 * x3 + b01 * x0 * x1 + b02 * x0 * x2
    + b03 * x0 * x3 + b12 * x1 * x2 + b13 * x1 * x3
    + b23 * x2 * x3

theorem quad_probe_complete31 (c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 : Fin 5)
    (h0 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 0 0 0 = 0)
    (h1 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 1 0 0 0 = 0)
    (h2 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 1 0 0 = 0)
    (h3 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 0 1 0 = 0)
    (h4 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 0 0 1 = 0)
    (h5 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 1 1 0 0 = 0)
    (h6 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 1 0 1 0 = 0)
    (h7 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 1 0 0 1 = 0)
    (h8 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 1 1 0 = 0)
    (h9 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 1 0 1 = 0)
    (h10 : q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 0 0 1 1 = 0)
    : ∀ x0 x1 x2 x3 : Fin 5,
       q31 c a0 a1 a2 a3 b01 b02 b03 b12 b13 b23 x0 x1 x2 x3 = 0 := by
  have hc : c = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add] using h0
  have ha0 : a0 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc] using h1
  have ha1 : a1 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc] using h2
  have ha2 : a2 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc] using h3
  have ha3 : a3 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc] using h4
  have hb01 : b01 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h5
  have hb02 : b02 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h6
  have hb03 : b03 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h7
  have hb12 : b12 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h8
  have hb13 : b13 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h9
  have hb23 : b23 = 0 := by
    simpa [q31, Fin.mul_zero, Fin.zero_mul, Fin.mul_one, Fin.one_mul,
      Fin.add_zero, Fin.zero_add, hc, ha0, ha1, ha2, ha3] using h10
  intro x0 x1 x2 x3
  simp [q31, Fin.zero_mul, Fin.add_zero, hc, ha0, ha1, ha2, ha3,
    hb01, hb02, hb03, hb12, hb13, hb23]

#print axioms quad_probe_complete31
