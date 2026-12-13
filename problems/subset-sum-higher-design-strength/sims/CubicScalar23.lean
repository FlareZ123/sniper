import Std

namespace CubicScalar23

-- Write 2 ell = a-1+p*j and 2u=2a+p(a-1+p*j).
-- The cleared first-layer scalar congruence modulo p^3 exposes F.
theorem digitPolynomial (p a j : Int) :
  (p-1)*(2*a+p*(a-1+p*j))^2-4*a*(p-a) =
    p^2*(3*a^2-(4*j+2)*a-1) +
      p^3*(a^2+2*a*j-2*a+2*j+1 +
           p*(2*a*j-j^2-2*j)+p^2*j^2) := by
  grind

theorem digitNonzero (a j : Int) (ha : 2 <= a) :
    3*a^2-(4*j+2)*a-1 ≠ 0 := by
  intro h
  have hdiv : a*(3*a-(4*j+2))=1 := by grind
  have hh : a ∣ (1 : Int) := ⟨3*a-(4*j+2), hdiv.symm⟩
  have he := Int.eq_one_of_dvd_one (show 0 <= a by omega) hh
  omega

-- All j<=13: the negative value is bounded by the maximum of a quadratic.
-- 12*(-F) = (4j+2)^2+12-(6a-(4j+2))^2.
theorem negativeSquare (a j : Int) :
    12*(-(3*a^2-(4*j+2)*a-1)) =
      (4*j+2)^2+12-(6*a-(4*j+2))^2 := by grind

theorem cubicMargins (p m : Nat) (hp : 5 <= p) (hm : 48*p <= m) :
    1658880*p^4 < m^4 ∧ 1382400*p^4 < m^4 ∧
      15482880*p^4 < m^5 ∧ 10321920*p^4 < m^5 := by
  have hp4 : 0 < p^4 := Nat.pow_pos (by omega)
  have h4 := Nat.pow_le_pow_left hm 4
  have he4 : (48*p)^4 = 5308416*p^4 := by grind
  rw [he4] at h4
  have h5 := Nat.mul_le_mul h4 (show 240 <= m by omega)
  have he5 : m^4*m=m^5 := by exact (Nat.pow_succ m 4).symm
  rw [he5] at h5
  omega

-- The exact small profile remainder has no possible odd square divisor.
theorem finiteSquareFactors :
    (List.range 44).all (fun q => q < 3 || q % 2 == 0 ||
      [22,84,190,532,1864].all (fun h => h % (q*q) != 0)) = true := by decide

end CubicScalar23
#print axioms CubicScalar23.digitPolynomial
#print axioms CubicScalar23.digitNonzero
#print axioms CubicScalar23.negativeSquare
#print axioms CubicScalar23.cubicMargins
#print axioms CubicScalar23.finiteSquareFactors
