import SparseFinite70

namespace SparseShallow70
open SparseInterval70 SparseCount70

/-- In a near-one exact-m non-sparse window every entry is heavy. -/
theorem window_all_heavy (f : Nat → Rat) (n m h : Nat) (eps : Rat)
    (hav : Avoids f n m eps) (hb : h+m≤n)
    (he : (m:Rat)-1≤eps*(m:Rat)) (i : Nat) (hi : h≤i) (hi' : i<h+m) :
    eps*(mass f h m/(m:Rat))≤f i := by
  let c := mass f h m/(m:Rat)
  let g := fun j => flag (f j) c eps
  have hh := heavy_one f n m h eps hav hb
  change eps*(m:Rat)<mass g h m at hh
  by_cases hn : eps*(mass f h m/(m:Rat))≤f i
  · exact hn
  · exfalso
    have hz : g i=0 := by unfold g flag; split <;> grind
    let a := fun j => 1-g j
    have ha : ∀ j, 0≤a j := by
      intro j
      have h := flag_le_one (f j) c eps
      change g j≤1 at h
      grind
    have hsub := mass_subset a h (i-h) 1 m ha (by omega)
    have heq : h+(i-h)=i := by omega
    rw [heq] at hsub
    have hf : mass a i 1=1 := by
      simp only [mass,Nat.add_zero,a,hz]; grind
    rw [hf] at hsub
    change 1≤mass (fun j => 1-g j) h m at hsub
    rw [mass_minus,mass_const] at hsub
    grind

/-- Every length-m window is coordinatewise heavy at coefficient c. -/
def AllWindows (f : Nat → Rat) (m r : Nat) (c : Rat) : Prop :=
  ∀ h, h≤r → ∀ i, h≤i → i<h+m → c*mass f h m≤f i

theorem cast_sub (m r : Nat) (hr : r≤m) : ((m-r:Nat):Rat)=(m:Rat)-(r:Rat) := by
  have h := congrArg (fun n : Nat => (n:Rat)) (Nat.sub_add_cancel hr)
  rw [Rat.natCast_add] at h; grind

theorem center_eq (eps T : Rat) (m : Nat) (hm : 0<m) :
    eps*(T/(m:Rat))=(eps/(m:Rat))*T := by
  have hmr := Rat.natCast_pos.mpr hm
  have h1 := mean_mul eps m hm
  have h2 := mean_mul T m hm
  have h3 : (m:Rat)*(eps*(T/(m:Rat)))≤(m:Rat)*((eps/(m:Rat))*T) := by grind
  have h4 : (m:Rat)*((eps/(m:Rat))*T)≤(m:Rat)*(eps*(T/(m:Rat))) := by grind
  exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left h3 hmr) (Rat.le_of_mul_le_mul_left h4 hmr)

theorem avoid_windows (f : Nat → Rat) (m r : Nat) (eps : Rat) (hm : 0<m)
    (hall : (m:Rat)-1≤eps*(m:Rat)) (hav : Avoids f (m+r) m eps) :
    AllWindows f m r (eps/(m:Rat)) := by
  intro h hh i hi hi'
  have h := window_all_heavy f (m+r) m h eps hav (by omega) hall i hi hi'
  rw [center_eq _ _ _ hm] at h
  exact h

theorem bernoulli (c : Rat) (hc : 0≤c) (hc1 : c≤1) (r : Nat) :
    1-(r:Rat)*c≤(1-c)^r := by
  induction r with
  | zero => rw [Rat.pow_zero]; grind
  | succ r ih =>
    rw [Rat.pow_succ]
    have hp := Rat.mul_le_mul_of_nonneg_right ih (show 0≤1-c by grind)
    have hs := Rat.mul_nonneg (Rat.mul_nonneg (show 0≤(r:Rat) by grind) hc) hc
    grind

theorem pow_antitone (q : Rat) (hq : 0≤q) (hq1 : q≤1) (i j : Nat) (hij : i≤j) : q^j≤q^i := by
  induction j with
  | zero => have hi : i=0 := by omega
            subst i; grind
  | succ j ih =>
    by_cases h : i=j+1
    · subst i; grind
    · have hp := ih (by omega)
      rw [Rat.pow_succ]
      have hqj := Rat.pow_nonneg (n:=j) hq
      have hm := Rat.mul_le_mul_of_nonneg_left hq1 hqj
      grind

