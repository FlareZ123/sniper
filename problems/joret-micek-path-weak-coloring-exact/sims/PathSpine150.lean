import PathGap121

namespace PathSpine150
open PathWeakCapacity42 PathGap121

/-- A finite spine of successive suffix minima in an actual path interval. -/
structure Spine (rank : Nat → Nat) (a b : Nat) (x : Nat → Nat) (n : Nat) : Prop where
  first : x 0 = a
  last : x n = b
  inc : ∀ i j, i < j → j ≤ n → x i < x j
  root : ∀ v, a ≤ v → v ≤ b → rank a ≤ rank v
  nextMin : ∀ i, i < n → ∀ v, x i < v → v ≤ b → rank (x (i+1)) ≤ rank v

theorem Spine.mono {rank a b x n} (S : Spine rank a b x n) {i j : Nat}
    (hij : i ≤ j) (hj : j ≤ n) : x i ≤ x j := by
  by_cases e : i=j
  · simp [e]
  · exact Nat.le_of_lt (S.inc i j (by omega) hj)

theorem Spine.bounds {rank a b x n} (S : Spine rank a b x n) {i : Nat}
    (hi : i ≤ n) : a ≤ x i ∧ x i ≤ b := by
  have h1 := S.mono (i:=0) (j:=i) (by omega) hi
  have h2 := S.mono (i:=i) (j:=n) hi (by omega)
  rw [S.first] at h1
  rw [S.last] at h2
  exact ⟨h1,h2⟩

theorem Spine.suffixMin {rank a b x n} (S : Spine rank a b x n) {i v : Nat}
    (hi : i ≤ n) (hv : x i ≤ v) (hb : v ≤ b) : rank (x i) ≤ rank v := by
  cases i with
  | zero => rw [S.first] at hv ⊢; exact S.root v hv hb
  | succ i =>
    exact S.nextMin i (by omega) v (by have := S.inc i (i+1) (by omega) hi; omega) hb

theorem Spine.early {rank a b x n} (S : Spine rank a b x n) {i : Nat}
    (hi : i<n) : Early rank (x i) (x (i+1)) := by
  intro v hv₁ hv₂
  have hb := (S.bounds (i:=i+1) (by omega)).2
  exact ⟨S.suffixMin (i:=i) (by omega) (by omega) (by omega), S.nextMin i hi v hv₁ (by omega)⟩

/-- Every interval whose first vertex is a minimum has such a finite spine. -/
theorem spine_exists (rank : Nat → Nat) (a b : Nat) (hab : a ≤ b)
    (hroot : ∀ v, a ≤ v → v ≤ b → rank a ≤ rank v) :
    ∃ n x, Spine rank a b x n := by
  let d := b-a
  have hd : b-a=d := rfl
  clear_value d
  induction d using Nat.strongRecOn generalizing a with
  | ind d ih =>
    by_cases hz : d=0
    · have he : a=b := by omega
      subst a
      refine ⟨0,fun _=>b,?_⟩
      exact ⟨rfl,rfl,by omega,hroot,by omega⟩
    · obtain ⟨c,hc₁,hc₂,hcmin⟩ := interval_min rank (a+1) (b-a) (by omega)
      have hc : a<c ∧ c≤b := by omega
      have hcm : ∀ v, c≤v → v≤b → rank c≤rank v := by
        intro v hv hb; exact hcmin v (by omega) (by omega)
      obtain ⟨n,x,S⟩ := ih (b-c) (by omega) c (by omega) hcm rfl
      let y : Nat→Nat := fun i=>match i with | 0=>a | i+1=>x i
      refine ⟨n+1,y,⟨rfl,?_,?_,hroot,?_⟩⟩
      · simpa [y] using S.last
      · intro i j hij hj
        cases i with
        | zero =>
          cases j with
          | zero => omega
          | succ j =>
            simp [y]
            have hx := (S.bounds (i:=j) (by omega)).1
            omega
        | succ i =>
          cases j with
          | zero => omega
          | succ j => exact S.inc i j (by omega) (by omega)
      · intro i hi v hv hb
        cases i with
        | zero =>
          simp [y] at hv ⊢
          rw [S.first]
          exact hcmin v (by omega) (by omega)
        | succ i => exact S.nextMin i (by omega) v hv hb

