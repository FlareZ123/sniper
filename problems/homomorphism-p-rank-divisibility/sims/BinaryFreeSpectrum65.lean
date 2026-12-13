import Std

namespace BinaryFreeSpectrum65

/-- Frattini exclusion: a quotient has 2^d tuples per non-elementary
    omitted generator fiber, and its total tuple count is divisible by 2^d.
    No Möbius or group enumeration is needed. -/
theorem frattini_exclusion (d q good bad : Nat) (hq : 0 < q)
    (htotal : (2^q)^d = good + bad) (hbad : 2^d ∣ bad) :
    2^d ∣ good := by
  have hle : d ≤ q*d := by
    have h := Nat.mul_le_mul_right d (show 1 ≤ q by omega)
    simpa using h
  have htotaldiv : 2^d ∣ (2^q)^d := by
    rw [← Nat.pow_mul]
    exact Nat.pow_dvd_pow 2 hle
  rw [htotal] at htotaldiv
  exact (Nat.dvd_add_iff_left hbad).mpr htotaldiv

/-- Klein-four lift torsor supplies two blocks; quotient exclusion gives a third. -/
theorem three_blocks (d good count : Nat) (h : count = 4^d * good)
    (hg : 2^d ∣ good) : 2^(3*d) ∣ count := by
  obtain ⟨k,hk⟩ := hg
  rw [h,hk]
  have h4 : 4^d = 2^(2*d) := by rw [Nat.pow_mul]
  rw [h4, ← Nat.mul_assoc, ← Nat.pow_add]
  have he : 2*d+d=3*d := by omega
  rw [he]
  exact Nat.dvd_mul_right _ _

/-- If the low exponent is E, adding higher strata cannot destroy
    the exact valuation when the normalized low coefficient is odd. -/
theorem exact_odd_stratum (E B C u v : Nat) (hB : E < B) (hC : E < C)
    (hu : ¬ 2 ∣ u) :
    2^E ∣ 2^E*u+2^B+2^C*v ∧ ¬ 2^(E+1) ∣ 2^E*u+2^B+2^C*v := by
  have hb : 2^B = 2^E * 2^(B-E) := by
    rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hB)]
  have hc : 2^C = 2^E * 2^(C-E) := by
    rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hC)]
  have he : 2^E*u+2^B+2^C*v = 2^E*(u+2^(B-E)+2^(C-E)*v) := by
    rw [hb,hc,Nat.mul_add,Nat.mul_add,Nat.mul_assoc]
  rw [he]
  constructor
  · exact Nat.dvd_mul_right _ _
  · rw [Nat.pow_succ, Nat.mul_dvd_mul_iff_left (Nat.pow_pos (by decide : 0 < 2))]
    have hbdiv : 2 ∣ 2^(B-E) := by
      simpa using Nat.pow_dvd_pow 2 (show 1 ≤ B-E by omega)
    have hcdiv : 2 ∣ 2^(C-E)*v := Nat.dvd_trans
      (by simpa using Nat.pow_dvd_pow 2 (show 1 ≤ C-E by omega))
      (Nat.dvd_mul_right _ _)
    intro hd
    exact hu ((Nat.dvd_add_iff_left (Nat.dvd_add hbdiv hcdiv)).mpr (by rwa [Nat.add_assoc] at hd))

/-- First two Gaussian strata collapse when a<=4. -/
theorem gaussian_equal (a d : Nat) (hd : 0 < d) (ha : a ≤ 4) :
    2^(min a 4*d)+(2^d-1)*2^(a+min a 4*(d-1)) = 2^((a+1)*d) := by
  rw [Nat.min_eq_left ha]
  have h : a+a*(d-1)=a*d := by
    rw [Nat.add_comm a, ← Nat.mul_succ, show (d-1).succ=d by omega]
  rw [h]
  have hp : 1 ≤ 2^d := Nat.one_le_pow _ _ (by decide)
  calc
    2^(a*d)+(2^d-1)*2^(a*d) = (2^d-1+1)*2^(a*d) := by
      rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
    _ = 2^d*2^(a*d) := by rw [Nat.sub_add_cancel hp]
    _ = 2^((a+1)*d) := by rw [← Nat.pow_add, Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- Length a=j+2 selects the desired low Gaussian stratum. -/
theorem gaussian_select (d j : Nat) (hj : 0 < j) (hlt : j < d) :
    let a := j+2
    let b := min a 4
    a+2*(d-1)+d = 3*d+j ∧
      (a ≤ 4 → 3*d+j < (a+1)*d) ∧
      (4 < a → 3*d+j < b*d ∧ 3*d+j < a+b*(d-1)) := by
  dsimp
  refine ⟨by omega, ?_, ?_⟩
  · intro h
    have hjd : d ≤ j*d := by
      have := Nat.mul_le_mul_right d (show 1 ≤ j by omega)
      simpa using this
    rw [show (j+2+1)*d = j*d+3*d by rw [Nat.add_assoc, Nat.add_mul]]
    omega
  · intro h
    rw [Nat.min_eq_right (by omega : 4 ≤ j+2)]
    constructor <;> omega

/-- Dihedral higher-exponent source selection. -/
theorem dihedral_select (d j e : Nat) (hj : 0 < j) (hlt : j < d)
    (he : 3 ≤ e) :
    j+2+2*(d-1) = 2*d+j ∧ 2*d+j < min (j+2) e*d := by
  refine ⟨by omega, ?_⟩
  have h : 3 ≤ min (j+2) e := by omega
  have hm := Nat.mul_le_mul_right d h
  omega

/-- Odd prime (p>=3), higher exponent e>=2: the pure cyclotomic
    zero stratum has at least three torsion digits. -/
theorem odd_select (p e d j : Nat) (hp : 3 ≤ p) (he : 2 ≤ e)
    (hj : 0 < j) (hlt : j < d) :
    j+2+2*(d-1) = 2*d+j ∧ 2*d+j < min (j+2) (e*(p-1))*d := by
  have h1 := Nat.mul_le_mul (show 2 ≤ e by omega) (show 2 ≤ p-1 by omega)
  have h : 3 ≤ min (j+2) (e*(p-1)) := by omega
  have hm := Nat.mul_le_mul_right d h
  exact ⟨by omega,by omega⟩

/-- Once a complete d-interval is attained, cyclic products fill the ray. -/
theorem tail (n d t : Nat) (hd : 0 < d) (hn : t*d ≤ n) :
    ∃ j k : Nat, j < d ∧ n=t*d+j+k*d := by
  refine ⟨(n-t*d)%d,(n-t*d)/d,Nat.mod_lt _ hd,?_⟩
  have h := Nat.mod_add_div (n-t*d) d
  rw [Nat.mul_comm ((n-t*d)/d) d]
  omega

end BinaryFreeSpectrum65

#print axioms BinaryFreeSpectrum65.frattini_exclusion
#print axioms BinaryFreeSpectrum65.three_blocks
#print axioms BinaryFreeSpectrum65.exact_odd_stratum
#print axioms BinaryFreeSpectrum65.gaussian_equal
#print axioms BinaryFreeSpectrum65.gaussian_select
#print axioms BinaryFreeSpectrum65.dihedral_select
#print axioms BinaryFreeSpectrum65.odd_select
#print axioms BinaryFreeSpectrum65.tail
