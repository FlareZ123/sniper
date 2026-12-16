import Std

/-! Scalar arithmetic used in the semiprime singleton companion.
The cyclotomic/Fourier and triangle arguments are analytic. -/
namespace SemiprimeSingleton67

theorem binary_pigeonhole (a b c : Int)
    (ha : a=0 ∨ a=1) (hb : b=0 ∨ b=1) (hc : c=0 ∨ c=1) :
    a=b ∨ b=c ∨ a=c := by omega

theorem adjacent_column (R N : Int)
    (_hR : 5 ≤ R) (hN : 1 ≤ N) (hNR : N < R) : N % R ≠ 0 := by
  rw [Int.emod_eq_of_lt (by omega) hNR]; omega

theorem two_step_column (R N : Int)
    (hR : 5 ≤ R) (hOdd : R%2=1) (hN : 1 ≤ N) (hNR : 2*N ≤ R+1) :
    (2*N)%R ≠ 0 := by
  by_cases hh : 2*N < R
  · rw [Int.emod_eq_of_lt (by omega) hh]; omega
  · have he : 2*N = R+1 := by omega
    rw [he, Int.add_emod]
    simp [Int.emod_eq_of_lt (by omega : 0 ≤ (1:Int)) (by omega : 1 < R)]

theorem five_column_conflict (R m k : Int)
    (hR : 5 ≤ R) (hm : 1 ≤ m) (hmR : 2*m ≤ R-1)
    (hk : k=5*m+2) (hred : 2*k ≤ 5*R-3) :
    (2*m+1)%R ≠ 0 := by
  have hh : 2*m+1 < R := by omega
  rw [Int.emod_eq_of_lt (by omega) hh]; omega

theorem odd_resonance (d m : Int)
    (hm : 3 ≤ m) (hodd : m%2=1)
    (h : (m-1)*(d-4*(m+1))=2) : m=3 ∧ d=17 := by
  have hn : 0 < m-1 := by omega
  have hp : 0 < d-4*(m+1) := by
    by_cases hnpos : 0 < d-4*(m+1)
    · exact hnpos
    · have hnon : (m-1)*(d-4*(m+1)) ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hle : m-1 ≤ (m-1)*(d-4*(m+1)) := by
    have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ d-4*(m+1) by omega) (show 0 ≤ m-1 by omega)
    simpa using h
  have hm3 : m=3 := by omega
  subst m
  omega

theorem large_margin (e d : Nat) (he : 173 ≤ e) (hd : d < 15*e) :
    120*d*6000 < 729*e^3 := by
  have h1 : 29929 ≤ e^2 := by
    have h := Nat.pow_le_pow_left he 2
    exact h
  have h2 : 10800000 < 729*e^2 := by omega
  have hp : 0 < e := by omega
  have h3 := Nat.mul_lt_mul_of_pos_right h2 hp
  have h4 : 120*d*6000 < 10800000*e := by omega
  have heq : 729*e^2*e=729*e^3 := by
    calc
      729*e^2*e = 729*(e^2*e) := Nat.mul_assoc ..
      _ = 729*e^3 := rfl
  omega

#print axioms binary_pigeonhole
#print axioms adjacent_column
#print axioms two_step_column
#print axioms five_column_conflict
#print axioms odd_resonance
#print axioms large_margin
end SemiprimeSingleton67
