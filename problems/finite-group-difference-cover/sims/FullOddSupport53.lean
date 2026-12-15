import Std

set_option warningAsError true
namespace FullOddSupport53

-- Energy lower bound from A*T even; low-slice factor spectra bounded by 4,8.
theorem zero_xor_index (M : Nat) (he : 1536 ≤ 1024+48*M)
    (hpow : M=1 ∨ M=2 ∨ M=4 ∨ M=8 ∨ M=16 ∨ M=32 ∨ M=64 ∨ M=128 ∨ M=256 ∨ M=512 ∨ M=1024)
    (hquot : M≤16) : M=16 := by omega

theorem one_xor_index (m d M : Nat) (hm : m=24 ∨ m=44)
    (he : 64*m+20*d ≤ m*m+768+48*M)
    (hpow : M=1 ∨ M=2 ∨ M=4 ∨ M=8 ∨ M=16 ∨ M=32 ∨ M=64 ∨ M=128 ∨ M=256 ∨ M=512)
    (hquot : M≤16) : M=4 ∨ M=8 ∨ M=16 := by
  rcases hm with h|h <;> subst m <;> omega

theorem one_xor_small_side_index4 (d : Nat)
    (he : 1536+20*d ≤ 24*24+768+48*4) : d=0 := by omega

theorem saturated_high_energy (n : Nat) (h : 576*n=16384) : False := by omega

-- At index four, the larger odd-XOR factor cannot satisfy both energies.
-- j counts the nonprincipal quotient transforms of B of magnitude eight;
-- integrality of the halved A occupancies implies j is even, hence j<=2.
theorem one_xor_large_side_index4 (d j n : Nat) (hj : j≤2)
    (hb : 2816 ≤ 2240+12*d+48*j+18*n)
    (ha : 1536+240*d+48*j+135*n ≤ 5056) : False := by omega

theorem order4_parity (j t x : Int) (hj : 0≤j ∧ j≤3)
    (h : 4*x=12+2*j+4*t) : j=0 ∨ j=2 := by omega

-- When both original XORs agree and are nonzero, the exact high slice
-- has U^2+V^2=4+T_hat^2/4. The resulting pair count contradicts collisions.
theorem same_nonzero_xor (a b d : Nat) (ha : a≤12) (hb : b≤22)
    (he : 8*(a+b)=224+2*d) (hc : a*b≤16) : False := by
  have ha6 : 6≤a := by omega
  have hb16 : 16≤b := by omega
  have h := Nat.mul_le_mul ha6 hb16
  omega

-- Fourier inversion on the support quotient: halved fiber sums g have
-- principal 34 and all nonprincipal coefficients divisible by three.
theorem quotient_size_bound (M g : Nat) (hmg : 0<g) (hg : M*g≤34) : M≤34 := by
  have h := Nat.mul_le_mul_left M (show 1≤g by omega)
  omega

theorem order32_residue (g k : Int) (h : 32*g=34+3*k) (hg : 0≤g) : 2≤g := by omega

theorem order16_residue (g k : Int) (h : 16*g=34+3*k) (hg : 0≤g) :
    ∃ u : Int, 0≤u ∧ g=1+3*u := by
  refine ⟨(g-1)/3, ?_, ?_⟩ <;> omega

theorem order8_residue (g k : Int) (h : 8*g=34+3*k) (hg : 0≤g) :
    ∃ u : Int, 0≤u ∧ g=2+3*u := by
  refine ⟨(g-2)/3, ?_, ?_⟩ <;> omega

theorem order16_difference_range (f u : Int) (h : 16*f=10+u)
    (hl : -30≤u) (hu : u≤30) : -1≤f ∧ f≤2 := by omega

theorem int_sq_sub_self (f : Int) : 0≤f*f-f := by
  by_cases hf : 0≤f
  · by_cases h0 : f=0
    · simp [h0]
    · have h := Int.mul_nonneg hf (show 0≤f-1 by omega)
      rwa [Int.mul_sub, Int.mul_one] at h
  · have h := Int.mul_nonneg (show 0≤ -f by omega) (show 0≤1-f by omega)
    rw [Int.mul_sub, Int.mul_one, Int.neg_mul] at h
    omega

