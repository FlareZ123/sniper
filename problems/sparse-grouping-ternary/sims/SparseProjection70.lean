import SparsePrefix70

namespace SparseProjection70
open SparseInterval70 SparseGeometry70 SparsePrefix70
open SparseOscillation70 (dist)

theorem mass_congr_on (f g : Nat → Rat) (h k : Nat) (H : ∀ i, h≤i → i<h+k → f i=g i) :
    mass f h k=mass g h k := by
  apply Rat.le_antisymm
  · exact mass_mono f g h k (fun i hi hj => by rw [H i hi hj]; grind)
  · exact mass_mono g f h k (fun i hi hj => by rw [H i hi hj]; grind)

/-- Replace a sequence by one constant on each aligned length-L source cell,
    preserving every complete source cell's mass. -/
def uniform (f : Nat → Rat) (L : Nat) (i : Nat) : Rat := mass f ((i/L)*L) L/(L:Rat)

theorem uniform_partial (f : Nat → Rat) (L q r : Nat) (_hL : 0<L) (hr : r≤L) :
    mass (uniform f L) (q*L) r=(r:Rat)*(mass f (q*L) L/(L:Rat)) := by
  rw [←mass_const _ (q*L) r]
  apply mass_congr_on
  intro i hi hj
  have hh : i<(q+1)*L := by rw [Nat.add_mul,Nat.one_mul]; omega
  have he := Nat.div_eq_of_lt_le hi hh
  simp [uniform,he]

theorem uniform_full (f : Nat → Rat) (L q : Nat) (hL : 0<L) :
    mass (uniform f L) (q*L) L=mass f (q*L) L := by
  rw [uniform_partial f L q L hL (by omega),mean_mul _ _ hL]

theorem uniform_grid (f : Nat → Rat) (L q : Nat) (hL : 0<L) :
    mass (uniform f L) 0 (q*L)=mass f 0 (q*L) := by
  induction q with
  | zero => simp [Nat.zero_mul,mass]
  | succ q ih =>
    rw [Nat.add_mul,Nat.one_mul,mass_add,mass_add,ih]
    rw [Nat.zero_add,uniform_full f L q hL]

/-- Absolute discrepancy of a prefix after complete-cell uniformization. -/
def err (f : Nat → Rat) (L j : Nat) : Rat := dist (mass f 0 j) (mass (uniform f L) 0 j)

theorem err_cell (f : Nat → Rat) (L m j : Nat) (gamma : Rat)
    (hL : 0<L) (hg : 0≤gamma) (hf : ∀ i, 0≤f i)
    (ha : Adjacent f (m*L) gamma) (hj : j<m*L) :
    err f L j ≤ gamma*mass f ((j/L)*L) L := by
  let q := j/L
  let r := j%L
  have he : j=q*L+r := by dsimp [q,r]; have := Nat.div_add_mod j L; rw [Nat.mul_comm L (j/L)] at this; omega
  have hr : r<L := Nat.mod_lt j hL
  have hq : q<m := (Nat.div_lt_iff_lt_mul hL).mpr hj
  have hqL : q*L+L≤m*L := by
    have hh := Nat.mul_le_mul_right L (show q+1≤m by omega)
    rw [Nat.add_mul,Nat.one_mul] at hh
    exact hh
  have hp := prefix_bound f (m*L) (q*L) L gamma hg hf ha hqL hL r (by omega)
  unfold err
  rw [show j=q*L+r by exact he, mass_add,mass_add,Nat.zero_add,uniform_grid f L q hL,uniform_partial f L q r hL (by omega)]
  rw [show mass f 0 (q*L)+mass f (q*L) r=mass f (q*L) r+mass f 0 (q*L) by grind]
  rw [show mass f 0 (q*L)+(r:Rat)*(mass f (q*L) L/(L:Rat))=(r:Rat)*(mass f (q*L) L/(L:Rat))+mass f 0 (q*L) by grind]
  rw [dist_shift]
  have hdiv : (q*L+r)/L=q := by
    apply Nat.div_eq_of_lt_le
    · omega
    · rw [Nat.add_mul,Nat.one_mul]; omega
  rw [hdiv]
  exact hp

theorem err_zero (f : Nat → Rat) (L : Nat) : err f L 0=0 := by unfold err mass dist; split <;> grind

theorem err_end (f : Nat → Rat) (L m : Nat) (hL : 0<L) : err f L (m*L)=0 := by
  unfold err; rw [uniform_grid f L m hL]; unfold dist; split <;> grind

