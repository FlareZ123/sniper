import Std
namespace Endpoint16

variable {α : Type} [DecidableEq α]

-- A rank is the position of a present label in a duplicate-free order.
def rk (l : List α) (x : α) : Nat := l.idxOf x

def low (p : Nat) (l : List α) (x : α) : Prop := x ∈ l ∧ rk l x < p

def high (q : Nat) (l : List α) (x : α) : Prop := x ∈ l ∧ l.length - q ≤ rk l x

def clip (p q n t : Nat) : Nat := max (p-1) (min (n-q) t)

def crk (p q : Nat) (l : List α) (x : α) : Nat := clip p q l.length (rk l x)

-- Equality of these clipped ranks for all present labels is exactly equality
-- of low and high sets and of the intermediate order (see manuscript).
def CE (p q : Nat) (l r : List α) : Prop :=
  ∀ x ∈ l, crk p q l x = crk p q r x

theorem rk_lt {l : List α} {x : α} (h : x ∈ l) : rk l x < l.length :=
  List.idxOf_lt_length_of_mem h

theorem rk_inj {l : List α} {x y : α} (hx : x ∈ l) (hy : y ∈ l)
    (h : rk l x = rk l y) : x = y := by
  have h1 := List.getElem_idxOf (List.idxOf_lt_length_of_mem hx)
  have h2 := List.getElem_idxOf (List.idxOf_lt_length_of_mem hy)
  unfold rk at h
  have e1 : l[l.idxOf x]? = some x := by rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem hx), h1]
  have e2 : l[l.idxOf y]? = some y := by rw [List.getElem?_eq_getElem (List.idxOf_lt_length_of_mem hy), h2]
  rw [h, e2] at e1
  exact Option.some.inj e1.symm

theorem mem_take_iff_rk {l : List α} (hn : l.Nodup) {x : α} {k : Nat} :
    x ∈ l.take k ↔ x ∈ l ∧ rk l x < k := by
  constructor
  · intro h
    rcases List.mem_take_iff_getElem.mp h with ⟨i, hi, hix⟩
    have hilt : i < l.length := by omega
    have he := hn.idxOf_getElem i hilt
    rw [hix] at he
    exact ⟨List.mem_of_mem_take h, by unfold rk; omega⟩
  · rintro ⟨h, hk⟩
    exact List.mem_take_iff_getElem.mpr ⟨rk l x, by have := rk_lt h; omega, List.getElem_idxOf (rk_lt h)⟩

theorem rk_erase {l : List α} (hn : l.Nodup) {x y : α}
    (hx : x ∈ l) (hy : y ∈ l) (hxy : x ≠ y) :
    rk (l.erase y) x = rk l x - (if rk l y < rk l x then 1 else 0) := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    have hna := (List.nodup_cons.mp hn).1
    have hnl := (List.nodup_cons.mp hn).2
    by_cases hax : a = x
    · subst a
      have hy' : y ∈ l := by simpa [Ne.symm hxy] using hy
      simp [rk, hxy, List.idxOf_cons]
    · by_cases hay : a = y
      · subst a
        have hx' : x ∈ l := by simpa [hxy] using hx
        simp [rk, List.idxOf_cons, Ne.symm hxy]
      · have hx' : x ∈ l := by simpa [Ne.symm hax] using hx
        have hy' : y ∈ l := by simpa [Ne.symm hay] using hy
        have hh := ih hnl hx' hy'
        simp [rk, List.idxOf_cons, hay, hax] at hh ⊢
        -- Both ranks were shifted by the common head.
        by_cases hcmp : l.idxOf y < l.idxOf x <;> simp [hcmp] at hh ⊢ <;> omega

theorem clip_low {p q n t : Nat} (hp : 0 < p) (h : p+q ≤ n) :
    clip p q n t = p-1 ↔ t < p := by
  unfold clip
  omega

theorem clip_high {p q n t : Nat} (hp : 0 < p) (h : p+q ≤ n) :
    clip p q n t = n-q ↔ n-q ≤ t := by
  unfold clip
  omega

theorem clip_mid {p q n t : Nat} (hlo : p ≤ t) (hhi : t < n-q) :
    clip p q n t = t := by unfold clip; omega

theorem clip_strict {p q n a b : Nat} (hp : 0 < p) (h : p+q ≤ n)
    (_hab : a ≠ b) (hlo : ¬(a < p ∧ b < p))
    (hhi : ¬(n-q ≤ a ∧ n-q ≤ b)) :
    clip p q n a < clip p q n b ↔ a < b := by
  unfold clip
  omega

