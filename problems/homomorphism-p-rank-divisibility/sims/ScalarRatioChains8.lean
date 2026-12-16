import Std

namespace Agent8ScalarRatio

-- A zero-output affine solution has support j<=deg G-1<=L-g-1.
-- If g>3L/4, adding the highest bit stays strictly below the carry K.
theorem degree_support_extension (L g j K high : Nat)
    (hh : 2*high=L) (hj : j+g+1≤L) (hg : 3*L<4*g)
    (hK : g≤K) : j<high ∧ j+high<K := by omega

theorem degree_kernel_conflict (L g K degG : Nat)
    (hK : g≤K) (hlarge : L<2*g) (hdegree : degG+g≤L) :
    ¬ K≤degG := by omega

-- For p>=3, a loss of 3/4 in scalar gain pays at least one unit of
-- rank exponent: (3/4)^p<=1/2.
theorem three_quarters_power (p : Nat) (hp : 3≤p) : 2*3^p≤4^p := by
  induction p with
  | zero => omega
  | succ p ih =>
    by_cases h : 3≤p
    · have h1 := Nat.mul_le_mul_right 3 (ih h)
      have h2 := Nat.mul_le_mul_left (4^p) (show 3≤4 by decide)
      rw [Nat.pow_succ, Nat.pow_succ]
      have h3 : 2*(3^p*3)=(2*3^p)*3 := by ac_rfl
      rw [h3]
      omega
    · have he : p=2 := by omega
      subst p
      decide

-- If the actual rank increment misses at least two directions,
-- the bare carry ceiling K<=2^(m+1)<=2^(inc+1) pays a full potential unit.
theorem defect_two_budget (p d inc : Nat)
    (hp : 3≤p) (hdef : inc+2≤d) :
    p*(inc+1)+1≤(p-1)*d+inc := by
  have h1 := Nat.mul_le_mul_left (p-1) hdef
  have h2 : (p-1)*(inc+2)=(p-1)*inc+2*(p-1) := by
    rw [Nat.mul_add, Nat.mul_comm (p-1) 2]
  rw [h2] at h1
  have h3 : p*(inc+1)=(p-1)*inc+inc+p := by
    have he : p=p-1+1 := by omega
    calc
      p*(inc+1)=p*inc+p := by rw [Nat.mul_add, Nat.mul_one]
      _=(p-1+1)*inc+p := by rw [← he]
      _=(p-1)*inc+inc+p := by rw [Nat.add_mul, Nat.one_mul]
  omega

theorem half_gain_budget (p d deficit : Nat)
    (hp : 3≤p) (hd : 1≤d) (hdef : deficit≤2) :
    p*(d-1)+deficit≤p*d := by
  have h : p*(d-1)+p=p*d := by
    have he : d-1+1=d := by omega
    calc
      p*(d-1)+p = p*(d-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = p*d := by rw [he]
  omega

-- Exponents telescope after multiplying the integer gain inequalities.
theorem telescope_fractional_potential (P Q R S f0 f1 f2 : Int)
    (h1 : P≤R+f0-f1) (h2 : Q≤S+f1-f2) :
    P+Q≤R+S+f0-f2 := by omega

-- If each coefficient is smaller in magnitude than the integer base,
-- a least nonzero coefficient cannot vanish modulo that base.
theorem coefficient_separation (c X : Int)
    (hX : 0<X) (hlo : -X<c) (hhi : c<X) (hdiv : X∣c) : c=0 := by
  obtain ⟨k,hk⟩:=hdiv
  by_cases hk0 : k=0
  · simp [hk,hk0]
  · have hcases : k≤ -1 ∨ 1≤k := by omega
    cases hcases with
    | inl h =>
      have h1 := Int.mul_le_mul_of_nonneg_left h (show 0≤X by omega)
      have h2 : X*(-1) = -X := by simp
      rw [h2] at h1
      omega
    | inr h =>
      have h1 := Int.mul_le_mul_of_nonneg_left h (show 0≤X by omega)
      simp at h1
      omega

-- At a sufficiently large input exponent, negative gain cannot give a
-- positive exact ratio; equal orders reset the exponent to the coefficient gap.
theorem evaluated_ratio_margin (b K h delta b' cap : Int)
    (hb : cap<b) (hd : delta≤cap) (hr : b'=(K-h)*b+delta)
    (hp : 0<b') (hc : 0≤cap) : h≤K := by
  by_cases hn : h≤K
  · exact hn
  · have ht : K-h≤ -1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_right ht (show 0≤b by omega)
    simp at hh
    omega

#print axioms degree_support_extension
#print axioms degree_kernel_conflict
#print axioms three_quarters_power
#print axioms defect_two_budget
#print axioms half_gain_budget
#print axioms telescope_fractional_potential
#print axioms coefficient_separation
#print axioms evaluated_ratio_margin
end Agent8ScalarRatio