/-- Coefficients of the sharp shallow threshold, all positive. -/
theorem params (m r : Nat) (eps : Rat) (hm : 2≤m) (hr : r<m) (he : 0<eps) (he1 : eps<1) :
    let c := eps/(m:Rat)
    let v := (1-c)^r
    let a := 1-eps
    let l := 1-((m-r:Nat):Rat)*c
    0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<l ∧ 0<(v-a)+l*v := by
  let c := eps/(m:Rat)
  let v := (1-c)^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  have hmp : 0<m := by omega
  have hmr := Rat.natCast_pos.mpr hmp
  have hcm := mean_mul eps m hmp
  change (m:Rat)*c=eps at hcm
  have hc := div_nonneg eps (m:Rat) (by grind) hmr
  change 0≤c at hc
  have hcp : 0<c := by grind
  have hm2 : (2:Rat)≤(m:Rat) := Rat.natCast_le_natCast.mpr hm
  have hm2c := Rat.mul_le_mul_of_nonneg_right hm2 hc
  have hc1 : c<1 := by grind
  have hrm : (r:Rat)<(m:Rat) := Rat.natCast_lt_natCast.mpr hr
  have hrc := Rat.mul_lt_mul_of_pos_right hrm hcp
  have hber := bernoulli c hc (by grind) r
  change 1-(r:Rat)*c≤v at hber
  have hav : a<v := by dsimp [a]; grind
  have hv1 := pow_antitone (1-c) (by grind) (by grind) 0 r (by omega)
  rw [Rat.pow_zero] at hv1
  change v≤1 at hv1
  have hl : 0<l := by
    have hsub : ((m-r:Nat):Rat)≤(m:Rat) := Rat.natCast_le_natCast.mpr (by omega)
    have hmul := Rat.mul_le_mul_of_nonneg_right hsub hc
    dsimp [l]; grind
  have hvp : 0<v := by dsimp [a] at hav; grind
  have hlv := Rat.mul_pos hl hvp
  exact ⟨hcp,hc1,hav,hv1,hl,by grind⟩

/-- Shift identity: the prefix removed and suffix added exactly account for
    the mass of an arbitrarily positioned width-one grouping. -/
theorem shift_identity (f : Nat → Rat) (m j : Nat) :
    mass f 0 j+mass f j m=mass f 0 m+mass f m j := by
  have h1 := mass_add f 0 j m
  have h2 := mass_add f 0 m j
  rw [Nat.add_comm m j] at h2
  simp only [Nat.zero_add] at h1 h2
  grind

