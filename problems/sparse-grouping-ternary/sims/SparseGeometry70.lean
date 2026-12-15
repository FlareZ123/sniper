import SparseInterval70

namespace SparseGeometry70
open SparseInterval70
open SparseOscillation70 (dist)

theorem dist_symm (x y : Rat) : dist x y = dist y x := by unfold dist; split <;> split <;> grind

theorem dist_triangle (x y z : Rat) : dist x z ≤ dist x y+dist y z := by
  have h1 := SparseOscillation70.dist_ge x y
  have h2 := SparseOscillation70.dist_ge y z
  apply dist_le <;> grind

theorem dist_mul (x y c : Rat) (hc : 0≤c) : dist (c*x) (c*y)=c*dist x y := by
  by_cases h : y≤x
  · have hm := Rat.mul_le_mul_of_nonneg_left h hc
    simp only [dist, ite_eq_left h, ite_eq_left hm]; grind
  · have hy : x≤y := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hy hc
    by_cases hz : c*x=c*y
    · simp only [dist, ite_eq_right h, hz, ite_eq_left (show c*y≤c*y by grind)]
      grind
    · have hnot : ¬c*y≤c*x := by grind
      simp only [dist,ite_eq_right h,ite_eq_right hnot]; grind

theorem dist_shift (x y c : Rat) : dist (x+c) (y+c)=dist x y := by
  unfold dist; split <;> split <;> grind

theorem dist_sub_shift (x y c d : Rat) : dist (x-y) (c-d)≤dist x c+dist y d := by
  have h1 := SparseOscillation70.dist_ge x c
  have h2 := SparseOscillation70.dist_ge y d
  apply dist_le <;> grind

/-- The shared mass of an overlap forces near equality of the two totals. -/
theorem overlap_relative (U V O lam alpha : Rat) (_hU : 0≤U) (_hV : 0≤V)
    (hlam : 1/3≤lam) (hA : dist O (lam*U)≤2*alpha*U)
    (hB : dist O (lam*V)≤2*alpha*V) : dist U V≤6*alpha*(U+V) := by
  have ha := SparseOscillation70.dist_ge O (lam*U)
  have hb := SparseOscillation70.dist_ge O (lam*V)
  by_cases huv : V≤U
  · have hp := Rat.mul_nonneg (show 0≤lam-1/3 by grind) (show 0≤U-V by grind)
    simp only [dist,ite_eq_left huv]; grind
  · have hp := Rat.mul_nonneg (show 0≤lam-1/3 by grind) (show 0≤V-U by grind)
    simp only [dist,ite_eq_right huv]; grind

/-- Chaining two relative distance estimates at scale s costs at most 2s. -/
theorem chain_relative (A B C s : Rat) (hs : 0≤s) (hs1 : s≤1)
    (hAB : dist A B≤s*(A+B)) (hBC : dist B C≤s*(B+C)) : dist A C≤2*s*(A+C) := by
  have h1 := SparseOscillation70.dist_ge A B
  have h2 := SparseOscillation70.dist_ge B C
  have hab : (1-s)*A≤(1+s)*B := by grind
  have hbc : (1-s)*B≤(1+s)*C := by grind
  have hba : (1-s)*B≤(1+s)*A := by grind
  have hcb : (1-s)*C≤(1+s)*B := by grind
  have ha := Rat.mul_le_mul_of_nonneg_left hab (show 0≤1-s by grind)
  have hb := Rat.mul_le_mul_of_nonneg_left hbc (show 0≤1+s by grind)
  have hc := Rat.mul_le_mul_of_nonneg_left hba (show 0≤1+s by grind)
  have hd := Rat.mul_le_mul_of_nonneg_left hcb (show 0≤1-s by grind)
  by_cases hac : C≤A
  · have hp := Rat.mul_nonneg (Rat.mul_nonneg hs hs) (show 0≤A-C by grind)
    simp only [dist,ite_eq_left hac]; grind
  · have hp := Rat.mul_nonneg (Rat.mul_nonneg hs hs) (show 0≤C-A by grind)
    simp only [dist,ite_eq_right hac]; grind

/-- Overlap fraction at least one third, for all m≥2. -/
theorem third_fraction (q m : Nat) (hm : 0<m) (hq : m≤3*q) : (1:Rat)/3≤(q:Rat)/(m:Rat) := by
  have hp := Rat.natCast_pos.mpr hm
  have h := Rat.natCast_le_natCast.mpr hq
  rw [Rat.natCast_mul] at h
  have he := mean_mul (q:Rat) m hm
  have hh : (1/3:Rat)*(m:Rat)≤(m:Rat)*((q:Rat)/(m:Rat)) := by grind
  have hh' : (m:Rat)*(1/3:Rat)≤(m:Rat)*((q:Rat)/(m:Rat)) := by grind
  exact Rat.le_of_mul_le_mul_left hh' hp

