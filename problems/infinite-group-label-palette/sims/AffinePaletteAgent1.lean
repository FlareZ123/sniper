import Std

namespace AffinePalette

-- A common divisor of coordinates divides any integral linear form.
theorem dvd_linear {d x y z : Int} (hx : d ∣ x) (hy : d ∣ y) (hz : d ∣ z)
    (a b c : Int) : d ∣ a*x + b*y + c*z :=
  Int.dvd_add (Int.dvd_add (Int.dvd_trans hx (Int.dvd_mul_left a x))
    (Int.dvd_trans hy (Int.dvd_mul_left b y))) (Int.dvd_trans hz (Int.dvd_mul_left c z))

-- The rank-one certificate comprises three integer linear forms.
theorem dvd_cross {d x y z : Int} (hx : d ∣ x) (hy : d ∣ y) (hz : d ∣ z)
    (a b c : Int) : d ∣ y*c-z*b ∧ d ∣ z*a-x*c ∧ d ∣ x*b-y*a := by
  constructor
  · exact Int.dvd_sub (Int.dvd_trans hy (Int.dvd_mul_right y c))
      (Int.dvd_trans hz (Int.dvd_mul_right z b))
  · constructor
    · exact Int.dvd_sub (Int.dvd_trans hz (Int.dvd_mul_right z a))
        (Int.dvd_trans hx (Int.dvd_mul_right x c))
    · exact Int.dvd_sub (Int.dvd_trans hx (Int.dvd_mul_right x b))
        (Int.dvd_trans hy (Int.dvd_mul_right y a))

-- A small nonzero certificate and odd coordinate exclude every nonunit divisor.
theorem small_divisor {d : Nat} {s q : Int} (h : (d : Int) ∣ s)
    (hs : s.natAbs = 1 ∨ s.natAbs = 2 ∨ s.natAbs = 4)
    (hq : (d : Int) ∣ q) (odd : q % 2 = 1) : d = 1 := by
  have hd : d ∣ s.natAbs := by
    have H := Int.natAbs_dvd_natAbs.mpr h
    simpa using H
  have hpos : 0 < s.natAbs := by omega
  have dle : d ≤ s.natAbs := Nat.le_of_dvd hpos hd
  have dnz : d ≠ 0 := by
    intro H
    subst d
    simp at hd
    omega
  have dsmall : d ≤ 4 := by omega
  have cases : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
  rcases cases with H | H | H | H
  · exact H
  · subst d
    rw [Int.dvd_iff_emod_eq_zero] at hq
    omega
  · subst d
    rcases hs with H | H | H <;> simp [H] at hd
  · subst d
    rw [Int.dvd_iff_emod_eq_zero] at hq
    omega

-- An integer linear form is unchanged by any integer multiple of an orthogonal direction.
theorem orthogonal_shift (a b c x y z u v w k : Int)
    (h : a*u+b*v+c*w = 0) :
    a*(x+k*u)+b*(y+k*v)+c*(z+k*w) = a*x+b*y+c*z := by
  simp only [Int.mul_add]
  calc
    a*x+a*(k*u)+(b*y+b*(k*v))+(c*z+c*(k*w)) =
        a*x+b*y+c*z+k*(a*u+b*v+c*w) := by simp only [Int.mul_add]; ac_rfl
    _ = _ := by rw [h]; simp

-- The parity test is invariant under even shifts.
theorem parity_shift (x k : Int) : (x+2*k)%2 = x%2 := by omega

-- Rank-one certificate: take the gcd of the three invariant linear forms.
theorem dvd_gcd_cross {d : Nat} {x y z : Int}
    (hx : (d : Int) ∣ x) (hy : (d : Int) ∣ y) (hz : (d : Int) ∣ z)
    (a b c : Int) : d ∣ Nat.gcd (y*c-z*b).natAbs
      (Nat.gcd (z*a-x*c).natAbs (x*b-y*a).natAbs) := by
  obtain ⟨h1,h2,h3⟩ := dvd_cross hx hy hz a b c
  have j1 : d ∣ (y*c-z*b).natAbs := by
    simpa using Int.natAbs_dvd_natAbs.mpr h1
  have j2 : d ∣ (z*a-x*c).natAbs := by
    simpa using Int.natAbs_dvd_natAbs.mpr h2
  have j3 : d ∣ (x*b-y*a).natAbs := by
    simpa using Int.natAbs_dvd_natAbs.mpr h3
  exact Nat.dvd_gcd j1 (Nat.dvd_gcd j2 j3)

-- Common-divisor certificate for gcd one (including the case of exact gcd one).
theorem gcd_one_of_common_unit (x y z : Int)
    (h : ∀ d : Nat, (d : Int) ∣ x → (d : Int) ∣ y → (d : Int) ∣ z → d = 1) :
    Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs) = 1 := by
  let d := Nat.gcd x.natAbs (Nat.gcd y.natAbs z.natAbs)
  have h1 : d ∣ x.natAbs := Nat.gcd_dvd_left _ _
  have h2 : d ∣ Nat.gcd y.natAbs z.natAbs := Nat.gcd_dvd_right _ _
  have h3 : d ∣ y.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_left _ _)
  have h4 : d ∣ z.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_right _ _)
  apply h d
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h1
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h3
  · apply Int.natAbs_dvd_natAbs.mp
    simpa using h4

end AffinePalette

#print axioms AffinePalette.dvd_linear
#print axioms AffinePalette.dvd_cross
#print axioms AffinePalette.small_divisor
#print axioms AffinePalette.orthogonal_shift
#print axioms AffinePalette.parity_shift
#print axioms AffinePalette.dvd_gcd_cross
#print axioms AffinePalette.gcd_one_of_common_unit