/-- Exact geometric lower bound on the mass of the first j entries. -/
theorem prefix_lb (f : Nat → Rat) (m r : Nat) (c : Rat) (hc : 0≤c) (hc1 : c≤1)
    (hr : r≤m) (hw : AllWindows f m r c) (j : Nat) (hj : j≤r) :
    (j:Rat)*c*mass f r m-(1-(1-c)^j)*(mass f r m-mass f 0 m)≤mass f 0 j := by
  let U := mass f 0 m
  let V := mass f r m
  let q := 1-c
  induction j with
  | zero => simp [mass,Rat.pow_zero]; grind
  | succ j ih =>
    have hjr : j<r := by omega
    have hp := ih (by omega)
    have htail := mass_mono (fun _ => c*V) f m j (fun i hi hi' => hw r (by omega) i (by omega) (by omega))
    rw [mass_const] at htail
    have hshift := shift_identity f m j
    have hloc := hw j (by omega) j (by omega) (by omega)
    have h1 : U+(j:Rat)*c*V-mass f 0 j≤mass f j m := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left h1 hc
    have h2 := Rat.mul_le_mul_of_nonneg_right hp (show 0≤q by grind)
    change ((j+1:Nat):Rat)*c*V-(1-q^(j+1))*(V-U)≤mass f 0 (j+1)
    rw [Rat.pow_succ]
    simp only [mass,Nat.zero_add,Rat.natCast_add]
    grind

theorem window_scalar (U V P C a v b k : Rat) (h1 : b*V-(1-v)*(V-U)≤P)
    (h2 : k*V≤C) (h3 : U=P+C) (h4 : b+k=1-a) : (v-a)*V≤v*U := by
  have h := congrArg (fun x : Rat => x*V) h4
  grind

/-- A sharp lower bound for either endpoint window's mass relative to total.
    Reflection handles the second endpoint. -/
theorem left_bound (f : Nat → Rat) (m r : Nat) (eps : Rat)
    (hm : 2≤m) (hr : r<m) (he : 0<eps) (he1 : eps<1)
    (hw : AllWindows f m r (eps/(m:Rat))) :
    let c := eps/(m:Rat)
    let v := (1-c)^r
    let a := 1-eps
    let l := 1-((m-r:Nat):Rat)*c
    (v-a)*mass f 0 (m+r)≤((v-a)+l*v)*mass f 0 m := by
  let c := eps/(m:Rat)
  let v := (1-c)^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  let U := mass f 0 m
  let V := mass f r m
  let S := mass f 0 (m+r)
  let P := mass f 0 r
  let C := mass f r (m-r)
  have hp := params m r eps hm hr he he1
  change 0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<l ∧ 0<(v-a)+l*v at hp
  have hcm := mean_mul eps m (by omega)
  change (m:Rat)*c=eps at hcm
  have hprefix := prefix_lb f m r c (by grind) (by grind) (by omega) hw r (by omega)
  change (r:Rat)*c*V-(1-v)*(V-U)≤P at hprefix
  have hcore := mass_mono (fun _ => c*V) f r (m-r) (fun i hi hi' => hw r (by omega) i hi (by omega))
  rw [mass_const] at hcore
  change ((m-r:Nat):Rat)*(c*V)≤C at hcore
  have hU := mass_add f 0 r (m-r)
  rw [show r+(m-r)=m by omega,Nat.zero_add] at hU
  change U=P+C at hU
  have hS := mass_add f 0 r m
  rw [Nat.add_comm r m,Nat.zero_add] at hS
  change S=P+V at hS
  have hcore' : (1-l)*V≤C := by dsimp [l]; grind
  have hck : (r:Rat)*c+((m-r:Nat):Rat)*c=1-a := by
    rw [cast_sub m r (by omega)]
    dsimp [a]; grind
  have hu : (v-a)*V≤v*U := window_scalar U V P C a v ((r:Rat)*c) (((m-r:Nat):Rat)*c)
    hprefix (by grind) hU hck
  have hs : S≤U+l*V := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hs (show 0≤v-a by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hu (show 0≤l by grind)
  change (v-a)*S≤((v-a)+l*v)*U
  grind

/-- Reflection of a finite interval, with the exact half-open endpoints. -/
def rev (f : Nat → Rat) (n i : Nat) := f (n-1-i)

theorem mass_rev (f : Nat → Rat) (n h k : Nat) (hb : h+k≤n) :
    mass (rev f n) h k=mass f (n-h-k) k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [mass]
    rw [ih (by omega)]
    have h1 : n-h-(k+1)+1=n-h-k := by omega
    have heq : n-1-(h+k)=n-h-(k+1) := by omega
    unfold rev
    rw [heq]
    have h' := mass_add f (n-h-(k+1)) 1 k
    rw [Nat.add_comm 1 k,h1] at h'
    simp only [mass,Nat.add_zero] at h'
    grind

theorem windows_rev (f : Nat → Rat) (m r : Nat) (c : Rat) (hw : AllWindows f m r c) :
    AllWindows (rev f (m+r)) m r c := by
  intro h hh i hi hi'
  rw [mass_rev f (m+r) h m (by omega)]
  have he : m+r-h-m=r-h := by omega
  rw [he]
  unfold rev
  exact hw (r-h) (by omega) (m+r-1-i) (by omega) (by omega)

/-- Universal minimum-coordinate inequality for every n=m+r<2m. -/
theorem shallow_min (f : Nat → Rat) (m r : Nat) (eps : Rat) (hm : 2≤m) (hr : r<m)
    (he : 0<eps) (he1 : eps<1) (hall : (m:Rat)-1≤eps*(m:Rat))
    (hav : Avoids f (m+r) m eps) (i : Nat) (hi : i<m+r) :
    let c := eps/(m:Rat)
    let v := (1-c)^r
    let a := 1-eps
    let l := 1-((m-r:Nat):Rat)*c
    c*(v-a)*mass f 0 (m+r)≤((v-a)+l*v)*f i := by
  let c := eps/(m:Rat)
  let v := (1-c)^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  let D := (v-a)+l*v
  let S := mass f 0 (m+r)
  have hp := params m r eps hm hr he he1
  change 0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<l ∧ 0<D at hp
  have hw := avoid_windows f m r eps (by omega) hall hav
  have hleft := left_bound f m r eps hm hr he he1 hw
  change (v-a)*S≤D*mass f 0 m at hleft
  have hright := left_bound (rev f (m+r)) m r eps hm hr he he1 (windows_rev f m r c hw)
  rw [mass_rev f (m+r) 0 (m+r) (by omega),mass_rev f (m+r) 0 m (by omega)] at hright
  have heq : m+r-0-(m+r)=0 := by omega
  have heq' : m+r-0-m=r := by omega
  rw [heq,heq'] at hright
  change (v-a)*S≤D*mass f r m at hright
  change c*(v-a)*S≤D*f i
  by_cases h : i<m
  · have hh := hw 0 (by omega) i (by omega) (by omega)
    have h1 := Rat.mul_le_mul_of_nonneg_left hleft (show 0≤c by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left hh (show 0≤D by grind)
    grind
  · have hh := hw r (by omega) i (by omega) (by omega)
    have h1 := Rat.mul_le_mul_of_nonneg_left hright (show 0≤c by grind)
    have h2 := Rat.mul_le_mul_of_nonneg_left hh (show 0≤D by grind)
    grind

end SparseShallow70

namespace SparseShallow70
open SparseInterval70 SparseCount70

/-- Extremizer: geometric ramp on the first r entries, constant middle,
    and one final heavier entry. Positive extension outside the tuple is harmless. -/
def extremal (m r : Nat) (eps : Rat) (i : Nat) : Rat :=
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let d := 1-((m:Rat)-1)*c
  if i<r then c*(v-a*q^i) else if i=m+r-1 then d*v else c*v

theorem extremal_prefix (m r : Nat) (eps : Rat) (j : Nat) (hj : j≤r) :
    let c := eps/(m:Rat)
    let q := 1-c
    let v := q^r
    let a := 1-eps
    mass (extremal m r eps) 0 j=(j:Rat)*c*v-a*(1-q^j) := by
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let f := extremal m r eps
  induction j with
  | zero => simp [mass,Rat.pow_zero]; grind
  | succ j ih =>
    have hp := ih (by omega)
    change mass f 0 j=(j:Rat)*c*v-a*(1-q^j) at hp
    have he : f j=c*(v-a*q^j) := by
      have hh : j<r := by omega
      simp [f,extremal,c,q,v,a,hh]
    change mass f 0 (j+1)=((j+1:Nat):Rat)*c*v-a*(1-q^(j+1))
    simp only [mass,Nat.zero_add,Rat.natCast_add,Rat.pow_succ]
    rw [hp,he]
    grind

theorem extremal_const (m r h k : Nat) (eps : Rat) (hh : r≤h) (hk : h+k≤m+r-1) :
    let c := eps/(m:Rat)
    let v := (1-c)^r
    mass (extremal m r eps) h k=(k:Rat)*(c*v) := by
  let c := eps/(m:Rat)
  let v := (1-c)^r
  let f := extremal m r eps
  have he (i : Nat) (hi : h≤i) (hi' : i<h+k) : f i=c*v := by
    have hn : ¬i<r := by omega
    have hn' : i≠m+r-1 := by omega
    simp [f,extremal,c,v,hn,hn']
  change mass f h k=(k:Rat)*(c*v)
  rw [←mass_const (c*v) h k]
  apply Rat.le_antisymm
  · apply mass_mono _ _ h k
    intro i hi hi'; rw [he i hi hi']; grind
  · apply mass_mono _ _ h k
    intro i hi hi'; rw [he i hi hi']; grind

/-- Exact last-window mass and earlier window masses of the extremizer. -/
theorem extremal_windows (m r : Nat) (eps : Rat) (hm : 2≤m) (hr0 : 0<r) (hr : r<m) :
    let c := eps/(m:Rat)
    let q := 1-c
    let v := q^r
    let a := 1-eps
    let l := 1-((m-r:Nat):Rat)*c
    let f := extremal m r eps
    mass f r m=v ∧ (∀ h, h<r → mass f h m=v-a*q^h) ∧
    mass f 0 (m+r)=(v-a)+l*v := by
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  let d := 1-((m:Rat)-1)*c
  let f := extremal m r eps
  have hcm := mean_mul eps m (by omega)
  change (m:Rat)*c=eps at hcm
  have hend : f (m+r-1)=d*v := by
    have hh : ¬m+r-1<r := by omega
    simp [f,extremal,c,q,v,d,hh]
  have hlast := extremal_const m r r (m-1) eps (by omega) (by omega)
  change mass f r (m-1)=((m-1:Nat):Rat)*(c*v) at hlast
  have hrm : r+(m-1)=m+r-1 := by omega
  have hV : mass f r m=v := by
    have he : m=(m-1)+1 := by omega
    conv => lhs; rw [he]
    simp only [mass,hrm]
    rw [hlast,hend,cast_sub m 1 (by omega)]
    dsimp [d]; grind
  have hpr := extremal_prefix m r eps r (by omega)
  change mass f 0 r=(r:Rat)*c*v-a*(1-v) at hpr
  have hcore := extremal_const m r r (m-r) eps (by omega) (by omega)
  change mass f r (m-r)=((m-r:Nat):Rat)*(c*v) at hcore
  have hsum := mass_add f 0 r (m-r)
  rw [show r+(m-r)=m by omega,Nat.zero_add,hpr,hcore,cast_sub m r (by omega)] at hsum
  have hU : mass f 0 m=v-a := by
    have hmul := congrArg (fun x : Rat => x*v) hcm
    dsimp [a] at hsum ⊢
    grind
  have hS : mass f 0 (m+r)=(v-a)+l*v := by
    have hh := mass_add f 0 r m
    rw [Nat.add_comm r m,Nat.zero_add,hV] at hh
    have hU' := mass_add f 0 r (m-r)
    rw [show r+(m-r)=m by omega,Nat.zero_add,hcore,hU] at hU'
    dsimp [l]; grind
  refine ⟨hV,?_,hS⟩
  intro h hh
  have hpre := extremal_prefix m r eps h (by omega)
  change mass f 0 h=(h:Rat)*c*v-a*(1-q^h) at hpre
  have htail := extremal_const m r m h eps (by omega) (by omega)
  change mass f m h=(h:Rat)*(c*v) at htail
  have hs := shift_identity f m h
  rw [hpre,htail,hU] at hs
  grind

theorem extremal_positive (m r : Nat) (eps : Rat) (hm : 2≤m) (hr : r<m)
    (he : 0<eps) (he1 : eps<1) : ∀ i, 0<extremal m r eps i := by
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let d := 1-((m:Rat)-1)*c
  have hp := params m r eps hm hr he he1
  change 0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<1-((m-r:Nat):Rat)*c ∧ 0<(v-a)+(1-((m-r:Nat):Rat)*c)*v at hp
  have hcm := mean_mul eps m (by omega)
  change (m:Rat)*c=eps at hcm
  have hd : c≤d := by dsimp [d]; grind
  have hv : 0<v := by dsimp [a] at hp; grind
  intro i
  change 0<(if i<r then c*(v-a*q^i) else if i=m+r-1 then d*v else c*v)
  by_cases hi : i<r
  · simp only [ite_eq_left hi]
    have hq := pow_antitone q (by dsimp [q]; grind) (by dsimp [q]; grind) 0 i (by omega)
    rw [Rat.pow_zero] at hq
    have hmul := Rat.mul_le_mul_of_nonneg_left hq (show 0≤a by dsimp [a]; grind)
    exact Rat.mul_pos hp.1 (by grind)
  · simp only [hi]
    by_cases hj : i=m+r-1
    · simp only [ite_eq_left hj]
      exact Rat.mul_pos (by grind) hv
    · simp only [hj]
      exact Rat.mul_pos hp.1 hv

/-- The extremizer meets all local inclusive-heavy constraints. -/
theorem extremal_all_windows (m r : Nat) (eps : Rat) (hm : 2≤m) (hr0 : 0<r) (hr : r<m)
    (he : 0<eps) (he1 : eps<1) : AllWindows (extremal m r eps) m r (eps/(m:Rat)) := by
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let d := 1-((m:Rat)-1)*c
  let f := extremal m r eps
  have hp := params m r eps hm hr he he1
  change 0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<1-((m-r:Nat):Rat)*c ∧ 0<(v-a)+(1-((m-r:Nat):Rat)*c)*v at hp
  have hw := extremal_windows m r eps hm hr0 hr
  change mass f r m=v ∧ (∀ h, h<r → mass f h m=v-a*q^h) ∧ _ at hw
  have hcm := mean_mul eps m (by omega)
  change (m:Rat)*c=eps at hcm
  have hd : c≤d := by dsimp [d]; grind
  have hq0 : 0≤q := by dsimp [q]; grind
  have hq1 : q≤1 := by dsimp [q]; grind
  have ha0 : 0≤a := by dsimp [a]; grind
  have hv0 : 0≤v := Rat.pow_nonneg hq0
  change AllWindows f m r c
  intro h hh i hi hi'
  by_cases heq : h=r
  · subst h
    rw [hw.1]
    change c*v≤(if i<r then c*(v-a*q^i) else if i=m+r-1 then d*v else c*v)
    have hnot : ¬i<r := by omega
    simp only [hnot]
    by_cases hj : i=m+r-1
    · simp only [ite_eq_left hj]
      exact Rat.mul_le_mul_of_nonneg_right hd hv0
    · simp only [hj]; grind
  · have hlt : h<r := by omega
    rw [hw.2.1 h hlt]
    change c*(v-a*q^h)≤(if i<r then c*(v-a*q^i) else if i=m+r-1 then d*v else c*v)
    by_cases hj : i<r
    · simp only [ite_eq_left hj]
      have hpow := pow_antitone q hq0 hq1 h i hi
      have hm := Rat.mul_le_mul_of_nonneg_left hpow ha0
      exact Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)
    · have hnot : i≠m+r-1 := by omega
      simp only [hj,hnot]
      have hn := Rat.mul_nonneg ha0 (Rat.pow_nonneg (n:=h) hq0)
      exact Rat.mul_le_mul_of_nonneg_left (by grind) (by grind)

/-- All valid exact-m groupings really are the width-one windows for n<2m. -/
theorem windows_avoid (f : Nat → Rat) (m r : Nat) (eps : Rat) (hm : 2≤m) (hr : r<m)
    (he1 : eps<1) (hw : AllWindows f m r (eps/(m:Rat))) : Avoids f (m+r) m eps := by
  intro h k hk hb
  have hk1 : k=1 := by
    by_cases hk' : k=1
    · exact hk'
    · have h2 : 2≤k := by omega
      have hm2 := Nat.mul_le_mul_left m h2
      omega
  subst k
  have hh : h≤r := by simp only [Nat.mul_one] at hb; omega
  let g := fun j => mass f (h+j*1) 1
  change ¬Sparse g m eps
  have hg (j : Nat) : g j=f (h+j) := by simp [g,mass] <;> grind
  have hgm : mass g 0 m=mass f h m := by
    have heq : g=(fun j => f (h+j)) := funext hg
    rw [heq,mass_shift,Nat.add_zero]
  intro hs
  unfold Sparse at hs
  rw [hgm] at hs
  have hall (j : Nat) (hj : j<m) : eps*(mass f h m/(m:Rat))≤g j := by
    rw [hg,center_eq _ _ _ (by omega)]
    exact hw h hh (h+j) (by omega) (by omega)
  have hcount : (m:Rat)*1≤mass (fun j => flag (g j) (mass f h m/(m:Rat)) eps) 0 m := by
    rw [←mass_const 1 0 m]
    apply mass_mono _ _ 0 m
    intro j _ hj
    have hh := hall j (by omega)
    unfold flag; simp [hh] <;> grind
  have hmp : (0:Rat)<(m:Rat) := Rat.natCast_pos.mpr (by omega)
  have heps := Rat.mul_lt_mul_of_pos_right he1 hmp
  grind

end SparseShallow70

namespace SparseShallow70
open SparseInterval70 SparseCount70

/-- Global all-heavy means not sparse for any threshold below one. -/
theorem all_heavy_not_sparse (f : Nat → Rat) (n : Nat) (delta : Rat) (hn : 0<n) (hd : delta<1)
    (hall : ∀ i, i<n → delta*(mass f 0 n/(n:Rat))≤f i) : ¬Sparse f n delta := by
  intro hs
  unfold Sparse at hs
  have hcount : (n:Rat)*1≤mass (fun i => flag (f i) (mass f 0 n/(n:Rat)) delta) 0 n := by
    rw [←mass_const 1 0 n]
    apply mass_mono _ _ 0 n
    intro i _ hi
    have hh := hall i (by omega)
    unfold flag; simp [hh] <;> grind
  have hnR := Rat.natCast_pos.mpr hn
  have hlt := Rat.mul_lt_mul_of_pos_right hd hnR
  grind

/-- One light endpoint suffices whenever delta*n is at least n-1. -/
theorem light_zero_sparse (f : Nat → Rat) (n : Nat) (delta : Rat) (hn : 0<n)
    (hd : (n:Rat)-1≤delta*(n:Rat)) (hlight : f 0<delta*(mass f 0 n/(n:Rat))) : Sparse f n delta := by
  let g := fun i => flag (f i) (mass f 0 n/(n:Rat)) delta
  have hz : g 0=0 := by unfold g flag; split <;> grind
  have hcnt : mass g 1 (n-1)≤((n-1:Nat):Rat)*1 := by
    rw [←mass_const 1 1 (n-1)]
    exact mass_mono _ _ 1 (n-1) (fun i _ _ => flag_le_one (f i) (mass f 0 n/(n:Rat)) delta)
  have hs : mass g 0 n=mass g 1 (n-1) := by
    have hh := mass_add g 0 1 (n-1)
    rw [show 1+(n-1)=n by omega] at hh
    simp only [mass,Nat.zero_add,hz] at hh
    grind
  rw [cast_sub n 1 (by omega)] at hcnt
  change mass g 0 n≤delta*(n:Rat)
  rw [hs]; grind

/-- For every positive or nonnegative tuple, the inclusive boundary is a
    necessary strict inequality, even if several light entries are required. -/
theorem shallow_impossible (f : Nat → Rat) (m r : Nat) (eps delta : Rat)
    (hm : 2≤m) (hr : r<m) (he : 0<eps) (he1 : eps<1) (hd1 : delta<1)
    (hall : (m:Rat)-1≤eps*(m:Rat)) (hf : ∀ i, 0≤f i) (hav : Avoids f (m+r) m eps)
    (hdelta : let c := eps/(m:Rat); let v := (1-c)^r; let a := 1-eps
      let l := 1-((m-r:Nat):Rat)*c
      delta*((v-a)+l*v)≤((m+r:Nat):Rat)*c*(v-a)) : ¬Sparse f (m+r) delta := by
  let c := eps/(m:Rat)
  let v := (1-c)^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  let D := (v-a)+l*v
  let S := mass f 0 (m+r)
  let M := S/((m+r:Nat):Rat)
  have hp := params m r eps hm hr he he1
  change 0<c ∧ c<1 ∧ a<v ∧ v≤1 ∧ 0<l ∧ 0<D at hp
  have hn : 0<m+r := by omega
  have hnR := Rat.natCast_pos.mpr hn
  have hM : 0≤M := div_nonneg S ((m+r:Nat):Rat) (mass_nonneg f 0 (m+r) hf) hnR
  have hmean := mean_mul S (m+r) hn
  change ((m+r:Nat):Rat)*M=S at hmean
  change delta*D≤((m+r:Nat):Rat)*c*(v-a) at hdelta
  have hmul := Rat.mul_le_mul_of_nonneg_right hdelta hM
  apply all_heavy_not_sparse f (m+r) delta hn hd1
  intro i hi
  have hmin := shallow_min f m r eps hm hr he he1 hall hav i hi
  change c*(v-a)*S≤D*f i at hmin
  change delta*M≤f i
  apply Rat.le_of_mul_le_mul_left _ hp.2.2.2.2.2
  calc
    D*(delta*M)=delta*D*M := by grind
    _ ≤ ((m+r:Nat):Rat)*c*(v-a)*M := hmul
    _ = c*(v-a)*(((m+r:Nat):Rat)*M) := by grind
    _ = c*(v-a)*S := by rw [hmean]
    _ ≤ D*f i := hmin

/-- Sharp sufficiency by the explicit geometric ramp, when one light suffices. -/
theorem extremal_sparse (m r : Nat) (eps delta : Rat) (hm : 2≤m) (hr0 : 0<r) (hr : r<m)
    (hd : ((m+r:Nat):Rat)-1≤delta*((m+r:Nat):Rat))
    (hdelta : let c := eps/(m:Rat); let v := (1-c)^r; let a := 1-eps
      let l := 1-((m-r:Nat):Rat)*c
      ((m+r:Nat):Rat)*c*(v-a)<delta*((v-a)+l*v)) : Sparse (extremal m r eps) (m+r) delta := by
  let c := eps/(m:Rat)
  let q := 1-c
  let v := q^r
  let a := 1-eps
  let l := 1-((m-r:Nat):Rat)*c
  let D := (v-a)+l*v
  let f := extremal m r eps
  let S := mass f 0 (m+r)
  let M := S/((m+r:Nat):Rat)
  have hw := extremal_windows m r eps hm hr0 hr
  have hS := hw.2.2
  change S=D at hS
  have h0 : f 0=c*(v-a) := by
    simp [f,extremal,c,q,v,a,hr0,Rat.pow_zero]
  have hn : 0<m+r := by omega
  have hnR := Rat.natCast_pos.mpr hn
  have hmean := mean_mul S (m+r) hn
  change ((m+r:Nat):Rat)*M=S at hmean
  rw [hS] at hmean
  change ((m+r:Nat):Rat)*c*(v-a)<delta*D at hdelta
  apply light_zero_sparse f (m+r) delta hn hd
  change f 0<delta*M
  apply Rat.lt_of_mul_lt_mul_left (c:=((m+r:Nat):Rat)) _ (by grind)
  rw [h0]
  calc
    ((m+r:Nat):Rat)*(c*(v-a))=((m+r:Nat):Rat)*c*(v-a) := by grind
    _ < delta*D := hdelta
    _ = delta*(((m+r:Nat):Rat)*M) := by rw [hmean]
    _ = ((m+r:Nat):Rat)*(delta*M) := by grind

/-- Full rational iff at every shallow length m+r with 1<=r<m, in the
    near-one all-group-heavy and one-global-light-suffices band. -/
theorem shallow_exact (m r : Nat) (eps delta : Rat) (hm : 2≤m) (hr0 : 0<r) (hr : r<m)
    (he : 0<eps) (he1 : eps<1) (hd1 : delta<1)
    (hall : (m:Rat)-1≤eps*(m:Rat))
    (hd : ((m+r:Nat):Rat)-1≤delta*((m+r:Nat):Rat)) :
    (∃ f : Nat → Rat, (∀ i, 0<f i) ∧ Sparse f (m+r) delta ∧ Avoids f (m+r) m eps) ↔
    (let c := eps/(m:Rat); let v := (1-c)^r; let a := 1-eps
      let l := 1-((m-r:Nat):Rat)*c
      ((m+r:Nat):Rat)*c*(v-a)<delta*((v-a)+l*v)) := by
  constructor
  · intro hex
    obtain ⟨f,hf,hs,ha⟩ := hex
    let c := eps/(m:Rat)
    let v := (1-c)^r
    let a := 1-eps
    let l := 1-((m-r:Nat):Rat)*c
    change ((m+r:Nat):Rat)*c*(v-a)<delta*((v-a)+l*v)
    by_cases h : ((m+r:Nat):Rat)*c*(v-a)<delta*((v-a)+l*v)
    · exact h
    · exfalso
      have hh : delta*((v-a)+l*v)≤((m+r:Nat):Rat)*c*(v-a) := by grind
      exact shallow_impossible f m r eps delta hm hr he he1 hd1 hall (fun i => by have h := hf i; grind) ha hh hs
  · intro h
    exact ⟨extremal m r eps,extremal_positive m r eps hm hr he he1,
      extremal_sparse m r eps delta hm hr0 hr hd h,
      windows_avoid _ m r eps hm hr he1 (extremal_all_windows m r eps hm hr0 hr he he1)⟩

#print axioms window_all_heavy
#print axioms prefix_lb
#print axioms left_bound
#print axioms mass_rev
#print axioms shallow_min
#print axioms extremal_windows
#print axioms extremal_all_windows
#print axioms shallow_impossible
#print axioms extremal_sparse
#print axioms shallow_exact

end SparseShallow70
