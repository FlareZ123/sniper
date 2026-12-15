import Std

/-- Coprime divisor cancellation and the strict count bound used by the
    mixed-sign mean-fibre exclusion. -/
theorem bounded_coprime_count (d c n m : Int) (hd : 0 < d)
    (hn0 : 0 ≤ n) (hn : n < d) (hg : Int.gcd d c = 1)
    (heq : d*m+n*c=0) : n=0 := by
  have hdiv : d ∣ c*n := ⟨-m, by grind⟩
  have hdiv' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=d) (n:=c) (m:=n)).2 hdiv
  rw [hg] at hdiv'
  simp at hdiv'
  exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdiv' (by omega)

theorem mixed_sign_count_zero (p c n m : Int) (hp : 3 ≤ p)
    (hn0 : 0 ≤ n) (hn : n ≤ p) (hg : Int.gcd (p*p) c = 1)
    (heq : (p*p)*m+n*c=0) : n=0 := by
  apply bounded_coprime_count (p*p) c n m _ hn0 _ hg heq
  · have := Int.mul_pos (show 0 < p by omega) (show 0 < p by omega)
    omega
  · have hh := Int.mul_lt_mul_of_pos_left (show 1 < p by omega) (show 0 < p by omega)
    simp at hh
    omega

theorem opposite_sign_origin_sum (p n x y a c : Rat)
    (h : p-2*n ≠ 0)
    (hx : p*(x-c)+n*(a-2*x)=0)
    (hy : p*(y-c)+(p-n)*(a-2*y)=0) : x+y=a := by
  have hh : (p-2*n)*(x+y-a)=0 := by grind
  have hz : x+y-a=0 := by
    rcases (Rat.mul_eq_zero.mp hh) with h0 | h0
    · contradiction
    · exact h0
  grind

theorem same_sign_origin_sum (p n x y a c : Rat) (hp : p ≠ 0)
    (hx : p*(x-c)=n*a) (hy : p*(y-c)=(p-n)*a) : x+y=2*c+a := by
  have hh : p*(x+y-(2*c+a))=0 := by grind
  rcases Rat.mul_eq_zero.mp hh with h0 | h0
  · contradiction
  · grind

#print axioms bounded_coprime_count
#print axioms mixed_sign_count_zero
#print axioms opposite_sign_origin_sum
#print axioms same_sign_origin_sum

/-- The reflected count obstruction in the same-sign branch. D is the
reduced odd denominator of lambda, coprime to the binary factor K. -/
theorem same_sign_reflected_count_impossible (K D a h n : Int)
    (hK : 0 < K) (_hD : 0 < D) (ha : 0 < a) (haD : a < D)
    (hg : Int.gcd K D = 1)
    (hl : 0 < h*a) (hu : h*a < 2*D) (hne : h*a ≠ D)
    (he : n*(D+K*(D-a)) = K*(h*a-D)) : False := by
  have hdvd : K ∣ D*n := ⟨h*a-D-n*(D-a), by grind⟩
  have hdvd' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=K) (n:=D) (m:=n)).2 hdvd
  rw [hg] at hdvd'
  simp at hdvd'
  obtain ⟨k,hk⟩ := hdvd'
  have he' : K*(k*(D+K*(D-a))) = K*(h*a-D) := by grind
  have hcancel : k*(D+K*(D-a)) = h*a-D := by
    exact Int.eq_of_mul_eq_mul_left (by omega) he'
  have hc : D < D+K*(D-a) := by
    have := Int.mul_pos hK (show 0 < D-a by omega)
    omega
  have hz : D+K*(D-a) ∣ h*a-D := ⟨k, by grind⟩
  have hz' : h*a-D=0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hz (by omega)
  exact hne (by omega)

theorem opposite_sign_count_too_large (K h n : Int)
    (hK : 4 ≤ K) (hh : 3 ≤ h) (hn : n ≤ h)
    (he : 2*n = K*(h-1)) : False := by
  have hm := Int.mul_le_mul_of_nonneg_right hK (show 0 ≤ h-1 by omega)
  omega

#print axioms same_sign_reflected_count_impossible
#print axioms opposite_sign_count_too_large
