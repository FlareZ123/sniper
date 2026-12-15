import SparseCount70

namespace SparseFinite70
open SparseInterval70 SparseGeometry70 SparsePrefix70 SparseProjection70 SparseChunk70 SparseMoment70 SparseCount70
open SparseOscillation70 (dist)

/-- A prefix or suffix covering more than half of the full length retains at
    least half of the total mass. -/
theorem large_window (f : Nat → Rat) (n L : Nat) (hf : ∀ i, 0≤f i)
    (hL : L≤n) (hn : n≤2*L) :
    ∃ h : Nat, h+L≤n ∧ mass f 0 n≤2*mass f h L := by
  let S := mass f 0 n
  let A := mass f 0 L
  let B := mass f (n-L) L
  have hsum : S≤A+B := by
    have he : n=n-L+L := by omega
    have hh : S=mass f 0 (n-L)+B := by
      calc
        S = mass f 0 (n-L+L) := congrArg (mass f 0) he
        _ = _ := by rw [mass_add,Nat.zero_add]
    have hp := mass_subset f 0 0 (n-L) L hf (by omega)
    simp only [Nat.add_zero] at hp
    change mass f 0 (n-L)≤A at hp
    grind
  by_cases ha : S≤2*A
  · exact ⟨0,by omega,ha⟩
  · have hb : S≤2*B := by grind
    exact ⟨n-L,by omega,hb⟩

/-- Finite discrete form of the uniform near-one lower bound.
    No analytic logarithms or asymptotic statements are part of the proof:
    for a window of width m²*2^r covering more than half the tuple and at most
    J chunks of H levels each, δ·8·(1+32768α²)^J > (1−α)².
    Sparse and Avoids are the original inclusive, exact-m predicates. -/
