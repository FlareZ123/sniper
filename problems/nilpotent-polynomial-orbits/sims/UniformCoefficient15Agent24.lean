import Std
namespace UniformCoefficient15Agent24

theorem transformed_identity (a k D E R : Int) :
  a^2*(a*D*k^3+(a*E-D)*k^2-E*k-R) =
  (a*k)*(a*k-1)*(D*(a*k)+a*E)-a^2*R := by grind

theorem root_series_identity (a D E T : Int) :
  (1+a^2*T)*T*(D+a*E+a^2*D*T) =
  T*(D+a*E)+a^2*T^2*(2*D+a*E)+a^4*D*T^3 := by grind

theorem quadratic_factor (a k D E T : Int) :
  (a*k-(1+a^2*T))*(D*k^2+(E+a*D*T)*k+T*(D+a*E+a^2*D*T)) =
  a*D*k^3+(a*E-D)*k^2-E*k-(1+a^2*T)*T*(D+a*E+a^2*D*T) := by grind

theorem formal_coefficient_bound (n i j l : Nat) (h : i+2*j ≤ n) (h' : 2*l ≤ j) : 2*l ≤ n := by omega

theorem factor_cancel (a k T Q z : Int) (n : Nat) (ha : a ≠ 0)
    (h : (a*k-(1+a^2*T))*Q+a^n*z=0) : a^n ∣ Q := by
  have aux : ∀ (n : Nat) (Q t z : Int), (1+a*t)*Q=a^n*z → a^n ∣ Q := by
    intro n
    induction n with
    | zero => intro Q t z h; simp
    | succ n ih =>
      intro Q t z h
      rw [Int.pow_succ] at h
      have hd : a ∣ Q := ⟨a^n*z-t*Q, by grind⟩
      obtain ⟨w, hw⟩ := hd
      have he : a*((1+a*t)*w-a^n*z)=0 := by grind
      have hz : (1+a*t)*w=a^n*z := by
        rcases Int.mul_eq_zero.mp he with hz|hz
        · exact False.elim (ha hz)
        · omega
      obtain ⟨v,hv⟩ := ih w t z hz
      exact ⟨v,by rw [Int.pow_succ]; grind⟩
  exact aux n Q (a*T-k) z (by grind)

end UniformCoefficient15Agent24
#print axioms UniformCoefficient15Agent24.transformed_identity
#print axioms UniformCoefficient15Agent24.root_series_identity
#print axioms UniformCoefficient15Agent24.quadratic_factor
#print axioms UniformCoefficient15Agent24.formal_coefficient_bound
#print axioms UniformCoefficient15Agent24.factor_cancel