def energy (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem binary_energy (xs : List Int) (he : energy xs=xs.sum) :
    ∀ x ∈ xs, x=0 ∨ x=1 := by
  have nonneg : ∀ ys : List Int, 0≤energy ys-ys.sum := by
    intro ys
    induction ys with
    | nil => decide
    | cons y ys ih =>
      have hh := int_sq_sub_self y
      simp only [energy, List.map_cons, List.sum_cons] at *
      omega
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := nonneg xs
    have hx := int_sq_sub_self x
    simp only [energy, List.map_cons, List.sum_cons] at he ht
    have hz : x*x=x := by omega
    have h01 : x=0 ∨ x=1 := by
      by_cases h0 : x=0
      · exact Or.inl h0
      have hm : x*(x-1)=0 := by rw [Int.mul_sub, Int.mul_one, hz]; omega
      have hh := Int.mul_eq_zero.mp hm
      rcases hh with hh|hh <;> omega
    have he' : energy xs=xs.sum := by
      simp only [energy] at *
      omega
    intro y hy
    rw [List.mem_cons] at hy
    rcases hy with h|h
    · subst y; exact h01
    · exact ih he' y h

theorem half_occupancy_low16 (x y f : Int) (hx : 0≤x) (hy : 0≤y)
    (hg : x+y=1) (hf : y-x=f) (hbin : f=0 ∨ f=1) : x=0 ∧ y=1 := by omega

theorem half_occupancy_low8 (x y f : Int) (hx : 0≤x) (hy : 0≤y)
    (hg : x+y=2) (hf : y-x=f) (hfn : 0≤f) :
    (x=0 ∧ y=2) ∨ (x=1 ∧ y=1 ∧ f=0) := by omega

theorem two_even_lifts (x y : Int) (hx : x%2=0) (hy : y%2=0)
    (hxn : 0≤x) (hyn : 0≤y) (hs : x+y=2) : x-y=2 ∨ x-y= -2 := by omega

theorem signed_mod3_two (v u M : Int) (hM : M=32 ∨ M=64)
    (hinv : M*v=u) (hmod : u%3=0) (hv : v=2 ∨ v= -2) : False := by
  rcases hM with h|h <;> subst M <;> omega

-- Independent XORs: the three nontrivial P-character slices imply this
-- direction-count inequality. The common-direction collision budget and
-- prior pair caps then force zero A-pairs in its own XOR direction.
theorem independent_slice_bound (ap aq ar bp bq br tp tq tr : Int)
    (h1 : 4*(ap+aq-ar+bp+bq-br)=112+tp+tq-tr)
    (h2 : 4*(bp-bq+br)≥72+tp-tq+tr)
    (h3 : 4*(aq+ar-ap)≥32-tp+tq+tr) :
    8*(aq+bp)≥216+tp+tq+tr := by omega

theorem independent_pair_bound (ap aq bp tp tq tr : Nat)
    (ha : aq≤10) (hb : bp≤20)
    (hs : 216+tp+tq+tr≤8*(aq+bp)) (hc : ap*bp≤16) :
    7≤aq ∧ 17≤bp ∧ ap=0 ∧ tp+tq+tr≤24 := by
  have hbp : 17≤bp := by omega
  have hap : ap=0 := by
    by_cases h : ap=0
    · exact h
    have hh := Nat.mul_le_mul (show 1≤ap by omega) hbp
    omega
  omega

#print axioms zero_xor_index
#print axioms one_xor_index
#print axioms one_xor_small_side_index4
#print axioms saturated_high_energy
#print axioms one_xor_large_side_index4
#print axioms order4_parity
#print axioms same_nonzero_xor
#print axioms quotient_size_bound
#print axioms order32_residue
#print axioms order16_residue
#print axioms order8_residue
#print axioms binary_energy
#print axioms half_occupancy_low16
#print axioms half_occupancy_low8
#print axioms two_even_lifts
#print axioms signed_mod3_two
#print axioms independent_slice_bound
#print axioms independent_pair_bound
end FullOddSupport53