/-- Gaps along a spine are actual early-ended path intervals. -/
def gap (x : Nat → Nat) (i : Nat) : Nat := x (i+1)-x i

theorem gap_bounds {rank r h a b x n} (S : Spine rank a b x n)
    (hw : Width rank r (h+2) a b) (hr : 2^h<r) {i : Nat} (hi : i<n) :
    1 ≤ gap x i ∧ gap x i ≤ 2^h := by
  have hs := S.inc i (i+1) (by omega) (by omega)
  refine ⟨by unfold gap; omega,?_⟩
  exact no_long_gap rank r h (gap x i) (x i) (x (i+1)) hr rfl (S.early hi)
    (width_sub hw (S.bounds (by omega)).1 (S.bounds (by omega)).2)

/-- Distance bound from a run of individually bounded gaps. -/
theorem span_bound (x : Nat → Nat) (i j L : Nat) (hij : i ≤ j)
    (hg : ∀ l, i ≤ l → l < j → x (l+1) ≤ x l+L) :
    x j ≤ x i+(j-i)*L := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    simp [he]
  | succ j ih =>
    by_cases e : i=j+1
    · simp [e]
    · have h1 := ih (by omega) (fun l hl hj=>hg l hl (by omega))
      have h2 := hg j (by omega) (by omega)
      have he : j+1-i=(j-i)+1 := by omega
      rw [he,Nat.add_mul]
      omega

/-- List of consecutive spine vertices; no duplicates by strict increase. -/
def points (x : Nat → Nat) (s k : Nat) : List Nat :=
  (List.range k).map (fun i=>x (s+i))

