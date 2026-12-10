import Std

namespace Subdivision24

set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

def bit (b : Bool) : Nat := if b then 1 else 0

theorem bit_le (b : Bool) : bit b ≤ 1 := by cases b <;> decide

theorem bit_zero (b : Bool) : bit b = 0 ↔ b = false := by cases b <;> decide

theorem bit_one (b : Bool) : bit b = 1 ↔ b = true := by cases b <;> decide

def degree {V : Type} (b : V→V→Bool) (l : List V) (x : V) := l.countP (b x)
def rank {V : Type} (a : V→Bool) (b : V→V→Bool) (l : List V) (x : V) := degree b l x + bit (a x)

def key {V : Type} (a : V→Bool) (b : V→V→Bool) (l : List V) (x y : V) : Nat × Nat × Int :=
  (bit (a x) + bit (b x y), rank a b l x + bit (a y), (degree b l y : Int) - bit (a y))

def Resolves {V : Type} (a : V→Bool) (b : V→V→Bool) (l : List V) : Prop :=
  ∀ x y z w, x∈l → y∈l → z∈l → w∈l → x≠y → z≠w →
    key a b l x y = key a b l z w → x=z ∧ y=w

-- The selected subdivision vertices form an ordinary loopless symmetric
-- graph b on the original vertices. A selected original vertex adds one
-- to its modified degree (rank).
theorem count_erase {V : Type} [DecidableEq V] (f : V→Bool) (l : List V) (x : V) (hx : x∈l) :
    l.countP f = (l.erase x).countP f + bit (f x) := by
  have h := (List.perm_cons_erase hx).countP_eq f
  simpa [List.countP_cons, bit, Nat.add_comm] using h

theorem degree_lt {V : Type} [DecidableEq V] (b : V→V→Bool) (l : List V)
    (hz : ∀ x,b x x=false) (x : V) (hx : x∈l) : degree b l x < l.length := by
  have h := count_erase (b x) l x hx
  have he := List.length_erase_of_mem hx
  have hb := List.countP_le_length (l := l.erase x) (p := b x)
  unfold degree
  simp [hz,bit] at h
  have : 0<l.length := (by cases l <;> simp_all)
  omega

theorem rank_le {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hz : ∀ x,b x x=false) (x : V) (hx : x∈l) : rank a b l x ≤ l.length := by
  have h := degree_lt b l hz x hx
  have h2 := bit_le (a x)
  unfold rank
  omega

