import Std
namespace RootedHypergraph17

theorem exponent_identity (w q r e rho : Int) :
    -(w + q*r - 1)*e + w*(e-rho) = -((q*r - 1)*e + w*rho) := by
  simp only [Int.sub_eq_add_neg, Int.add_mul, Int.mul_add, Int.neg_mul, Int.neg_add, Int.neg_neg, Int.mul_neg]
  omega

theorem anchor_shift_parity (w b a : Nat) (hw : w % 2 = 1) :
    (w * (b + a) + w*b) % 2 = a % 2 := by
  have h1 : (w * (b + a)) % 2 = (b + a) % 2 := by
    rw [Nat.mul_mod, hw]
    simp
  have h2 : (w * b) % 2 = b % 2 := by
    rw [Nat.mul_mod, hw]
    simp
  rw [Nat.add_mod, h1, h2]
  omega

theorem odd_q_all_ones_incidence_parity (q : Nat) (hq : q % 2 = 1) :
    (q * 1) % 2 = 1 := by omega

-- The five stars of K5, indexed by its ten edges, give these five
-- odd-intersection equations. Summing them counts each edge-coordinate
-- twice, contradicting the odd right-hand side. This formalizes the
-- explicit non-odd-colorability certificate, not the general rank theorem.
theorem k5_star_no_odd_coloring
    (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 : Nat)
    (s0 : (x0+x1+x2+x3) % 2 = 1)
    (s1 : (x0+x4+x5+x6) % 2 = 1)
    (s2 : (x1+x4+x7+x8) % 2 = 1)
    (s3 : (x2+x5+x7+x9) % 2 = 1)
    (s4 : (x3+x6+x8+x9) % 2 = 1) : False := by
  omega

end RootedHypergraph17