theorem points_mem {x s k v} : v ∈ points x s k ↔ ∃ i, s ≤ i ∧ i < s+k ∧ x i=v := by
  simp only [points,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,he⟩; exact ⟨s+i,by omega,by omega,he⟩
  · rintro ⟨i,hi,hk,he⟩
    refine ⟨i-s,by omega,?_⟩
    have heq : s+(i-s)=i := by omega
    simpa [heq] using he

theorem points_length (x : Nat→Nat) (s k : Nat) : (points x s k).length=k := by
  simp [points]

theorem points_nodup {rank a b x n} (S : Spine rank a b x n) (s k : Nat)
    (hk : s+k≤n+1) : (points x s k).Nodup := by
  rw [points,List.nodup_iff_pairwise_ne,List.pairwise_map,List.pairwise_iff_getElem]
  intro i j hi hj hij
  simp only [List.length_range] at hi hj
  simp only [List.getElem_range]
  exact Nat.ne_of_lt (S.inc (s+i) (s+j) (by omega) (by omega))

/-- Earlier suffix minima inside radius are weak reaches, in the literal path model. -/
theorem points_witnesses {rank r a b x n} (S : Spine rank a b x n)
    (s k v : Nat) (hk : s+k≤n+1) (hv : v≤b)
    (hreach : ∀ i, s≤i → i<s+k → x i≤v ∧ v≤x i+r) :
    Witnesses rank r a b v (points x s k) := by
  refine ⟨points_nodup S s k hk,?_⟩
  intro w hw
  obtain ⟨i,hi,hj,rfl⟩ := points_mem.mp hw
  have hb := S.bounds (i:=i) (by omega)
  obtain ⟨hv₁,hv₂⟩ := hreach i hi hj
  refine ⟨hb.1,hb.2,⟨⟨hv₂,by omega⟩,?_⟩⟩
  intro u hu₁ hu₂
  rw [Nat.min_eq_right hv₁] at hu₁
  rw [Nat.max_eq_left hv₁] at hu₂
  exact S.suffixMin (i:=i) (by omega) hu₁ (by omega)

/-- Add all earlier spine vertices in a consecutive run to the two near
    endpoints and Cartesian ancestors furnished by gap_tree. -/
theorem gap_depth_bound {rank r q a b x n} (S : Spine rank a b x n)
    (hw : Width rank r q a b) (j s i dep : Nat) (hj : j<n) (hs : s≤j)
    (hi : i<gap x j-1) (hdist : x j+1+i≤x s+r)
    (ws : List Nat) (hws : Witnesses rank r (x j) (x (j+1)) (x j+1+i) ws)
    (hlen : ws.length=dep+2) : dep+(j-s)+2≤q := by
  have hb₁ := S.bounds (i:=j) (by omega)
  have hb₂ := S.bounds (i:=j+1) (by omega)
  have hgap := S.inc j (j+1) (by omega) (by omega)
  unfold gap at hi
  have hv : x j+1+i≤b := by omega
  let ys := points x s (j-s)
  have hys : Witnesses rank r a b (x j+1+i) ys := by
    apply points_witnesses S s (j-s) (x j+1+i) (by omega) hv
    intro l hl hh
    have h1 := S.mono (i:=l) (j:=j) (by omega) (by omega)
    have h2 := S.mono (i:=s) (j:=l) hl (by omega)
    omega
  have hws' := witness_enlarge hws hb₁.1 hb₂.2
  have happ : Witnesses rank r a b (x j+1+i) (ys++ws) := by
    refine ⟨List.nodup_append.mpr ⟨hys.1,hws.1,?_⟩,?_⟩
    · intro u hu v hv
      obtain ⟨l,hl,hh,rfl⟩ := points_mem.mp hu
      have hlt := S.inc l j (by omega) (by omega)
      have hv' := (hws.2 v hv).1
      omega
    · intro v hv'
      rcases List.mem_append.mp hv' with hv'|hv'
      · exact hys.2 v hv'
      · exact hws'.2 v hv'
  have hh := witness_length_le hw (v:=x j+1+i) (by omega) hv happ
  rw [List.length_append,hlen,points_length] at hh
  omega

/-- Backward-maximal-gap obstruction, using actual weak reachability. -/
theorem backward_obstruction {rank r h a b x n} (S : Spine rank a b x n)
    (hw : Width rank r (h+2) a b) (hr : 2^h<r) (j k t : Nat)
    (hj : j<n) (hk : 1≤k) (hkj : k≤j)
    (ht : t<gap x j) (hrd : r=k*gap x j+t)
    (hprev : ∀ l, j-k≤l → l<j → gap x l≤gap x j) : False := by
  let L := gap x j
  change r=k*L+t at hrd
  change t<L at ht
  have hL : 1≤L ∧ L≤2^h := gap_bounds S hw hr hj
  have hpos := S.inc j (j+1) (by omega) (by omega)
  have hLE : x (j+1)=x j+L := by dsimp [L,gap]; omega
  have hspan : ∀ s, j-k≤s → s≤j → x j≤x s+(j-s)*L := by
    intro s hs hs'
    apply span_bound x s j L hs'
    intro l hl hh
    have h1 := hprev l (by omega) hh
    have h2 := S.inc l (l+1) (by omega) (by omega)
    dsimp [gap] at h1
    omega
  have hxj := S.bounds (i:=j) (by omega)
  have hxs := hspan (j-k) (by omega) (by omega)
  have e : j-(j-k)=k := by omega
  rw [e] at hxs
  have hdx : x j≤x (j-k)+r := by omega
  have hwj := points_witnesses (r:=r) S (j-k) (k+1) (x j) (by omega) hxj.2 (by
    intro l hl hh
    have hlj : l≤j := by omega
    have hm := S.mono (i:=l) (j:=j) hlj (by omega)
    have hm' := S.mono (i:=j-k) (j:=l) hl (by omega)
    omega)
  have hkq := witness_length_le hw hxj.1 hxj.2 hwj
  rw [points_length] at hkq
  let H := h+2-k-1
  have heH : H+k+1=h+2 := by dsimp [H]; omega
  obtain ⟨T,hT,hws⟩ := gap_tree rank r (x j) (x (j+1)) hpos (by omega) (S.early hj)
  have hts : size T=L-1 := hT
  have hheight : height T≤H := height_from_depths T H (by
    intro i hi
    obtain ⟨ws,hw',hlen⟩ := hws i hi
    have hs := hspan (j-k+1) (by omega) (by omega)
    have e : j-(j-k+1)=k-1 := by omega
    rw [e] at hs
    have hm : (k-1)*L+L=k*L := by
      have e : k=k-1+1 := by omega
      conv => rhs; rw [e,Nat.add_mul,Nat.one_mul]
    have hd : x j+1+i≤x (j-k+1)+r := by omega
    have hh := gap_depth_bound S hw j (j-k+1) i (depthAt T i) hj (by omega) (by omega) hd ws hw' hlen
    omega)
  have hshallow : ∀ i, i<t → depthAt T i<H := by
    intro i hi
    obtain ⟨ws,hw',hlen⟩ := hws i (by omega)
    have hd : x j+1+i≤x (j-k)+r := by omega
    have hh := gap_depth_bound S hw j (j-k) i (depthAt T i) hj (by omega) (by omega) hd ws hw' hlen
    omega
  have hc := prefix_capacity_pointwise T t H hheight (by omega) hshallow
  have hc' : L+t≤2^H := by omega
  have hb := backward_gap_bound H k L t hk hc'
  have e : H+k-1=h := by omega
  rw [e] at hb
  omega

/-- Each gap index is bounded by the remaining distance to a largest gap.
    This finite descent makes the suffix-spine obstruction quantitative. -/
theorem index_bound {rank r h a b x n} (S : Spine rank a b x n)
    (hw : Width rank r (h+2) a b) (hr : 2^h<r) (j : Nat) (hj : j<n) :
    j < (2^h-gap x j+1)*r := by
  let d := 2^h-gap x j
  change j < (d+1)*r
  have hd : 2^h-gap x j=d := rfl
  clear_value d
  induction d using Nat.strongRecOn generalizing j with
  | ind d ih =>
    by_cases hgood : j < (d+1)*r
    · exact hgood
    have hbig : (d+1)*r≤j := by omega
    exfalso
    have hL := gap_bounds S hw hr hj
    let L := gap x j
    have hLpos : 0<L := by dsimp [L]; omega
    have hLr : L≤r := by dsimp [L]; omega
    let k := r/L
    let t := r%L
    have hk : 1≤k := Nat.div_pos hLr hLpos
    have hkr : k≤r := Nat.div_le_self _ _
    have ht : t<L := Nat.mod_lt _ hLpos
    have hrd : r=k*L+t := by
      have hm := Nat.mod_add_div r L
      rw [Nat.mul_comm L (r/L)] at hm
      dsimp [k,t]
      omega
    have hrj : r≤j := by
      rw [Nat.add_mul,Nat.one_mul] at hbig
      omega
    have hkj : k≤j := by omega
    have hnprev : ¬∀ l, j-k≤l → l<j → gap x l≤gap x j := by
      intro hp
      exact backward_obstruction S hw hr j k t hj hk hkj ht hrd hp
    simp only [Classical.not_forall,Nat.not_le] at hnprev
    obtain ⟨l,hl,hlj,hgt⟩ := hnprev
    have hll := gap_bounds S hw hr (i:=l) (by omega)
    let d' := 2^h-gap x l
    have hlt : d'<d := by dsimp [d']; omega
    have hb := ih d' hlt l (by omega) rfl
    have hmul := Nat.mul_le_mul_right r (show d'+1≤d by omega)
    have hbig' : d*r+r≤j := by
      rwa [Nat.add_mul,Nat.one_mul] at hbig
    omega

theorem spine_length {rank r h a b x n} (S : Spine rank a b x n)
    (hw : Width rank r (h+2) a b) (hr : 2^h<r) : n≤2^h*r := by
  by_cases hn : n≤2^h*r
  · exact hn
  exfalso
  let j := 2^h*r
  have hj : j<n := by dsimp [j]; omega
  have hL := gap_bounds S hw hr hj
  have H := index_bound S hw hr j hj
  have hp := Nat.mul_le_mul_right r (show 2^h-gap x j+1≤2^h by omega)
  change j < (2^h-gap x j+1)*r at H
  have he : j=2^h*r := rfl
  omega

/-- The suffix side of a least vertex spans at most m^2*r positions. -/
theorem side_bound (rank : Nat→Nat) (r h a b : Nat) (hab : a≤b)
    (hw : Width rank r (h+2) a b) (hr : 2^h<r)
    (hroot : ∀ v, a≤v → v≤b → rank a≤rank v) : b-a≤2^h*r*2^h := by
  obtain ⟨n,x,S⟩ := spine_exists rank a b hab hroot
  have hn := spine_length S hw hr
  have H := span_bound x 0 n (2^h) (by omega) (by
    intro l _ hl
    have hg := gap_bounds S hw hr hl
    have hm := S.inc l (l+1) (by omega) (by omega)
    unfold gap at hg
    omega)
  rw [Nat.sub_zero,S.first,S.last] at H
  have H' := Nat.mul_le_mul_right (2^h) hn
  omega

/-- Reversal of the path preserves weak reachability and width. -/
def reflectRank (rank : Nat→Nat) (b : Nat) : Nat→Nat := fun i=>rank (b-i)

theorem reflect_reach (rank : Nat→Nat) (r b v w : Nat) (hv : v≤b) (hw : w≤b)
    (H : Reach (reflectRank rank b) r v w) : Reach rank r (b-v) (b-w) := by
  obtain ⟨⟨h1,h2⟩,hm⟩ := H
  refine ⟨⟨by omega,by omega⟩,?_⟩
  intro x hx₁ hx₂
  have hxb : x≤b := by omega
  have hx : min v w≤b-x ∧ b-x≤max v w := by omega
  have hrk := hm (b-x) hx.1 hx.2
  unfold reflectRank at hrk
  have e : b-(b-x)=x := by omega
  rwa [e] at hrk

theorem reflect_width {rank r q b} (hw : Width rank r q 0 b) :
    Width (reflectRank rank b) r q 0 b := by
  intro v hv₁ hv₂ ws hn hr
  let ys := ws.map (fun w=>b-w)
  have hyn : ys.Nodup := by
    dsimp [ys]
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map,List.pairwise_iff_getElem]
    intro i j hi hj hij
    have hb₁ := (hr ws[i] (List.getElem_mem hi)).2.1
    have hb₂ := (hr ws[j] (List.getElem_mem hj)).2.1
    rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem] at hn
    have hne := hn i j hi hj hij
    omega
  have hyr : ∀ w∈ys, 0≤w ∧ w≤b ∧ Reach rank r (b-v) w := by
    intro w hm
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
    obtain ⟨hu₁,hu₂,hur⟩ := hr u hu
    exact ⟨by omega,by omega,reflect_reach rank r b v u hv₂ hu₂ hur⟩
  have H := hw (b-v) (by omega) (by omega) ys hyn hyr
  simpa [ys] using H

