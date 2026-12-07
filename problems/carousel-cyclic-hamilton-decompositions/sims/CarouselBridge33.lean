import CarouselStarter33
import CarouselWord33

namespace CarouselBridge33
open CarouselStarter33 CarouselWord33

/-- The order of addition by s in Z/n is n/gcd(s,n). -/
theorem stepOrder {n s : Nat} (hn : 0<n) (t : Nat) :
    n ∣ t*s ↔ n/Nat.gcd s n ∣ t := by
  let g := Nat.gcd s n
  have hg : 0<g := Nat.gcd_pos_of_pos_right _ hn
  have hgs : g ∣ s := Nat.gcd_dvd_left _ _
  have hgn : g ∣ n := Nat.gcd_dvd_right _ _
  have hs : s=g*(s/g) := by simpa [Nat.mul_comm] using (Nat.div_mul_cancel hgs).symm
  have hn' : n=g*(n/g) := by simpa [Nat.mul_comm] using (Nat.div_mul_cancel hgn).symm
  have hc : Nat.Coprime (n/g) (s/g) := by
    change Nat.gcd (n/g) (s/g)=1
    rw [Nat.gcd_comm,Nat.gcd_div hgs hgn,Nat.div_self hg]
  constructor
  · intro hd
    have he : g*(n/g) ∣ g*(t*(s/g)) := by
      rw [← hn',show g*(t*(s/g)) = t*(g*(s/g)) by ac_rfl,← hs]
      exact hd
    exact hc.dvd_of_dvd_mul_right ((Nat.mul_dvd_mul_iff_left hg).mp he)
  · intro hd
    have he : n/g ∣ t*(s/g) := Nat.dvd_trans hd (Nat.dvd_mul_right _ _)
    have he' := (Nat.mul_dvd_mul_iff_left hg).mpr he
    rw [← hn',show g*(t*(s/g)) = t*(g*(s/g)) by ac_rfl,← hs] at he'
    exact he'

theorem periodicGcd {n k : Nat} {w : Nat → Nat} (H : HamiltonWord n w)
    (hk : 0<k) (hd : k∣n) (hp : Period w k) : Nat.gcd (psum w k) n=k := by
  let m := n/k
  let s := psum w k
  let g := Nat.gcd s n
  let l := n/g
  have hn : n=m*k := (Nat.div_mul_cancel hd).symm
  have hm : 0<m := Nat.div_pos (Nat.le_of_dvd H.1 hd) hk
  have hg : 0<g := Nat.gcd_pos_of_pos_right _ H.1
  have hl : 0<l := Nat.div_pos (Nat.le_of_dvd H.1 (Nat.gcd_dvd_right s n)) hg
  have hdvd : n∣m*s := by
    have he := H.2.2.2.1
    have hsum : psum w n = m*s := by
      calc psum w n = psum w (m*k+0) := by rw [Nat.add_zero,← hn]
        _ = m*s := by rw [psumBlock hp,psum_zero,Nat.add_zero]
    rw [hsum] at he
    exact Nat.dvd_of_mod_eq_zero he
  have hdiv : l∣m := (stepOrder H.1 m).mp hdvd
  have hle : l≤m := Nat.le_of_dvd hm hdiv
  have heq : l=m := by
    by_cases he : l=m
    · exact he
    · have hlt : l<m := by omega
      have hx : l*k<n := by rw [hn]; exact Nat.mul_lt_mul_of_pos_right hlt hk
      have hzero : (psum w (l*k))%n=0 := by
        have he' : n∣l*s := (stepOrder H.1 l).mpr (Nat.dvd_refl _)
        rw [show l*k=l*k+0 by omega,psumBlock hp l 0,psum_zero,Nat.add_zero]
        exact Nat.mod_eq_zero_of_dvd he'
      have hc := H.2.2.2.2 (l*k) 0 hx H.1 (by simpa using hzero)
      exact False.elim (Nat.ne_of_gt (Nat.mul_pos hl hk) hc)
  have hn2 : n=l*g := (Nat.div_mul_cancel (Nat.gcd_dvd_right s n)).symm
  have hprod : m*g=m*k := by rw [← heq,← hn2,heq,← hn]
  exact Nat.eq_of_mul_eq_mul_left hm hprod

/-- Every residue class modulo k is exactly swept by additions of the block sum
    if its gcd with n is k. This includes the actual modular value, not just
    its congruence class. -/
theorem orbitCoversClass {n k s a b : Nat} (hn : 0<n) (hk : 0<k)
    (hg : Nat.gcd s n=k) (hb : b<n) (he : a%k=b%k) :
    ∃ t, t<n/k ∧ (a+t*s)%n=b := by
  have hkd : k∣n := hg ▸ Nat.gcd_dvd_right _ _
  have hks : k∣s := hg ▸ Nat.gcd_dvd_left _ _
  let m := n/k
  let c := s/k
  have hm : 0<m := Nat.div_pos (Nat.le_of_dvd hn hkd) hk
  have hn' : n=k*m := by simpa [Nat.mul_comm] using (Nat.div_mul_cancel hkd).symm
  have hs : s=k*c := by simpa [Nat.mul_comm] using (Nat.div_mul_cancel hks).symm
  have hc : Nat.Coprime m c := by
    change Nat.gcd (n/k) (s/k)=1
    rw [Nat.gcd_comm,Nat.gcd_div hks hkd,hg,Nat.div_self hk]
  have hbq : b/k<m := (Nat.div_lt_iff_lt_mul hk).mpr (by rw [Nat.mul_comm m k,← hn']; exact hb)
  obtain ⟨u,hu,huv⟩ := addResidueSurj hm (a/k) (b/k) hbq
  obtain ⟨t,ht,hte⟩ := coprimeMulSurj hm hc u hu
  refine ⟨t,ht,?_⟩
  have hq : (a/k+t*c)%m=b/k := by
    rw [Nat.mul_comm t c,← Nat.add_mod_mod,hte,huv]
  have ha : a=a%k+k*(a/k) := (Nat.mod_add_div a k).symm
  have hb' : b=b%k+k*(b/k) := (Nat.mod_add_div b k).symm
  have hrep : a+t*s = a%k+k*(a/k+t*c) := by
    rw [hs,Nat.mul_add,show k*(t*c)=t*(k*c) by ac_rfl,← Nat.add_assoc,← ha]
  rw [hrep,hn',Nat.add_mod,he,Nat.mul_mod_mul_left,hq]
  have hmod : b%k % (k*m)=b%k := Nat.mod_eq_of_lt (by
    rw [← hn']; exact Nat.lt_of_lt_of_le (Nat.mod_lt _ hk) (Nat.le_of_dvd hn hkd))
  rw [hmod,← hb',← hn',Nat.mod_eq_of_lt hb]

theorem periodicPrefixes {n k : Nat} {w : Nat → Nat} (H : HamiltonWord n w)
    (hk : 0<k) (hd : k∣n) (hp : Period w k) :
    ∀ i j, i<k → j<k → psum w i % k = psum w j % k → i=j := by
  intro i j hi hj he
  have hg := periodicGcd H hk hd hp
  have hkn := Nat.le_of_dvd H.1 hd
  have hin : i<n := by omega
  have hjn : j<n := by omega
  have hmod : psum w i%k=vertex n w j%k := by
    unfold vertex
    rw [Nat.mod_mod_of_dvd _ hd,he]
  obtain ⟨t,ht,htv⟩ := orbitCoversClass H.1 hk hg (Nat.mod_lt _ H.1) hmod
  have ht' : t*k+i<n := by
    have hmul := Nat.mul_lt_mul_of_pos_right (show t<n/k by exact ht) hk
    have hm := Nat.div_mul_cancel hd
    have hs : (t+1)*k≤n := by
      rw [← hm]
      exact Nat.mul_le_mul_right k (by omega)
    rw [Nat.add_mul,Nat.one_mul] at hs
    omega
  have hv : psum w (t*k+i)%n=psum w j%n := by
    rw [psumBlock hp,Nat.add_comm]
    exact htv
  have hij := H.2.2.2.2 _ _ ht' hjn hv
  have heq : j%k=(t*k+i)%k := congrArg (· % k) hij.symm
  rw [Nat.mod_eq_of_lt hj,Nat.add_comm,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt hi] at heq
  exact heq.symm

/-- Conversely the exact gcd and prefix condition imply Hamiltonicity of the
    repeated block. The cycle closes after n/k repeats and has no collision. -/
theorem periodicSuffices {n k : Nat} {w : Nat → Nat} (hn : 0<n)
    (hk : 0<k) (hd : k∣n) (hp : Period w k)
    (ha : ∀ i, Allowed n (w i)) (hg : Nat.gcd (psum w k) n=k)
    (hpre : ∀ i j, i<k → j<k → psum w i % k = psum w j % k → i=j) : HamiltonWord n w := by
  let s := psum w k
  let m := n/k
  have hnm : n=m*k := (Nat.div_mul_cancel hd).symm
  have hn' : n=k*m := by rw [hnm,Nat.mul_comm]
  have hm : 0<m := Nat.div_pos (Nat.le_of_dvd hn hd) hk
  have hs : k∣s := hg ▸ Nat.gcd_dvd_left _ _
  let c := s/k
  have hsc : s=k*c := by simpa [Nat.mul_comm] using (Nat.div_mul_cancel hs).symm
  have hc : Nat.Coprime m c := by
    change Nat.gcd (n/k) (s/k)=1
    rw [Nat.gcd_comm,Nat.gcd_div hs hd,hg,Nat.div_self hk]
  refine ⟨hn,?_,ha,?_,?_⟩
  · rw [hnm]
    exact periodMul hp m
  · have he : psum w n=m*s := by
      rw [hnm,show m*k=m*k+0 by omega,psumBlock hp,psum_zero,Nat.add_zero]
    rw [he]
    exact Nat.mod_eq_zero_of_dvd ((stepOrder hn m).mpr (by rw [hg]; exact Nat.dvd_refl _))
  · intro i j hi hj he
    have hqi : i/k<m := (Nat.div_lt_iff_lt_mul hk).mpr (by simpa [hnm] using hi)
    have hqj : j/k<m := (Nat.div_lt_iff_lt_mul hk).mpr (by simpa [hnm] using hj)
    have hpi : psum w i = (i/k)*s+psum w (i%k) := by
      calc psum w i = psum w ((i/k)*k+i%k) := by rw [Nat.mul_comm (i/k) k,Nat.div_add_mod]
        _ = (i/k)*s+psum w (i%k) := psumBlock hp _ _
    have hpj : psum w j = (j/k)*s+psum w (j%k) := by
      calc psum w j = psum w ((j/k)*k+j%k) := by rw [Nat.mul_comm (j/k) k,Nat.div_add_mod]
        _ = (j/k)*s+psum w (j%k) := psumBlock hp _ _
    have hrmod := congrArg (· % k) he
    rw [Nat.mod_mod_of_dvd _ hd,Nat.mod_mod_of_dvd _ hd,hpi,hpj,hsc] at hrmod
    rw [show i/k*(k*c)=k*(i/k*c) by ac_rfl,show j/k*(k*c)=k*(j/k*c) by ac_rfl,Nat.mul_add_mod,Nat.mul_add_mod] at hrmod
    have hre := hpre _ _ (Nat.mod_lt _ hk) (Nat.mod_lt _ hk) hrmod
    rw [hpi,hpj,hre,Nat.add_comm ((i/k)*s),Nat.add_comm ((j/k)*s)] at he
    have heq := modCancel hn he
    rw [hsc,show i/k*(k*c)=k*(c*(i/k)) by ac_rfl,show j/k*(k*c)=k*(c*(j/k)) by ac_rfl,hn',Nat.mul_mod_mul_left,Nat.mul_mod_mul_left] at heq
    have hq := coprimeMulInjective hm hc hqi hqj (Nat.eq_of_mul_eq_mul_left hk heq)
    calc i = k*(i/k)+i%k := (Nat.div_add_mod i k).symm
      _ = k*(j/k)+j%k := by rw [hq,hre]
      _ = j := Nat.div_add_mod j k

/-- Existence of a least witness for any inhabited predicate on naturals. -/
theorem leastNat (P : Nat → Prop) (h : ∃ i, P i) : ∃ i, P i ∧ ∀ j, P j → i≤j := by
  obtain ⟨i,hi⟩ := h
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases he : ∃ j, j<i ∧ P j
    · obtain ⟨j,hj,hp⟩ := he
      exact ih j hj hp
    · exact ⟨i,hi,fun j hj => by
        by_cases hlt : j<i
        · exact False.elim (he ⟨j,hlt,hj⟩)
        · omega⟩

def LeastPeriod (w : Nat → Nat) (k : Nat) : Prop :=
  0<k ∧ Period w k ∧ ∀ l, 0<l → Period w l → k≤l

theorem existsLeastPeriod {w : Nat → Nat} {n : Nat} (hn : 0<n) (hp : Period w n) :
    ∃ k, LeastPeriod w k := by
  obtain ⟨k,hk,hmin⟩ := leastNat (fun k => 0<k ∧ Period w k) ⟨n,hn,hp⟩
  exact ⟨k,hk.1,hk.2,fun l hl hpl => hmin l ⟨hl,hpl⟩⟩

theorem periodSub {w : Nat → Nat} {p q : Nat} (hp : Period w p) (hq : Period w q)
    (hle : p≤q) : Period w (q-p) := by
  intro i
  have he := hp (i+(q-p))
  rw [show i+(q-p)+p=i+q by omega,hq] at he
  exact he.symm

theorem leastPeriodDvd {w : Nat → Nat} {k n : Nat} (h : LeastPeriod w k)
    (hn : Period w n) : k∣n := by
  have hsub := periodSub (periodMul h.2.1 (n/k)) hn (Nat.div_mul_le_self n k)
  have he : n%k=n-(n/k)*k := by rw [Nat.mul_comm,Nat.mod_eq_sub_mul_div]
  rw [← he] at hsub
  by_cases hz : n%k=0
  · exact Nat.dvd_of_mod_eq_zero hz
  · have hlt := Nat.mod_lt n h.1
    have hge := h.2.2 _ (by omega) hsub
    omega

theorem shiftEqPeriod {w : Nat → Nat} {n i j : Nat} (hp : Period w n)
    (hi : i<n) (hij : i≤j) (he : shift w i=shift w j) : Period w (j-i) := by
  intro a
  have hh := congrFun he (a+n-i)
  change w (i+(a+n-i))=w (j+(a+n-i)) at hh
  rw [show i+(a+n-i)=a+n by omega,show j+(a+n-i)=(a+(j-i))+n by omega,hp,hp] at hh
  exact hh.symm

theorem shiftModulo {w : Nat → Nat} {n : Nat} (hp : Period w n) (i : Nat) :
    shift w i=shift w (i%n) := by
  funext t
  unfold shift
  rw [periodMod hp (i+t),periodMod hp (i%n+t),Nat.mod_add_mod]

theorem familyBlockDistinct {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d k : Nat} (hd : Allowed n d) (hk : LeastPeriod (W d) k) :
    ∀ i j, i<k → j<k → W d i=W d j → i=j := by
  intro i j hi hj he
  have H := (h d hd).1
  have hkn := hk.2.2 n H.1 H.2.1
  have hs : shift (W d) i=shift (W d) j := by
    rw [← (h d hd).2.2 i,← (h d hd).2.2 j,he]
  rcases Nat.le_total i j with hij | hji
  · have hp := shiftEqPeriod H.2.1 (by omega : i<n) hij hs
    by_cases heq : i=j
    · exact heq
    · have hge := hk.2.2 (j-i) (by omega) hp
      omega
  · have hp := shiftEqPeriod H.2.1 (by omega : j<n) hji hs.symm
    by_cases heq : i=j
    · exact heq
    · have hge := hk.2.2 (i-j) (by omega) hp
      omega

def wordBlock (w : Nat → Nat) (k : Nat) : List Nat := (List.range k).map w

@[simp] theorem wordBlockLength (w : Nat → Nat) (k : Nat) : (wordBlock w k).length=k := by
  simp [wordBlock]

theorem wordBlockGet (w : Nat → Nat) (k i : Nat) (hi : i<k) :
    (wordBlock w k)[i]'(by simpa using hi)=w i := by simp [wordBlock]

theorem wordBlockSum (w : Nat → Nat) (k i : Nat) (hi : i≤k) :
    ((wordBlock w k).take i).sum=psum w i := by
  induction i with
  | zero => simp
  | succ i ih =>
    have hlen : i<(wordBlock w k).length := by simp; omega
    rw [List.take_succ_eq_append_getElem hlen,List.sum_append,List.sum_singleton,ih (by omega),wordBlockGet w k i (by omega),psum_succ]

theorem wordBlockTotal (w : Nat → Nat) (k : Nat) : (wordBlock w k).sum=psum w k := by
  have he := wordBlockSum w k k (Nat.le_refl k)
  have htake : (wordBlock w k).take k = wordBlock w k := by
    have h := List.take_length (l := wordBlock w k)
    rw [wordBlockLength] at h
    exact h
  rwa [htake] at he

theorem blockMemberIff {w : Nat → Nat} {k : Nat} (hk : 0<k) (hp : Period w k) (d : Nat) :
    d ∈ wordBlock w k ↔ ∃ i, w i=d := by
  constructor
  · intro hm
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hm
    exact ⟨i,he⟩
  · rintro ⟨i,he⟩
    exact List.mem_map.mpr ⟨i%k,List.mem_range.mpr (Nat.mod_lt _ hk),(periodMod hp i).symm.trans he⟩

theorem leastBlockStarter {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d k : Nat} (hd : Allowed n d) (hk : LeastPeriod (W d) k) : Starter n (wordBlock (W d) k) := by
  have H := (h d hd).1
  have hdiv := leastPeriodDvd hk H.2.1
  have hg := periodicGcd H hk.1 hdiv hk.2.1
  refine ⟨by simpa using hk.1,?_,?_,?_,?_⟩
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj he
    have hi' : i<k := by simpa using hi
    have hj' : j<k := by simpa using hj
    rw [wordBlockGet _ _ _ hi',wordBlockGet _ _ _ hj'] at he
    exact familyBlockDistinct h hd hk i j hi' hj' he
  · intro e he
    obtain ⟨i,hi,he'⟩ := List.mem_map.mp he
    exact he' ▸ H.2.2.1 i
  · rw [wordBlockTotal,wordBlockLength,hg]
  · intro i j hi hj he
    rw [wordBlockLength] at hi hj he
    rw [wordBlockSum _ _ _ (by omega),wordBlockSum _ _ _ (by omega)] at he
    exact periodicPrefixes H hk.1 hdiv hk.2.1 i j hi hj he

noncomputable def baseLen (w : Nat → Nat) : Nat := by
  classical
  exact if h : ∃ k, LeastPeriod w k then Classical.choose h else 0

theorem baseLenLeast {w : Nat → Nat} {n : Nat} (hn : 0<n) (hp : Period w n) :
    LeastPeriod w (baseLen w) := by
  classical
  have he := existsLeastPeriod hn hp
  simp [baseLen,he,Classical.choose_spec he]

def SameOrbit (W : Nat → Nat → Nat) (d e : Nat) : Prop := ∃ i, W d i=e

theorem orbitRefl {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d : Nat} (hd : Allowed n d) : SameOrbit W d d := ⟨0,(h d hd).2.1⟩

theorem orbitAllowed {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d e : Nat} (hd : Allowed n d) (he : SameOrbit W d e) : Allowed n e := by
  obtain ⟨i,hi⟩ := he
  exact hi ▸ (h d hd).1.2.2.1 i

theorem orbitSymm {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d e : Nat} (hd : Allowed n d) (he : SameOrbit W d e) : SameOrbit W e d := by
  obtain ⟨i,hi⟩ := he
  have H := (h d hd).1
  obtain ⟨t,ht,hte⟩ := addResidueSurj H.1 i 0 H.1
  refine ⟨t,?_⟩
  rw [← hi,(h d hd).2.2 i]
  change W d (i+t)=d
  rw [periodMod H.2.1 (i+t),hte,(h d hd).2.1]

theorem orbitTrans {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d e f : Nat} (hd : Allowed n d) (he : SameOrbit W d e) (hf : SameOrbit W e f) :
    SameOrbit W d f := by
  obtain ⟨i,hi⟩ := he
  obtain ⟨j,hj⟩ := hf
  rw [← hi,(h d hd).2.2 i] at hj
  exact ⟨i+j,hj⟩

def Representative (W : Nat → Nat → Nat) (d : Nat) : Prop := ∀ i, d≤W d i

theorem representativeExists {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {d : Nat} (hd : Allowed n d) : ∃ e, Allowed n e ∧ Representative W e ∧ SameOrbit W e d := by
  obtain ⟨e,he,hmin⟩ := leastNat (SameOrbit W d) (⟨d,orbitRefl h hd⟩)
  refine ⟨e,orbitAllowed h hd he,?_,orbitSymm h hd he⟩
  intro i
  obtain ⟨t,ht⟩ := he
  have heq : W e=shift (W d) t := by rw [← ht,(h d hd).2.2 t]
  rw [heq]
  exact hmin _ ⟨t+i,rfl⟩

theorem representativeUnique {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W)
    {a b d : Nat} (ha : Allowed n a) (hb : Allowed n b)
    (hra : Representative W a) (hrb : Representative W b)
    (had : SameOrbit W a d) (hbd : SameOrbit W b d) : a=b := by
  have hab := orbitTrans h ha had (orbitSymm h hb hbd)
  have hba := orbitTrans h hb hbd (orbitSymm h ha had)
  obtain ⟨i,hi⟩ := hab
  obtain ⟨j,hj⟩ := hba
  have hle := hra i
  have hge := hrb j
  omega

theorem flattenMapNodup {α β : Type} {xs : List α} {f : α → List β}
    (hnd : xs.Nodup) (hblock : ∀ a ∈ xs, (f a).Nodup)
    (hdisj : ∀ a ∈ xs, ∀ b ∈ xs, a≠b → ∀ e, e ∈ f a → e ∉ f b) :
    (xs.map f).flatten.Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hnd' := List.nodup_cons.mp hnd
    simp only [List.map_cons,List.flatten_cons,List.nodup_append]
    refine ⟨hblock a (by simp),ih hnd'.2 (fun b hb => hblock b (by simp [hb])) (fun b hb c hc hn e he => hdisj b (by simp [hb]) c (by simp [hc]) hn e he),?_⟩
    intro e he e' he' hEq
    subst e'
    obtain ⟨l,hl,hem⟩ := List.mem_flatten.mp he'
    obtain ⟨b,hb,hbEq⟩ := List.mem_map.mp hl
    have hne : a≠b := by intro hh; exact hnd'.1 (hh ▸ hb)
    exact hdisj a (by simp) b (by simp [hb]) hne e he (hbEq ▸ hem)

/-- The orbits of differences in a cyclic Hamilton family form genuine starter
    blocks: choose the least difference of each orbit and its least period. -/
theorem familyStarters {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W) :
    ∃ blocks, StarterPartition n blocks := by
  classical
  let ds := List.range' 1 ((n-1)/2)
  have hmem : ∀ d, d∈ds ↔ Allowed n d := by
    intro d
    unfold ds Allowed
    constructor
    · intro hd
      obtain ⟨i,hi,he⟩ := List.mem_range'.mp hd
      simp at he
      omega
    · intro hd
      exact List.mem_range'.mpr ⟨d-1,by omega,by omega⟩
  let reps := ds.filter (fun d => decide (Representative W d))
  have hr : ∀ d, d∈reps ↔ Allowed n d ∧ Representative W d := by
    intro d; simp [reps,hmem]
  let f := fun d => wordBlock (W d) (baseLen (W d))
  have hk : ∀ d, Allowed n d → LeastPeriod (W d) (baseLen (W d)) := by
    intro d hd
    exact baseLenLeast (h d hd).1.1 (h d hd).1.2.1
  have hstarter : ∀ d, Allowed n d → Starter n (f d) := fun d hd => leastBlockStarter h hd (hk d hd)
  have hmember : ∀ d, Allowed n d → ∀ e, e∈f d ↔ SameOrbit W d e := by
    intro d hd e
    exact blockMemberIff (hk d hd).1 (hk d hd).2.1 e
  let blocks := reps.map f
  refine ⟨blocks,?_,?_⟩
  · have hnd : blocks.flatten.Nodup := by
      apply flattenMapNodup
      · exact (List.filter_sublist).nodup (List.nodup_range' _)
      · intro a ha
        exact (hstarter a ((hr a).mp ha).1).2.1
      · intro a ha b hb hne e he hf
        have ha' := (hr a).mp ha
        have hb' := (hr b).mp hb
        exact hne (representativeUnique h ha'.1 hb'.1 ha'.2 hb'.2
          ((hmember a ha'.1 e).mp he) ((hmember b hb'.1 e).mp hf))
    apply (List.perm_ext_iff_of_nodup hnd (List.nodup_range' _)).mpr
    intro e
    constructor
    · intro he
      obtain ⟨l,hl,hem⟩ := List.mem_flatten.mp he
      obtain ⟨a,ha,hae⟩ := List.mem_map.mp hl
      have ha' := (hr a).mp ha
      have horbit := (hmember a ha'.1 e).mp (hae ▸ hem)
      exact (hmem e).mpr (orbitAllowed h ha'.1 horbit)
    · intro he
      obtain ⟨a,ha,hrep,horbit⟩ := representativeExists h ((hmem e).mp he)
      exact List.mem_flatten.mpr ⟨f a,List.mem_map.mpr ⟨a,(hr a).mpr ⟨ha,hrep⟩,rfl⟩,(hmember a ha e).mpr horbit⟩
  · intro b hb
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hb
    exact he ▸ hstarter a ((hr a).mp ha).1

def repeatWord (xs : List Nat) (i : Nat) : Nat := (xs[i % xs.length]?).getD 0

theorem repeatPeriod (xs : List Nat) : Period (repeatWord xs) xs.length := by
  intro i; simp [repeatWord,Nat.add_mod_right]

theorem repeatGet (xs : List Nat) (i : Nat) (hi : i<xs.length) : repeatWord xs i=xs[i] := by
  simp [repeatWord,Nat.mod_eq_of_lt hi,List.getElem?_eq_getElem hi]

theorem repeatBlock (xs : List Nat) : wordBlock (repeatWord xs) xs.length=xs := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  rw [wordBlockGet _ _ _ hj,repeatGet xs i hj]

theorem starterRepeatHamilton {n : Nat} {xs : List Nat} (h : Starter n xs) (hn : 0<n) :
    HamiltonWord n (repeatWord xs) := by
  apply periodicSuffices hn h.1 (lengthDvd h) (repeatPeriod xs)
  · intro i
    rw [periodMod (repeatPeriod xs) i,repeatGet xs _ (Nat.mod_lt _ h.1)]
    exact h.2.2.1 _ (List.getElem_mem _)
  · rw [← wordBlockTotal,repeatBlock]
    exact h.2.2.2.1
  · intro i j hi hj he
    apply h.2.2.2.2 i j hi hj
    rw [← wordBlockSum (repeatWord xs) xs.length i (by omega),← wordBlockSum (repeatWord xs) xs.length j (by omega),repeatBlock] at he
    exact he

theorem distinctBlocksDisjoint {n : Nat} {blocks : List (List Nat)} (h : StarterPartition n blocks)
    {a b : List Nat} (ha : a∈blocks) (hb : b∈blocks) (hne : a≠b) : ∀ d, d∈a → d∉b := by
  have hbe : b∈blocks.erase a := (List.mem_erase_of_ne hne.symm).mpr hb
  have hperm := ((List.perm_cons_erase ha).trans ((List.perm_cons_erase hbe).cons a)).flatten
  have hnd := hperm.nodup_iff.mp (h.1.nodup_iff.mpr (List.nodup_range' _))
  simp only [List.flatten_cons,List.nodup_append] at hnd
  intro d hda hdb
  exact hnd.2.2 d hda d (List.mem_append_left _ hdb) rfl

theorem uniqueBlockIndex {n : Nat} {blocks : List (List Nat)} (h : StarterPartition n blocks)
    {a b : List Nat} (ha : a∈blocks) (hb : b∈blocks) {i j : Nat}
    (hi : i<a.length) (hj : j<b.length) (he : a[i]=b[j]) : a=b ∧ i=j := by
  have heq : a=b := by
    by_cases h' : a=b
    · exact h'
    · exact False.elim (distinctBlocksDisjoint h ha hb h' a[i] (List.getElem_mem hi) (he ▸ List.getElem_mem hj))
  subst b
  exact ⟨rfl,(h.2 a ha).2.1.eq_of_getElem_eq hi hj he⟩

/-- The arithmetic starter partition constructs a cyclic family by rotating
    each repeated block to place the requested difference first. -/
theorem startersFamily {n : Nat} {blocks : List (List Nat)} (h : StarterPartition n blocks)
    (hn : 0<n) : ∃ W, CyclicFamily n W := by
  classical
  have hchoice : ∀ d, Allowed n d → ∃ xs : List Nat, xs∈blocks ∧ ∃ i, i<xs.length ∧ repeatWord xs i=d := by
    intro d hd
    obtain ⟨xs,hxs,hdx⟩ := covered h hd.1 hd.2
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hdx
    exact ⟨xs,hxs,i,hi,(repeatGet xs i hi).trans he⟩
  let blockOf : Nat → List Nat := fun d => if hd : Allowed n d then Classical.choose (hchoice d hd) else []
  have hb : ∀ d, Allowed n d → blockOf d∈blocks ∧ ∃ i, i<(blockOf d).length ∧ repeatWord (blockOf d) i=d := by
    intro d hd
    simpa [blockOf,hd] using Classical.choose_spec (hchoice d hd)
  let indexOf : Nat → Nat := fun d => if hd : Allowed n d then Classical.choose (hb d hd).2 else 0
  have hi : ∀ d, Allowed n d → indexOf d<(blockOf d).length ∧ repeatWord (blockOf d) (indexOf d)=d := by
    intro d hd
    simpa [indexOf,hd] using Classical.choose_spec (hb d hd).2
  let W := fun d => shift (repeatWord (blockOf d)) (indexOf d)
  refine ⟨W,?_⟩
  intro d hd
  let xs := blockOf d
  let i := indexOf d
  have hxs : xs∈blocks := (hb d hd).1
  have hx := h.2 xs hxs
  have hix : i<xs.length := (hi d hd).1
  have hid : repeatWord xs i=d := (hi d hd).2
  have H := starterRepeatHamilton hx hn
  have H' : HamiltonWord n (W d) := rotateHamilton H i
  refine ⟨H',by simpa [W,shift] using hid,?_⟩
  intro t
  let e := W d t
  have he : Allowed n e := H'.2.2.1 t
  let j := (i+t)%xs.length
  have hj : j<xs.length := Nat.mod_lt _ hx.1
  have hxe : xs[j]=e := by
    change xs[j]=repeatWord xs (i+t)
    rw [periodMod (repeatPeriod xs) (i+t),repeatGet xs j hj]
  have hje := hi e he
  have hye : (blockOf e)[indexOf e]'hje.1=e := (repeatGet (blockOf e) (indexOf e) hje.1).symm.trans hje.2
  have heq := uniqueBlockIndex h (hb e he).1 hxs hje.1 hj (hye.trans hxe.symm)
  have hwe : W e=shift (repeatWord xs) j := by simp [W,heq.1,heq.2]
  change W e=shift (shift (repeatWord xs) i) t
  rw [hwe,shift_shift,shiftModulo (repeatPeriod xs) (i+t)]

/-- Exact, fully quantified graph/arithmetic equivalence. The cycle set in
    CyclicDecomp consists of normalized Hamilton words; AtEdge and
    TranslationClosed state the literal directed-arc conditions. -/
theorem carouselStarterIff (n : Nat) (hn : 0<n) :
    (∃ C, CyclicDecomp n C) ↔ ∃ blocks, StarterPartition n blocks := by
  constructor
  · rintro ⟨C,h⟩
    obtain ⟨W,hW⟩ := decompFamily h
    exact familyStarters hW
  · rintro ⟨blocks,h⟩
    obtain ⟨W,hW⟩ := startersFamily h hn
    exact familyDecomp hW

/-- The nonexistence conclusions are now graph statements, not just arithmetic
    tests of an unproved encoding. -/
theorem carouselNoPrimePow (p e : Nat) (hp : Prime p) (hp3 : 3≤p) (he : 0<e) :
    ¬ ∃ C, CyclicDecomp (p^(e+1)) C := by
  intro h
  exact noPrimePow p e hp hp3 he ((carouselStarterIff _ (Nat.pow_pos (by omega))).mp h)

theorem carouselNo15 : ¬ ∃ C, CyclicDecomp 15 C := by
  intro h; exact no15 ((carouselStarterIff 15 (by decide)).mp h)

theorem carouselNo21 : ¬ ∃ C, CyclicDecomp 21 C := by
  intro h; exact no21 ((carouselStarterIff 21 (by decide)).mp h)

theorem carouselPrime (p : Nat) (hp : Prime p) : ∃ C, CyclicDecomp p C := by
  have hpos := hp.1
  exact (carouselStarterIff p (by omega)).mpr (primePartition p hp)

/-- Literally the single-generator problem: all Hamilton cycles partition
    the permitted directed arcs, with closure under x -> x+1. -/
theorem carouselGeneratorStarterIff (n : Nat) (hn : 1<n) :
    (∃ C : (Nat → Nat) → Prop,
      (∀ w, C w → HamiltonWord n w) ∧
      (∀ x<n, ∀ d, Allowed n d → ∃ w, C w ∧ AtEdge n w x d ∧
        ∀ u, C u → AtEdge n u x d → u=w) ∧ GeneratorClosed n C) ↔
    ∃ blocks, StarterPartition n blocks := by
  rw [← carouselStarterIff n (by omega)]
  constructor
  · rintro ⟨C,h1,h2,h3⟩
    exact ⟨C,h1,h2,(generatorIffTranslation hn).mp h3⟩
  · rintro ⟨C,h1,h2,h3⟩
    exact ⟨C,h1,h2,(generatorIffTranslation hn).mpr h3⟩

#print axioms carouselPrime
#print axioms carouselGeneratorStarterIff
#print axioms startersFamily
#print axioms carouselStarterIff
#print axioms carouselNoPrimePow
#print axioms carouselNo15
#print axioms carouselNo21
#print axioms familyStarters

#print axioms stepOrder
#print axioms periodicGcd
#print axioms orbitCoversClass
#print axioms periodicPrefixes
#print axioms periodicSuffices

end CarouselBridge33
