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
