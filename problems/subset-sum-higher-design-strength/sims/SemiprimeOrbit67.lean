import Std

/-! Kernel-checked arithmetic in the semiprime orbit-Fourier proof.
The orbit action, Fourier extraction and finite-boundary Python script are
separate from these lemmas. -/
namespace SemiprimeOrbit67

theorem balanced_no_congruence (p t1 t2 : Int)
    (hp : 13 ≤ p) (h2 : 1 ≤ t2) (h21 : t2 ≤ t1)
    (h1 : t1 ≤ 5) (hdiff : t1 ≤ t2 + 1) :
    (t1+1) % p ≠ (3*(t2+1)) % p := by
  have hb : 0 < 3*(t2+1) - (t1+1) := by omega
  have hc : 3*(t2+1) - (t1+1) < p := by omega
  intro h
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h.symm
  rw [Int.emod_eq_of_lt (by omega) hc] at he
  omega

theorem residue_uniq (p b c : Int)
    (hb : 0 ≤ b ∧ b < p) (hc : 0 ≤ c ∧ c < p)
    (h : (b-c) % p = 0) : b=c := by
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr h
  simpa [Int.emod_eq_of_lt hb.1 hb.2, Int.emod_eq_of_lt hc.1 hc.2] using he

theorem two_binary_vectors_nonconstant {C : Nat} (hC : 2 ≤ C)
    (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 1) : C+a ≠ b := by omega

end SemiprimeOrbit67
