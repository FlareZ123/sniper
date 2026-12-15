import WeakAffinity99

namespace UniformWeak99
open RelativeBMO99 WeakAffinity99
open RelativeBMO99.Tree (nn_mul sqnn square_mono abs_bounds abs_le_of_bounds abs_sq)

private theorem abs_add_bound (x y : Rat) : (x+y).abs≤x.abs+y.abs := by
  have h1 := abs_bounds x
  have h2 := abs_bounds y
  apply abs_le_of_bounds <;> grind

private theorem abs_sub_bound (x y : Rat) : (x-y).abs≤x.abs+y.abs := by
  have h1 := abs_bounds x
  have h2 := abs_bounds y
  apply abs_le_of_bounds <;> grind

private theorem abs_le_self_of_nn {x y : Rat} (hx : 0≤x) (hy : x≤y) : x.abs≤y := by
  rwa [Rat.abs_of_nonneg hx]

private theorem mean_nonneg (f : Nat→Rat) (h n : Nat) (hn : 0<n)
    (hp : ∀ i, h≤i → i<h+n → 0≤f i) : 0≤intervalMean f h n := by
  apply Rat.le_of_mul_le_mul_left _ (Rat.natCast_lt_natCast.mpr hn)
  rw [Rat.mul_zero,interval_mean_eq f h n hn]
  exact isum_nn f h n hp

private theorem translate_mean (f : Nat→Rat) (h n : Nat) :
    intervalMean (fun i=>f (h+i)) 0 n=intervalMean f h n := by
  unfold intervalMean
  rw [isum_shift,Nat.add_zero]

-- A partial prefix of a smoothed cell has exactly its length fraction of
-- the cell mass. The following identity retains, rather than discards,
-- the boundary partial cell.
theorem prefix_error_child (f : Nat→Rat) (m k x : Nat) (hk : 0<k) (hx : x<m*k) :
    prefixError f k x=isum f ((x/k)*k) (x%k)-((x%k):Rat)*intervalMean f ((x/k)*k) k := by
  let j := x/k
  let r := x%k
  have hr : r<k := Nat.mod_lt _ hk
  have he : j*k+r=x := by
    dsimp [j,r]
    simpa [Nat.add_comm,Nat.mul_comm] using Nat.mod_add_div x k
  have H := smooth_prefix_grid f k j hk
  have hpart : isum (smooth f k) (j*k) r=(r:Rat)*intervalMean f (j*k) k := by
    rw [← isum_const (intervalMean f (j*k) k) (j*k) r]
    apply isum_congr
    intro i hi hj
    have hh : i/k=j := Nat.div_eq_of_lt_le hi (by rw [Nat.add_mul,Nat.one_mul]; omega)
    simp [smooth,cellMass,intervalMean,hh]
  change prefixError f k x=isum f (j*k) r-(r:Rat)*intervalMean f (j*k) k
  unfold prefixError
  rw [← he,isum_add,isum_add,Nat.zero_add,H,hpart]
  grind