theorem finite_lower (f : Nat → Rat) (n m r H J : Nat) (alpha delta : Rat)
    (hm : 2≤m) (ha : 0<alpha) (ha1 : alpha≤1/512) (hd : 0<delta)
    (hf : ∀ i, 0≤f i) (hS : 0<mass f 0 n)
    (hs : Sparse f n delta) (hav : Avoids f n m (1-alpha))
    (hH : 2^H≤m) (hr : r≤J*H)
    (hL : 2^r*(m*m)≤n) (hn : n<2*(2^r*(m*m))) :
    (1-alpha)*(1-alpha)<8*delta*(Q alpha)^J := by
  let eps := 1-alpha
  let R := 2^r
  let w := m*m
  let L := R*w
  let P := (Q alpha)^J
  let S := mass f 0 n
  have he : 0<eps := by dsimp [eps]; grind
  have hmp : 0<m := by omega
  have hwp : 0<w := Nat.mul_pos hmp hmp
  have hRp : 0<R := pow_two_pos r
  have hLp : 0<L := Nat.mul_pos hRp hwp
  change L≤n at hL
  change n<2*L at hn
  have hnp : 0<n := by omega
  have hPR : 1≤P := by
    apply pow_ge_one
    unfold Q
    have := Rat.mul_nonneg (show 0≤alpha by grind) (show 0≤alpha by grind)
    grind
  have hPp : 0<P := by grind
  have h4Pp : 0<4*P := by grind
  have hPnon : 0≤P := by grind
  have h8dP : 0≤8*delta*P := by
    have := Rat.mul_nonneg (show 0≤delta by grind) hPnon
    grind
  have hwpR := Rat.natCast_pos.mpr hwp
  have hRpR := Rat.natCast_pos.mpr hRp
  have hnpR := Rat.natCast_pos.mpr hnp
  have hLpR := Rat.natCast_pos.mpr hLp
  have hRnon : 0≤(R:Rat) := by grind
  have hwnon : 0≤(w:Rat) := by grind
  have hnR : (n:Rat)<2*(L:Rat) := by
    have hh := Rat.natCast_lt_natCast.mpr hn
    rw [Rat.natCast_mul] at hh
    exact hh
  have hLle : (L:Rat)≤(n:Rat) := Rat.natCast_le_natCast.mpr hL
  have hLcast : (L:Rat)=(R:Rat)*(w:Rat) := by dsimp [L]; rw [Rat.natCast_mul]
  have heps2 : 0<eps*eps := Rat.mul_pos he he
  have hSP : 0<S := hS
  by_cases hcontr : eps*eps<8*delta*P
  · exact hcontr
  · have hsmall : 8*delta*P≤eps*eps := by grind
    have hdP := Rat.mul_le_mul_of_nonneg_left hPR (show 0≤8*delta by grind)
    have hdelta : 4*delta≤eps*eps := by grind
    obtain ⟨h,hb,hhalf⟩ := large_window f n L hf hL (by omega)
    let T := mass f h L
    let b := fun j => mass f (h+j*w) w
    let good := fun j => flag (b j) (T/(R:Rat)) (1/2)
    let C := mass good 0 R
    let F := fun i => flag (f i) (S/(n:Rat)) delta
    have hT : 0<T := by change S≤2*T at hhalf; grind
    have hTmean : mass b 0 R=T := (mass_grid f h w R).symm
    have hmoment := composed_moment f n m h r H J alpha hm hH hr ha ha1 hf hav hb
    change (R:Rat)*sqMass f h w r≤P*T*T at hmoment
    have hmoment' : (R:Rat)*mass (fun j => b j*b j) 0 R≤P*mass b 0 R*mass b 0 R := by
      rw [hTmean]
      exact hmoment
    have hC := heavy_from_moment b R P hRp (fun j => mass_nonneg f (h+j*w) w hf) (by rwa [hTmean]) hmoment'
    rw [hTmean] at hC
    change (R:Rat)≤4*P*C at hC
    have hmeanT := mean_mul T R hRp
    have hmeanS := mean_mul S n hnp
    have hglobal : ∀ j, j<R → eps*eps*(w:Rat)*good j≤mass F (h+j*w) w := by
      intro j hj
      by_cases hg : (1/2:Rat)*(T/(R:Rat))≤b j
      · have hg1 : good j=1 := by simp [good,flag,ite_eq_left hg]
        rw [hg1]
        have hbound : h+j*w+w≤n := by
          have hh := Nat.mul_le_mul_right w (show j+1≤R by omega)
          rw [Nat.add_mul,Nat.one_mul] at hh
          omega
        have hlocal := heavy_two f n m (h+j*w) eps hmp he hav hbound
        change eps*eps*(w:Rat)<mass (fun i => flag (f i) (b j/(w:Rat)) (eps*eps)) (h+j*w) w at hlocal
        have hmeanb := mean_mul (b j) w hwp
        have h1 := Rat.mul_le_mul_of_nonneg_left hg hRnon
        have h2 := Rat.mul_le_mul_of_nonneg_left hLle (show 0≤b j/(w:Rat) by
          exact div_nonneg (b j) (w:Rat) (mass_nonneg f _ _ hf) hwpR)
        have hTb : T≤2*(R:Rat)*b j := by grind
        have hTb2 := Rat.mul_le_mul_of_nonneg_left hTb (show 0≤(2:Rat) by grind)
        have heq : 2*(2*(R:Rat)*b j)=4*((L:Rat)*(b j/(w:Rat))) := by grind
        rw [heq] at hTb2
        have h2b : 4*((L:Rat)*(b j/(w:Rat)))≤4*((n:Rat)*(b j/(w:Rat))) := by grind
        have h3a := Rat.le_trans hhalf hTb2
        have h3b := Rat.le_trans h3a h2b
        have h3 : S≤4*(n:Rat)*(b j/(w:Rat)) := by grind
        have h4 : S/(n:Rat)≤4*(b j/(w:Rat)) := by
          apply Rat.le_of_mul_le_mul_left _ hnpR; grind
        have hmult1 := Rat.mul_le_mul_of_nonneg_left h4 (show 0≤delta by grind)
        have hmult2 := Rat.mul_le_mul_of_nonneg_right hdelta (show 0≤b j/(w:Rat) by
          exact div_nonneg (b j) (w:Rat) (mass_nonneg f _ _ hf) hwpR)
        have hth : delta*(S/(n:Rat))≤(eps*eps)*(b j/(w:Rat)) := by grind
        have hmon := mass_mono (fun i => flag (f i) (b j/(w:Rat)) (eps*eps)) F (h+j*w) w (by
          intro i _ _; exact flag_mono (f i) (b j/(w:Rat)) (eps*eps) delta (S/(n:Rat)) hth)
        grind
      · have hg0 : good j=0 := by simp [good,flag,ite_eq_right hg]
        rw [hg0]
        have hnon := mass_nonneg F (h+j*w) w (fun i => flag_nonneg (f i) (S/(n:Rat)) delta)
        grind
    have hcnt := mass_mono (fun j => (eps*eps*(w:Rat))*good j) (fun j => mass F (h+j*w) w) 0 R
      (fun j _ hj => hglobal j (by omega))
    rw [mass_scale,←mass_grid F h w R] at hcnt
    change eps*eps*(w:Rat)*C≤mass F h L at hcnt
    have hsub := mass_subset F 0 h L n (fun i => flag_nonneg (f i) (S/(n:Rat)) delta) hb
    simp only [Nat.zero_add] at hsub
    change mass F 0 n≤delta*(n:Rat) at hs
    have hcount : eps*eps*(w:Rat)*C≤delta*(n:Rat) := by grind
    have hm1 := Rat.mul_le_mul_of_nonneg_left hC (Rat.mul_nonneg (show 0≤eps*eps by grind) hwnon)
    have hm2 := Rat.mul_le_mul_of_nonneg_left hcount (show 0≤4*P by grind)
    have hm3 := Rat.mul_le_mul_of_nonneg_right hsmall (show 0≤(L:Rat) by grind)
    have hlt := Rat.mul_lt_mul_of_pos_left hnR (Rat.mul_pos (Rat.mul_pos (show 0<(4:Rat) by decide) hd) hPp)
    grind

/-- Every length at least m² admits a dyadic window of the required size. -/
theorem dyadic_window_exists (n w : Nat) (hw : 0<w) (hn : w≤n) :
    ∃ r : Nat, 2^r*w≤n ∧ n<2*(2^r*w) := by
  let b := n/w
  have hb : 0<b := (Nat.le_div_iff_mul_le hw).mpr (by simpa using hn)
  let r := b.log2
  have hbne : b≠0 := by omega
  have hr1 : 2^r≤b := Nat.log2_self_le hbne
  have hr2 : b<2*2^r := by
    have ht := (Nat.log2_lt hbne (k:=r+1)).mp (by dsimp [r]; omega)
    rw [Nat.pow_succ,Nat.mul_comm] at ht
    exact ht
  refine ⟨r,?_,?_⟩
  · exact (Nat.le_div_iff_mul_le hw).mp hr1
  · have ht := (Nat.div_lt_iff_lt_mul hw).mp hr2
    rw [Nat.mul_assoc] at ht
    exact ht

#print axioms finite_lower
#print axioms dyadic_window_exists

end SparseFinite70
