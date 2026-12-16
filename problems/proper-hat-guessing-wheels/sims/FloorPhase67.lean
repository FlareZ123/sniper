import Std

namespace FloorPhase67

/-- A displacement of at most C full periods gives at most C extra floors. -/
theorem floor_shift (N X Y C : Int) (hN : 0 < N)
    (h : Y-X ≤ C*N) : Y/N-X/N ≤ C := by
  have h' : Y ≤ X+C*N := by omega
  have h'' := Int.ediv_le_ediv hN h'
  rw [Int.add_mul_ediv_right X C (by omega : N ≠ 0)] at h''
  omega

/-- The two antipodal lanes have a single half-period floor sum. -/
theorem half_floor (H X : Int) (hH : 0 < H) :
    X/(2*H)+(X+H)/(2*H)=X/H := by
  have hh (Z : Int) : Z/(2*H)=Z/H/2 := by
    rw [Int.ediv_ediv]
    simp [Int.mul_comm, show ¬ H < 0 by omega]
  rw [hh,hh]
  have hp : (X+H)/H=X/H+1 := by
    have h := Int.add_mul_ediv_right X 1 (by omega : H ≠ 0)
    simpa using h
  rw [hp]
  omega

/-- The one-lane perturbation can never spend more than the given slack. -/
theorem one_lane_bound (N X Y a b E C : Int) (hN : 0 < N)
    (ha : 0 ≤ a) (hb : b ≤ E) (h : Y+E-X ≤ C*N) :
    (Y+b)/N-(X+a)/N ≤ C := by
  have h1 := Int.ediv_le_ediv hN (show X ≤ X+a by omega)
  have h2 := Int.ediv_le_ediv hN (show Y+b ≤ Y+E by omega)
  have h3 := floor_shift N X (Y+E) C hN (by omega)
  omega

/-- Two lanes may have different arbitrarily small perturbations; squeeze
    their floor sum between the unperturbed and maximally perturbed pairs. -/
theorem two_lane_bound (H X Y a0 a1 b0 b1 E C : Int) (hH : 0 < H)
    (ha0 : 0 ≤ a0) (ha1 : 0 ≤ a1) (hb0 : b0 ≤ E) (hb1 : b1 ≤ E)
    (h : Y+E-X ≤ C*H) :
    (Y+b0)/(2*H)+(Y+H+b1)/(2*H) -
      ((X+a0)/(2*H)+(X+H+a1)/(2*H)) ≤ C := by
  have hN : 0 < 2*H := by omega
  have h1 := Int.ediv_le_ediv hN (show X ≤ X+a0 by omega)
  have h2 := Int.ediv_le_ediv hN (show X+H ≤ X+H+a1 by omega)
  have h3 := Int.ediv_le_ediv hN (show Y+b0 ≤ Y+E by omega)
  have h4 := Int.ediv_le_ediv hN (show Y+H+b1 ≤ (Y+E)+H by omega)
  have h5 := half_floor H X hH
  have h6 := half_floor H (Y+E) hH
  have h7 := floor_shift H X (Y+E) C hH (by omega)
  omega

/-- Scaled phase perturbations are smaller than a base-fraction interval.
    Integer division therefore leaves the phase floor unchanged. -/
theorem phase_floor_unchanged (g v j : Int) (hg : 0 < g)
    (hj : 0 < j ∧ j ≤ g) :
    ((g+1)*v+j)/(g*(g+1))=v/g := by
  have hgp : 0 < g+1 := by omega
  have hgprod : 0 < g*(g+1) := Int.mul_pos hg hgp
  have hlow : v/g*g ≤ v := Int.ediv_mul_le v (by omega)
  have hup : v < (v/g+1)*g := by
    have ht := (Int.ediv_le_iff_le_mul hg).mp (show v/g ≤ v/g by omega)
    rw [Int.add_mul]
    simpa using ht
  have h1 : (v/g)*(g*(g+1)) ≤ (g+1)*v+j := by
    have hh := Int.mul_le_mul_of_nonneg_right hlow (show 0 ≤ g+1 by omega)
    rw [Int.mul_assoc] at hh
    rw [Int.mul_comm v (g+1)] at hh
    omega
  have h2 : (g+1)*v+j < (v/g+1)*(g*(g+1)) := by
    have hvl : v+1 ≤ (v/g+1)*g := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hvl (show 0 ≤ g+1 by omega)
    rw [Int.add_mul,Int.mul_assoc,Int.mul_comm v (g+1)] at hh
    omega
  have ha := (Int.le_ediv_iff_mul_le hgprod).mpr h1
  have hb := (Int.ediv_lt_iff_lt_mul hgprod).mpr h2
  omega

/-- The ending indices from cyclic-track window lengths form a reordering
    of the consecutive g'-track interval shifted by L. -/
theorem ending_index (p L a r b : Int) (hp : 0 < p)
    (hL : L=p*a+r) (hr : 0 ≤ r ∧ r<p) (hb : 0 ≤ b ∧ b<p) :
    let dest := b+p*(a+if b<r then 1 else 0)
    L ≤ dest ∧ dest < L+p ∧ (dest-b)%p=0 := by
  dsimp
  have hmod : (b+p*(a+if b<r then 1 else 0)-b)%p=0 := by
    rw [show b+p*(a+if b<r then 1 else 0)-b=p*(a+if b<r then 1 else 0) by omega]
    simp
  refine ⟨?_,?_,hmod⟩ <;> by_cases h : b<r <;> simp [h,Int.mul_add,hL] <;> omega

#print axioms floor_shift
#print axioms half_floor
#print axioms one_lane_bound
#print axioms two_lane_bound
#print axioms phase_floor_unchanged
#print axioms ending_index

end FloorPhase67
