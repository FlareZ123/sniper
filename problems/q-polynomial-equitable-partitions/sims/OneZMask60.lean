import Std

namespace OneZMask60

-- Arithmetic and residue gates only; the graph/Fourier arguments are in the note.
theorem large_early_collision (p u k : Int) (hp : 11 ≤ p) (hu : 1 ≤ u)
    (h : u=p*k ∨ u+1=p*k) : 10 ≤ u := by
  rcases h with h | h
  · have hk : 1 ≤ k := by
      by_cases hk0 : k ≤ 0
      · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ p) hk0
        omega
      · omega
    have hpk : p ≤ p*k := by simpa using Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ p)
    omega
  · have hk : 1 ≤ k := by
      by_cases hk0 : k ≤ 0
      · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ p) hk0
        omega
      · omega
    have hpk : p ≤ p*k := by simpa using Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ p)
    omega

theorem squarefree_negative_extra_impossible (u a e c : Int)
    (hu : 10 ≤ u) (ha : 0 ≤ a) (he : 1 ≤ e) (hcount : a+e≤2)
    (hc : c=a-u*e) (hlo : -3≤c) : False := by
  have h : u≤u*e := by simpa using Int.mul_le_mul_of_nonneg_left he (by omega : 0≤u)
  omega

theorem bb_mean_no_extra (a e w : Int) (ha : 0≤a) (he : 0≤e) (hw : 1≤w)
    (h : a+w*e=0) : a=0 ∧ e=0 := by
  have hle : e≤w*e := by simpa using Int.mul_le_mul_of_nonneg_right hw he
  omega

theorem cc_row_labels (a b c : Nat) (h : a+b+c=2) (hc : c=2) : a=0 ∧ b=0 := by omega

theorem small_gap5 (T : Int) (h : T=-4 ∨ T=-1 ∨ T=2 ∨ T=8) : -25<3*T ∧ 3*T<25 := by omega

theorem small_gap7 (T : Int) (h : T=-16 ∨ T=-13 ∨ T=11) : -49<3*T ∧ 3*T<49 := by omega

end OneZMask60

#print axioms OneZMask60.large_early_collision
#print axioms OneZMask60.squarefree_negative_extra_impossible
#print axioms OneZMask60.bb_mean_no_extra
#print axioms OneZMask60.cc_row_labels
#print axioms OneZMask60.small_gap5
#print axioms OneZMask60.small_gap7