theorem rank_injective {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (hnd : l.Nodup)
    (hr : Resolves a b l) :
    ∀ x y,x∈l → y∈l → rank a b l x=rank a b l y → x=y := by
  intro x y hx hy he
  apply Classical.byContradiction; intro hn
  have bad_same : a x ≠ a y := by
    intro ha
    have hb := hs x y
    have hd : degree b l x=degree b l y := by unfold rank at he; rw [ha] at he; omega
    have hk : key a b l x y=key a b l y x := by simp [key,ha,hb,he,hd]
    exact hn (hr x y y x hx hy hy hx hn (Ne.symm hn) hk).1
  have impossible : ∀ p q,p∈l → q∈l → p≠q → a p=false → a q=true → rank a b l p=rank a b l q → False := by
    intro p q hp hq hpq hap haq hpr
    let ll := (l.erase p).erase q
    have hq' : q∈l.erase p := (List.mem_erase_of_ne (Ne.symm hpq)).mpr hq
    have hp' : p∉l.erase p := hnd.not_mem_erase
    have hmem : ∀ z,z∈ll → z∈l ∧ z≠p ∧ z≠q := by
      intro z hz'
      have hzq : z≠q := by intro e; subst z; exact ((hnd.erase p).not_mem_erase) hz'
      have hz'' : z∈l.erase p := (List.mem_erase_of_ne hzq).mp hz'
      have hzp : z≠p := by intro e; subst z; exact hp' hz''
      exact ⟨(List.mem_erase_of_ne hzp).mp hz'',hzp,hzq⟩
    have hsub : ∀ z∈ll,b p z → b q z := by
      intro z hz' hbp
      by_cases hbq : b q z=true
      · exact hbq
      · have hbq' : b q z=false := by cases hh : b q z <;> simp_all
        obtain ⟨hzl,hzp,hzq⟩ := hmem z hz'
        have hk : key a b l p z=key a b l q z := by simp [key,hap,haq,hbp,hbq',hpr,bit]
        exact False.elim (hpq (hr p z q z hp hzl hq hzl (Ne.symm hzp) (Ne.symm hzq) hk).1)
    have hle := List.countP_mono_left (l := ll) (p := b p) (q := b q) hsub
    have h1 := count_erase (b p) l p hp
    have h2 := count_erase (b p) (l.erase p) q hq'
    have h3 := count_erase (b q) l p hp
    have h4 := count_erase (b q) (l.erase p) q hq'
    have hpr' : degree b l p = degree b l q+1 := by simpa [rank,hap,haq,bit] using hpr
    simp [hz,hs p q,bit] at h1 h2 h3 h4
    unfold degree at hpr'
    dsimp [ll] at hle
    omega
  cases hax : a x <;> cases hay : a y
  · exact bad_same (by rw [hax,hay])
  · exact impossible x y hx hy hn hax hay he
  · exact impossible y x hy hx (Ne.symm hn) hay hax he.symm
  · exact bad_same (by rw [hax,hay])

-- A nodup list with injective values on it has a nodup image.
theorem nodup_map_on {V W : Type} (f : V→W) (l : List V) (hn : l.Nodup)
    (hi : ∀ x y,x∈l → y∈l → f x=f y → x=y) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn.2 (fun p q hp hq h => hi p q (by simp [hp]) (by simp [hq]) h)⟩
    intro h
    obtain ⟨y,hy,he⟩ := List.mem_map.mp h
    exact hn.1 ((hi y x (by simp [hy]) (by simp) he) ▸ hy)

theorem range_surj {V : Type} (f : V→Nat) (l : List V) (hn : l.Nodup)
    (hi : ∀ x y,x∈l → y∈l → f x=f y → x=y)
    (hb : ∀ x∈l,f x<l.length) (k : Nat) (hk : k<l.length) : ∃ x∈l,f x=k := by
  apply Classical.byContradiction; intro h
  have hsub : l.map f ⊆ (List.range l.length).erase k := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    have hne : f x≠k := fun e => h ⟨x,hx,e⟩
    exact (List.mem_erase_of_ne hne).mpr (List.mem_range.mpr (hb x hx))
  have he := (nodup_map_on f l hn hi).length_le_of_subset hsub
  rw [List.length_map,List.length_erase_of_mem (List.mem_range.mpr hk),List.length_range] at he
  omega

theorem no_both_extremes {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (hnd : l.Nodup)
    (hn : 2≤l.length) :
    ¬ ((∃ x∈l,rank a b l x=0) ∧ (∃ y∈l,rank a b l y=l.length)) := by
  rintro ⟨⟨x,hx,h0⟩,⟨y,hy,ht⟩⟩
  have hd := degree_lt b l hz y hy
  have hb := bit_le (a y)
  have hxy : x≠y := by intro h; subst y; omega
  have hydeg : degree b l y=l.length-1 := by unfold rank at ht; omega
  have hxdeg : degree b l x=0 := by unfold rank at h0; omega
  have hxz : b x y=false := by
    unfold degree at hxdeg
    have h := (List.countP_eq_zero.mp hxdeg) y hy
    cases e : b x y <;> simp_all
  have hyz : b y x=false := by rw [hs, hxz]
  have h1 := count_erase (b y) l y hy
  have hx' : x∈l.erase y := (List.mem_erase_of_ne hxy).mpr hx
  have h2 := count_erase (b y) (l.erase y) x hx'
  have h3 := List.countP_le_length (l := (l.erase y).erase x) (p := b y)
  rw [List.length_erase_of_mem hx',List.length_erase_of_mem hy] at h3
  simp [hz,hyz,bit] at h1 h2
  unfold degree at hydeg
  omega

-- Complement selected original vertices and selected subdivision vertices.
def compB {V : Type} [DecidableEq V] (b : V→V→Bool) (x y : V) : Bool :=
  if x=y then false else !(b x y)

theorem count_not {V : Type} (p : V→Bool) (l : List V) : l.countP p + l.countP (fun x => !(p x)) = l.length := by
  induction l with
  | nil => simp
  | cons x l ih => cases h : p x <;> simp [List.countP_cons,h] <;> omega

theorem comp_degree {V : Type} [DecidableEq V] (b : V→V→Bool) (l : List V)
    (hz : ∀ x,b x x=false) (hnd : l.Nodup) (x : V) (hx : x∈l) :
    degree b l x + degree (compB b) l x = l.length-1 := by
  have h1 := count_erase (b x) l x hx
  have h2 := count_erase (compB b x) l x hx
  have he : (l.erase x).countP (compB b x) = (l.erase x).countP (fun y => !(b x y)) := by
    apply List.countP_congr
    intro y hy
    have hxy : x≠y := fun e => hnd.not_mem_erase (e ▸ hy)
    simp [compB,hxy]
  have h3 := count_not (b x) (l.erase x)
  rw [List.length_erase_of_mem hx] at h3
  unfold degree
  simp [hz,compB,bit] at h1 h2
  omega

theorem comp_rank {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hz : ∀ x,b x x=false) (hnd : l.Nodup) (x : V) (hx : x∈l) :
    rank a b l x + rank (fun x => !(a x)) (compB b) l x = l.length := by
  have h := comp_degree b l hz hnd x hx
  have hl : 0<l.length := (by cases l <;> simp_all)
  unfold rank
  cases hax : a x <;> simp [hax,bit] <;> omega

theorem comp_resolves {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hz : ∀ x,b x x=false) (hnd : l.Nodup) (hr : Resolves a b l) :
    Resolves (fun x => !(a x)) (compB b) l := by
  intro x y z w hx hy hz' hw hxy hzw he
  apply hr x y z w hx hy hz' hw hxy hzw
  have h1 := comp_rank a b l hz hnd x hx
  have h2 := comp_rank a b l hz hnd z hz'
  have h3 := comp_degree b l hz hnd y hy
  have h4 := comp_degree b l hz hnd w hw
  unfold key at he ⊢
  simp only [Prod.mk.injEq] at he ⊢
  cases hax : a x <;> cases hay : a y <;> cases haz : a z <;> cases haw : a w <;>
    cases hbx : b x y <;> cases hbz : b z w <;>
    simp [hax,hay,haz,haw,hbx,hbz,compB,hxy,hzw,bit] at he ⊢ <;> omega


-- If the ranks are exactly 0,...,n-1, peel off the isolated rank-zero
-- vertex and the rank-(n-1) vertex, which is adjacent to every other
-- vertex except rank zero.  The remaining ranks all drop by one.
theorem forced_structure {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (n : Nat)
    (l : List V) (hl : l.length=n) (hnd : l.Nodup)
    (hi : ∀ x y,x∈l → y∈l → rank a b l x=rank a b l y → x=y)
    (hb : ∀ x∈l,rank a b l x<l.length) :
    (∀ x∈l, a x=true ↔ n≤2*rank a b l x) ∧
    (∀ x y,x∈l → y∈l → x≠y → (b x y=true ↔ n≤rank a b l x+rank a b l y)) := by
  induction n using Nat.strongRecOn generalizing l with
  | ind n ih =>
    by_cases hn : n≤1
    · constructor
      · intro x hx
        have h := hb x hx
        have : rank a b l x=0 := by omega
        have ha : bit (a x)=0 := by unfold rank at this; omega
        rw [(bit_zero _).mp ha]
        simp; omega
      · intro x y hx hy hxy
        have hx' := hb x hx
        have hy' := hb y hy
        exact False.elim (hxy (hi x y hx hy (by omega)))
    · obtain ⟨o,ho,ho0⟩ := range_surj (rank a b l) l hnd hi hb 0 (by omega)
      obtain ⟨t,ht,ht0⟩ := range_surj (rank a b l) l hnd hi hb (n-1) (by omega)
      have hot : o≠t := by intro e; subst t; omega
      have hto : t≠o := Ne.symm hot
      have hdo : degree b l o=0 := by unfold rank at ho0; omega
      have hao : a o=false := (bit_zero _).mp (by unfold rank at ho0; omega)
      have hoz : ∀ y∈l,b o y=false := by
        intro y hy
        unfold degree at hdo
        have h := (List.countP_eq_zero.mp hdo) y hy
        cases e : b o y <;> simp_all
      have htz : b t o=false := by rw [hs,hoz t ht]
      let ll := (l.erase o).erase t
      have ht' : t∈l.erase o := (List.mem_erase_of_ne hto).mpr ht
      have hll : ll.length=n-2 := by
        dsimp [ll]; rw [List.length_erase_of_mem ht',List.length_erase_of_mem ho,hl]; omega
      have hnd' : ll.Nodup := (hnd.erase o).erase t
      have hmem : ∀ y∈ll,y∈l ∧ y≠o ∧ y≠t := by
        intro y hy
        have hyt : y≠t := by intro e; subst y; exact ((hnd.erase o).not_mem_erase) hy
        have hy' : y∈l.erase o := (List.mem_erase_of_ne hyt).mp hy
        have hyo : y≠o := by intro e; subst y; exact hnd.not_mem_erase hy'
        exact ⟨(List.mem_erase_of_ne hyo).mp hy',hyo,hyt⟩
      have htcount : degree b l t=degree b ll t := by
        have h1 := count_erase (b t) l o ho
        have h2 := count_erase (b t) (l.erase o) t ht'
        simp [htz,hz,bit] at h1 h2
        unfold degree; dsimp [ll]; omega
      have hdtle : degree b ll t≤n-2 := by
        have h := List.countP_le_length (l := ll) (p := b t)
        unfold degree; omega
      have hat : a t=true := (bit_one _).mp (by unfold rank at ht0; have h := bit_le (a t); omega)
      have hdt : degree b ll t=ll.length := by unfold rank at ht0; simp [hat,bit] at ht0; omega
      have htu : ∀ y∈ll,b t y=true := by
        unfold degree at hdt
        exact List.countP_eq_length.mp hdt
      have hyll : ∀ y∈l,y≠o → y≠t → y∈ll := by
        intro y hy hyo hyt
        exact (List.mem_erase_of_ne hyt).mpr ((List.mem_erase_of_ne hyo).mpr hy)
      have hshift : ∀ y∈ll,rank a b l y=rank a b ll y+1 := by
        intro y hy
        obtain ⟨hyl,hyo,hyt⟩ := hmem y hy
        have hyoz : b y o=false := by rw [hs,hoz y hyl]
        have hytz : b y t=true := by rw [hs,htu y hy]
        have h1 := count_erase (b y) l o ho
        have h2 := count_erase (b y) (l.erase o) t ht'
        simp [hyoz,hytz,bit] at h1 h2
        unfold rank degree; dsimp [ll]; omega
      have hi' : ∀ x y,x∈ll → y∈ll → rank a b ll x=rank a b ll y → x=y := by
        intro x y hx hy he
        apply hi x y (hmem x hx).1 (hmem y hy).1
        rw [hshift x hx,hshift y hy,he]
      have hb' : ∀ x∈ll,rank a b ll x<ll.length := by
        intro x hx
        have hr := hb x (hmem x hx).1
        have hne : rank a b l x≠rank a b l t := fun e => (hmem x hx).2.2 (hi x t (hmem x hx).1 ht e)
        have hsh := hshift x hx
        omega
      obtain ⟨hc,he⟩ := ih ll.length (by omega) ll rfl hnd' hi' hb'
      constructor
      · intro x hx
        by_cases hxo : x=o
        · subst x; simp [hao,ho0]; omega
        · by_cases hxt : x=t
          · subst x; simp [hat,ht0]; omega
          · have hx' := hyll x hx hxo hxt
            rw [hc x hx']
            have hsh := hshift x hx'
            omega
      · intro x y hx hy hxy
        by_cases hxo : x=o
        · subst x; have h := hb y hy; simp [hoz y hy,ho0]; omega
        · by_cases hyo : y=o
          · subst y; have h := hb x hx; rw [hs,hoz x hx,ho0]; simp; omega
          · by_cases hxt : x=t
            · subst x
              have hyt : y≠t := Ne.symm hxy
              have hy' := hyll y hy hyo hyt
              have hpos : rank a b l y≠0 := by intro e; exact hyo (hi y o hy ho (e.trans ho0.symm))
              simp [htu y hy',ht0]; omega
            · by_cases hyt : y=t
              · subst y
                have hx' := hyll x hx hxo hxt
                have hpos : rank a b l x≠0 := by intro e; exact hxo (hi x o hx ho (e.trans ho0.symm))
                rw [hs,htu x hx',ht0]; simp; omega
              · have hx' := hyll x hx hxo hxt
                have hy' := hyll y hy hyo hyt
                rw [he x y hx' hy' hxy]
                have hxsh := hshift x hx'
                have hysh := hshift y hy'
                omega

theorem bounded_no_resolves {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (hnd : l.Nodup)
    (hn : 3≤l.length) (hb : ∀ x∈l,rank a b l x<l.length) : ¬ Resolves a b l := by
  intro hr
  have hi := rank_injective a b l hs hz hnd hr
  obtain ⟨hc,he⟩ := forced_structure a b hs hz l.length l rfl hnd hi hb
  obtain ⟨o,ho,ho0⟩ := range_surj (rank a b l) l hnd hi hb 0 (by omega)
  obtain ⟨v,hv,hv1⟩ := range_surj (rank a b l) l hnd hi hb 1 (by omega)
  have hov : o≠v := by intro e; subst v; omega
  have hao : a o=false := by have h := hc o ho; rw [ho0] at h; cases e : a o <;> simp_all <;> omega
  have hav : a v=false := by have h := hc v hv; rw [hv1] at h; cases e : a v <;> simp_all <;> omega
  by_cases hn' : l.length≤4
  · obtain ⟨w,hw,hw2⟩ := range_surj (rank a b l) l hnd hi hb 2 (by omega)
    have how : o≠w := by intro e; subst w; omega
    have haw : a w=true := (hc w hw).mpr (by omega)
    have hbow : b o w=false := by have h := he o w ho hw how; rw [ho0,hw2] at h; cases e : b o w <;> simp_all <;> omega
    have hbvo : b v o=false := by have h := he v o hv ho (Ne.symm hov); rw [hv1,ho0] at h; cases e : b v o <;> simp_all <;> omega
    have hdo : degree b l o=0 := by unfold rank at ho0; omega
    have hdw : degree b l w=1 := by unfold rank at hw2; simp [haw,bit] at hw2; omega
    have hk : key a b l o w=key a b l v o := by simp [key,hao,hav,haw,ho0,hv1,hbow,hbvo,hdo,hdw,bit]
    exact hov (hr o w v o ho hw hv ho how (Ne.symm hov) hk).1
  · let t := (l.length-1)/2
    have ht : 2≤t := by dsimp [t]; omega
    have ht2 : t+2<l.length := by dsimp [t]; omega
    have htlo : 2*t<l.length := by dsimp [t]; omega
    have hthi : l.length≤2*(t+2) := by dsimp [t]; omega
    obtain ⟨x,hx,hxt⟩ := range_surj (rank a b l) l hnd hi hb t (by omega)
    obtain ⟨y,hy,hyt⟩ := range_surj (rank a b l) l hnd hi hb (t+2) ht2
    have hoy : o≠y := by intro e; subst y; omega
    have hvx : v≠x := by intro e; subst x; omega
    have hax : a x=false := by have h := hc x hx; rw [hxt] at h; cases e : a x <;> simp_all <;> omega
    have hay : a y=true := (hc y hy).mpr (by omega)
    have hboy : b o y=false := by have h := he o y ho hy hoy; rw [ho0,hyt] at h; cases e : b o y <;> simp_all <;> omega
    have hbvx : b v x=false := by have h := he v x hv hx hvx; rw [hv1,hxt] at h; cases e : b v x <;> simp_all <;> omega
    have hdx : degree b l x=t := by unfold rank at hxt; simpa [hax,bit] using hxt
    have hdy : degree b l y=t+1 := by unfold rank at hyt; simp [hay,bit] at hyt; omega
    have hk : key a b l o y=key a b l v x := by
      simp [key,hao,hav,hax,hay,ho0,hv1,hboy,hbvx,hdx,hdy,bit]
    exact hov (hr o y v x ho hy hv hx hoy hvx hk).1

/-- The incidence-key map of every landmark subset of a once-subdivided
complete graph of order at least 3 is noninjective.  The list enumerates
original vertices without repetitions; b represents unordered selected
subdivision vertices.  See the histogram bridge below. -/
theorem subdivision_key_obstruction {V : Type} [DecidableEq V] (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (hnd : l.Nodup)
    (hn : 3≤l.length) : ¬ Resolves a b l := by
  intro hr
  by_cases ht : ∃ x∈l, rank a b l x=l.length
  · have hnot := no_both_extremes a b l hs hz hnd (by omega)
    have hpos : ∀ x∈l, 0<rank a b l x := by
      intro x hx
      apply Classical.byContradiction; intro h
      exact hnot ⟨⟨x,hx,by omega⟩,ht⟩
    have hs' : ∀ x y,compB b x y=compB b y x := by
      intro x y; by_cases e : x=y
      · subst y; rfl
      · simp [compB,e,Ne.symm e,hs x y]
    have hz' : ∀ x,compB b x x=false := by intro x; simp [compB]
    have hb' : ∀ x∈l,rank (fun x => !(a x)) (compB b) l x<l.length := by
      intro x hx
      have h := comp_rank a b l hz hnd x hx
      have hp := hpos x hx
      omega
    exact bounded_no_resolves _ _ l hs' hz' hnd hn hb' (comp_resolves a b l hz hnd hr)
  · have hb : ∀ x∈l,rank a b l x<l.length := by
      intro x hx
      have h := rank_le a b l hz x hx
      have hne : rank a b l x≠l.length := fun e => ht ⟨x,hx,e⟩
      omega
    exact bounded_no_resolves a b l hs hz hnd hn hb hr

#print axioms forced_structure
#print axioms subdivision_key_obstruction

section Histogram
variable {V : Type} [DecidableEq V]

-- One orientation of each unordered pair, with no pair of equal endpoints
-- when l has no repetitions.
def pairs : List V → List (V × V)
  | [] => []
  | x::xs => xs.map (fun y => (x,y)) ++ pairs xs

def incident (x : V) (p : V×V) : Bool := decide (x=p.1 ∨ x=p.2)
def exactPair (x y : V) (p : V×V) : Bool := incident x p && incident y p

theorem pair_members (l : List V) (hnd : l.Nodup) (p : V×V) (hp : p∈pairs l) :
    p.1∈l ∧ p.2∈l ∧ p.1≠p.2 := by
  induction l with
  | nil => simp [pairs] at hp
  | cons z zs ih =>
    rw [List.nodup_cons] at hnd
    simp only [pairs,List.mem_append,List.mem_map] at hp
    rcases hp with ⟨w,hw,rfl⟩ | hp
    · simp [hw]; intro e; exact hnd.1 (e.symm ▸ hw)
    · obtain ⟨h1,h2,h3⟩ := ih hnd.2 hp
      exact ⟨List.mem_cons_of_mem _ h1,List.mem_cons_of_mem _ h2,h3⟩

theorem count_single (l : List V) (hnd : l.Nodup) (f : V→Bool) (x : V) :
    l.countP (fun z => decide (x=z) && f z) = if x∈l then bit (f x) else 0 := by
  induction l with
  | nil => simp
  | cons z zs ih =>
    rw [List.nodup_cons] at hnd
    by_cases h : x=z
    · subst z; simp [List.countP_cons,ih hnd.2,hnd.1,bit]
    · simp [List.countP_cons,h,ih hnd.2]

theorem incident_count (l : List V) (hnd : l.Nodup) (b : V→V→Bool)
    (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (x : V) :
    (pairs l).countP (fun p => incident x p && b p.1 p.2) =
      if x∈l then degree b l x else 0 := by
  induction l with
  | nil => simp [pairs]
  | cons z zs ih =>
    rw [List.nodup_cons] at hnd
    simp only [pairs,List.countP_append,List.countP_map,Function.comp_def,ih hnd.2]
    by_cases h : x=z
    · subst z
      simp [incident,hnd.1,degree,List.countP_cons,hz]
    · have hrow : zs.countP (fun y => incident x (z,y) && b z y) =
          if x∈zs then bit (b z x) else 0 := by
        simp only [incident,Prod.fst,Prod.snd,h,false_or]
        exact count_single zs hnd.2 (b z) x
      rw [hrow]
      simp only [List.mem_cons,h,false_or]
      by_cases hx : x∈zs
      · simp [hx,degree,List.countP_cons,hs z x,bit,Nat.add_comm]
      · simp [hx]

theorem exact_pair_count (l : List V) (hnd : l.Nodup) (b : V→V→Bool)
    (hs : ∀ x y,b x y=b y x) (x y : V) (hxy : x≠y) :
    (pairs l).countP (fun p => exactPair x y p && b p.1 p.2) =
      if x∈l ∧ y∈l then bit (b x y) else 0 := by
  induction l with
  | nil => simp [pairs]
  | cons z zs ih =>
    rw [List.nodup_cons] at hnd
    simp only [pairs,List.countP_append,List.countP_map,Function.comp_def,ih hnd.2]
    by_cases hx : x=z
    · subst z
      have hrow : zs.countP (fun w => exactPair x y (x,w) && b x w) =
          if y∈zs then bit (b x y) else 0 := by
        simp only [exactPair,incident,Prod.fst,Prod.snd,ne_comm.mp hxy, false_or,true_or,decide_true,true_and]
        exact count_single zs hnd.2 (b x) y
      rw [hrow]; simp [hnd.1,List.mem_cons,Ne.symm hxy]
    · by_cases hy : y=z
      · subst z
        have hrow : zs.countP (fun w => exactPair x y (y,w) && b y w) =
            if x∈zs then bit (b y x) else 0 := by
          simp only [exactPair,incident,Prod.fst,Prod.snd,hx,false_or,true_or,decide_true,Bool.and_true]
          exact count_single zs hnd.2 (b y) x
        rw [hrow]; simp [hnd.1,List.mem_cons,hx,hs y x]
      · have hrow : zs.countP (fun w => exactPair x y (z,w) && b z w) = 0 := by
          apply List.countP_eq_zero.mpr
          intro w hw
          simp [exactPair,incident,hx,hy]
          intro h1 h2; exact False.elim (hxy (h1.trans h2.symm))
        rw [hrow]; simp [List.mem_cons,hx,hy]

-- Exact graph edge distance formula, as a natural number in 0,...,3.
-- For the edge orig(x)--sub({x,y}), the first original endpoint has
-- distance zero, the other one distance one, and others distance two.
def odist (x y z : V) : Nat := if z=x then 0 else if z=y then 1 else 2
-- For a subdivision landmark, distances are zero on {x,y}, one if
-- incident to x, two if incident to y, and three otherwise.
def sdist (x y : V) (p : V×V) : Nat :=
  if exactPair x y p then 0 else if incident x p then 1 else if incident y p then 2 else 3

def distanceList (a : V→Bool) (b : V→V→Bool) (l : List V) (x y : V) : List Nat :=
  ((l.filter a).map (odist x y)) ++ (((pairs l).filter (fun p => b p.1 p.2)).map (sdist x y))

def summary (ds : List Nat) (A : Nat) : Nat × Nat × Int :=
  (ds.countP (fun d => d==0), ds.countP (fun d => d≤1),
    (ds.countP (fun d => d==0 || d==2) : Int)-A)

theorem odist_zero (x y z : V) : (odist x y z == 0) = decide (x=z) := by
  by_cases h : z=x
  · subst z; simp [odist]
  · by_cases k : z=y
    · subst z; simp [odist,h,Ne.symm h]
    · simp [odist,h,k,Ne.symm h]
theorem odist_le_one (x y z : V) : decide (odist x y z ≤ 1) = decide (x=z ∨ y=z) := by
  by_cases h : z=x
  · subst z; simp [odist]
  · by_cases k : z=y
    · subst z; simp [odist,h,Ne.symm h]
    · simp [odist,h,k,Ne.symm h,Ne.symm k]
theorem odist_zero_two (x y z : V) (hxy : x≠y) :
    ((odist x y z == 0) || (odist x y z == 2)) = !(decide (y=z)) := by
  by_cases h : z=x
  · subst z; simp [odist,Ne.symm hxy]
  · by_cases k : z=y
    · subst z; simp [odist,h]
    · simp [odist,h,k,Ne.symm k]
theorem sdist_zero (x y : V) (p : V×V) : (sdist x y p == 0) = exactPair x y p := by
  unfold sdist; cases h : exactPair x y p <;> cases hx : incident x p <;> cases hy : incident y p <;> simp [h,hx,hy]
theorem sdist_le_one (x y : V) (p : V×V) : decide (sdist x y p ≤ 1) = incident x p := by
  unfold sdist exactPair; cases hx : incident x p <;> cases hy : incident y p <;> simp [hx,hy]
theorem sdist_zero_two (x y : V) (p : V×V) :
    ((sdist x y p == 0) || (sdist x y p == 2)) = incident y p := by
  unfold sdist exactPair; cases hx : incident x p <;> cases hy : incident y p <;> simp [hx,hy]


theorem count_disjoint_or {U : Type} (l : List U) (p q : U→Bool)
    (h : ∀ x∈l, p x=true → q x=false) :
    l.countP (fun x => p x || q x) = l.countP p + l.countP q := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have h' := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have hx := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp_all [List.countP_cons] <;> omega

theorem orig_le_count (a : V→Bool) (l : List V) (hnd : l.Nodup) (x y : V)
    (hx : x∈l) (hy : y∈l) (hxy : x≠y) :
    l.countP (fun z => decide (x=z ∨ y=z) && a z) = bit (a x)+bit (a y) := by
  have h := count_disjoint_or l (fun z => decide (x=z) && a z) (fun z => decide (y=z) && a z) (by
    intro z hz h1; simp at h1; have e := h1.1; subst z; simp [Ne.symm hxy])
  have he : l.countP (fun z => decide (x=z ∨ y=z) && a z) =
      l.countP (fun z => (decide (x=z) && a z) || (decide (y=z) && a z)) := by
    apply List.countP_congr; intro z hz
    simp; constructor
    · rintro ⟨h|h,ha⟩ <;> simp [h,ha]
    · rintro (⟨h,ha⟩|⟨h,ha⟩) <;> simp [h,ha]
  rw [he,h,count_single l hnd a x,count_single l hnd a y]
  simp [hx,hy]

theorem orig_zero_two_count (a : V→Bool) (l : List V) (hnd : l.Nodup) (y : V) (hy : y∈l) :
    l.countP (fun z => !(decide (y=z)) && a z) + bit (a y) = l.countP a := by
  have h := count_disjoint_or l (fun z => !(decide (y=z)) && a z) (fun z => decide (y=z) && a z) (by
    intro z hz h1; simp at h1; simp [h1.1])
  have he : l.countP (fun z => (!(decide (y=z)) && a z) || (decide (y=z) && a z)) = l.countP a := by
    apply List.countP_congr; intro z hz; by_cases h : y=z <;> simp [h]
  rw [he,count_single l hnd a y] at h
  simpa [hy] using h.symm

/-- The three features of the actual distance multiset agree with the
incidence key.  All selected subdivision vertices are counted once, not
as two directed edges; exactPair is counted using the Nodup original list. -/
theorem histogram_key (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hnd : l.Nodup) (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false)
    (x y : V) (hx : x∈l) (hy : y∈l) (hxy : x≠y) :
    summary (distanceList a b l x y) (l.countP a) = key a b l x y := by
  unfold summary distanceList key
  simp only [List.countP_append,List.countP_map,List.countP_filter,Function.comp_def]
  simp only [odist_zero_two x y _ hxy,sdist_zero_two]
  simp only [odist_zero,odist_le_one,sdist_zero,sdist_le_one]
  rw [count_single l hnd a x,orig_le_count a l hnd x y hx hy hxy,
    exact_pair_count l hnd b hs x y hxy,incident_count l hnd b hs hz x,incident_count l hnd b hs hz y]
  simp only [hx,hy,and_self,ite_true]
  have hh := orig_zero_two_count a l hnd y hy
  unfold rank
  simp only [Prod.mk.injEq]
  generalize he : l.countP (fun z => !(decide (y=z)) && a z) = m at hh ⊢
  constructor
  · trivial
  · constructor <;> omega

theorem distanceList_bounded (a : V→Bool) (b : V→V→Bool) (l : List V) (x y : V) :
    ∀ d∈distanceList a b l x y,d≤3 := by
  intro d hd
  simp only [distanceList,List.mem_append,List.mem_map] at hd
  rcases hd with ⟨z,hz,rfl⟩|⟨p,hp,rfl⟩
  · unfold odist; split <;> (try split) <;> omega
  · unfold sdist
    split
    · omega
    · split
      · omega
      · split <;> omega

theorem distanceList_length (a : V→Bool) (b : V→V→Bool) (l : List V) (x y : V) :
    (distanceList a b l x y).length = (l.filter a).length + ((pairs l).filter (fun p => b p.1 p.2)).length := by simp [distanceList]

-- Four possible distances; three independent counts and the total
-- determine their multiplicities.  Thus equality of summaries implies
-- equality as multisets, with the exact source's unlabeled semantics.
theorem bounded_summary_perm (u v : List Nat) (A : Nat)
    (hu : ∀ x∈u,x≤3) (hv : ∀ x∈v,x≤3) (hl : u.length=v.length)
    (he : summary u A=summary v A) : u.Perm v := by
  have hcount : ∀ l : List Nat,(∀ x∈l,x≤3) →
      l.countP (fun d => d==0) = l.count 0 ∧
      l.countP (fun d => d≤1) = l.count 0+l.count 1 ∧
      l.countP (fun d => d==0 || d==2) = l.count 0+l.count 2 ∧
      l.length=l.count 0+l.count 1+l.count 2+l.count 3 := by
    intro l hh
    induction l with
    | nil => simp
    | cons x xs ih =>
      have hx := hh x (by simp)
      have ih' := ih (fun z hz => hh z (by simp [hz]))
      obtain ⟨h0,h1,h2,h3⟩ := ih'
      have hx' : x=0 ∨ x=1 ∨ x=2 ∨ x=3 := by omega
      rcases hx' with rfl|rfl|rfl|rfl <;> simp [List.countP_cons,List.count_cons] <;> omega
  obtain ⟨u0,u1,u2,u3⟩ := hcount u hu
  obtain ⟨v0,v1,v2,v3⟩ := hcount v hv
  unfold summary at he
  simp only [Prod.mk.injEq] at he
  have e0 : u.count 0=v.count 0 := by omega
  have e1 : u.count 1=v.count 1 := by omega
  have e2 : u.count 2=v.count 2 := by omega
  have e3 : u.count 3=v.count 3 := by omega
  apply List.perm_iff_count.mpr
  intro x
  by_cases hx : x≤3
  · have hh : x=0 ∨ x=1 ∨ x=2 ∨ x=3 := by omega
    rcases hh with rfl|rfl|rfl|rfl <;> assumption
  · have hnu : x∉u := by intro h; exact hx (hu x h)
    have hnv : x∉v := by intro h; exact hx (hv x h)
    rw [List.count_eq_zero.mpr hnu,List.count_eq_zero.mpr hnv]

/-- Any two equal incidence keys produce equal distance multisets. -/
theorem key_equal_distance_perm (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hnd : l.Nodup) (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false)
    (x y z w : V) (hx : x∈l) (hy : y∈l) (hzz : z∈l) (hw : w∈l)
    (hxy : x≠y) (hzw : z≠w) (he : key a b l x y=key a b l z w) :
    (distanceList a b l x y).Perm (distanceList a b l z w) := by
  apply bounded_summary_perm _ _ (l.countP a) (distanceList_bounded a b l x y) (distanceList_bounded a b l z w)
  · rw [distanceList_length,distanceList_length]
  · rw [histogram_key a b l hnd hs hz x y hx hy hxy,histogram_key a b l hnd hs hz z w hzz hw hzw,he]

/-- The actual distance lists of some two different edges have the same
multiset for every choice of original and subdivision landmarks. -/
theorem subdivision_edge_multiset_infinite (a : V→Bool) (b : V→V→Bool) (l : List V)
    (hnd : l.Nodup) (hs : ∀ x y,b x y=b y x) (hz : ∀ x,b x x=false) (hn : 3≤l.length) :
    ¬ (∀ x y z w,x∈l → y∈l → z∈l → w∈l → x≠y → z≠w →
      (distanceList a b l x y).Perm (distanceList a b l z w) → x=z ∧ y=w) := by
  intro h
  apply subdivision_key_obstruction a b l hs hz hnd hn
  intro x y z w hx hy hzz hw hxy hzw he
  exact h x y z w hx hy hzz hw hxy hzw (key_equal_distance_perm a b l hnd hs hz x y z w hx hy hzz hw hxy hzw he)

#print axioms histogram_key
#print axioms subdivision_edge_multiset_infinite
end Histogram

section GraphMetric
variable {V : Type} [DecidableEq V]

-- Ordered representatives of the subdivision vertices are allowed here.
-- sub u v and sub v u denote the same vertex; the distance formula is
-- invariant under the reversal.  The list `pairs` chooses one representative.
inductive Vertex (V : Type) where
  | orig : V → Vertex V
  | sub : V → V → Vertex V

def value (x y : V) : Vertex V → Nat
  | .orig z => odist x y z
  | .sub u v => sdist x y (u,v)

inductive Adj (l : List V) : Vertex V → Vertex V → Prop
  | os {z u v : V} : z∈l → u∈l → v∈l → u≠v → (z=u ∨ z=v) → Adj l (.orig z) (.sub u v)
  | so {z u v : V} : z∈l → u∈l → v∈l → u≠v → (z=u ∨ z=v) → Adj l (.sub u v) (.orig z)

inductive Reaches (l : List V) (x y : V) : Vertex V → Nat → Prop
  | atOrig : Reaches l x y (.orig x) 0
  | atSub : Reaches l x y (.sub x y) 0
  | atSubRev : Reaches l x y (.sub y x) 0
  | step {u v : Vertex V} {n : Nat} : Adj l u v → Reaches l x y v n → Reaches l x y u (n+1)

-- Reversing the representative does not change adjacency or distance.
theorem incident_reverse (x u v : V) : incident x (u,v) = incident x (v,u) := by
  unfold incident; simp only [Prod.fst,Prod.snd]; simp [or_comm]
theorem sdist_reverse (x y u v : V) : sdist x y (u,v)=sdist x y (v,u) := by
  unfold sdist exactPair
  rw [incident_reverse x u v,incident_reverse y u v]

theorem os_lipschitz (x y z u v : V) (hxy : x≠y) (huv : u≠v) (hi : z=u ∨ z=v) :
    odist x y z ≤ sdist x y (u,v)+1 ∧ sdist x y (u,v) ≤ odist x y z+1 := by
  by_cases hx : z=x
  · subst z
    have hi' : incident x (u,v)=true := by simpa [incident] using hi
    cases hy : incident y (u,v) <;> simp [odist,sdist,exactPair,hi',hy]
  · by_cases hy : z=y
    · subst z
      have hi' : incident y (u,v)=true := by simpa [incident] using hi
      cases h : incident x (u,v) <;> simp [odist,sdist,exactPair,hi',h,hx]
    · have hnot : exactPair x y (u,v)=false := by
        cases h : exactPair x y (u,v)
        · rfl
        · simp [exactPair,incident] at h
          obtain ⟨h1,h2⟩ := h
          rcases hi with rfl|rfl <;> rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> simp_all
      cases h1 : incident x (u,v) <;> cases h2 : incident y (u,v) <;> simp [odist,sdist,hx,hy,hnot,h1,h2]

theorem walk_lower (l : List V) (x y : V) (hxy : x≠y) (z : Vertex V) (n : Nat)
    (hr : Reaches l x y z n) : value x y z≤n := by
  induction hr with
  | atOrig => simp [value,odist]
  | atSub => simp [value,sdist,exactPair,incident]
  | atSubRev => simp [value,sdist,exactPair,incident]
  | step ha hr ih =>
    cases ha with
    | os hz hu hv huv hi => have h := os_lipschitz x y _ _ _ hxy huv hi; simp only [value] at ih ⊢; omega
    | so hz hu hv huv hi => have h := os_lipschitz x y _ _ _ hxy huv hi; simp only [value] at ih ⊢; omega

-- All exhibited upper-bound walks use only original vertices in l and
-- subdivision vertices of distinct pairs in l.
theorem orig_reaches (l : List V) (x y z : V) (hx : x∈l) (hy : y∈l) (hz : z∈l)
    (hxy : x≠y) : Reaches l x y (.orig z) (odist x y z) := by
  by_cases h : z=x
  · subst z; simpa [odist] using (Reaches.atOrig : Reaches l x y (.orig x) 0)
  · by_cases k : z=y
    · subst z
      simp only [odist,h,ite_false,ite_eq_left rfl]
      exact Reaches.step (Adj.os hy hx hy hxy (Or.inr rfl)) Reaches.atSub
    · simp [odist,h,k]
      exact Reaches.step (Adj.os hz hx hz (Ne.symm h) (Or.inr rfl))
        (Reaches.step (Adj.so hx hx hz (Ne.symm h) (Or.inl rfl)) Reaches.atOrig)

theorem sub_reaches (l : List V) (x y u v : V) (hx : x∈l) (hy : y∈l) (hu : u∈l) (hv : v∈l)
    (hxy : x≠y) (huv : u≠v) : Reaches l x y (.sub u v) (sdist x y (u,v)) := by
  cases h1 : incident x (u,v) <;> cases h2 : incident y (u,v)
  · have hxu : x≠u := by simp [incident] at h1; exact h1.1
    have hux : u≠x := Ne.symm hxu
    have huy : u≠y := by simp [incident] at h2; exact Ne.symm h2.1
    have h := orig_reaches l x y u hx hy hu hxy
    simp [odist,hux,huy] at h
    simp [sdist,exactPair,h1,h2]
    exact Reaches.step (Adj.so hu hu hv huv (Or.inl rfl)) h
  · have hi : y=u ∨ y=v := by simpa [incident] using h2
    simp [sdist,exactPair,h1,h2]
    exact Reaches.step (Adj.so hy hu hv huv hi) (Reaches.step (Adj.os hy hx hy hxy (Or.inr rfl)) Reaches.atSub)
  · have hi : x=u ∨ x=v := by simpa [incident] using h1
    simp [sdist,exactPair,h1,h2]
    exact Reaches.step (Adj.so hx hu hv huv hi) Reaches.atOrig
  · have hi : x=u ∨ x=v := by simpa [incident] using h1
    have hj : y=u ∨ y=v := by simpa [incident] using h2
    simp [sdist,exactPair,h1,h2]
    rcases hi with hi|hi <;> rcases hj with hj|hj
    · exact False.elim (hxy (hi.trans hj.symm))
    · subst u; subst v; exact Reaches.atSub
    · subst u; subst v; exact Reaches.atSubRev
    · exact False.elim (hxy (hi.trans hj.symm))

-- This is the least length of a walk to either endpoint of the edge,
-- not merely a numerical assignment to landmarks.
theorem orig_graph_distance (l : List V) (x y z : V) (hx : x∈l) (hy : y∈l) (hz : z∈l) (hxy : x≠y) :
    Reaches l x y (.orig z) (odist x y z) ∧
      ∀ n, Reaches l x y (.orig z) n → odist x y z≤n := by
  exact ⟨orig_reaches l x y z hx hy hz hxy,fun n h => walk_lower l x y hxy _ n h⟩
theorem sub_graph_distance (l : List V) (x y u v : V) (hx : x∈l) (hy : y∈l) (hu : u∈l) (hv : v∈l)
    (hxy : x≠y) (huv : u≠v) : Reaches l x y (.sub u v) (sdist x y (u,v)) ∧
      ∀ n, Reaches l x y (.sub u v) n → sdist x y (u,v)≤n := by
  exact ⟨sub_reaches l x y u v hx hy hu hv hxy huv,fun n h => walk_lower l x y hxy _ n h⟩

#print axioms orig_graph_distance
#print axioms sub_graph_distance
end GraphMetric
end Subdivision24
