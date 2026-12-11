import Std
namespace ConductanceBand74

-- Integer light-degree ceiling.
theorem light_degree (m e k D : Nat) (h : (k+1)*D ≤ m+e+k) :
    D ≤ (m+e+k)/(k+1) := by
  exact (Nat.le_div_iff_mul_le (by omega : 0 < k+1)).2 (by simpa [Nat.mul_comm] using h)

theorem clique_bound (q q0 E : Nat) (h : q*(q-1) ≤ 2*E)
    (hc : 2*E < q0*(q0+1)) : q ≤ q0 := by
  by_cases hn : q ≤ q0
  · exact hn
  have h1 : q0+1 ≤ q := by omega
  have h2 : q0 ≤ q-1 := by omega
  have hh := Nat.mul_le_mul h2 h1
  have hh' : q0*(q0+1) ≤ q*(q-1) := by simpa [Nat.mul_comm] using hh
  omega

theorem clique_cut (m v a b c : Int) (ha : 0 < a) (hv : v ≤ m-3)
    (hg : 2*v ≤ 9*a) (hm : m=a+b+c) (hvol : v=2*a+c) :
    0 < b ∧ 3 ≤ b-a ∧ 0 ≤ 5*min a b-2*c := by omega

theorem chosen_size (D : Nat) :
    let s := max 2 ((4*D+8)/9+1)
    2 ≤ s ∧ 4*D ≤ 9*(s-1) := by
  dsimp
  omega

theorem heavy_cap_scaled (m W e hden hnum : Int) (hp : 0<hden)
    (hw : W*hden ≤ m*hnum) (he : 9*e ≤ 2*W+3) :
    9*e*hden ≤ 2*m*hnum+3*hden := by
  have h := Int.mul_le_mul_of_nonneg_right he (by omega : 0≤hden)
  grind

theorem variance_envelope (d m M N t : Rat) (hM : 0<M) (hMm : M≤m)
    (hmN : m≤N) (ht : d/m ≤ t) :
    (5*d/9-1/2)/m ≤ 5*t/9-1/(2*N) := by
  have hm : 0<m := by grind
  have hN : 0<N := by grind
  have hmne : m≠0 := by grind
  have hNne : N≠0 := by grind
  have hminv : 0≤m⁻¹ := by have := Rat.inv_pos.mpr hm; grind
  have hNinv : 0≤N⁻¹ := by have := Rat.inv_pos.mpr hN; grind
  have hprod := Rat.mul_nonneg (Rat.mul_nonneg hminv hNinv) (show 0≤N-m by grind)
  have h1 := Rat.mul_inv_cancel m hmne
  have h2 := Rat.mul_inv_cancel N hNne
  have heq : m⁻¹*N⁻¹*(N-m)=m⁻¹-N⁻¹ := by grind
  rw [heq] at hprod
  have hinv : N⁻¹≤m⁻¹ := by grind
  have hthird := Rat.mul_le_mul_of_nonneg_left hinv (show 0≤(2:Rat)⁻¹ by have := Rat.inv_pos.mpr (show (0:Rat)<2 by grind); grind)
  simp only [Rat.div_def] at ht ⊢
  have hfirst := Rat.mul_le_mul_of_nonneg_left ht (show 0≤(5:Rat)*9⁻¹ by have := Rat.inv_pos.mpr (show (0:Rat)<9 by grind); exact Rat.mul_nonneg (by grind) (by grind))
  have htN : 2*N ≠ 0 := by grind
  have hcancel := Rat.mul_inv_cancel (2*N) htN
  have hre : (2*N)⁻¹ = (2:Rat)⁻¹*N⁻¹ := by grind
  rw [hre]
  grind

#print axioms light_degree
#print axioms clique_bound
#print axioms clique_cut
#print axioms chosen_size
#print axioms heavy_cap_scaled
#print axioms variance_envelope
end ConductanceBand74