/-- Adjacent intervals whose equal width is divisible by m are relatively close,
    derived from exactly-m non-sparsity (not an assumption for two-groupings). -/
theorem adjacent (f : Nat → Rat) (n m h k : Nat) (alpha : Rat)
    (hm : 2≤m) (ha : 0≤alpha) (ha1 : alpha≤1/512) (hf : ∀ i, 0≤f i)
    (hv : Avoids f n m (1-alpha)) (hk : 0<k) (hh : h+2*(m*k)≤n) :
    dist (mass f h (m*k)) (mass f (h+m*k) (m*k)) ≤12*alpha*mass f h (2*(m*k)) := by
  let r := m/2
  let q := m-r
  have hrq : r+q=m := by dsimp [r,q]; omega
  have hr : r≤m := by dsimp [r]; omega
  have hq : q≤m := by dsimp [q]; omega
  have hr3 : m≤3*r := by dsimp [r]; omega
  have hq3 : m≤3*q := by dsimp [q,r]; omega
  have hpos : 0<m := by omega
  let A := mass f h (m*k)
  let C := mass f (h+r*k) (m*k)
  let B := mass f (h+m*k) (m*k)
  let O := mass f (h+r*k) (q*k)
  let P := mass f (h+m*k) (r*k)
  let a := fun j => mass f (h+j*k) k
  let c := fun j => mass f (h+r*k+j*k) k
  let b := fun j => mass f (h+m*k+j*k) k
  have hAc : mass a 0 m=A := (mass_grid f h k m).symm
  have hCc : mass c 0 m=C := (mass_grid f (h+r*k) k m).symm
  have hBc : mass b 0 m=B := (mass_grid f (h+m*k) k m).symm
  have hrk : r*k≤m*k := Nat.mul_le_mul_right k hr
  have hav : ¬Sparse a m (1-alpha) := hv h k hk (by omega)
  have hcv : ¬Sparse c m (1-alpha) := hv (h+r*k) k hk (by omega)
  have hbv : ¬Sparse b m (1-alpha) := hv (h+m*k) k hk (by omega)
  have hA := window_subset a m r q alpha hpos ha (fun _ => mass_nonneg f _ k hf) hav (by omega)
  have hC := window_subset c m 0 q alpha hpos ha (fun _ => mass_nonneg f _ k hf) hcv (by omega)
  have hD := window_subset c m q r alpha hpos ha (fun _ => mass_nonneg f _ k hf) hcv (by omega)
  have hB := window_subset b m 0 r alpha hpos ha (fun _ => mass_nonneg f _ k hf) hbv (by omega)
  rw [hAc,mass_grid_offset f h k r q] at hA
  rw [hCc,mass_grid_offset f (h+r*k) k 0 q] at hC
  rw [hCc,mass_grid_offset f (h+r*k) k q r] at hD
  rw [hBc,mass_grid_offset f (h+m*k) k 0 r] at hB
  have hrqk : r*k+q*k=m*k := by rw [←Nat.add_mul,hrq]
  simp only [Nat.zero_mul,Nat.add_zero] at hC hB
  rw [Nat.add_assoc,hrqk] at hD
  change dist O ((q:Rat)*(A/(m:Rat)))≤2*alpha*A at hA
  change dist O ((q:Rat)*(C/(m:Rat)))≤2*alpha*C at hC
  change dist P ((r:Rat)*(C/(m:Rat)))≤2*alpha*C at hD
  change dist P ((r:Rat)*(B/(m:Rat)))≤2*alpha*B at hB
  have e (x : Rat) (v : Nat) : (v:Rat)*(x/(m:Rat))=((v:Rat)/(m:Rat))*x := by rw [Rat.div_def,Rat.div_def]; grind
  rw [e] at hA hC hD hB
  have hAC := overlap_relative A C O ((q:Rat)/(m:Rat)) alpha
    (mass_nonneg f _ _ hf) (mass_nonneg f _ _ hf) (third_fraction q m hpos hq3) hA hC
  have hCB := overlap_relative C B P ((r:Rat)/(m:Rat)) alpha
    (mass_nonneg f _ _ hf) (mass_nonneg f _ _ hf) (third_fraction r m hpos hr3) hD hB
  have hAB := chain_relative A C B (6*alpha) (by grind) (by grind) hAC hCB
  have hab : mass f h (2*(m*k))=A+B := by
    rw [show 2*(m*k)=m*k+m*k by omega,mass_add]
  rw [hab]; grind

#print axioms adjacent

end SparseGeometry70