theorem CE_low {p q : Nat} {l r : List α} {x : α}
    (hp : 0 < p) (h : p+q ≤ l.length) (hlen : l.length = r.length)
    (hc : CE p q l r) (hx : x ∈ l) (hy : x ∈ r) :
    low p l x ↔ low p r x := by
  have hc' := hc x hx
  unfold crk at hc'
  rw [← hlen] at hc'
  unfold low
  rw [← clip_low (p:=p) (q:=q) (n:=l.length) (t:=rk l x) hp h,
      ← clip_low (p:=p) (q:=q) (n:=l.length) (t:=rk r x) hp h, hc']
  simp [hx,hy]

theorem CE_high {p q : Nat} {l r : List α} {x : α}
    (hp : 0 < p) (h : p+q ≤ l.length) (hlen : l.length = r.length)
    (hc : CE p q l r) (hx : x ∈ l) (hy : x ∈ r) :
    high q l x ↔ high q r x := by
  have hc' := hc x hx
  unfold crk at hc'
  rw [← hlen] at hc'
  unfold high
  rw [← hlen, ← clip_high (p:=p) (q:=q) (n:=l.length) (t:=rk l x) hp h,
      ← clip_high (p:=p) (q:=q) (n:=l.length) (t:=rk r x) hp h, hc']
  simp [hx,hy]

theorem mem_drop_iff_rk {l : List α} (hn : l.Nodup) {x : α} {k : Nat} :
    x ∈ l.drop k ↔ x ∈ l ∧ k ≤ rk l x := by
  constructor
  · intro h
    rcases List.mem_drop_iff_getElem.mp h with ⟨i, hi, hix⟩
    have he := hn.idxOf_getElem (k+i) (by omega)
    rw [hix] at he
    exact ⟨List.mem_of_mem_drop h, by unfold rk; omega⟩
  · rintro ⟨h, hk⟩
    have hlt := rk_lt h
    have he : k + (rk l x-k) = rk l x := by omega
    refine List.mem_drop_iff_getElem.mpr ⟨rk l x-k, by omega, ?_⟩
    have hh : l[k+(rk l x-k)]? = some x := by
      rw [he, List.getElem?_eq_getElem hlt]
      exact congrArg some (List.getElem_idxOf hlt)
    rw [List.getElem?_eq_getElem (by omega)] at hh
    exact Option.some.inj hh

-- Deleting an unrelated point preserves each strict comparison.
theorem erase_lt_iff {l : List α} (hn : l.Nodup) {x y z : α}
    (hx : x ∈ l) (hy : y ∈ l) (hz : z ∈ l) (hxz : x ≠ z) (hyz : y ≠ z) :
    rk (l.erase z) x < rk (l.erase z) y ↔ rk l x < rk l y := by
  have h1 := rk_erase hn hx hz hxz
  have h2 := rk_erase hn hy hz hyz
  have h3 : rk l x ≠ rk l z := fun e => hxz (rk_inj hx hz e)
  have h4 : rk l y ≠ rk l z := fun e => hyz (rk_inj hy hz e)
  rw [h1,h2]
  split <;> split <;> omega

-- A middle point can become the first or last tied rank on one deletion,
-- but its actual numerical rank is still not changed by clipping.
theorem clip_erase_mid {l : List α} (hn : l.Nodup) {p q : Nat} {x z : α}
    (hx : x ∈ l) (hz : z ∈ l) (hxz : x ≠ z)
    (hlo : p ≤ rk l x) (hhi : rk l x < l.length-q) :
    crk p q (l.erase z) x = rk (l.erase z) x := by
  unfold crk clip
  have hr := rk_erase hn hx hz hxz
  rw [List.length_erase_of_mem hz]
  split at hr <;> omega

theorem rank_eq_of_predecessors {l r : List α} (hl : l.Nodup) (hr : r.Nodup)
    {x : α} (hx : x ∈ l) (hy : x ∈ r)
    (hc : ∀ y, (y ∈ l ∧ rk l y < rk l x) ↔ (y ∈ r ∧ rk r y < rk r x)) :
    rk l x = rk r x := by
  have hperm := (List.perm_ext_iff_of_nodup (hl.sublist (List.take_sublist (rk l x) l)) (hr.sublist (List.take_sublist (rk r x) r))).mpr
    (fun y => by rw [mem_take_iff_rk hl, mem_take_iff_rk hr]; exact hc y)
  have hh := hperm.length_eq
  rw [List.length_take, List.length_take] at hh
  have := rk_lt hx
  have := rk_lt hy
  omega

-- This is a converse to the endpoint/middle characterization, stated on
-- actual duplicate-free lists of the same domain.
theorem CE_of_blocks {l r : List α} {p q : Nat}
    (hl : l.Nodup) (hr : r.Nodup) (hdom : ∀ x, x ∈ l ↔ x ∈ r)
    (hp : 0 < p) (hroom : p+q ≤ l.length)
    (hlo : ∀ x, low p l x ↔ low p r x)
    (hhi : ∀ x, high q l x ↔ high q r x)
    (hmid : ∀ x ∈ l, ∀ y ∈ l, ¬ low p l x → ¬ high q l x →
        ¬ low p l y → ¬ high q l y → (rk l x < rk l y ↔ rk r x < rk r y)) :
    CE p q l r := by
  have hlen := ((List.perm_ext_iff_of_nodup hl hr).mpr hdom).length_eq
  intro x hx
  have hx' := (hdom x).mp hx
  by_cases hxl : low p l x
  · have hh1 := (clip_low (q:=q) (t:=rk l x) hp hroom).mpr hxl.2
    have hh2 := (clip_low (q:=q) (n:=r.length) (t:=rk r x) hp (by omega)).mpr ((hlo x).mp hxl).2
    unfold crk
    rw [hh1,hh2]
  by_cases hxh : high q l x
  · have hh1 := (clip_high (p:=p) hp hroom).mpr hxh.2
    have hh2 := (clip_high (p:=p) (n:=r.length) hp (by omega)).mpr ((hhi x).mp hxh).2
    unfold crk
    rw [hh1,hh2,hlen]
  have h1 : p ≤ rk l x := by simpa [low,hx] using hxl
  have h2 : rk l x < l.length-q := by simpa only [high,hx,true_and,Nat.not_le] using hxh
  have hxl' : ¬ low p r x := fun h => hxl ((hlo x).mpr h)
  have hxh' : ¬ high q r x := fun h => hxh ((hhi x).mpr h)
  have h3 : p ≤ rk r x := by simpa [low,hx'] using hxl'
  have h4 : rk r x < r.length-q := by simpa only [high,hx',true_and,Nat.not_le] using hxh'
  have h5 := rank_eq_of_predecessors hl hr hx hx' (fun y => by
    constructor <;> intro hy
    · have hyl' := (hdom y).mp hy.1
      refine ⟨hyl',?_⟩
      by_cases hyl : low p l y
      · have := ((hlo y).mp hyl).2; omega
      have hyh : ¬ high q l y := by unfold high; omega
      exact (hmid y hy.1 x hx hyl hyh hxl hxh).mp hy.2
    · have hyl := (hdom y).mpr hy.1
      refine ⟨hyl,?_⟩
      by_cases hylow : low p l y
      · have := hylow.2; omega
      have hyhigh : ¬ high q l y := by
        intro hh; have := ((hhi y).mp hh).2; omega
      exact (hmid y hyl x hx hylow hyhigh hxl hxh).mpr hy.2)
  unfold crk
  rw [clip_mid h1 h2, clip_mid h3 h4, h5]

-- Every linear extension of the strict comparisons of an endpoint-block
-- weak order represents the same class. No assumptions about the order
-- within either tied endpoint block are necessary.
theorem CE_of_extension {l r : List α} {p q : Nat}
    (hl : l.Nodup) (hr : r.Nodup) (hdom : ∀ x, x ∈ l ↔ x ∈ r)
    (hp : 0 < p) (hroom : p+q ≤ r.length)
    (hext : ∀ x ∈ r, ∀ y ∈ r, crk p q r x < crk p q r y → rk l x < rk l y) :
    CE p q l r := by
  have hlen := ((List.perm_ext_iff_of_nodup hl hr).mpr hdom).length_eq
  intro x hx
  have hx' := (hdom x).mp hx
  have hlt := rk_lt hx
  by_cases hxl : rk r x < p
  · have hs : l.take (rk l x+1) ⊆ r.take p := by
      intro y hy
      obtain ⟨hyl, hyr⟩ := (mem_take_iff_rk hl).mp hy
      have hy' := (hdom y).mp hyl
      refine (mem_take_iff_rk hr).mpr ⟨hy',?_⟩
      apply Classical.byContradiction
      intro hh
      have hc : crk p q r x < crk p q r y := by unfold crk clip; omega
      have := hext x hx' y hy' hc
      omega
    have hb := (hl.sublist (List.take_sublist (rk l x+1) l)).length_le_of_subset hs
    rw [List.length_take,List.length_take] at hb
    have hh : rk l x < p := by omega
    unfold crk
    rw [(clip_low hp (by omega : p+q ≤ l.length)).mpr hh, (clip_low hp hroom).mpr hxl]
  by_cases hxh : r.length-q ≤ rk r x
  · have hs : l.drop (rk l x) ⊆ r.drop (r.length-q) := by
      intro y hy
      obtain ⟨hyl,hyr⟩ := (mem_drop_iff_rk hl).mp hy
      have hy' := (hdom y).mp hyl
      refine (mem_drop_iff_rk hr).mpr ⟨hy',?_⟩
      apply Classical.byContradiction
      intro hh
      have hc : crk p q r y < crk p q r x := by unfold crk clip; omega
      have := hext y hy' x hx' hc
      omega
    have hb := (hl.sublist (List.drop_sublist (rk l x) l)).length_le_of_subset hs
    rw [List.length_drop,List.length_drop] at hb
    have hh : l.length-q ≤ rk l x := by omega
    unfold crk
    rw [(clip_high hp (by omega : p+q ≤ l.length)).mpr hh, (clip_high hp hroom).mpr hxh,hlen]
  have heq : rk l x = rk r x := rank_eq_of_predecessors hl hr hx hx' (fun y => by
    constructor <;> intro hy
    · have hy' := (hdom y).mp hy.1
      refine ⟨hy',?_⟩
      apply Classical.byContradiction
      intro hh
      have hne : rk r x ≠ rk r y := fun e => by
        have e' := rk_inj hx' hy' e
        subst y; omega
      have hc : crk p q r x < crk p q r y := by unfold crk clip; omega
      have := hext x hx' y hy' hc
      omega
    · have hy' := (hdom y).mpr hy.1
      have hc : crk p q r y < crk p q r x := by unfold crk clip; omega
      exact ⟨hy',hext y hy.1 x hx' hc⟩)
  unfold crk
  rw [hlen,heq]

-- Monotonicity of the clipped coordinate.
theorem crk_mono {l : List α} {p q : Nat} {x y : α} (h : rk l x ≤ rk l y) :
    crk p q l x ≤ crk p q l y := by unfold crk clip; omega

theorem crk_lt_rank {l : List α} {p q : Nat} {x y : α} (h : crk p q l x < crk p q l y) :
    rk l x < rk l y := by
  apply Classical.byContradiction
  intro hn
  have hh := crk_mono (p:=p) (q:=q) (Nat.le_of_not_gt hn)
  omega

-- A pairwise sorted list respects every strict key comparison.
theorem sorted_rank {l : List α} {key : α → Nat} (h : List.Pairwise (fun a b => key a ≤ key b) l)
    {x y : α} (hx : x ∈ l) (hy : y ∈ l) (hk : key x < key y) : rk l x < rk l y := by
  apply Classical.byContradiction
  intro hn
  have hne : rk l x ≠ rk l y := fun e => by
    have e' := rk_inj hx hy e
    subst y; omega
  have hh := List.pairwise_iff_getElem.mp h (rk l y) (rk l x) (rk_lt hy) (rk_lt hx) (by omega)
  have hyget : l[rk l y]'(rk_lt hy) = y := List.getElem_idxOf (rk_lt hy)
  have hxget : l[rk l x]'(rk_lt hx) = x := List.getElem_idxOf (rk_lt hx)
  rw [hyget,hxget] at hh
  omega

-- A literal partial co-deletion family on E with charts indexed by S.
structure Family (E S : List α) (charts : α → List α) (p q : Nat) : Prop where
  nodupE : E.Nodup
  nodupS : S.Nodup
  subS : S ⊆ E
  chart : ∀ i ∈ S, (charts i).Nodup ∧ ∀ x, x ∈ charts i ↔ x ∈ E ∧ x ≠ i
  hp : 0 < p
  hq : 0 < q
  room : p+q+2 ≤ E.length
  compat : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → CE p q ((charts i).erase j) ((charts j).erase i)

variable {E S : List α} {charts : α → List α} {p q : Nat}

namespace Family

theorem clen (F : Family E S charts p q) {i : α} (hi : i ∈ S) :
    (charts i).length = E.length-1 := by
  have hperm := (List.perm_ext_iff_of_nodup (F.chart i hi).1 (F.nodupE.erase i)).mpr
    (fun x => by rw [(F.chart i hi).2, F.nodupE.mem_erase_iff]; exact and_comm)
  exact hperm.length_eq.trans (List.length_erase_of_mem (F.subS hi))

theorem present (F : Family E S charts p q) {i x : α} (hi : i ∈ S) (hx : x ∈ E) (hne : x ≠ i) :
    x ∈ charts i := (F.chart i hi).2 x |>.mpr ⟨hx,hne⟩

theorem erased_len (F : Family E S charts p q) {i j : α} (hi : i ∈ S) (hj : j ∈ S) (hne : i ≠ j) :
    ((charts i).erase j).length = E.length-2 := by
  rw [List.length_erase_of_mem (F.present hi (F.subS hj) (Ne.symm hne)), F.clen hi]
  omega

theorem erased_present (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hx : x ∈ E)
    (hxi : x ≠ i) (hxj : x ≠ j) : x ∈ (charts i).erase j :=
  (List.mem_erase_of_ne hxj).mpr (F.present hi hx hxi)

noncomputable def A (E S : List α) (charts : α → List α) (p : Nat) : List α := by
  classical
  exact E.filter (fun x => decide (∃ i ∈ S, low p (charts i) x))

noncomputable def B (E S : List α) (charts : α → List α) (q : Nat) : List α := by
  classical
  exact E.filter (fun x => decide (∃ i ∈ S, high q (charts i) x))

@[simp] theorem mem_A {x : α} : x ∈ A E S charts p ↔ x ∈ E ∧ ∃ i ∈ S, low p (charts i) x := by
  classical simp [A]

@[simp] theorem mem_B {x : α} : x ∈ B E S charts q ↔ x ∈ E ∧ ∃ i ∈ S, high q (charts i) x := by
  classical simp [B]

theorem nodup_A (F : Family E S charts p q) : (A E S charts p).Nodup := by
  classical exact F.nodupE.sublist List.filter_sublist

theorem nodup_B (F : Family E S charts p q) : (B E S charts q).Nodup := by
  classical exact F.nodupE.sublist List.filter_sublist

theorem low_persist (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : low p (charts i) x) (hxj : x ≠ j) : low p ((charts i).erase j) x := by
  have hmem := F.present hi (F.subS hj) (Ne.symm hij)
  refine ⟨(List.mem_erase_of_ne hxj).mpr hx.1, ?_⟩
  rw [rk_erase (F.chart i hi).1 hx.1 hmem hxj]
  have := hx.2
  omega

theorem high_persist (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : high q (charts i) x) (hxj : x ≠ j) : high q ((charts i).erase j) x := by
  have hmem := F.present hi (F.subS hj) (Ne.symm hij)
  refine ⟨(List.mem_erase_of_ne hxj).mpr hx.1, ?_⟩
  rw [rk_erase (F.chart i hi).1 hx.1 hmem hxj, List.length_erase_of_mem hmem]
  have := hx.2
  split <;> omega

theorem low_compat (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : x ∈ E) (hxi : x ≠ i) (hxj : x ≠ j) :
    low p ((charts i).erase j) x ↔ low p ((charts j).erase i) x := by
  apply CE_low F.hp _ _ (F.compat i hi j hj hij) (F.erased_present hi hx hxi hxj) (F.erased_present hj hx hxj hxi)
  · rw [F.erased_len hi hj hij]; have := F.room; omega
  · rw [F.erased_len hi hj hij, F.erased_len hj hi (Ne.symm hij)]

theorem high_compat (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : x ∈ E) (hxi : x ≠ i) (hxj : x ≠ j) :
    high q ((charts i).erase j) x ↔ high q ((charts j).erase i) x := by
  apply CE_high F.hp _ _ (F.compat i hi j hj hij) (F.erased_present hi hx hxi hxj) (F.erased_present hj hx hxj hxi)
  · rw [F.erased_len hi hj hij]; have := F.room; omega
  · rw [F.erased_len hi hj hij, F.erased_len hj hi (Ne.symm hij)]

theorem A_near_low (F : Family E S charts p q) {i x : α} (hi : i ∈ S)
    (hx : x ∈ A E S charts p) (hxi : x ≠ i) : rk (charts i) x ≤ p := by
  obtain ⟨he, j, hj, hl⟩ := mem_A.mp hx
  by_cases hij : i = j
  · subst j; have := hl.2; omega
  have hxj := ((F.chart j hj).2 x).mp hl.1 |>.2
  have hh := F.low_persist hj hi (Ne.symm hij) hl hxi
  have hh' := (F.low_compat hi hj hij he hxi hxj).mpr hh
  have hr := rk_erase (F.chart i hi).1 (F.present hi he hxi) (F.present hi (F.subS hj) (Ne.symm hij)) hxj
  have := hh'.2
  split at hr <;> omega

theorem B_near_high (F : Family E S charts p q) {i x : α} (hi : i ∈ S)
    (hx : x ∈ B E S charts q) (hxi : x ≠ i) : (charts i).length-q-1 ≤ rk (charts i) x := by
  obtain ⟨he, j, hj, hh⟩ := mem_B.mp hx
  by_cases hij : i = j
  · subst j; have := hh.2; omega
  have hxj := ((F.chart j hj).2 x).mp hh.1 |>.2
  have hh' := F.high_persist hj hi (Ne.symm hij) hh hxi
  have hh'' := (F.high_compat hi hj hij he hxi hxj).mpr hh'
  have hmem := F.present hi (F.subS hj) (Ne.symm hij)
  have hr := rk_erase (F.chart i hi).1 (F.present hi he hxi) hmem hxj
  have hl := List.length_erase_of_mem hmem
  have := hh''.2
  split at hr <;> omega

theorem disjoint (F : Family E S charts p q) {x : α} (ha : x ∈ A E S charts p) : x ∉ B E S charts q := by
  obtain ⟨he,i,hi,hl⟩ := mem_A.mp ha
  intro hb
  obtain ⟨_,j,hj,hh⟩ := mem_B.mp hb
  have hxi := ((F.chart i hi).2 x).mp hl.1 |>.2
  have hxj := ((F.chart j hj).2 x).mp hh.1 |>.2
  by_cases hij : i = j
  · subst j; have := hl.2; have := hh.2; have := F.clen hi; have := F.room; omega
  have hl' := F.low_persist hi hj hij hl hxj
  have hh' := (F.high_compat hi hj hij he hxi hxj).mpr (F.high_persist hj hi (Ne.symm hij) hh hxi)
  have := hl'.2; have := hh'.2; have := F.erased_len hi hj hij; have := F.room; omega

theorem A_size_outside (F : Family E S charts p q) {i : α} (hi : i ∈ S) (hn : i ∉ A E S charts p) :
    (A E S charts p).length ≤ p+1 := by
  have hs : A E S charts p ⊆ (charts i).take (p+1) := by
    intro x hx
    have hxi : x ≠ i := fun e => hn (e ▸ hx)
    exact (mem_take_iff_rk (F.chart i hi).1).mpr ⟨F.present hi (mem_A.mp hx).1 hxi, by have := F.A_near_low hi hx hxi; omega⟩
  have := F.nodup_A.length_le_of_subset hs
  rw [List.length_take] at this
  omega

theorem B_size_outside (F : Family E S charts p q) {i : α} (hi : i ∈ S) (hn : i ∉ B E S charts q) :
    (B E S charts q).length ≤ q+1 := by
  have hs : B E S charts q ⊆ (charts i).drop ((charts i).length-q-1) := by
    intro x hx
    have hxi : x ≠ i := fun e => hn (e ▸ hx)
    exact (mem_drop_iff_rk (F.chart i hi).1).mpr ⟨F.present hi (mem_B.mp hx).1 hxi, F.B_near_high hi hx hxi⟩
  have := F.nodup_B.length_le_of_subset hs
  rw [List.length_drop] at this
  omega

theorem A_size (F : Family E S charts p q) (hS : p+2 < S.length) :
    (A E S charts p).length ≤ p+1 := by
  apply Classical.byContradiction
  intro hn
  have hsub : S ⊆ A E S charts p := by
    intro i hi
    apply Classical.byContradiction
    intro hni
    exact hn (F.A_size_outside hi hni)
  have hlen := F.nodupS.length_le_of_subset hsub
  have hne : S ≠ [] := by intro h; simp [h] at hS
  obtain ⟨i, hi⟩ := List.exists_mem_of_ne_nil S hne
  have hs : (A E S charts p).erase i ⊆ (charts i).take (p+1) := by
    intro x hx
    obtain ⟨hxi,hxa⟩ := F.nodup_A.mem_erase_iff.mp hx
    exact (mem_take_iff_rk (F.chart i hi).1).mpr ⟨F.present hi (mem_A.mp hxa).1 hxi, by have := F.A_near_low hi hxa hxi; omega⟩
  have hbound := (F.nodup_A.erase i).length_le_of_subset hs
  rw [List.length_erase_of_mem (hsub hi), List.length_take] at hbound
  omega

theorem B_size (F : Family E S charts p q) (hS : q+2 < S.length) :
    (B E S charts q).length ≤ q+1 := by
  apply Classical.byContradiction
  intro hn
  have hsub : S ⊆ B E S charts q := by
    intro i hi
    apply Classical.byContradiction
    intro hni
    exact hn (F.B_size_outside hi hni)
  have hlen := F.nodupS.length_le_of_subset hsub
  have hne : S ≠ [] := by intro h; simp [h] at hS
  obtain ⟨i, hi⟩ := List.exists_mem_of_ne_nil S hne
  have hs : (B E S charts q).erase i ⊆ (charts i).drop ((charts i).length-q-1) := by
    intro x hx
    obtain ⟨hxi,hxb⟩ := F.nodup_B.mem_erase_iff.mp hx
    exact (mem_drop_iff_rk (F.chart i hi).1).mpr ⟨F.present hi (mem_B.mp hxb).1 hxi, F.B_near_high hi hxb hxi⟩
  have hbound := (F.nodup_B.erase i).length_le_of_subset hs
  rw [List.length_erase_of_mem (hsub hi), List.length_drop] at hbound
  omega

-- Removing a non-low point cannot change the low membership of another.
theorem low_erase_iff (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : x ∈ E) (hxi : x ≠ i) (hxj : x ≠ j)
    (hnot : ¬ low p (charts i) j) :
    low p ((charts i).erase j) x ↔ low p (charts i) x := by
  have hmem := F.present hi (F.subS hj) (Ne.symm hij)
  have hx' := F.present hi hx hxi
  have hr := rk_erase (F.chart i hi).1 hx' hmem hxj
  have hn : p ≤ rk (charts i) j := by simpa [low,hmem] using hnot
  have hxe := F.erased_present hi hx hxi hxj
  unfold low
  simp only [hx',hxe,true_and]
  rw [hr]
  split <;> omega

theorem high_erase_iff (F : Family E S charts p q) {i j x : α} (hi : i ∈ S) (hj : j ∈ S)
    (hij : i ≠ j) (hx : x ∈ E) (hxi : x ≠ i) (hxj : x ≠ j)
    (hnot : ¬ high q (charts i) j) :
    high q ((charts i).erase j) x ↔ high q (charts i) x := by
  have hmem := F.present hi (F.subS hj) (Ne.symm hij)
  have hx' := F.present hi hx hxi
  have hr := rk_erase (F.chart i hi).1 hx' hmem hxj
  have hn : rk (charts i) j < (charts i).length-q := by simpa only [high,hmem,true_and,Nat.not_le] using hnot
  have hxe := F.erased_present hi hx hxi hxj
  unfold high
  simp only [hx',hxe,true_and]
  rw [hr,List.length_erase_of_mem hmem]
  have hne : rk (charts i) x ≠ rk (charts i) j := fun e => hxj (rk_inj hx' hmem e)
  split <;> omega

theorem low_mem_A (F : Family E S charts p q) {i x : α} (hi : i ∈ S) (h : low p (charts i) x) :
    x ∈ A E S charts p := mem_A.mpr ⟨(((F.chart i hi).2 x).mp h.1).1,i,hi,h⟩

theorem high_mem_B (F : Family E S charts p q) {i x : α} (hi : i ∈ S) (h : high q (charts i) x) :
    x ∈ B E S charts q := mem_B.mpr ⟨(((F.chart i hi).2 x).mp h.1).1,i,hi,h⟩

theorem low_if_omitted_A (F : Family E S charts p q) (hb : (A E S charts p).length ≤ p+1)
    {i x : α} (hi : i ∈ S) (hia : i ∈ A E S charts p) (hxa : x ∈ A E S charts p) (hxi : x ≠ i) :
    low p (charts i) x := by
  have hx := F.present hi (mem_A.mp hxa).1 hxi
  refine ⟨hx,?_⟩
  apply Classical.byContradiction
  intro hn
  have hnot : x ∉ (charts i).take p := fun h => hn ((mem_take_iff_rk (F.chart i hi).1).mp h).2
  have hnD : (x :: (charts i).take p).Nodup := List.nodup_cons.mpr ⟨hnot,(F.chart i hi).1.sublist (List.take_sublist p _)⟩
  have hs : x :: (charts i).take p ⊆ (A E S charts p).erase i := by
    intro y hy
    rcases List.mem_cons.mp hy with e | e
    · subst y; exact F.nodup_A.mem_erase_iff.mpr ⟨hxi,hxa⟩
    · have hyl := (mem_take_iff_rk (F.chart i hi).1).mp e
      exact F.nodup_A.mem_erase_iff.mpr ⟨((F.chart i hi).2 y).mp hyl.1 |>.2,F.low_mem_A hi hyl⟩
  have hlen := hnD.length_le_of_subset hs
  rw [List.length_cons,List.length_take,List.length_erase_of_mem hia] at hlen
  have := F.clen hi
  have := F.room
  omega

theorem high_if_omitted_B (F : Family E S charts p q) (hb : (B E S charts q).length ≤ q+1)
    {i x : α} (hi : i ∈ S) (hib : i ∈ B E S charts q) (hxb : x ∈ B E S charts q) (hxi : x ≠ i) :
    high q (charts i) x := by
  have hx := F.present hi (mem_B.mp hxb).1 hxi
  refine ⟨hx,?_⟩
  apply Classical.byContradiction
  intro hn
  let k := (charts i).length-q
  have hnot : x ∉ (charts i).drop k := fun h => hn ((mem_drop_iff_rk (F.chart i hi).1).mp h).2
  have hnD : (x :: (charts i).drop k).Nodup := List.nodup_cons.mpr ⟨hnot,(F.chart i hi).1.sublist (List.drop_sublist k _)⟩
  have hs : x :: (charts i).drop k ⊆ (B E S charts q).erase i := by
    intro y hy
    rcases List.mem_cons.mp hy with e | e
    · subst y; exact F.nodup_B.mem_erase_iff.mpr ⟨hxi,hxb⟩
    · have hyh := (mem_drop_iff_rk (F.chart i hi).1).mp e
      exact F.nodup_B.mem_erase_iff.mpr ⟨((F.chart i hi).2 y).mp hyh.1 |>.2,F.high_mem_B hi hyh⟩
  have hlen := hnD.length_le_of_subset hs
  rw [List.length_cons,List.length_drop,List.length_erase_of_mem hib] at hlen
  have := F.clen hi
  have := F.room
  dsimp [k] at hlen
  omega

-- The fixed low block is taken from any chart omitting a label outside A.
theorem anchor_low (F : Family E S charts p q) (hb : (A E S charts p).length ≤ p+1)
    {a i x : α} (ha : a ∈ S) (hna : a ∉ A E S charts p) (hi : i ∈ S)
    (hxl : low p (charts a) x) (hxi : x ≠ i) : low p (charts i) x := by
  have hxa := F.low_mem_A ha hxl
  by_cases hia : i ∈ A E S charts p
  · exact F.low_if_omitted_A hb hi hia hxa hxi
  by_cases hai : a = i
  · subst i; exact hxl
  have hxa' := ((F.chart a ha).2 x).mp hxl.1 |>.2
  have hp := F.low_persist ha hi hai hxl hxi
  have hh := (F.low_compat ha hi hai (mem_A.mp hxa).1 hxa' hxi).mp hp
  exact (F.low_erase_iff hi ha (Ne.symm hai) (mem_A.mp hxa).1 hxi hxa'
    (fun h => hna (F.low_mem_A hi h))).mp hh

theorem anchor_high (F : Family E S charts p q) (hb : (B E S charts q).length ≤ q+1)
    {b i x : α} (hb' : b ∈ S) (hnb : b ∉ B E S charts q) (hi : i ∈ S)
    (hxh : high q (charts b) x) (hxi : x ≠ i) : high q (charts i) x := by
  have hxb := F.high_mem_B hb' hxh
  by_cases hib : i ∈ B E S charts q
  · exact F.high_if_omitted_B hb hi hib hxb hxi
  by_cases hbi : b = i
  · subst i; exact hxh
  have hxb' := ((F.chart b hb').2 x).mp hxh.1 |>.2
  have hp := F.high_persist hb' hi hbi hxh hxi
  have hh := (F.high_compat hb' hi hbi (mem_B.mp hxb).1 hxb' hxi).mp hp
  exact (F.high_erase_iff hi hb' (Ne.symm hbi) (mem_B.mp hxb).1 hxi hxb'
    (fun h => hnb (F.high_mem_B hi h))).mp hh

theorem unique_A_extra (F : Family E S charts p q) {a x y : α} (ha : a ∈ S) (hna : a ∉ A E S charts p)
    (hx : x ∈ A E S charts p) (hy : y ∈ A E S charts p)
    (hnx : ¬ low p (charts a) x) (hny : ¬ low p (charts a) y) : x = y := by
  have hxa : x ≠ a := fun e => hna (e ▸ hx)
  have hya : y ≠ a := fun e => hna (e ▸ hy)
  have hmx := F.present ha (mem_A.mp hx).1 hxa
  have hmy := F.present ha (mem_A.mp hy).1 hya
  have hnx' : p ≤ rk (charts a) x := by simpa [low,hmx] using hnx
  have hny' : p ≤ rk (charts a) y := by simpa [low,hmy] using hny
  have := F.A_near_low ha hx hxa
  have := F.A_near_low ha hy hya
  exact rk_inj hmx hmy (by omega)

theorem unique_B_extra (F : Family E S charts p q) {b x y : α} (hb : b ∈ S) (hnb : b ∉ B E S charts q)
    (hx : x ∈ B E S charts q) (hy : y ∈ B E S charts q)
    (hnx : ¬ high q (charts b) x) (hny : ¬ high q (charts b) y) : x = y := by
  have hxb : x ≠ b := fun e => hnb (e ▸ hx)
  have hyb : y ≠ b := fun e => hnb (e ▸ hy)
  have hmx := F.present hb (mem_B.mp hx).1 hxb
  have hmy := F.present hb (mem_B.mp hy).1 hyb
  have hnx' : rk (charts b) x < (charts b).length-q := by simpa only [high,hmx,true_and,Nat.not_le] using hnx
  have hny' : rk (charts b) y < (charts b).length-q := by simpa only [high,hmy,true_and,Nat.not_le] using hny
  have := F.B_near_high hb hx hxb
  have := F.B_near_high hb hy hyb
  exact rk_inj hmx hmy (by omega)

-- Each C-point is middle wherever present. In particular comparisons
-- between C-points are unchanged, and visible, on every common chart.
noncomputable def C (E S : List α) (charts : α → List α) (p q : Nat) : List α := by
  classical
  exact E.filter (fun x => decide (x ∉ A E S charts p ∧ x ∉ B E S charts q))

@[simp] theorem mem_C {x : α} : x ∈ C E S charts p q ↔ x ∈ E ∧ x ∉ A E S charts p ∧ x ∉ B E S charts q := by
  classical simp only [C,List.mem_filter,decide_eq_true_eq]

theorem nodup_C (F : Family E S charts p q) : (C E S charts p q).Nodup := by
  classical exact F.nodupE.sublist List.filter_sublist

theorem C_middle (F : Family E S charts p q) {i x : α} (hi : i ∈ S)
    (hx : x ∈ C E S charts p q) (hxi : x ≠ i) :
    p ≤ rk (charts i) x ∧ rk (charts i) x < (charts i).length-q := by
  obtain ⟨he,ha,hb⟩ := mem_C.mp hx
  have hm := F.present hi he hxi
  constructor
  · apply Nat.le_of_not_gt
    intro h; exact ha (F.low_mem_A hi ⟨hm,h⟩)
  · apply Nat.lt_of_not_ge
    intro h; exact hb (F.high_mem_B hi ⟨hm,h⟩)

theorem C_compare (F : Family E S charts p q) {i j x y : α} (hi : i ∈ S) (hj : j ∈ S)
    (hx : x ∈ C E S charts p q) (hy : y ∈ C E S charts p q)
    (hxi : x ≠ i) (hxj : x ≠ j) (hyi : y ≠ i) (hyj : y ≠ j) :
    rk (charts i) x < rk (charts i) y ↔ rk (charts j) x < rk (charts j) y := by
  by_cases hij : i = j
  · subst j; rfl
  have hxe := (mem_C.mp hx).1
  have hye := (mem_C.mp hy).1
  have hxim := F.present hi hxe hxi
  have hxjm := F.present hj hxe hxj
  have hyim := F.present hi hye hyi
  have hyjm := F.present hj hye hyj
  have hjim := F.present hi (F.subS hj) (Ne.symm hij)
  have hijm := F.present hj (F.subS hi) hij
  have hci := F.compat i hi j hj hij
  have hcx := hci x (F.erased_present hi hxe hxi hxj)
  have hcy := hci y (F.erased_present hi hye hyi hyj)
  have hxi' := F.C_middle hi hx hxi
  have hxj' := F.C_middle hj hx hxj
  have hyi' := F.C_middle hi hy hyi
  have hyj' := F.C_middle hj hy hyj
  rw [clip_erase_mid (F.chart i hi).1 hxim hjim hxj hxi'.1 hxi'.2,
      clip_erase_mid (F.chart j hj).1 hxjm hijm hxi hxj'.1 hxj'.2] at hcx
  rw [clip_erase_mid (F.chart i hi).1 hyim hjim hyj hyi'.1 hyi'.2,
      clip_erase_mid (F.chart j hj).1 hyjm hijm hyi hyj'.1 hyj'.2] at hcy
  rw [← erase_lt_iff (F.chart i hi).1 hxim hyim hjim hxj hyj,
      ← erase_lt_iff (F.chart j hj).1 hxjm hyjm hijm hxi hyi, hcx,hcy]

-- Four omitted labels suffice to find a chart containing any three points.
theorem chart_avoiding_three (F : Family E S charts p q) (hS : 3 < S.length) (x y z : α) :
    ∃ i ∈ S, x ≠ i ∧ y ≠ i ∧ z ≠ i := by
  apply Classical.byContradiction
  intro hn
  have hs : S ⊆ [x,y,z] := by
    intro i hi
    by_cases hxi : x = i
    · subst i; simp
    by_cases hyi : y = i
    · subst i; simp
    by_cases hzi : z = i
    · subst i; simp
    exact False.elim (hn ⟨i,hi,hxi,hyi,hzi⟩)
  have hh := F.nodupS.length_le_of_subset hs
  simp at hh
  omega

def midRel (S : List α) (charts : α → List α) (x y : α) : Prop :=
  ∃ i ∈ S, x ≠ i ∧ y ≠ i ∧ rk (charts i) x < rk (charts i) y

theorem midRel_irrefl (x : α) : ¬ midRel S charts x x := by
  rintro ⟨i,hi,_,_,h⟩; omega

theorem midRel_trans (F : Family E S charts p q) (hS : 3 < S.length)
    {x y z : α} (hx : x ∈ C E S charts p q) (hy : y ∈ C E S charts p q) (hz : z ∈ C E S charts p q)
    (hxy : midRel S charts x y) (hyz : midRel S charts y z) : midRel S charts x z := by
  obtain ⟨i,hi,hxi,hyi,h1⟩ := hxy
  obtain ⟨j,hj,hyj,hzj,h2⟩ := hyz
  obtain ⟨k,hk,hxk,hyk,hzk⟩ := F.chart_avoiding_three hS x y z
  have hh1 := (F.C_compare hi hk hx hy hxi hxk hyi hyk).mp h1
  have hh2 := (F.C_compare hj hk hy hz hyj hyk hzj hzk).mp h2
  exact ⟨k,hk,hxk,hzk,by omega⟩

noncomputable def midRank (E S : List α) (charts : α → List α) (p q : Nat) (x : α) : Nat := by
  classical
  exact ((C E S charts p q).filter (fun y => decide (midRel S charts y x))).length

theorem midRank_le (x : α) : midRank E S charts p q x ≤ E.length := by
  classical
  unfold midRank C
  exact Nat.le_trans (List.length_filter_le _ _) (List.length_filter_le _ _)

theorem midRank_lt (F : Family E S charts p q) (hS : 3 < S.length)
    {x y : α} (hx : x ∈ C E S charts p q) (hy : y ∈ C E S charts p q)
    (hxy : midRel S charts x y) : midRank E S charts p q x < midRank E S charts p q y := by
  classical
  let X := (C E S charts p q).filter (fun z => decide (midRel S charts z x))
  let Y := (C E S charts p q).filter (fun z => decide (midRel S charts z y))
  have hn : x ∉ X := by simp [X,midRel_irrefl]
  have hnodup : (x :: X).Nodup := List.nodup_cons.mpr ⟨hn,F.nodup_C.sublist List.filter_sublist⟩
  have hsub : x :: X ⊆ Y := by
    intro z hz
    rcases List.mem_cons.mp hz with he | he
    · subst z; simp [Y,hx,hxy]
    · have h1 : z ∈ C E S charts p q ∧ midRel S charts z x := by simpa [X] using he
      have h2 := F.midRel_trans hS h1.1 hx hy h1.2 hxy
      simp [Y,h1.1,h2]
  have hh := hnodup.length_le_of_subset hsub
  change X.length < Y.length
  simp only [List.length_cons] at hh
  omega

-- A single numeric key orders the two endpoint unions and the center.
-- Its two tied extremes are harmless, because these points are tied in
-- every chart containing them. Each adjacent extra region has at most one
-- label, and the middle rank counts the consistent strict predecessors.
noncomputable def globalKey (E S : List α) (charts : α → List α) (p q : Nat) (a b x : α) : Nat := by
  classical
  exact if low p (charts a) x then 0 else
    if x ∈ A E S charts p then 1 else
    if high q (charts b) x then E.length+4 else
    if x ∈ B E S charts q then E.length+3 else
    2 + midRank E S charts p q x

theorem key_respects (F : Family E S charts p q) (hS : 3 < S.length)
    (hAb : (A E S charts p).length ≤ p+1) (hBb : (B E S charts q).length ≤ q+1)
    {a b i x y : α} (ha : a ∈ S) (hna : a ∉ A E S charts p)
    (hb : b ∈ S) (hnb : b ∉ B E S charts q) (hi : i ∈ S)
    (hx : x ∈ charts i) (hy : y ∈ charts i)
    (hxy : crk p q (charts i) x < crk p q (charts i) y) :
    globalKey E S charts p q a b x < globalKey E S charts p q a b y := by
  classical
  have ⟨hxe,hxi⟩ := ((F.chart i hi).2 x).mp hx
  have ⟨hye,hyi⟩ := ((F.chart i hi).2 y).mp hy
  have hlt := crk_lt_rank hxy
  have hne : x ≠ y := by intro h; subst y; omega
  have hroom := F.room
  have hlen := F.clen hi
  have hp := F.hp
  have hq := F.hq
  -- A strict chart comparison never ends at an always-low label.
  have hynl : ¬ low p (charts a) y := by
    intro h
    have hl := F.anchor_low hAb ha hna hi h hyi
    have hh := hl.2
    unfold crk clip at hxy
    omega
  -- Nor does it start at an always-high label.
  have hxnh : ¬ high q (charts b) x := by
    intro h
    have hh := F.anchor_high hBb hb hnb hi h hxi
    have := hh.2
    unfold crk clip at hxy
    omega
  have hA : y ∈ A E S charts p → x ∈ A E S charts p := by
    intro hyA
    apply Classical.byContradiction
    intro hxA
    have h1 := F.A_near_low hi hyA hyi
    have h2 : p ≤ rk (charts i) x := Nat.le_of_not_gt (fun h => hxA (F.low_mem_A hi ⟨hx,h⟩))
    omega
  have hB : x ∈ B E S charts q → y ∈ B E S charts q := by
    intro hxB
    apply Classical.byContradiction
    intro hyB
    have h1 := F.B_near_high hi hxB hxi
    have h2 : rk (charts i) y < (charts i).length-q := Nat.lt_of_not_ge (fun h => hyB (F.high_mem_B hi ⟨hy,h⟩))
    omega
  have hmx := midRank_le (E:=E) (S:=S) (charts:=charts) (p:=p) (q:=q) x
  have hmy := midRank_le (E:=E) (S:=S) (charts:=charts) (p:=p) (q:=q) y
  unfold globalKey
  rw [ite_eq_right hynl]
  by_cases hxl : low p (charts a) x
  · rw [ite_eq_left hxl]
    split <;> try omega
    split <;> try omega
    split <;> omega
  rw [ite_eq_right hxl, ite_eq_right hxnh]
  by_cases hyA : y ∈ A E S charts p
  · have hxA := hA hyA
    exact False.elim (hne (F.unique_A_extra ha hna hxA hyA hxl hynl))
  rw [ite_eq_right hyA]
  by_cases hxA : x ∈ A E S charts p
  · rw [ite_eq_left hxA]
    split <;> try omega
    split <;> omega
  rw [ite_eq_right hxA]
  by_cases hyh : high q (charts b) y
  · rw [ite_eq_left hyh]
    split <;> omega
  rw [ite_eq_right hyh]
  by_cases hxB : x ∈ B E S charts q
  · have hyB := hB hxB
    exact False.elim (hne (F.unique_B_extra hb hnb hxB hyB hxnh hyh))
  rw [ite_eq_right hxB]
  by_cases hyB : y ∈ B E S charts q
  · rw [ite_eq_left hyB]; omega
  rw [ite_eq_right hyB]
  have hmr := F.midRank_lt hS (mem_C.mpr ⟨hxe,hxA,hxB⟩) (mem_C.mpr ⟨hye,hyA,hyB⟩)
    ⟨i,hi,hxi,hyi,hlt⟩
  omega

-- Main theorem: literal finite partial co-deletion gluing, with exactly
-- the stated sufficient chart count and arbitrary p,q,N.
theorem glue (F : Family E S charts p q) (hS : max p q + 2 < S.length) :
    ∃ g : List α, g.Perm E ∧ ∀ i ∈ S, CE p q (g.erase i) (charts i) := by
  classical
  have hpl := Nat.le_max_left p q
  have hql := Nat.le_max_right p q
  have hp := F.hp
  have h3 : 3 < S.length := by omega
  have hAb := F.A_size (by omega : p+2 < S.length)
  have hBb := F.B_size (by omega : q+2 < S.length)
  have hexA : ∃ a ∈ S, a ∉ A E S charts p := by
    apply Classical.byContradiction
    intro hn
    have hsub : S ⊆ A E S charts p := fun i hi => Classical.byContradiction (fun h => hn ⟨i,hi,h⟩)
    have := F.nodupS.length_le_of_subset hsub
    omega
  have hexB : ∃ b ∈ S, b ∉ B E S charts q := by
    apply Classical.byContradiction
    intro hn
    have hsub : S ⊆ B E S charts q := fun i hi => Classical.byContradiction (fun h => hn ⟨i,hi,h⟩)
    have := F.nodupS.length_le_of_subset hsub
    omega
  obtain ⟨a,ha,hna⟩ := hexA
  obtain ⟨b,hb,hnb⟩ := hexB
  let key := globalKey E S charts p q a b
  let cmp := fun x y => decide (key x ≤ key y)
  let g := E.mergeSort cmp
  have hperm : g.Perm E := List.mergeSort_perm E cmp
  have hgn : g.Nodup := hperm.symm.nodup F.nodupE
  have hsorted : List.Pairwise (fun x y => key x ≤ key y) g := by
    have hh := List.pairwise_mergeSort (le:=cmp)
      (fun x y z hxy hyz => by
        simp [cmp] at hxy hyz ⊢; omega)
      (fun x y => by simp [cmp]; omega) E
    exact hh.imp (fun h => of_decide_eq_true h)
  refine ⟨g,hperm,?_⟩
  intro i hi
  have hi' : i ∈ g := hperm.mem_iff.mpr (F.subS hi)
  have hdom : ∀ x, x ∈ g.erase i ↔ x ∈ charts i := by
    intro x
    rw [hgn.mem_erase_iff,(F.chart i hi).2,hperm.mem_iff]
    exact and_comm
  apply CE_of_extension (hgn.erase i) (F.chart i hi).1 hdom F.hp
  · have := F.clen hi; have := F.room; omega
  intro x hx y hy hxy
  have ⟨hxe,hxi⟩ := ((F.chart i hi).2 x).mp hx
  have ⟨hye,hyi⟩ := ((F.chart i hi).2 y).mp hy
  have hxg := hperm.mem_iff.mpr hxe
  have hyg := hperm.mem_iff.mpr hye
  have hk := F.key_respects h3 hAb hBb ha hna hb hnb hi hx hy hxy
  exact (erase_lt_iff hgn hxg hyg hi' hxi hyi).mpr (sorted_rank hsorted hxg hyg hk)

-- The original full co-deletion model as a direct corollary (m is any
-- allowed compatibility degree; the manuscript proves its cut equivalence).
theorem full_glue (F : Family E E charts p q) :
    ∃ g : List α, g.Perm E ∧ ∀ i ∈ E, CE p q (g.erase i) (charts i) := by
  apply F.glue
  have := F.room
  have := F.hp
  have := F.hq
  omega

end Family
#print axioms rk_erase
#print axioms CE_of_extension
#print axioms Family.C_compare
#print axioms Family.A_size
#print axioms Family.B_size
#print axioms Family.midRel_trans
#print axioms Family.key_respects
#print axioms Family.glue
#print axioms Family.full_glue
end Endpoint16
