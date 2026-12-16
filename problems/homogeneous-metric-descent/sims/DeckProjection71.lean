import Init
import Std

namespace DeckProjection71

-- The arithmetic content of the H^4 obstruction. If the combined phase has
-- order 2n and its quotient has the PSU(2n) H^4 order n, the Sp(1) phase
-- must itself have full order 2n.
theorem fullProjection (n a t : Nat) (hn : 2 ≤ n)
    (hprimitive : Nat.gcd (Nat.gcd a t) (2*n) = 1)
    (hH4 : Nat.gcd (2*n) (a^2 + (n-1)*t^2) = n) :
    Nat.Coprime a (2*n) := by
  let g := Nat.gcd a n
  have hga : g ∣ a := Nat.gcd_dvd_left a n
  have hgn : g ∣ n := Nat.gcd_dvd_right a n
  have hgd : g ∣ 2*n := Nat.dvd_mul_left_of_dvd hgn 2
  have hgt : Nat.Coprime g t := by
    change Nat.gcd g t = 1
    have h1 : Nat.gcd g t ∣ Nat.gcd a t :=
      Nat.dvd_gcd (Nat.dvd_trans (Nat.gcd_dvd_left g t) hga) (Nat.gcd_dvd_right g t)
    have h2 : Nat.gcd g t ∣ 2*n := Nat.dvd_trans (Nat.gcd_dvd_left g t) hgd
    have h := Nat.dvd_gcd h1 h2
    rw [hprimitive] at h
    exact Nat.dvd_one.mp h
  have hsum : g ∣ a^2 + (n-1)*t^2 := by
    apply Nat.dvd_trans hgn
    have h := Nat.gcd_dvd_right (2*n) (a^2 + (n-1)*t^2)
    rw [hH4] at h
    exact h
  have hsq : g ∣ a^2 := by
    rw [Nat.pow_two]
    exact Nat.dvd_mul_right_of_dvd hga a
  have hprod : g ∣ (n-1)*t^2 := (Nat.dvd_add_iff_right hsq).mpr hsum
  have hprev : g ∣ n-1 := (hgt.pow_right 2).dvd_of_dvd_mul_right hprod
  have hone : g ∣ 1 := by
    have hh := Nat.dvd_sub hgn hprev
    have eq : n - (n-1) = 1 := by omega
    rwa [eq] at hh
  have hgn1 : Nat.Coprime a n := Nat.dvd_one.mp hone
  have haodd : a % 2 = 1 := by
    by_cases he : a % 2 = 1
    · exact he
    have hae : a % 2 = 0 := by omega
    exfalso
    have hda : 2 ∣ a := Nat.dvd_of_mod_eq_zero hae
    by_cases hne : n % 2 = 0
    · have hdn : 2 ∣ n := Nat.dvd_of_mod_eq_zero hne
      have hd := Nat.dvd_gcd hda hdn
      rw [hgn1.gcd_eq_one] at hd
      omega
    · have hprev2 : 2 ∣ n-1 := Nat.dvd_of_mod_eq_zero (by omega)
      have hs : 2 ∣ a^2 + (n-1)*t^2 := by
        apply Nat.dvd_add
        · rw [Nat.pow_two]
          exact Nat.dvd_mul_right_of_dvd hda a
        · exact Nat.dvd_mul_right_of_dvd hprev2 (t^2)
      have hd := Nat.dvd_gcd (show 2 ∣ 2*n from Nat.dvd_mul_right 2 n) hs
      rw [hH4] at hd
      have h := Nat.mod_eq_zero_of_dvd hd
      exact hne h
  have hac : Nat.Coprime a 2 := by
    change Nat.gcd a 2 = 1
    rw [Nat.gcd_comm, Nat.gcd_rec, haodd]
    decide
  exact hac.mul_right hgn1

-- If the quaternionic phase has order at most four, the H^4 match is
-- possible only for n≤2. The condition (2n) | 4a is the phase order bound.
theorem finiteProjectionObstruction (n a t : Nat) (hn : 2 ≤ n)
    (hprimitive : Nat.gcd (Nat.gcd a t) (2*n) = 1)
    (hH4 : Nat.gcd (2*n) (a^2 + (n-1)*t^2) = n)
    (horder : 2*n ∣ 4*a) : n = 2 := by
  have h := fullProjection n a t hn hprimitive hH4
  have hd : 2*n ∣ 4 := h.symm.dvd_of_dvd_mul_right horder
  have hle := Nat.le_of_dvd (by decide : 0 < 4) hd
  omega

#print axioms fullProjection
#print axioms finiteProjectionObstruction

end DeckProjection71
