import Std

/-- A primitive prime divisor of 2^t-1 cannot be removed by stripping
all prime factors of K=h*t when h divides 1089 and t>=11. -/
theorem primitive_prime_not_dvd_K
    (ell t h : Nat)
    (ht : 11 <= t)
    (hgt : t < ell)
    (hp : Nat.Prime ell)
    (hh : h ∣ 1089)
    (hK : ell ∣ h * t) : False := by
  have hnot : ¬ ell ∣ t := by
    intro hdivt
    have hle : ell ≤ t := Nat.le_of_dvd (by omega) hdivt
    omega
  have hdivh : ell ∣ h := (hp.dvd_mul.mp hK).resolve_right hnot
  have hdiv1089 : ell ∣ 1089 := Nat.dvd_trans hdivh hh
  have hfac : ell ∣ 3^2 * 11^2 := by norm_num at hdiv1089 ⊢
  rcases hp.dvd_mul.mp hfac with h3 | h11
  · have h3' : ell ∣ 3 := hp.dvd_of_dvd_pow h3
    have hle3 : ell ≤ 3 := Nat.le_of_dvd (by decide) h3'
    omega
  · have h11' : ell ∣ 11 := hp.dvd_of_dvd_pow h11
    have hle11 : ell ≤ 11 := Nat.le_of_dvd (by decide) h11'
    omega