-- Smooth prefix error relative to the global mean is no more than the
-- fine-cell L1 deviation, at any prefix length.
theorem smooth_centered_prefix (f : Nat→Rat) (m k x : Nat) (eta : Rat)
    (hm : 0<m) (hk : 0<k) (hx : x≤m*k) (he : 0≤eta) (he' : eta≤1)
    (hp : ∀ i, i<m*k → 0≤f i)
    (hl : isum (light (cellMass f k) 0 m eta) 0 m≤eta*(m:Rat)) :
    (isum (smooth f k) 0 x-(x:Rat)*intervalMean f 0 (m*k)).abs≤4*eta*isum f 0 (m*k) := by
  let u := intervalMean f 0 (m*k)
  have h1 := abs_isum (fun i=>smooth f k i-u) 0 x
  rw [isum_sub,isum_const] at h1
  have h2 := isum_subset (fun i=>(smooth f k i-u).abs) 0 (m*k) 0 x (by omega) (by omega)
    (fun i _ _=>Rat.abs_nonneg)
  have h3 := weak_l1 (cellMass f k) 0 m eta hm he he' (fun i _ hi=>cell_nn f m k i (by omega) hp) hl
  rw [cell_total] at h3
  have heq := smooth_deviation f m k hk u
  have hm' := mean_grid f m k hm hk
  change intervalMean (cellMass f k) 0 m=(k:Rat)*u at hm'
  rw [← hm'] at heq
  change _≤4*eta*isum f 0 (m*k)
  exact Rat.le_trans h1 (Rat.le_trans h2 (by rw [heq]; exact h3))

-- Every fine-cell mass is at most 2/3 of the parent mass. This is the
-- uniform contraction that makes deep prefix control independent of m.
theorem fine_mass_contraction (f : Nat→Rat) (m k j : Nat) (eta : Rat)
    (hm : 2≤m) (hk : 0<k) (hj : j<m) (he : 0≤eta) (he' : eta≤1/1024)
    (hp : ∀ i, i<m*k → 0≤f i)
    (hl : isum (light (cellMass f k) 0 m eta) 0 m≤eta*(m:Rat)) :
    cellMass f k j≤(2/3)*isum f 0 (m*k) := by
  let F := cellMass f k
  let u := intervalMean F 0 m
  let S := isum F 0 m
  have hS0 : 0≤S := isum_nn F 0 m (fun i _ hi=>cell_nn f m k i (by omega) hp)
  have hu : (m:Rat)*u=S := interval_mean_eq F 0 m (by omega)
  have hu0 : 0≤u := mean_nonneg F 0 m (by omega) (fun i _ hi=>cell_nn f m k i (by omega) hp)
  have hm2 : (2:Rat)≤(m:Rat) := Rat.natCast_le_natCast.mpr hm
  have hμ := Rat.mul_le_mul_of_nonneg_right hm2 hu0
  have h1 := isum_subset (fun i=>(F i-u).abs) 0 m j 1 (by omega) (by omega) (fun i _ _=>Rat.abs_nonneg)
  simp [isum,Rat.zero_add] at h1
  have h2 := weak_l1 F 0 m eta (by omega) he (by grind) (fun i _ hi=>cell_nn f m k i (by omega) hp) hl
  change isum (fun i=>(F i-u).abs) 0 m≤4*eta*S at h2
  have h3 := abs_bounds (F j-u)
  have h4 := Rat.mul_le_mul_of_nonneg_right (show 4*eta≤1/6 by grind) hS0
  change F j≤(2/3)*isum f 0 (m*k)
  rw [← cell_total]
  change F j≤(2/3)*S
  grind only [Rat.le_trans]

-- A window divisible by m^r admits a prefix error ≤ (12η+(2/3)^r)S.
-- All hypotheses are stated in terms of actual contiguous groupings.
theorem deep_prefix (f : Nat→Rat) (N m : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024)
    (hp : ∀ i, i<N → 0≤f i) (ha : WeakAvoid f N m eta)
    (r h k x : Nat) (hk : 0<k) (hfit : h+m^r*k≤N) (hx : x≤m^r*k) :
    (isum f h x-(x:Rat)*intervalMean f h (m^r*k)).abs≤
      (12*eta+(2/3:Rat)^r)*isum f h (m^r*k) := by
  induction r generalizing h k x with
  | zero =>
    simp only [Nat.pow_zero,Nat.one_mul] at hfit hx ⊢
    let S := isum f h k
    let u := intervalMean f h k
    have hS0 : 0≤S := isum_nn f h k (fun i _ hi=>hp i (by omega))
    have hu : (k:Rat)*u=S := interval_mean_eq f h k hk
    have hu0 : 0≤u := mean_nonneg f h k hk (fun i _ hi=>hp i (by omega))
    have h1 := isum_nn f h x (fun i _ hi=>hp i (by omega))
    have h2 := isum_subset f h k h x (by omega) (by omega) (fun i _ hi=>hp i (by omega))
    have h3 := Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr hx) hu0
    have h4 := nn_mul (show 0≤(x:Rat) from Rat.natCast_nonneg) hu0
    have hb : (isum f h x-(x:Rat)*u).abs≤S := by
      apply abs_le_of_bounds <;> grind
    have h5 := Rat.mul_le_mul_of_nonneg_right (show 1≤12*eta+(2/3:Rat)^0 by simp [Rat.pow_zero]; grind) hS0
    exact Rat.le_trans hb (by simpa [Rat.one_mul,S] using h5)
  | succ r ih =>
    let K := m^r*k
    let g := fun i=>f (h+i)
    have hK : 0<K := Nat.mul_pos (Nat.pow_pos (by omega)) hk
    have heq : m^(r+1)*k=m*K := by simp [K,Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [heq] at hfit hx ⊢
    have hgp : ∀ i, i<m*K → 0≤g i := fun i hi=>hp (h+i) (by omega)
    have hl := ha h K hK hfit
    have hcell : cellMass g K=(fun j=>isum f (h+j*K) K) := by
      funext j
      unfold cellMass
      exact isum_shift f h (j*K) K
    rw [← hcell] at hl
    have h1 := smooth_centered_prefix g m K x eta (by omega) hK hx he (by grind) hgp hl
    let S := isum g 0 (m*K)
    have hS0 : 0≤S := isum_nn g 0 (m*K) (fun i _ hi=>hgp i (by omega))
    have h2 : (prefixError g K x).abs≤(12*eta+(2/3:Rat)^r)*(2/3)*S := by
      by_cases hxend : x=m*K
      · rw [hxend,prefix_error_end g m K hK]
        have hpow : 0≤(2/3:Rat)^r := Rat.le_of_lt (Rat.pow_pos (by grind))
        have hnn := nn_mul (nn_mul (show 0≤12*eta+(2/3:Rat)^r by grind) (show (0:Rat)≤2/3 by grind)) hS0
        simpa using hnn
      · have hx' : x<m*K := by omega
        have hj : x/K<m := (Nat.div_lt_iff_lt_mul hK).2 hx'
        have hjK : (x/K)*K+K≤m*K := by
          have H := Nat.mul_le_mul_right K (show x/K+1≤m by omega)
          rwa [Nat.add_mul,Nat.one_mul] at H
        have hi := ih (h+(x/K)*K) k (x%K) hk (by change h+(x/K)*K+K≤N; omega) (by change x%K≤K; exact Nat.le_of_lt (Nat.mod_lt _ hK))
        have hpr := prefix_error_child g m K x hK hx'
        rw [hpr]
        unfold intervalMean
        rw [isum_shift,isum_shift]
        change (isum f (h+(x/K)*K) (x%K)-((x%K):Rat)*intervalMean f (h+(x/K)*K) K).abs≤_
        have hc := fine_mass_contraction g m K (x/K) eta hm hK hj he he' hgp hl
        rw [hcell] at hc
        have hpow : 0≤(2/3:Rat)^r := Rat.le_of_lt (Rat.pow_pos (by grind))
        have hc' := Rat.mul_le_mul_of_nonneg_left hc (show 0≤12*eta+(2/3:Rat)^r by grind)
        change _ ≤ (12*eta+(2/3:Rat)^r)*(2/3)*S
        apply Rat.le_trans hi
        grind
    have h3 := abs_add_bound (prefixError g K x) (isum (smooth g K) 0 x-(x:Rat)*intervalMean g 0 (m*K))
    rw [show prefixError g K x+(isum (smooth g K) 0 x-(x:Rat)*intervalMean g 0 (m*K))=isum g 0 x-(x:Rat)*intervalMean g 0 (m*K) by unfold prefixError; grind] at h3
    have h4 : (isum g 0 x-(x:Rat)*intervalMean g 0 (m*K)).abs≤(12*eta+(2/3:Rat)^(r+1))*S := by
      rw [Rat.pow_succ]
      change _ ≤ (12*eta+(2/3:Rat)^r*(2/3))*S
      grind only [Rat.le_trans]
    rw [isum_shift,Nat.add_zero,translate_mean] at h4
    unfold S g at h4
    rw [isum_shift,Nat.add_zero] at h4
    exact h4

theorem coarse_error_scaled (f : Nat → Rat) (m k t L : Nat) (c : Rat) (hk : 0<k) (hL : 0<L)
    (hgrid : t*L=m*k)
    (hpre : ∀ x, x<m*k → (prefixError f k x).abs≤c*cellMass f k (x/k)) :
    isum (fun j => (cellMass f L j-cellMass (smooth f k) L j).abs) 0 t ≤
      2*c*isum (fun j => cellMass f k (j*L/k)) 0 t := by
  let D := fun j => prefixError f k (j*L)
  let C := fun j => cellMass f k (j*L/k)
  have hpt : ∀ j, j<t → (D j).abs≤c*C j := by
    intro j hj
    have hb : j*L<m*k := by rw [← hgrid]; exact Nat.mul_lt_mul_of_pos_right hj hL
    exact hpre (j*L) hb
  have hend : D t=0 := by
    dsimp [D]; rw [hgrid,prefix_error_end f m k hk]
  have hzero : D 0=0 := by simp [D,prefixError,isum,Rat.sub_self]
  have hd : ∀ j, (cellMass f L j-cellMass (smooth f k) L j).abs≤(D j).abs+(D (j+1)).abs := by
    intro j
    have he : cellMass f L j-cellMass (smooth f k) L j = D (j+1)-D j := by
      simp only [D,prefixError,cellMass,Nat.add_mul,Nat.one_mul,isum_add,Nat.zero_add]
      grind
    rw [he]
    have h := abs_sub_bound (D (j+1)) (D j)
    grind
  have H := isum_mono _ _ 0 t (fun j _ _ => hd j)
  rw [isum_plus] at H
  have hshift := isum_shift (fun j => (D j).abs) 1 0 t
  simp only [Nat.add_comm 1] at hshift
  have hsum : isum (fun j => (D j).abs) 1 t=isum (fun j => (D j).abs) 0 t := by
    have h1 := isum_add (fun j => (D j).abs) 0 1 t
    have h2 := isum_add (fun j => (D j).abs) 0 t 1
    rw [Nat.add_comm 1 t] at h1
    simp [isum,hzero,hend,Rat.zero_add,Rat.add_zero] at h1 h2
    grind
  rw [hshift,hsum] at H
  have hbound := isum_mono (fun j => (D j).abs) (fun j=>c*C j) 0 t (fun j _ hj => hpt j (by omega))
  rw [isum_mul] at hbound
  change _ ≤ 2*c*isum C 0 t
  grind


-- Restriction to any translated window preserves the exact-m condition.
theorem weakAvoid_shift (f : Nat→Rat) (N m h n : Nat) (eta : Rat)
    (hfit : h+n≤N) (ha : WeakAvoid f N m eta) :
    WeakAvoid (fun i=>f (h+i)) n m eta := by
  intro x k hk hx
  have H := ha (h+x) k hk (by omega)
  have he : (fun j=>isum (fun i=>f (h+i)) (x+j*k) k)=(fun j=>isum f (h+x+j*k) k) := by
    funext j
    rw [isum_shift,Nat.add_assoc]
  rw [he]
  exact H

-- Transfer the deep-prefix estimate to the actual smoothing discrepancy.
theorem deep_smoothing (f : Nat→Rat) (N m r ell : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (hell : 0<ell) (hfit : m*(m^r*ell)≤N)
    (hp : ∀ i, i<N → 0≤f i) (ha : WeakAvoid f N m eta) :
    ∀ x, x<m*(m^r*ell) → (prefixError f (m^r*ell) x).abs≤13*eta*cellMass f (m^r*ell) (x/(m^r*ell)) := by
  let k := m^r*ell
  have hk : 0<k := Nat.mul_pos (Nat.pow_pos (by omega)) hell
  intro x hx
  change x<m*k at hx
  change (prefixError f k x).abs≤13*eta*cellMass f k (x/k)
  have hj : x/k<m := (Nat.div_lt_iff_lt_mul hk).2 hx
  have hchild : (x/k)*k+k≤m*k := by
    have H := Nat.mul_le_mul_right k (show x/k+1≤m by omega)
    rwa [Nat.add_mul,Nat.one_mul] at H
  have H := deep_prefix f N m eta hm he he' hp ha r ((x/k)*k) ell (x%k) hell
    (by change (x/k)*k+k≤N; change m*k≤N at hfit; omega)
    (by change x%k≤k; exact Nat.le_of_lt (Nat.mod_lt _ hk))
  rw [prefix_error_child f m k x hk hx]
  change (isum f ((x/k)*k) (x%k)-((x%k):Rat)*intervalMean f ((x/k)*k) k).abs≤13*eta*isum f ((x/k)*k) k
  have hS0 := isum_nn f ((x/k)*k) k (fun i _ hi=>hp i (by change m*k≤N at hfit; omega))
  have h := Rat.mul_le_mul_of_nonneg_right (show 12*eta+(2/3:Rat)^r≤13*eta by grind) hS0
  exact Rat.le_trans H h

-- No restriction t≤ηm: fine cells are deep enough to control their
-- partial-boundary discrepancies individually.
theorem deep_coarse_l1 (f : Nat → Rat) (m r ell t L : Nat) (eta : Rat)
    (hm : 2≤m) (hell : 0<ell) (ht : 0<t) (hL : 0<L)
    (hKL : m^r*ell≤L) (hgrid : t*L=m*(m^r*ell))
    (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (hp : ∀ i, i<m*(m^r*ell) → 0≤f i)
    (ha : WeakAvoid f (m*(m^r*ell)) m eta) :
    isum (fun j => (cellMass f L j-intervalMean (cellMass f L) 0 t).abs) 0 t ≤
      30*eta*isum f 0 (m*(m^r*ell)) := by
  let k := m^r*ell
  have hk : 0<k := Nat.mul_pos (Nat.pow_pos (by omega)) hell
  change t*L=m*k at hgrid
  change k≤L at hKL
  change ∀ i, i<m*k → 0≤f i at hp
  have hl := ha 0 k hk (by change 0+m*k≤m*k; omega)
  simp only [Nat.zero_add] at hl
  change isum (light (cellMass f k) 0 m eta) 0 m≤eta*(m:Rat) at hl
  have hpre := deep_smoothing f (m*k) m r ell eta hm he he' hdeep hell (by change m*k≤m*k; omega) hp ha
  have h1 := coarse_error_scaled f m k t L (13*eta) hk hL hgrid hpre
  have hb := isum_subsequence_le (cellMass f k) (fun j=>j*L/k) t m
    (fun j hj=>cell_nn f m k j hj hp)
    (fun j hj=>boundary_idx_inside m k t L hk hL hgrid j hj)
    (fun j j' hj _=>boundary_idx_increasing k L hk hKL j j' hj)
  rw [cell_total] at hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hb (show 0≤2*(13*eta) by grind)
  let u := intervalMean f 0 (m*k)
  let v := intervalMean (cellMass f L) 0 t
  have hfmean := mean_grid f m k (by omega) hk
  have hcmean := mean_grid f t L ht hL
  rw [hgrid] at hcmean
  change v=(L:Rat)*u at hcmean
  have h3 := weak_l1 (cellMass f k) 0 m eta (by omega) he (by grind) (fun i _ hi => cell_nn f m k i (by omega) hp) hl
  rw [cell_total] at h3
  have h4 := blocks_deviation (smooth f k) t L u
  rw [hgrid,smooth_deviation f m k hk u] at h4
  change intervalMean (cellMass f k) 0 m=(k:Rat)*u at hfmean
  rw [← hfmean,← hcmean] at h4
  have H := isum_mono (fun j => (cellMass f L j-v).abs)
    (fun j => (cellMass f L j-cellMass (smooth f k) L j).abs+(cellMass (smooth f k) L j-v).abs) 0 t (by
      intro j _ _
      have h := abs_add_bound (cellMass f L j-cellMass (smooth f k) L j) (cellMass (smooth f k) L j-v)
      rw [show cellMass f L j-cellMass (smooth f k) L j+(cellMass (smooth f k) L j-v)=cellMass f L j-v by grind] at h
      exact h)
  rw [isum_plus] at H
  change isum (fun j => (cellMass f L j-v).abs) 0 t ≤ 30*eta*isum f 0 (m*k)
  grind only [Rat.le_trans]

theorem deep_coarse_oscillation (f : Nat → Rat) (N m r h ell t : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (hη : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (ht : 0<t) (hell : 0<ell) (hsmall : t≤m)
    (hN : h+t*(m*(m^r*ell))≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    let b := fun j => isum f (h+j*(m*(m^r*ell))) (m*(m^r*ell))
    (∀ j, j<t → 0<b j) ∧
      (∀ s k, 0<k → s+k≤t →
        isum (fun j => (b j-intervalMean b s k).abs) s k≤30*eta*(k:Rat)*intervalMean b s k) := by
  let L := m*(m^r*ell)
  let b := fun j => isum f (h+j*L) L
  change h+t*L≤N at hN
  have hL : 0<L := Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos (by omega)) hell)
  have hb : ∀ j, j<t → 0<b j := by
    intro j hj
    have h1 : (j+1)*L≤t*L := Nat.mul_le_mul_right _ (by omega)
    rw [Nat.add_mul,Nat.one_mul] at h1
    have h2 : h+j*L<N := by omega
    have h3 := hp (h+j*L) h2
    have h4 := isum_subset f (h+j*L) L (h+j*L) 1 (by omega) (by omega) (fun i hi hi' => Rat.le_of_lt (hp i (by omega)))
    simp [isum,Rat.zero_add] at h4
    change 0<isum f (h+j*L) L
    grind
  have ho : ∀ s k, 0<k → s+k≤t →
      isum (fun j => (b j-intervalMean b s k).abs) s k≤30*eta*(k:Rat)*intervalMean b s k := by
    intro s k hk hsk
    let g := fun i => f (h+s*L+i)
    let K := m^r*(k*ell)
    have hK : 0<K := Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.mul_pos hk hell)
    have hkm : k≤m := by omega
    have hKL : K≤L := by
      dsimp [K,L]
      rw [show m*(m^r*ell)=m^r*(m*ell) by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]]
      exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hkm)
    have hgrid : k*L=m*K := by simp [L,K,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    have hfit : h+s*L+m*K≤N := by
      rw [← hgrid,Nat.add_assoc,← Nat.add_mul]
      have hh := Nat.mul_le_mul_right L hsk
      change h+t*L≤N at hN
      omega
    have hg : ∀ i, i<m*K → 0≤g i := by
      intro i hi
      change 0≤f (h+s*L+i)
      exact Rat.le_of_lt (hp _ (by omega))
    have hgav := weakAvoid_shift f N m (h+s*L) (m*K) eta hfit ha
    have H := deep_coarse_l1 g m r (k*ell) k L eta hm (Nat.mul_pos hk hell) hk hL hKL hgrid he hη hdeep hg hgav
    have heq2 : cellMass g L=(fun j => b (s+j)) := by
      funext j
      unfold cellMass
      rw [isum_shift]
      dsimp [b]
      rw [Nat.add_mul,Nat.add_assoc]
    rw [heq2] at H
    have hmean : intervalMean (fun j => b (s+j)) 0 k=intervalMean b s k := by
      unfold intervalMean
      rw [isum_shift,Nat.add_zero]
    rw [hmean] at H
    have hshift := isum_shift (fun j => (b j-intervalMean b s k).abs) s 0 k
    simp only [Nat.add_zero] at hshift
    rw [hshift] at H
    have hmass : isum g 0 (m*K)=isum b s k := by
      rw [← hgrid,← cell_total g L k,heq2,isum_shift,Nat.add_zero]
    rw [hmass,← interval_mean_eq b s k hk] at H
    grind only [Rat.le_trans]
  exact ⟨hb,ho⟩

/-- Weak avoidance implies quadratic relative variance on every admissible
    coarse interval, with no assumption of comparability between entries. -/
theorem deep_coarse_variance (f : Nat → Rat) (N m r h ell t : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (ht : 0<t) (hell : 0<ell) (hsmall : t≤m)
    (hN : h+t*(m*(m^r*ell))≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    let b := fun j => isum f (h+j*(m*(m^r*ell))) (m*(m^r*ell))
    isum (fun j => (b j-intervalMean b 0 t)^2) 0 t ≤
      64*(30*eta)^2*(t:Rat)*(intervalMean b 0 t)^2 := by
  obtain ⟨hb,ho⟩ := deep_coarse_oscillation f N m r h ell t eta hm he he' hdeep ht hell hsmall hN hp ha
  exact finite_relative_variance _ t (30*eta) ht (by grind) (by grind) hb ho


-- Affinity propagation using only the actual heavy-count condition. This
-- controls the bottom levels before deep prefix smoothing is available.
theorem heavy_affinity_step (a f : Nat → Rat) (m : Nat) (eta g : Rat)
    (hm : 0<m) (he : 0≤eta) (he' : eta≤1) (hg : 0≤g)
    (ha : ∀ i, i<m → 0<a i) (hp : ∀ i, i<m → 0<f i)
    (hl : isum (light a 0 m eta) 0 m≤eta*(m:Rat))
    (hchild : ∀ i, i<m → g*a i≤(f i)^2) :
    g*(1-eta)^3*(m:Rat)*isum a 0 m≤(isum f 0 m)^2 := by
  let ep := 1-eta
  let u := intervalMean a 0 m
  let c := g*ep*u
  let I := indicator a 0 m ep
  let r := heavyPart f a 0 m ep
  let H := isum I 0 m
  let R := isum r 0 m
  let T := isum f 0 m
  have hep : 0≤ep := by grind
  have hu : 0≤u := mean_nonneg a 0 m hm (fun i _ hi => Rat.le_of_lt (ha i (by omega)))
  have hc : 0≤c := nn_mul (nn_mul hg hep) hu
  have hav : WeakAvoid a m m eta := by
    intro x k hk hx
    have hk1 : k=1 := by
      by_cases H : k=1
      · exact H
      · have H' := Nat.mul_le_mul_left m (show 2≤k by omega)
        omega
    subst k
    simp only [Nat.mul_one] at hx
    have hx0 : x=0 := by omega
    subst x
    have hh : (fun j=>isum a (0+j*1) 1)=a := by
      funext j
      simp [isum,Rat.zero_add]
    rw [hh]
    exact hl
  have hH : ep*(m:Rat)≤H := weak_unit_heavy_count a m m 0 eta (by omega) hav
  have hR : 0≤R := isum_nn r 0 m (by
    intro i _ hi
    have hfi := hp i (by omega)
    change 0≤heavyPart f a 0 m ep i
    unfold heavyPart; split <;> grind)
  have hRT : R≤T := isum_mono r f 0 m (by
    intro i _ hi
    have hfi := hp i (by omega)
    change heavyPart f a 0 m ep i≤f i
    unfold heavyPart; split <;> grind)
  have hpair : ∀ i j, 0≤i → i<m → 0≤j → j<m → c*I i*I j≤r i*r j := by
    intro i j _ hi _ hj
    have hfi := hp i (by omega)
    have hfj := hp j (by omega)
    change c*indicator a 0 m ep i*indicator a 0 m ep j≤heavyPart f a 0 m ep i*heavyPart f a 0 m ep j
    by_cases hI : isHeavy a 0 m ep i <;> by_cases hJ : isHeavy a 0 m ep j
    · simp [indicator,heavyPart,hI,hJ,Rat.mul_one]
      change ep*u≤a i at hI
      change ep*u≤a j at hJ
      have hi' := Rat.mul_le_mul_of_nonneg_left hI hg
      have hj' := Rat.mul_le_mul_of_nonneg_left hJ hg
      have hfi' := hchild i hi
      have hfj' := hchild j hj
      have hci : c≤(f i)^2 := by grind only [Rat.le_trans]
      have hcj : c≤(f j)^2 := by grind only [Rat.le_trans]
      by_cases hle : f i≤f j
      · have hmul := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt hfi)
        grind [Rat.pow_succ]
      · have hmul := Rat.mul_le_mul_of_nonneg_right (by grind : f j≤f i) (Rat.le_of_lt hfj)
        grind [Rat.pow_succ]
    · simp [indicator,heavyPart,hI,hJ,Rat.mul_zero]
    · simp [indicator,heavyPart,hI,hJ,Rat.zero_mul]
    · simp [indicator,heavyPart,hI,hJ,Rat.zero_mul,Rat.mul_zero]
  have hrow : ∀ i, 0≤i → i<m → c*H*I i≤R*r i := by
    intro i hi hj
    have H' := isum_mono (fun j => c*I i*I j) (fun j => r i*r j) 0 m (fun j h1 h2 => hpair i j hi hj h1 (by omega))
    rw [isum_mul,isum_mul] at H'
    change c*I i*H≤r i*R at H'
    grind
  have hh := isum_mono (fun i => c*H*I i) (fun i => R*r i) 0 m (fun i hi hj=>hrow i hi (by omega))
  rw [isum_mul,isum_mul] at hh
  change c*H*H≤R*R at hh
  have h1 := square_mono (nn_mul hep (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hm))) hH
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hc
  have h3 := square_mono hR hRT
  have hmean := interval_mean_eq a 0 m hm
  change (m:Rat)*u=isum a 0 m at hmean
  change g*ep^3*(m:Rat)*isum a 0 m≤T^2
  rw [← hmean]
  grind [Rat.pow_succ]


-- At any exact m-adic window, the weak avoidance condition propagates
-- affinity at rate ε³ per level, with no rational-root assumption on
-- child masses.
private theorem rat_pow_add (x : Rat) (m n : Nat) : x^(m+n)=x^m*x^n := by
  induction n with
  | zero => simp [Rat.pow_zero,Rat.mul_one]
  | succ n ih => rw [show m+(n+1)=m+n+1 by omega,Rat.pow_succ,ih,Rat.pow_succ]; grind

theorem bottom_affinity (f : Nat→Rat) (N m : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024)
    (hp : ∀ i, i<N → 0<f i) (ha : WeakAvoid (weights f) N m eta)
    (r h : Nat) (hfit : h+m^r≤N) :
    (1-eta)^(3*r)*(↑(m^r):Rat)*isum (weights f) h (m^r)≤(isum f h (m^r))^2 := by
  induction r generalizing h with
  | zero =>
    simp [Nat.pow_zero,Rat.pow_zero,Rat.one_mul,isum,Rat.zero_add,weights]
  | succ r ih =>
    let L := m^r
    have hL : 0<L := Nat.pow_pos (by omega)
    let S := fun j=>isum (weights f) (h+j*L) L
    let T := fun j=>isum f (h+j*L) L
    have heq : m^(r+1)=m*L := by simp [L,Nat.pow_succ,Nat.mul_comm]
    rw [heq] at hfit ⊢
    have hb : ∀ j, j<m → h+j*L+L≤N := by
      intro j hj
      have H := Nat.mul_le_mul_right L (show j+1≤m by omega)
      rw [Nat.add_mul,Nat.one_mul] at H
      omega
    have hS : ∀ j, j<m → 0<S j := fun j hj=>isum_pos _ _ _ hL (fun i _ hi=>Rat.pow_pos (hp i (by have := hb j hj; omega)))
    have hT : ∀ j, j<m → 0<T j := fun j hj=>isum_pos _ _ _ hL (fun i _ hi=>hp i (by have := hb j hj; omega))
    let g := (1-eta)^(3*r)*(L:Rat)
    have hg : 0≤g := nn_mul (Rat.le_of_lt (Rat.pow_pos (by grind))) (by exact Rat.natCast_nonneg)
    have H := heavy_affinity_step S T m eta g (by omega) he (by grind) hg hS hT (ha h L hL hfit)
      (fun j hj=>ih (h+j*L) (hb j hj))
    change g*(1-eta)^3*(m:Rat)*isum S 0 m≤(isum T 0 m)^2 at H
    change (1-eta)^(3*(r+1))*(↑(m*L):Rat)*isum (weights f) h (m*L)≤(isum f h (m*L))^2
    rw [isum_grid,isum_grid f,Rat.natCast_mul,show 3*(r+1)=3*r+3 by omega,rat_pow_add]
    change (1-eta)^(3*r)*(1-eta)^3*((m:Rat)*(L:Rat))*isum S 0 m≤(isum T 0 m)^2
    dsimp [g] at H
    grind only [Rat.le_trans]


def deepFactor (eta : Rat) : Rat := 1+64*(30*eta)^2

theorem deepFactor_ge_one (eta : Rat) : 1≤deepFactor eta := by
  have h := sqnn (30*eta)
  unfold deepFactor
  grind

theorem deepFactor_pos (eta : Rat) : 0<deepFactor eta := by
  have h := deepFactor_ge_one eta
  grind

theorem deep_combine_windows (f : Nat → Rat) (N m r h ell t : Nat) (eta g F : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (ht : 0<t) (hell : 0<ell) (hsmall : t≤m)
    (hfit : h+t*(m*(m^r*ell))≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid (weights f) N m eta) (hg : 0≤g) (hF : 0<F)
    (hchild : ∀ j, j<t → g*isum (weights f) (h+j*(m*(m^r*ell))) (m*(m^r*ell)) ≤
       F*(isum f (h+j*(m*(m^r*ell))) (m*(m^r*ell)))^2) :
    g*(t:Rat)*isum (weights f) h (t*(m*(m^r*ell))) ≤
       F*deepFactor eta*(isum f h (t*(m*(m^r*ell))))^2 := by
  let L := m*(m^r*ell)
  let S := fun j => isum (weights f) (h+j*L) L
  let T := fun j => isum f (h+j*L) L
  have hL : 0<L := Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos (by omega)) hell)
  have hp' : ∀ i, i<N → 0<weights f i := fun i hi => Rat.pow_pos (hp i hi)
  have hf : ∀ j, j<t → h+j*L+L≤N := by
    intro j hj
    have H := Nat.mul_le_mul_right L (show j+1≤t by omega)
    rw [Nat.add_mul,Nat.one_mul] at H
    change h+t*L≤N at hfit
    omega
  have hS : ∀ j, j<t → 0<S j := fun j hj => isum_pos _ _ _ hL (fun i _ hi => hp' i (by have := hf j hj; omega))
  have hT : ∀ j, j<t → 0<T j := fun j hj => isum_pos _ _ _ hL (fun i _ hi => hp i (by have := hf j hj; omega))
  have H := deep_coarse_variance (weights f) N m r h ell t eta hm he he' hdeep ht hell hsmall hfit hp' ha
  change isum (fun j => (S j-intervalMean S 0 t)^2) 0 t≤64*(30*eta)^2*(t:Rat)*(intervalMean S 0 t)^2 at H
  have hv := variance_to_moment S 0 t (64*(30*eta)^2) ht H
  have Hstep := scaled_affinity_step S T t g F (64*(30*eta)^2) ht hg hF hS hT hchild hv
  change g*(t:Rat)*isum (weights f) h (t*L)≤F*deepFactor eta*(isum f h (t*L))^2
  rw [isum_grid,isum_grid]
  exact Hstep


-- At depth d above the fixed base of r+1 ordinary m-adic levels,
-- the loss per additional level is only quadratic in η.
theorem deep_interval_affinity (f : Nat→Rat) (N m r : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (hp : ∀ i, i<N → 0<f i) (ha : WeakAvoid (weights f) N m eta)
    (d h : Nat) (hfit : h+m*(m^r*m^d)≤N) :
    (1-eta)^(3*(r+1))*(↑(m*(m^r*m^d)):Rat)*isum (weights f) h (m*(m^r*m^d)) ≤
      (deepFactor eta)^d*(isum f h (m*(m^r*m^d)))^2 := by
  induction d generalizing h with
  | zero =>
    have heq : m*(m^r*m^0)=m^(r+1) := by simp [Nat.pow_zero,Nat.pow_succ,Nat.mul_comm]
    rw [heq] at hfit ⊢
    simpa [Rat.pow_zero,Rat.one_mul] using bottom_affinity f N m eta hm he he' hp ha (r+1) h hfit
  | succ d ih =>
    let L := m*(m^r*m^d)
    have hell : 0<m^d := Nat.pow_pos (by omega)
    have heq : m*(m^r*m^(d+1))=m*L := by simp [L,Nat.pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [heq] at hfit ⊢
    have hg : 0≤(1-eta)^(3*(r+1))*(L:Rat) := nn_mul (Rat.le_of_lt (Rat.pow_pos (by grind))) (by exact Rat.natCast_nonneg)
    have H := deep_combine_windows f N m r h (m^d) m eta ((1-eta)^(3*(r+1))*(L:Rat)) ((deepFactor eta)^d)
      hm he he' hdeep (by omega) hell (by omega) hfit hp ha hg (Rat.pow_pos (deepFactor_pos eta)) (by
        intro j hj
        apply ih
        change h+j*L+L≤N
        have H := Nat.mul_le_mul_right L (show j+1≤m by omega)
        rw [Nat.add_mul,Nat.one_mul] at H
        omega)
    change (1-eta)^(3*(r+1))*(L:Rat)*(m:Rat)*isum (weights f) h (m*L)≤(deepFactor eta)^d*deepFactor eta*(isum f h (m*L))^2 at H
    rw [Rat.natCast_mul,Rat.pow_succ]
    grind only [Rat.le_trans]

-- A final layer of t≤m children need not be a complete m-adic layer.
theorem deep_window_affinity (f : Nat→Rat) (N m r t d h : Nat) (eta : Rat)
    (hm : 2≤m) (ht : 0<t) (htm : t≤m)
    (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (hp : ∀ i, i<N → 0<f i) (ha : WeakAvoid (weights f) N m eta)
    (hfit : h+t*(m*(m^r*m^d))≤N) :
    (1-eta)^(3*(r+1))*(↑(t*(m*(m^r*m^d))):Rat)*isum (weights f) h (t*(m*(m^r*m^d))) ≤
      (deepFactor eta)^(d+1)*(isum f h (t*(m*(m^r*m^d))))^2 := by
  let L := m*(m^r*m^d)
  have hell : 0<m^d := Nat.pow_pos (by omega)
  have hg : 0≤(1-eta)^(3*(r+1))*(L:Rat) := nn_mul (Rat.le_of_lt (Rat.pow_pos (by grind))) Rat.natCast_nonneg
  have H := deep_combine_windows f N m r h (m^d) t eta ((1-eta)^(3*(r+1))*(L:Rat)) ((deepFactor eta)^d)
    hm he he' hdeep ht hell htm hfit hp ha hg (Rat.pow_pos (deepFactor_pos eta)) (by
      intro j hj
      apply deep_interval_affinity f N m r eta hm he he' hdeep hp ha d
      change h+j*L+L≤N
      have H := Nat.mul_le_mul_right L (show j+1≤t by omega)
      rw [Nat.add_mul,Nat.one_mul] at H
      change h+t*L≤N at hfit
      omega)
  change (1-eta)^(3*(r+1))*(L:Rat)*(t:Rat)*isum (weights f) h (t*L)≤(deepFactor eta)^d*deepFactor eta*(isum f h (t*L))^2 at H
  rw [Rat.natCast_mul,Rat.pow_succ]
  grind only [Rat.le_trans]

theorem deep_pair_ratio (f : Nat → Rat) (N m r h ell : Nat) (eta : Rat)
    (hm : 2≤m) (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta)
    (hell : 0<ell)
    (hfit : h+2*(m*(m^r*ell))≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    isum f (h+m*(m^r*ell)) (m*(m^r*ell))≤2*isum f h (m*(m^r*ell)) := by
  let L := m*(m^r*ell)
  let b := fun j => isum f (h+j*L) L
  obtain ⟨hb,ho⟩ := deep_coarse_oscillation f N m r h ell 2 eta hm he he' hdeep (by omega) hell hm hfit hp ha
  change (∀ j, j<2 → 0<b j) at hb
  let u := intervalMean b 0 2
  have hu := interval_mean_eq b 0 2 (by omega)
  change (↑(2:Nat):Rat)*u=isum b 0 2 at hu
  simp [isum,Rat.zero_add] at hu
  have H := ho 0 2 (by omega) (by omega)
  change isum (fun j => (b j-u).abs) 0 2≤30*eta*(↑(2:Nat):Rat)*u at H
  simp [isum,Rat.zero_add] at H
  have h0 := hb 0 (by omega)
  have h1 := hb 1 (by omega)
  have h2 := abs_bounds (b 0-u)
  have h3 := abs_bounds (b 1-u)
  have hl : b 1-b 0≤(b 0-u).abs+(b 1-u).abs := by
    have H0 := h2.1
    have H1 := h3.2
    grind (ematch := 0)
  have h4 : b 1-b 0≤30*eta*(b 0+b 1) := by
    apply Rat.le_trans hl
    calc
      _ ≤ 30*eta*2*u := H
      _ = _ := by grind (ematch := 0)
  have h5 := Rat.mul_le_mul_of_nonneg_right (show 30*eta≤1/3 by grind (ematch := 0)) (show 0≤b 0+b 1 by grind (ematch := 0))
  have h6 : b 1≤2*b 0 := by grind (ematch := 0)
  simpa [b,L] using h6

theorem deep_global_affinity (f : Nat → Rat) (n m r d : Nat) (eta : Rat)
    (hm : 2≤m)
    (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta) (hp : ∀ i, i<n → 0<f i)
    (ha : WeakAvoid (weights f) n m eta)
    (hL : m*(m^r*m^d)≤n) (hnL : n<m*(m*(m^r*m^d))) :
    (1-eta)^(3*(r+1))*(n:Rat)*isum (weights f) 0 n ≤
      6*(deepFactor eta)^(d+1)*(isum f 0 n)^2 := by
  let L := m*(m^r*m^d)
  let t := n/L
  let S := isum (weights f) 0 n
  let T := isum f 0 n
  let e := (1-eta)^(3*(r+1))
  let D := deepFactor eta
  have hLp : 0<L := Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.pow_pos (by omega)))
  change L≤n at hL
  change n<m*L at hnL
  have htp : 0<t := Nat.div_pos hL hLp
  have htn : t*L≤n := Nat.div_mul_le_self n L
  have hnt : n<(t+1)*L := by
    have H := Nat.mod_add_div n L
    have H' := Nat.mod_lt n hLp
    change n%L+L*t=n at H
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm t L]
    omega
  have htb : t≤m := by
    by_cases H : t≤m
    · exact H
    ·
      have H' := Nat.mul_le_mul_right L (show m≤t by omega)
      omega
  have hp' : ∀ i, i<n → 0<weights f i := fun i hi => Rat.pow_pos (hp i hi)
  have hS0 : 0≤S := isum_nn _ _ _ (fun i _ _ => sqnn _)
  have he0 : 0≤e := Rat.le_of_lt (Rat.pow_pos (by grind : 0<1-eta))
  have hD : 1≤D := deepFactor_ge_one eta
  have hDp : 0<D := deepFactor_pos eta
  have hDpow : 0≤D^d := Rat.le_of_lt (Rat.pow_pos hDp)
  have hDpow' : 0≤D^(d+1) := Rat.le_of_lt (Rat.pow_pos hDp)
  have hDpmono : D^d≤D^(d+1) := by
    rw [Rat.pow_succ]
    have H := Rat.mul_le_mul_of_nonneg_left hD hDpow
    rwa [Rat.mul_one] at H
  have hTsub : ∀ x k, x+k≤n → (isum f x k)^2≤T^2 := by
    intro x k hfit
    apply square_mono (isum_nn _ _ _ (fun i _ hi => Rat.le_of_lt (hp i (by omega))))
    exact isum_subset f 0 n x k (by omega) (by omega) (fun i _ hi => Rat.le_of_lt (hp i (by omega)))
  change e*(n:Rat)*S≤6*D^(d+1)*T^2
  by_cases ht : t=1
  · have hn2 : n≤2*L := by rw [ht] at hnt; omega
    have htail : isum (weights f) L (n-L)≤isum (weights f) (n-L) L :=
      isum_subset _ _ _ _ _ (by omega) (by omega) (fun i _ _ => sqnn _)
    have hSsplit : S=isum (weights f) 0 L+isum (weights f) L (n-L) := by
      change isum (weights f) 0 n=_
      have E := isum_add (weights f) 0 L (n-L)
      rw [Nat.zero_add,show L+(n-L)=n by omega] at E
      exact E
    let x := if S≤2*isum (weights f) 0 L then 0 else n-L
    have hx : x+L≤n := by dsimp [x]; split <;> omega
    let s := isum (weights f) x L
    have hs : S≤2*s := by dsimp [s,x]; split <;> grind
    have hs0 : 0≤s := isum_nn _ _ _ (fun i _ _ => sqnn _)
    have hh := deep_interval_affinity f n m r eta hm he he' hdeep hp ha d x hx
    change e*(L:Rat)*s≤D^d*(isum f x L)^2 at hh
    have hnr : (n:Rat)≤2*(L:Rat) := by
      have H := Rat.natCast_le_natCast.mpr hn2
      simpa [Rat.natCast_mul] using H
    have hn0 : 0≤(n:Rat) := Rat.natCast_nonneg
    have h1 := Rat.mul_le_mul_of_nonneg_right hnr hS0
    have h2 := Rat.mul_le_mul_of_nonneg_left hs (show 0≤2*(L:Rat) by grind [Rat.natCast_nonneg])
    have h3 := Rat.mul_le_mul_of_nonneg_left (show (n:Rat)*S≤4*(L:Rat)*s by grind only [Rat.le_trans]) he0
    have h4 := Rat.mul_le_mul_of_nonneg_left (hTsub x L hx) hDpow
    have h5 := Rat.mul_le_mul_of_nonneg_right hDpmono (sqnn T)
    have h6 := nn_mul hDpow' (sqnn T)
    grind only [Rat.le_trans]
  · have ht2 : 2≤t := by omega
    have hn2 : 2*L≤n := by have H := Nat.mul_le_mul_right L ht2; omega
    let P := t*L
    let A := isum (weights f) 0 P
    let B := isum (weights f) (n-L) L
    let C := isum (weights f) (n-2*L) L
    have hP : P≤n := htn
    have hnP : n≤2*P := by
      have H := Nat.mul_le_mul_right L (show t+1≤2*t by omega)
      rw [Nat.mul_assoc] at H
      omega
    have htail : isum (weights f) P (n-P)≤B :=
      isum_subset _ _ _ _ _ (by dsimp [P]; rw [Nat.add_mul,Nat.one_mul] at hnt; omega) (by omega) (fun i _ _ => sqnn _)
    have hC : C≤A := isum_subset _ _ _ _ _ (by omega) (by
      rw [Nat.zero_add]
      dsimp [P]
      rw [Nat.add_mul,Nat.one_mul] at hnt
      omega) (fun i _ _ => sqnn _)
    have hB := deep_pair_ratio (weights f) n m r (n-2*L) (m^d) eta hm he he' hdeep (Nat.pow_pos (by omega)) (by change n-2*L+2*L≤n; omega) hp' ha
    change isum (weights f) (n-2*L+L) L≤2*C at hB
    rw [show n-2*L+L=n-L by omega] at hB
    change B≤2*C at hB
    have hSsplit : S=A+isum (weights f) P (n-P) := by
      change isum (weights f) 0 n=_
      dsimp [A]
      have E := isum_add (weights f) 0 P (n-P)
      rw [Nat.zero_add,show P+(n-P)=n by omega] at E
      exact E
    have hs : S≤3*A := by grind
    have hh := deep_window_affinity f n m r t d 0 eta hm htp htb he he' hdeep hp ha (by simpa using htn)
    change e*(P:Rat)*A≤D^(d+1)*(isum f 0 P)^2 at hh
    have hnr : (n:Rat)≤2*(P:Rat) := by
      have H := Rat.natCast_le_natCast.mpr hnP
      simpa [Rat.natCast_mul] using H
    have h1 := Rat.mul_le_mul_of_nonneg_right hnr hS0
    have h2 := Rat.mul_le_mul_of_nonneg_left hs (show 0≤2*(P:Rat) by grind [Rat.natCast_nonneg])
    have h3 := Rat.mul_le_mul_of_nonneg_left (show (n:Rat)*S≤6*(P:Rat)*A by grind only [Rat.le_trans]) he0
    have h4 := Rat.mul_le_mul_of_nonneg_left (hTsub 0 P (by omega)) hDpow'
    grind only [Rat.le_trans]

-- Exact obstruction: sparse inputs and weak avoidance at every grouping
-- force this inequality, which gives the sharp joint logarithmic bound.
theorem uniform_weak_obstruction (f : Nat → Rat) (n m r d : Nat) (eta delta : Rat)
    (hm : 2≤m)
    (he : 0≤eta) (he' : eta≤1/1024) (hdeep : (2/3:Rat)^r≤eta) (hd : 0≤delta)
    (hp : ∀ i, i<n → 0<f i) (ha : WeakAvoid (weights f) n m eta)
    (hs : Sparse (weights f) 0 n delta)
    (hL : m*(m^r*m^d)≤n) (hnL : n<m*(m*(m^r*m^d))) :
    (1-eta)^(3*(r+1))≤24*delta*(deepFactor eta)^(d+1) := by
  have hn : 0<n := Nat.lt_of_lt_of_le (Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.pow_pos (by omega)))) hL
  have H1 := deep_global_affinity f n m r d eta hm he he' hdeep hp ha hL hnL
  have H2 := sparse_affinity_upper f n delta hn hd hp hs
  have hD : 0≤6*(deepFactor eta)^(d+1) := nn_mul (by decide) (Rat.le_of_lt (Rat.pow_pos (deepFactor_pos eta)))
  have H3 := Rat.mul_le_mul_of_nonneg_left H2 hD
  let S := isum (weights f) 0 n
  have hS : 0<S := isum_pos _ _ _ hn (fun i _ hi => Rat.pow_pos (hp i (by omega)))
  have hNS : 0<(n:Rat)*S := Rat.mul_pos (Rat.natCast_lt_natCast.mpr hn) hS
  apply Rat.le_of_mul_le_mul_left _ hNS
  change _ ≤ _
  change (1-eta)^(3*(r+1))*(n:Rat)*S≤6*(deepFactor eta)^(d+1)*(isum f 0 n)^2 at H1
  change 6*(deepFactor eta)^(d+1)*(isum f 0 n)^2≤6*(deepFactor eta)^(d+1)*(4*delta*(n:Rat)*S) at H3
  grind only [Rat.le_trans]


#print axioms deep_prefix
#print axioms deep_smoothing
#print axioms deep_coarse_l1
#print axioms deep_coarse_oscillation
#print axioms deep_coarse_variance
#print axioms heavy_affinity_step
#print axioms bottom_affinity
#print axioms deep_combine_windows
#print axioms deep_interval_affinity
#print axioms deep_window_affinity
#print axioms deep_pair_ratio
#print axioms deep_global_affinity
#print axioms uniform_weak_obstruction
end UniformWeak99
