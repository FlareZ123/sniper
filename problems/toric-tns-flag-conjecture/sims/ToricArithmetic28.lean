import Std

set_option maxHeartbeats 1000000

namespace ToricArithmetic28

-- The rational Schur-complement condition, after clearing denominators.
def Cleared (a b c d k : Nat) : Prop :=
  k*a*b*c*d = (c+d)*(a*b*c+d*(a+b)^2)

def Factors (a b d e t g k : Nat) : Prop :=
  a*b = d*e ∧ t*g = k ∧ a^2+b^2+t*d^2+g*e^2+a*b = k*(a*b)

-- Polynomial identities over the integers.
theorem factorization_identity (a b c d e f t g k : Int)
    (hab : e*d = a*b) (hcf : c*f = (a+b)^2)
    (hc : c+d = g*e) (hf : e+f = t*d) (hk : t*g = k) :
    a^2+b^2+t*d^2+g*e^2 = (k-1)*(a*b) := by
  grind

theorem coprime_sum (a b : Nat) (h : Nat.Coprime a b) :
    Nat.Coprime (a*b) ((a+b)^2) := by
  have ha : Nat.Coprime a (a+b) := by simpa [Nat.Coprime] using h
  have hb : Nat.Coprime b (a+b) := by simpa [Nat.Coprime] using h.symm
  rw [Nat.pow_two]
  exact (ha.mul_left hb).mul_right (ha.mul_left hb)

theorem denominator_factors (a b c d k : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hab : Nat.Coprime a b) (hcd : Nat.Coprime c d)
    (h : Cleared a b c d k) :
    ∃ e f t g : Nat, 0 < e ∧ 0 < f ∧ 0 < t ∧ 0 < g ∧
      a*b = d*e ∧ (a+b)^2 = c*f ∧ c+d = g*e ∧ e+f = t*d ∧
      t*g = k := by
  unfold Cleared at h
  have hds : Nat.Coprime d (c+d) := by simpa [Nat.Coprime] using hcd.symm
  have hcs : Nat.Coprime c (c+d) := by simpa [Nat.Coprime] using hcd
  have hd0 : d ∣ (c+d)*(a*b*c+d*(a+b)^2) := by
    rw [← h]
    exact Nat.dvd_mul_left d _
  have hd1 := hds.dvd_of_dvd_mul_left hd0
  have hd2 : d ∣ a*b*c := (Nat.dvd_add_iff_left (Nat.dvd_mul_right d ((a+b)^2))).mpr hd1
  have hd3 := hcd.symm.dvd_of_dvd_mul_right hd2
  obtain ⟨e, he⟩ := hd3
  have hepos : 0 < e := by
    by_cases hz : e = 0
    · subst e
      have hp := Nat.mul_pos ha hb
      rw [he, Nat.mul_zero] at hp
      omega
    · omega
  have hc0 : c ∣ (c+d)*(a*b*c+d*(a+b)^2) := by
    rw [← h]
    exact Nat.dvd_mul_right_of_dvd (Nat.dvd_mul_left c _) d
  have hc1 := hcs.dvd_of_dvd_mul_left hc0
  have hc2 : c ∣ d*(a+b)^2 := (Nat.dvd_add_iff_right (Nat.dvd_mul_left c (a*b))).mpr hc1
  obtain ⟨f, hf⟩ := hcd.dvd_of_dvd_mul_left hc2
  have hfpos : 0 < f := by
    by_cases hz : f = 0
    · subst f
      simp_all
    · omega
  have hp0 : a*b ∣ (c+d)*(a*b*c+d*(a+b)^2) := by
    rw [← h]
    exact ⟨k*c*d, by grind⟩
  have hp1 : a*b ∣ (c+d)*(a*b*c) + (c+d)*(d*(a+b)^2) := by
    rwa [← Nat.mul_add]
  have hp2 : a*b ∣ (c+d)*(d*(a+b)^2) :=
    (Nat.dvd_add_iff_right (Nat.dvd_mul_left_of_dvd (Nat.dvd_mul_right (a*b) c) (c+d))).mpr hp1
  have hp3 : a*b ∣ ((c+d)*d)*(a+b)^2 := by rwa [Nat.mul_assoc]
  have hp4 := (coprime_sum a b hab).dvd_of_dvd_mul_right hp3
  have he0 : e*d ∣ (c+d)*d := by rwa [← Nat.mul_comm d e, ← he]
  obtain ⟨g, hg⟩ := Nat.dvd_of_mul_dvd_mul_right hd he0
  have hgpos : 0 < g := by
    by_cases hz : g = 0
    · subst g
      simp_all
    · omega
  have hk0 : k*d = (e+f)*g := by
    have hz : (c*d*e)*(k*d) = (c*d*e)*((e+f)*g) := by grind
    exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (Nat.mul_pos hc hd) hepos) hz
  have hdg : Nat.Coprime d g := hds.coprime_dvd_right ⟨e, by grind⟩
  have hd4 : d ∣ (e+f)*g := ⟨k, by grind⟩
  obtain ⟨t, ht⟩ := hdg.dvd_of_dvd_mul_right hd4
  have htpos : 0 < t := by
    by_cases hz : t = 0
    · subst t
      simp_all
    · omega
  have hk : t*g = k := by
    have hz : d*(t*g) = d*k := by grind
    exact Nat.eq_of_mul_eq_mul_left hd hz
  exact ⟨e,f,t,g,hepos,hfpos,htpos,hgpos,he,hf,by grind,by grind,hk⟩