/-- Summing a subsequence at strictly increasing indices cannot exceed the full sum. -/
theorem ordered_sum_le (f : Nat → Rat) (idx : Nat → Nat) (r m : Nat)
    (hf : ∀ i, 0≤f i) (hi : ∀ i, i<r → idx i<m)
    (hs : ∀ i j, i<j → j<r → idx i<idx j) :
    mass (fun j => f (idx j)) 0 r≤mass f 0 m := by
  induction r generalizing m with
  | zero => change 0≤mass f 0 m; exact mass_nonneg f 0 m hf
  | succ r ih =>
    have hp := ih (idx r) (fun i hir => hs i r hir (by omega)) (fun i j hij hj => hs i j hij (by omega))
    have hq := hi r (by omega)
    have hb := mass_subset f 0 0 (idx r+1) m hf (by omega)
    simp only [Nat.add_zero] at hb
    simp only [mass,Nat.zero_add] at hb ⊢
    grind

/-- A target grid no finer than the source grid has distinct source-cell indices
    at its interior boundaries. -/
theorem boundary_order (L W i j : Nat) (hL : 0<L) (hW : L≤W) (hij : i<j) :
    i*W/L<j*W/L := by
  have ha := Nat.div_mul_le_self (i*W) L
  have hb := Nat.mul_le_mul_right W (show i+1≤j by omega)
  rw [Nat.add_mul,Nat.one_mul] at hb
  apply (Nat.le_div_iff_mul_le hL).mpr ?_ |> Nat.lt_of_succ_le
  rw [Nat.succ_mul]
  omega

/-- Total error at target-grid boundaries before the final endpoint. -/
theorem boundary_sum (f : Nat → Rat) (L m W r : Nat) (gamma : Rat)
    (hL : 0<L) (hW : L≤W) (hg : 0≤gamma) (hf : ∀ i, 0≤f i)
    (ha : Adjacent f (m*L) gamma) (he : r*W=m*L) :
    mass (fun j => err f L (j*W)) 0 r≤gamma*mass f 0 (m*L) := by
  have hpos : 0<W := by omega
  have hi : ∀ j, j<r → j*W<m*L := by
    intro j hj
    rw [←he]
    exact Nat.mul_lt_mul_of_pos_right hj hpos
  have hu := mass_mono (fun j => err f L (j*W)) (fun j => gamma*mass f ((j*W/L)*L) L) 0 r
    (fun j _ hj => err_cell f L m (j*W) gamma hL hg hf ha (hi j (by omega)))
  rw [mass_scale] at hu
  have hs := ordered_sum_le (fun q => mass f (q*L) L) (fun j => j*W/L) r m
    (fun q => mass_nonneg f (q*L) L hf)
    (fun j hj => (Nat.div_lt_iff_lt_mul hL).mpr (hi j hj))
    (fun i j hij _ => boundary_order L W i j hL hW hij)
  have heq : mass (fun q => mass f (q*L) L) 0 m=mass f 0 (m*L) := by
    rw [mass_grid f 0 L m]; simp
  rw [heq] at hs
  exact Rat.le_trans hu (Rat.mul_le_mul_of_nonneg_left hs hg)

/-- Full target cells see at most twice the total prefix-boundary error. -/
theorem target_error (f : Nat → Rat) (L m W r : Nat) (gamma : Rat)
    (hL : 0<L) (hW : L≤W) (hg : 0≤gamma) (hf : ∀ i, 0≤f i)
    (ha : Adjacent f (m*L) gamma) (he : r*W=m*L) :
    mass (fun j => dist (mass f (j*W) W) (mass (uniform f L) (j*W) W)) 0 r≤2*gamma*mass f 0 (m*L) := by
  let E := err f L
  have hE := boundary_sum f L m W r gamma hL hW hg hf ha he
  have hmono := mass_mono (fun j => dist (mass f (j*W) W) (mass (uniform f L) (j*W) W))
    (fun j => E ((j+1)*W)+E (j*W)) 0 r (by
      intro j _ _
      have h := dist_sub_shift (mass f 0 ((j+1)*W)) (mass f 0 (j*W))
        (mass (uniform f L) 0 ((j+1)*W)) (mass (uniform f L) 0 (j*W))
      rw [Nat.add_mul,Nat.one_mul,mass_add f 0 (j*W) W,mass_add (uniform f L) 0 (j*W) W] at h
      simp only [Nat.zero_add] at h
      have he1 : mass f 0 (j*W)+mass f (j*W) W-mass f 0 (j*W)=mass f (j*W) W := by grind
      have he2 : mass (uniform f L) 0 (j*W)+mass (uniform f L) (j*W) W-mass (uniform f L) 0 (j*W)=mass (uniform f L) (j*W) W := by grind
      rw [he1,he2] at h
      change _ ≤ dist (mass f 0 ((j+1)*W)) (mass (uniform f L) 0 ((j+1)*W))+_
      rw [Nat.add_mul,Nat.one_mul,mass_add f 0 (j*W) W,mass_add (uniform f L) 0 (j*W) W]
      simp only [Nat.zero_add]
      exact h)
  rw [mass_plus] at hmono
  have hshift : mass (fun j => E ((j+1)*W)) 0 r=mass (fun j => E (j*W)) 1 r := by
    rw [←mass_shift (fun j => E (j*W)) 1 0 r]
    apply mass_congr_on; intro i _ _; rw [Nat.add_comm i 1]
  rw [hshift] at hmono
  have he0 : E (0*W)=0 := by rw [Nat.zero_mul]; exact err_zero f L
  have heR : E (r*W)=0 := by rw [he]; exact err_end f L m hL
  have hsum : mass (fun j => E (j*W)) 1 r=mass (fun j => E (j*W)) 0 r := by
    have h1 := mass_add (fun j => E (j*W)) 0 1 r
    have h2 := mass_add (fun j => E (j*W)) 0 r 1
    rw [Nat.add_comm 1 r] at h1
    simp only [Nat.zero_add] at h1 h2
    have e1 : mass (fun j => E (j*W)) 0 1=0 := by simp only [mass,Nat.zero_add]; rw [he0]; grind
    have e2 : mass (fun j => E (j*W)) r 1=0 := by simp only [mass,Nat.add_zero]; rw [heR]; grind
    grind
  rw [hsum] at hmono
  change mass (fun j => E (j*W)) 0 r≤gamma*mass f 0 (m*L) at hE
  grind

