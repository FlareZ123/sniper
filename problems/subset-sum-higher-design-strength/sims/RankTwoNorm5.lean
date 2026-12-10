import Std

namespace RankTwoNorm5

-- The integer core of the normalized scalar norm. The primality and
-- Fourier reduction hypotheses are supplied by the analytic manuscript.

theorem normalized_identity (d P M N c e a : Int)
    (hd : 0 < d)
    (H : c*(d*(2*a+P))^2=c*(d*P)^2+4*d^2*e*M*N) :
    c*a*(a+P)=e*M*N := by
  have hz : (4*d^2) * (c*a*(a+P)) = (4*d^2)*(e*M*N) := by grind
  exact Int.eq_of_mul_eq_mul_left (Int.mul_ne_zero (by decide : (4:Int) ≠ 0) (Int.pow_ne_zero (by omega : d ≠ 0))) hz

theorem lower_square (d P M N c e : Int) (hN : N=d*P+M) :
    c*(d*P)^2+4*d^2*e*M*N-c*(d*P+2*M)^2 = 4*(d^2*e-c)*M*N := by grind

theorem split_minus (d P M N c e g q t : Int)
    (hN : N=d*P+M) (hq : N=g*q) (hn : N ≠ 0)
    (H : c*(q*t)*(q*t+P)=e*M*N) :
    (e*g^2-c*t^2)*M=c*P*t*(d*t+g) := by
  have h : g^2*(c*(q*t)*(q*t+P))=g^2*(e*M*N) := by rw [H]
  have hz : N*((e*g^2-c*t^2)*M)=N*(c*P*t*(d*t+g)) := by grind
  exact Int.eq_of_mul_eq_mul_left hn hz

theorem split_plus (d P M N c e g q t : Int)
    (hN : N=d*P+M) (hq : N=g*q) (hn : N ≠ 0)
    (H : c*(q*t-P)*(q*t)=e*M*N) :
    (e*g^2-c*t^2)*M=c*P*t*(d*t-g) := by
  have h : g^2*(c*(q*t-P)*(q*t))=g^2*(e*M*N) := by rw [H]
  have hz : N*((e*g^2-c*t^2)*M)=N*(c*P*t*(d*t-g)) := by grind
  exact Int.eq_of_mul_eq_mul_left hn hz

-- Cofactor obstruction, independent of prime factorizations. A Bezout
-- identity for M and P gives the required coprimality explicitly.
theorem small_divisor_impossible (d P M N c e a b g q s t x y : Int)
    (hd : 3 ≤ d) (hp : 0 < P) (hc : 0 < c) (hm : c < M)
    (hn : N=d*P+M) (hab : b=a+P) (ha : 0 < a)
    (haN : 4*d*a<N) (hbN : N<d*b) (hbN' : 4*d*b<5*N)
    (hg : 0 < g) (hq : 0 < q) (hNq : N=g*q)
    (hs : 0 < s) (hgs : g*s=2*(d-1))
    (ht : 0 < t) (hcop : P*x+M*y=1)
    (H : c*a*b=e*M*N) (htq : a=q*t ∨ b=q*t) : False := by
  have hg2 : g ≤ 2*(d-1) := by
    have Hs := Int.mul_le_mul_of_nonneg_left (show 1 ≤ s by omega) (show 0 ≤ g by omega)
    rw [Int.mul_one, hgs] at Hs
    exact Hs
  rcases htq with Ht | Ht
  · have Hlt : (4*d*t)*q < g*q := by
      rw [Ht,hNq] at haN
      simpa only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] using haN
    have Hsmall := (Int.mul_lt_mul_right hq).mp Hlt
    have Hlarge := Int.mul_le_mul_of_nonneg_left (show 1 ≤ t by omega) (show 0 ≤ 4*d by omega)
    rw [Int.mul_one] at Hlarge
    omega
  · have Hlt : g*q < (d*t)*q := by
      rw [Ht,hNq] at hbN
      simpa only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] using hbN
    have Hlt' : (4*d*t)*q < (5*g)*q := by
      rw [Ht,hNq] at hbN'
      simpa only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] using hbN'
    have H1 := (Int.mul_lt_mul_right hq).mp Hlt
    have H2 := (Int.mul_lt_mul_right hq).mp Hlt'
    have H1s := Int.mul_lt_mul_of_pos_right H1 hs
    have H2s := Int.mul_lt_mul_of_pos_right H2 hs
    have H3 : 2*(d-1) < d*(t*s) := by
      rw [hgs,Int.mul_assoc] at H1s
      exact H1s
    have H4 : 4*d*(t*s) < 10*(d-1) := by
      rw [Int.mul_assoc (5:Int) g s,hgs,Int.mul_assoc (4*d) t s] at H2s
      omega
    have H5 : 2 ≤ t*s := by
      by_cases hh : t*s ≤ 1
      · have Hbad := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ d by omega)
        rw [Int.mul_one] at Hbad
        omega
      · omega
    have H6 : t*s ≤ 2 := by
      by_cases hh : 3 ≤ t*s
      · have Hbad := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ 4*d by omega)
        have Hz : (4*d)*3=12*d := by grind
        rw [Hz] at Hbad
        omega
      · omega
    have Hts : t*s=2 := by omega
    have Hcancel : s*((d-1)*t)=s*g := by grind only
    have Htg : (d-1)*t=g := Int.eq_of_mul_eq_mul_left (by omega) Hcancel
    have Hb : (d-1)*b=N := by grind only
    have Ha : (d-1)*a=P+M := by grind only
    have Hnorm : N*(c*(P+M))=N*(e*M*(d-1)^2) := by
      calc
        N*(c*(P+M)) = (d-1)^2*(c*a*b) := by rw [← Hb,← Ha]; grind only
        _ = (d-1)^2*(e*M*N) := by rw [H]
        _ = N*(e*M*(d-1)^2) := by grind only
    have HN0 : N ≠ 0 := by rw [hNq]; exact Int.mul_ne_zero (by omega) (by omega)
    have Hnorm' := Int.eq_of_mul_eq_mul_left HN0 Hnorm
    have Hcp : c*P=M*(e*(d-1)^2-c) := by
      calc
        c*P = c*(P+M)-c*M := by grind only
        _ = e*M*(d-1)^2-c*M := by rw [Hnorm']
        _ = M*(e*(d-1)^2-c) := by grind only
    have Hdiv : M ∣ c := by
      refine ⟨(e*(d-1)^2-c)*x+c*y, ?_⟩
      calc
        c = c*(P*x+M*y) := by rw [hcop,Int.mul_one]
        _ = c*P*x+c*M*y := by grind only
        _ = M*(e*(d-1)^2-c)*x+c*M*y := by rw [Hcp]
        _ = M*((e*(d-1)^2-c)*x+c*y) := by grind only
    have Hle := Int.le_of_dvd hc Hdiv
    omega

-- CRT uniqueness in the short interval for a. The analytic factorization
-- gives a modulus D strictly larger than the full short interval.
theorem short_interval_unique (a a' D : Int) (hD : 0 < D)
    (ha : 0 ≤ a) (ha' : 0 ≤ a') (hA : a < D) (hA' : a' < D)
    (hdiv : D ∣ a-a') : a=a' := by
  have hab : (a-a').natAbs < D.natAbs := by omega
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdiv hab
  omega

#print axioms normalized_identity
#print axioms lower_square
#print axioms split_minus
#print axioms split_plus
#print axioms small_divisor_impossible
#print axioms short_interval_unique
end RankTwoNorm5