theorem cleared_to_factors (a b c d k : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hab : Nat.Coprime a b) (hcd : Nat.Coprime c d)
    (h : Cleared a b c d k) :
    ∃ e t g : Nat, 0 < e ∧ 0 < t ∧ 0 < g ∧ Factors a b d e t g k := by
  obtain ⟨e,f,t,g,he,hf,ht,hg,h1,h2,h3,h4,h5⟩ :=
    denominator_factors a b c d k ha hb hc hd hab hcd h
  exact ⟨e,t,g,he,ht,hg,h1,h5,by grind⟩

-- The two differences must be positive, not merely have positive product.
theorem positive_differences (a b d e t g k : Int)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (he : 0 < e)
    (ht : 0 < t) (hg : 0 < g) (hk : 1 < k)
    (h1 : a*b = d*e) (h2 : t*g = k)
    (h3 : a^2+b^2+t*d^2+g*e^2+a*b = k*(a*b)) :
    0 < g*e-d ∧ 0 < t*d-e := by
  have hprod : (g*e-d)*(t*d-e) = (a+b)^2 := by grind
  have hpos : 0 < (g*e-d)*(t*d-e) := by
    rw [hprod, Int.pow_succ, Int.pow_one]
    exact Int.mul_pos (by omega) (by omega)
  by_cases hc : 0 < g*e-d
  · refine ⟨hc, ?_⟩
    by_cases hf : 0 < t*d-e
    · exact hf
    · have hbad := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ g*e-d) (by omega : t*d-e ≤ 0)
      omega
  · have hf : t*d-e < 0 := by
      by_cases hp : 0 ≤ t*d-e
      · have hbad := Int.mul_nonpos_of_nonpos_of_nonneg (by omega : g*e-d ≤ 0) hp
        omega
      · omega
    have hlt : g*(t*d) < g*e := Int.mul_lt_mul_of_pos_left (by omega) hg
    have hle : g*e ≤ d := by omega
    have hklt : d < k*d := by
      have := Int.mul_lt_mul_of_pos_right hk hd
      simpa using this
    have hEq : k*d = g*(t*d) := by grind
    omega