/-- Uniformization is L1-contractive when regrouping into target cells. -/
theorem uniform_dev (f : Nat → Rat) (L m W r : Nat) (c : Rat)
    (hL : 0<L) (he : r*W=m*L) :
    mass (fun j => dist (mass (uniform f L) (j*W) W) ((W:Rat)*c)) 0 r
    ≤mass (fun q => dist (mass f (q*L) L) ((L:Rat)*c)) 0 m := by
  let g := uniform f L
  have hh := mass_mono (fun j => dist (mass g (j*W) W) ((W:Rat)*c))
    (fun j => mass (fun i => dist (g i) c) (j*W) W) 0 r (fun j _ _ => mass_dist g c (j*W) W)
  have hgr : mass (fun j => mass (fun i => dist (g i) c) (j*W) W) 0 r=mass (fun i => dist (g i) c) 0 (r*W) := by
    rw [mass_grid (fun i => dist (g i) c) 0 W r]; simp
  rw [hgr] at hh
  rw [he,mass_grid (fun i => dist (g i) c) 0 L m] at hh
  simp only [Nat.zero_add] at hh
  have hcell : ∀ q, mass (fun i => dist (g i) c) (q*L) L=dist (mass f (q*L) L) ((L:Rat)*c) := by
    intro q
    have heq : mass (fun i => dist (g i) c) (q*L) L = mass (fun _ => dist (mass f (q*L) L/(L:Rat)) c) (q*L) L := by
      apply mass_congr_on
      intro i hi hj
      have hi' : i<(q+1)*L := by rw [Nat.add_mul,Nat.one_mul]; omega
      have hd := Nat.div_eq_of_lt_le hi hi'
      simp [g,uniform,hd]
    rw [heq,mass_const]
    have hLR : 0≤(L:Rat) := by have := Rat.natCast_pos.mpr hL; grind
    rw [←dist_mul _ _ _ hLR,mean_mul _ _ hL]
  have hcong : mass (fun j => mass (fun i => dist (g i) c) (j*L) L) 0 m = mass (fun q => dist (mass f (q*L) L) ((L:Rat)*c)) 0 m := by
    apply mass_congr_on; intro i _ _; exact hcell i
  rw [hcong] at hh
  exact hh

/-- Project any equal-length source partition to a coarser equal-length target
    partition; the additional L1 discrepancy is bounded by the prefix lemma. -/
theorem project_dev (f : Nat → Rat) (L m W r : Nat) (gamma c : Rat)
    (hL : 0<L) (hW : L≤W) (hg : 0≤gamma) (hf : ∀ i, 0≤f i)
    (ha : Adjacent f (m*L) gamma) (he : r*W=m*L) :
    mass (fun j => dist (mass f (j*W) W) ((W:Rat)*c)) 0 r
    ≤mass (fun q => dist (mass f (q*L) L) ((L:Rat)*c)) 0 m+2*gamma*mass f 0 (m*L) := by
  have h1 := target_error f L m W r gamma hL hW hg hf ha he
  have h2 := uniform_dev f L m W r c hL he
  have h3 := mass_mono (fun j => dist (mass f (j*W) W) ((W:Rat)*c))
    (fun j => dist (mass f (j*W) W) (mass (uniform f L) (j*W) W)+dist (mass (uniform f L) (j*W) W) ((W:Rat)*c)) 0 r
    (fun j _ _ => dist_triangle _ _ _)
  rw [mass_plus] at h3
  grind

#print axioms project_dev

end SparseProjection70
