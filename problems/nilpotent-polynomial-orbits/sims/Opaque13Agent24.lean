import Std
namespace Opaque13Agent24

/-- The factorisation-free core: a cofactor having no small nontrivial divisor
    and smaller than the cube of that bound cannot occupy all three factors. -/
theorem opaque_cover (M U x y z L : Nat)
    (hU : 0 < U) (hcop : Nat.Coprime U M)
    (hfac : M * U = x * y * z)
    (hrough : ∀ d, d ∣ U → d ≠ 1 → L < d)
    (hsize : U < (L+1)^3) :
    x ∣ M ∨ y ∣ M ∨ ∃ j, j ∣ M ∧ x*y = U*j := by
  have hxD : x ∣ M*U := ⟨y*z, by rw [hfac, Nat.mul_assoc]⟩
  have hyD : y ∣ M*U := ⟨x*z, by rw [hfac, Nat.mul_comm x y, Nat.mul_assoc]⟩
  by_cases hx : Nat.Coprime x U
  · exact Or.inl (hx.dvd_of_dvd_mul_right hxD)
  by_cases hy : Nat.Coprime y U
  · exact Or.inr (Or.inl (hy.dvd_of_dvd_mul_right hyD))
  have hxg : x.gcd U ≠ 1 := hx
  have hyg : y.gcd U ≠ 1 := hy
  have hxl : L+1 ≤ x.gcd U := hrough _ (Nat.gcd_dvd_right _ _) hxg
  have hyl : L+1 ≤ y.gcd U := hrough _ (Nat.gcd_dvd_right _ _) hyg
  have hz : Nat.Coprime z U := by
    by_cases hn : Nat.Coprime z U
    · exact hn
    exfalso
    have hzg : z.gcd U ≠ 1 := hn
    have hzl : L+1 ≤ z.gcd U := hrough _ (Nat.gcd_dvd_right _ _) hzg
    have hd : (x.gcd U)*(y.gcd U)*(z.gcd U) ∣ M*U := by
      rw [hfac]
      exact Nat.mul_dvd_mul (Nat.mul_dvd_mul (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_left _ _)) (Nat.gcd_dvd_left _ _)
    have hc : Nat.Coprime ((x.gcd U)*(y.gcd U)*(z.gcd U)) M := by
      exact (Nat.Coprime.mul_left (Nat.Coprime.mul_left (hcop.gcd_left x) (hcop.gcd_left y)) (hcop.gcd_left z))
    have hdu := hc.dvd_of_dvd_mul_left hd
    have hupper := Nat.le_of_dvd hU hdu
    have hlower : (L+1)^3 ≤ (x.gcd U)*(y.gcd U)*(z.gcd U) := by
      rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_one]
      exact Nat.mul_le_mul (Nat.mul_le_mul hxl hyl) hzl
    omega
  have hd : U ∣ x*y*z := ⟨M, by rw [← hfac, Nat.mul_comm M U]⟩
  obtain ⟨j,hj⟩ := hz.symm.dvd_of_dvd_mul_right hd
  have hEq : U*M = U*(j*z) := by
    rw [Nat.mul_comm U M, hfac, hj, Nat.mul_assoc]
  have hM : M = j*z := Nat.eq_of_mul_eq_mul_left hU hEq
  exact Or.inr (Or.inr ⟨j, ⟨z,hM⟩, hj⟩)

/-- The square-root identity used in the third branch. -/
theorem discriminant (a k : Int) :
    1+4*a*(k*(a*k-1)) = (2*a*k-1)*(2*a*k-1) := by grind

/-- Divisors of the adjacent pair are coprime, even for signed a,k. -/
theorem adjacent_coprime (a k : Int) (d : Int)
    (hk : d ∣ k) (hC : d ∣ a*k-1) : d ∣ (1:Int) := by
  have h1 : d ∣ a*k := Int.dvd_trans hk (Int.dvd_mul_left a k)
  have h2 := Int.dvd_sub h1 hC
  have he : a*k-(a*k-1)=1 := by omega
  simpa [he] using h2

/-- Exact factorisation of the even repunit. -/
theorem repunit12_factor (a : Int) :
    (1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11) =
      (a+1)*(a^2+a+1)*(a^2+1)*(a^2-a+1)*(a^4-a^2+1) := by grind

/-- The three simultaneous adjacent-divisor restrictions used by the scanner. -/
theorem adjacent_constraints (a k c : Int)
    (h : 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11 =
      k*(a*k-1)*(1+(a-1)*(k-1+c*(1+a*(a-1)*k)))) :
    k*(a*k-1) ∣ (1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11) ∧
    (a-1) ∣ (k-4)*(k+3) := by
  constructor
  · exact ⟨_,h⟩
  · have hpol :
        (1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11)-12 =
        (a-1)*(11+10*a+9*a^2+8*a^3+7*a^4+6*a^5+5*a^6+4*a^7+3*a^8+2*a^9+a^10) := by grind
    refine ⟨(11+10*a+9*a^2+8*a^3+7*a^4+6*a^5+5*a^6+4*a^7+3*a^8+2*a^9+a^10) - k*k - k*(a*k-1)*(k-1+c*(1+a*(a-1)*k)), ?_⟩
    rw [h] at hpol
    grind

end Opaque13Agent24
#print axioms Opaque13Agent24.opaque_cover
#print axioms Opaque13Agent24.discriminant
#print axioms Opaque13Agent24.adjacent_coprime
#print axioms Opaque13Agent24.repunit12_factor
#print axioms Opaque13Agent24.adjacent_constraints