theorem factors_to_cleared (a b d e t g k : Nat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (he : 0 < e)
    (ht : 0 < t) (hg : 0 < g) (hk : 1 < k)
    (h : Factors a b d e t g k) :
    ∃ c : Nat, 0 < c ∧ Cleared a b c d k := by
  obtain ⟨h1,h2,h3⟩ := h
  have h1i : (a:Int)*b = (d:Int)*e := by exact_mod_cast h1
  have h2i : (t:Int)*g = k := by exact_mod_cast h2
  have h3i : (a:Int)^2+(b:Int)^2+(t:Int)*(d:Int)^2+(g:Int)*(e:Int)^2+(a:Int)*b = (k:Int)*((a:Int)*b) := by exact_mod_cast h3
  obtain ⟨hc,hf⟩ := positive_differences a b d e t g k (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) h1i h2i h3i
  let c := g*e-d
  let f := t*d-e
  have hcd : c+d = g*e := by
    dsimp [c]
    omega
  have hfe : f+e = t*d := by
    dsimp [f]
    omega
  have hcf : c*f = (a+b)^2 := by grind
  refine ⟨c, by dsimp [c]; omega, ?_⟩
  unfold Cleared
  grind

def Cong (m a b : Nat) : Prop := a % m = b % m

theorem Cong.add {m a b c d : Nat} (h1 : Cong m a b) (h2 : Cong m c d) :
    Cong m (a+c) (b+d) := by
  unfold Cong at *
  rw [Nat.add_mod a c m, Nat.add_mod b d m, h1, h2]

theorem Cong.mul {m a b c d : Nat} (h1 : Cong m a b) (h2 : Cong m c d) :
    Cong m (a*c) (b*d) := by
  unfold Cong at *
  rw [Nat.mul_mod a c m, Nat.mul_mod b d m, h1, h2]

theorem Cong.reduce (m a : Nat) : Cong m a (a%m) := by
  simp [Cong]

theorem Cong.symm {m a b : Nat} (h : Cong m a b) : Cong m b a := Eq.symm h

theorem Cong.trans {m a b c : Nat} (h1 : Cong m a b) (h2 : Cong m b c) : Cong m a c :=
  Eq.trans h1 h2

-- The exact finite residue statement used by the obstruction.
theorem residue3 (a b d e : Fin 3)
    (hp : ((a.val*b.val)%3) = ((d.val*e.val)%3))
    (hs : (a.val^2+b.val^2+d.val^2+e.val^2)%3 = 0) :
    a.val = 0 ∧ b.val = 0 := by
  decide +revert

theorem mod3_obstruction (a b d e t g k : Nat)
    (hab : Nat.Coprime a b) (ht : t%3 = 1) (hg : g%3 = 1)
    (h : Factors a b d e t g k) : False := by
  obtain ⟨h1,h2,h3⟩ := h
  have t1 : Cong 3 t 1 := by exact ht
  have g1 : Cong 3 g 1 := by exact hg
  have k1 : Cong 3 k 1 := by
    rw [← h2]
    exact t1.mul g1
  have ra := Cong.reduce 3 a
  have rb := Cong.reduce 3 b
  have rd := Cong.reduce 3 d
  have re := Cong.reduce 3 e
  have rab := ra.mul rb
  have rde := rd.mul re
  have hp := rab.symm.trans ((show Cong 3 (a*b) (d*e) from congrArg (·%3) h1).trans rde)
  have hs0 := (((ra.mul ra).add (rb.mul rb)).add (t1.mul (rd.mul rd))).add (g1.mul (re.mul re))
  have hs1 := hs0.add rab
  have hs2 := k1.mul rab
  have hs3 := hs1.symm.trans ((show Cong 3 (a*a+b*b+t*(d*d)+g*(e*e)+a*b) (k*(a*b)) from by simpa only [Cong, Nat.pow_two] using congrArg (·%3) h3).trans hs2)
  have hres : ((a%3)^2+(b%3)^2+(d%3)^2+(e%3)^2)%3 = 0 := by
    unfold Cong at hs3
    simp only [Nat.one_mul, Nat.pow_two] at hs3 ⊢
    omega
  let aa : Fin 3 := ⟨a%3, Nat.mod_lt a (by decide)⟩
  let bb : Fin 3 := ⟨b%3, Nat.mod_lt b (by decide)⟩
  let dd : Fin 3 := ⟨d%3, Nat.mod_lt d (by decide)⟩
  let ee : Fin 3 := ⟨e%3, Nat.mod_lt e (by decide)⟩
  obtain ⟨hza,hzb⟩ := residue3 aa bb dd ee hp hres
  apply Nat.not_coprime_of_dvd_of_dvd (d := 3) (by decide) _ _ hab
  · exact Nat.dvd_of_mod_eq_zero hza
  · exact Nat.dvd_of_mod_eq_zero hzb

-- Discriminant of the negative-coordinate 2-covering, expressed as a norm.
theorem discriminant (k : Int) :
    (k^2-6*k-3)^2-64*k = (k-1)^3*(k-9) := by grind

theorem norm_identity (t g r w k : Int)
    (hkg : t*g = k)
    (hw : w^2 = -4*t*r^4+(k^2-6*k-3)*r^2-4*g) :
    (8*t*r^2-(k^2-6*k-3))^2+t*(4*w)^2 = (k-1)^3*(k-9) := by
  grind

-- The unscaled binary biquadratic form follows from the factor equations.
theorem biquadratic (t g k r s : Int)
    (hkg : t*g = k)
    (h : (r^2+g)*s^2-(k-1)*r*s+(t*r^2+1) = 0) :
    (2*(r^2+g)*s-(k-1)*r)^2 = -4*t*r^4+(k^2-6*k-3)*r^2-4*g := by
  grind

-- Vieta involution and the e=1 Pell-type orbits.
theorem vieta (a b c L : Int) (h : a^2+b^2+c = L*a*b) :
    (L*a-b)^2+a^2+c = L*(L*a-b)*a := by grind

theorem pell_to_factors (a b c L t : Int)
    (h : a^2+b^2+c = L*a*b) (ht : t*c = L+2) :
    a^2+b^2+t*(a*b)^2+(c+a*b)+a*b = (t*(c+a*b))*(a*b) := by grind

-- The elliptic birational transformation, written without divisions.
theorem elliptic_transform (k x w : Int)
    (h : w^2 = (x-1)*(x-k)*(x^2-(k-3)*x+k)) :
    (4*(k-1)*w)^2 =
      (4*(x-k))^3*(x-1)+(k^2-6*k-3)*(4*(x-k))^2*(x-1)^2+16*k*(4*(x-k))*(x-1)^3 := by
  grind

#print axioms factorization_identity
#print axioms coprime_sum
#print axioms denominator_factors
#print axioms cleared_to_factors
#print axioms positive_differences
#print axioms factors_to_cleared
#print axioms residue3
#print axioms mod3_obstruction
#print axioms discriminant
#print axioms norm_identity
#print axioms biquadratic
#print axioms vieta
#print axioms pell_to_factors
#print axioms elliptic_transform

end ToricArithmetic28