/-- Main lower-bound theorem, with no abstract combinatorial assumption:
    any width-(h+2) order of the actual finite path [0,b] at radius r>2^h
    has at most 2*(2^h)^2*r+1 vertices. -/
theorem finite_path_bound (rank : Nat→Nat) (r h b : Nat) (hr : 2^h<r)
    (hw : Width rank r (h+2) 0 b) : b≤2*(2^h*r*2^h) := by
  obtain ⟨c,hc₁,hc₂,hcmin⟩ := interval_min rank 0 (b+1) (by omega)
  have hcb : c≤b := by omega
  have hright := side_bound rank r h c b hcb (width_sub hw (by omega) (by omega)) hr (by
    intro v hv hb
    exact hcmin v (by omega) (by omega))
  have hwrev := reflect_width hw
  have hleft := side_bound (reflectRank rank b) r h (b-c) b (by omega)
    (width_sub hwrev (by omega) (by omega)) hr (by
      intro v hv hb
      unfold reflectRank
      have e : b-(b-c)=c := by omega
      rw [e]
      exact hcmin (b-v) (by omega) (by omega))
  omega

/-- An explicit finite path witnessing the non-dyadic sharp lower bound.
    Rank functions are arbitrary; hence the conclusion covers every total order. -/
theorem path_lower_witness (r h : Nat) (hr : 2^h<r) :
    ∀ rank : Nat→Nat, ¬Width rank r (h+2) 0 (2*(2^h*r*2^h)+1) := by
  intro rank hw
  have H := finite_path_bound rank r h _ hr hw
  omega

#print axioms spine_exists
#print axioms backward_obstruction
#print axioms side_bound
#print axioms finite_path_bound
#print axioms path_lower_witness

end PathSpine150
