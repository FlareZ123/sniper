import PathGap121

namespace PathSpine80
open PathGap121 PathWeakCapacity42

/-- Positions of successive suffix minima, including the first and last vertex.
    `nextMin` is stronger than merely being a suffix minimum. -/
structure Spine (rank x : Nat → Nat) (s lo hi : Nat) : Prop where
  bounds : ∀ j, j ≤ s → lo ≤ x j ∧ x j ≤ hi
  inc : ∀ i j, i < j → j ≤ s → x i < x j
  minAt : ∀ j, j ≤ s → ∀ v, x j ≤ v → v ≤ hi → rank (x j) ≤ rank v
  nextMin : ∀ j, j < s → ∀ v, x j < v → v ≤ hi → rank (x (j+1)) ≤ rank v

def gap (x : Nat → Nat) (j : Nat) : Nat := x (j+1) - x j

theorem spine_early {rank x s lo hi} (sp : Spine rank x s lo hi) (j : Nat) (hj : j < s) :
    Early rank (x j) (x (j+1)) := by
  intro v hv₁ hv₂
  have hb := sp.bounds (j+1) (by omega)
  exact ⟨sp.minAt j (by omega) v (by omega) (by omega), sp.nextMin j hj v hv₁ (by omega)⟩

theorem dist_bound {rank x s lo hi} (sp : Spine rank x s lo hi) (i j L : Nat)
    (hij : i ≤ j) (hj : j ≤ s) (hgap : ∀ z, i ≤ z → z < j → gap x z ≤ L) :
    x j ≤ x i + (j-i)*L := by
  induction j with
  | zero =>
    have e : i=0 := by omega
    subst i
    simp
  | succ j ih =>
    by_cases he : i=j+1
    · subst i; simp
    · have h₁ := ih (by omega) (by omega) (fun z hz hzz => hgap z hz (by omega))
      have h₂ := hgap j (by omega) (by omega)
      have h₃ := sp.inc j (j+1) (by omega) hj
      have heq : j+1-i=(j-i)+1 := by omega
      rw [heq,Nat.add_mul, Nat.one_mul]
      unfold gap at h₂
      omega

/-- Add all a preceding spine endpoints. All are strictly before x_j. -/
def previous (x : Nat → Nat) (j a : Nat) : List Nat :=
  (List.range a).map (fun i => x (j-a+i))

theorem previous_lt {rank x s lo hi} (sp : Spine rank x s lo hi)
    (j a : Nat) (ha : a ≤ j) (hj : j ≤ s) (w : Nat) (hw : w ∈ previous x j a) : w < x j := by
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hw
  rw [List.mem_range] at hi
  exact sp.inc _ _ (by omega) hj

theorem previous_witnesses {rank x s lo hi} (sp : Spine rank x s lo hi)
    (r j a v : Nat) (ha : a ≤ j) (hj : j ≤ s) (hv : x j ≤ v) (hv' : v ≤ hi)
    (hd : v ≤ x (j-a)+r) : Witnesses rank r lo hi v (previous x j a) := by
  constructor
  · unfold previous
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.pairwise_lt_range
    intro i k hi hk hik
    rw [List.mem_range] at hi hk
    exact Nat.ne_of_lt (sp.inc _ _ (by omega) (by omega))
  · intro w hw
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hw
    rw [List.mem_range] at hi
    have hb := sp.bounds (j-a+i) (by omega)
    have hx := sp.inc (j-a+i) j (by omega) hj
    have hdist : x (j-a) ≤ x (j-a+i) := by
      by_cases hz : i=0
      · simp [hz]
      · exact Nat.le_of_lt (sp.inc _ _ (by omega) (by omega))
    refine ⟨hb.1,hb.2,⟨by omega,by omega⟩,?_⟩
    intro u hu₁ hu₂
    rw [Nat.min_eq_right (by omega)] at hu₁
    rw [Nat.max_eq_left (by omega)] at hu₂
    exact sp.minAt _ (by omega) u hu₁ (by omega)

theorem append_witnesses {rank r lo hi v ws zs} (hw : Witnesses rank r lo hi v ws)
    (hz : Witnesses rank r lo hi v zs) (hd : ∀ a ∈ ws, ∀ b ∈ zs, a ≠ b) :
    Witnesses rank r lo hi v (ws++zs) := by
  refine ⟨List.nodup_append.mpr ⟨hw.1,hz.1,hd⟩,?_⟩
  intro w hm
  rcases List.mem_append.mp hm with hm | hm
  · exact hw.2 w hm
  · exact hz.2 w hm

theorem backward_obstruction {rank x s lo hi} (sp : Spine rank x s lo hi)
    (r h j : Nat) (hm : 2^h < r) (hj : j < s) (hjr : r ≤ j)
    (hw : Width rank r (h+2) lo hi) (hc : gap x j ≤ 2^h)
    (hprev : ∀ i, i < j → j ≤ i+r → gap x i ≤ gap x j) : False := by
  let L := gap x j
  let k := r/L
  let t := r%L
  have hL : 0<L := by
    have hh := sp.inc j (j+1) (by omega) (by omega)
    unfold L gap; omega
  have hLm : L ≤ 2^h := hc
  have hk : 1 ≤ k := Nat.div_pos (by omega) hL
  have hkj : k ≤ j := Nat.le_trans (Nat.div_le_self r L) hjr
  have hkr : k ≤ r := Nat.div_le_self r L
  have ht : t<L := Nat.mod_lt _ hL
  have hr : k*L+t=r := by simpa [k,t,Nat.mul_comm] using Nat.div_add_mod r L
  have hdist : ∀ a, a ≤ k → x j ≤ x (j-a)+a*L := by
    intro a ha
    have h := dist_bound sp (j-a) j L (by omega) (by omega) (by
      intro z hz hzz
      apply hprev z hzz
      omega)
    rwa [show j-(j-a)=a by omega] at h
  have hx := sp.bounds j (by omega)
  have hxs := sp.bounds (j+1) (by omega)
  have hinc := sp.inc j (j+1) (by omega) (by omega)
  have hgap : x (j+1)-x j=L := rfl
  have hprevSelf := previous_witnesses sp r j k (x j) hkj (by omega) (by omega) hx.2 (by have hd := hdist k (by omega); omega)
  have hself : Witnesses rank r lo hi (x j) [x j] := by
    refine ⟨by simp,?_⟩
    intro w hw'
    simp only [List.mem_singleton] at hw'
    subst w
    refine ⟨hx.1,hx.2,⟨by omega,by omega⟩,?_⟩
    intro z hz hz'
    simp at hz hz'
    have e : z=x j := by omega
    simp [e]
  have hws0 := append_witnesses hprevSelf hself (by
    intro a ha b hb
    simp only [List.mem_singleton] at hb
    subst b
    exact Nat.ne_of_lt (previous_lt sp j k hkj (by omega) a ha))
  have hcount := witness_length_le hw hx.1 hx.2 hws0
  simp [previous] at hcount
  let H := h+1-k
  obtain ⟨T,hT,hW⟩ := gap_tree rank r (x j) (x (j+1)) hinc (by omega) (spine_early sp j hj)
  have hall : ∀ i, i < size T → depthAt T i ≤ H := by
    intro i hi'
    let v := x j+1+i
    obtain ⟨ws,hws,hlen⟩ := hW i hi'
    have hreach : v ≤ x (j-(k-1))+r := by
      have hh := hdist (k-1) (by omega)
      have he : (k-1)*L+L=k*L := by
        calc
          (k-1)*L+L = (k-1+1)*L := by rw [Nat.add_mul,Nat.one_mul]
          _ = k*L := by rw [show k-1+1=k by omega]
      dsimp [v]
      omega
    have hw' := previous_witnesses sp r j (k-1) v (by omega) (by omega) (by dsimp [v]; omega) (by dsimp [v]; omega) hreach
    have hjoined := append_witnesses hw' (witness_enlarge hws hx.1 hxs.2) (by
      intro a ha b hb
      have ha' := previous_lt sp j (k-1) (by omega) (by omega) a ha
      have hb' := (hws.2 b hb).1
      omega)
    have hlen' := witness_length_le hw (v:=v) (by dsimp [v]; omega) (by dsimp [v]; omega) hjoined
    simp [previous,hlen] at hlen'
    dsimp [H]
    omega
  have hshallow : ∀ i, i < t → depthAt T i < H := by
    intro i hi'
    have hi'' : i < size T := by omega
    let v := x j+1+i
    obtain ⟨ws,hws,hlen⟩ := hW i hi''
    have hreach : v ≤ x (j-k)+r := by
      have hh := hdist k (by omega)
      dsimp [v]
      omega
    have hw' := previous_witnesses sp r j k v hkj (by omega) (by dsimp [v]; omega) (by dsimp [v]; omega) hreach
    have hjoined := append_witnesses hw' (witness_enlarge hws hx.1 hxs.2) (by
      intro a ha b hb
      have ha' := previous_lt sp j k hkj (by omega) a ha
      have hb' := (hws.2 b hb).1
      omega)
    have hlen' := witness_length_le hw (v:=v) (by dsimp [v]; omega) (by dsimp [v]; omega) hjoined
    simp [previous,hlen] at hlen'
    dsimp [H]
    omega
  have hcapacity := prefix_capacity_pointwise T t H (height_from_depths T H hall) (by omega) hshallow
  have hcap : L+t ≤ 2^H := by omega
  have hfinal := backward_gap_bound H k L t hk hcap
  have he : H+k-1=h := by dsimp [H]; omega
  rw [he,hr] at hfinal
  omega

/-- Pure finite descending-index argument; no infinite order or compactness. -/
theorem finite_descent (g : Nat → Nat) (s m r : Nat) (_hr : 0<r)
    (hpos : ∀ j, j<s → 0<g j) (hcap : ∀ j, j<s → g j≤m)
    (hpred : ∀ j, j<s → r≤j → ∃ i, i<j ∧ j≤i+r ∧ g j<g i) : s≤m*r := by
  have hb : ∀ j, j<s → j<(m-g j+1)*r := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro hj
      by_cases h : j<r
      · have hh := Nat.mul_le_mul_right r (show 1≤m-g j+1 by omega)
        simp at hh
        omega
      · obtain ⟨i,hi,hd,hg⟩ := hpred j hj (by omega)
        have hI := ih i hi (by omega)
        have hle : m-g i+2 ≤ m-g j+1 := by have hi' := hcap i (by omega); omega
        have hmul := Nat.mul_le_mul_right r hle
        have he : (m-g i+2)*r=(m-g i+1)*r+r := by
          rw [show m-g i+2=m-g i+1+1 by omega,Nat.add_mul,Nat.one_mul]
        omega
  by_cases hs : s=0
  · simp [hs]
  · have hh := hb (s-1) (by omega)
    have hc := Nat.mul_le_mul_right r (show m-g (s-1)+1≤m by have hp:=hpos (s-1) (by omega); have hcap':=hcap (s-1) (by omega); omega)
    omega

theorem spine_span {rank x s lo hi} (sp : Spine rank x s lo hi)
    (r h : Nat) (hm : 2^h<r) (hw : Width rank r (h+2) lo hi) :
    x s ≤ x 0 + (2^h*r)*2^h := by
  have hc : ∀ j, j<s → gap x j≤2^h := by
    intro j hj
    exact no_long_gap rank r h (gap x j) (x j) (x (j+1)) hm rfl (spine_early sp j hj)
      (width_sub hw (sp.bounds j (by omega)).1 (sp.bounds (j+1) (by omega)).2)
  have hs := finite_descent (gap x) s (2^h) r (by exact Nat.zero_lt_of_lt hm) (by
    intro j hj
    have hinc := sp.inc j (j+1) (by omega) (by omega)
    unfold gap; omega) hc (by
    intro j hj hjr
    apply Classical.byContradiction
    intro hn
    apply backward_obstruction sp r h j hm hj hjr hw (hc j hj)
    intro i hi hi'
    exact Nat.le_of_not_gt (fun hg => hn ⟨i,hi,hi',hg⟩))
  have hd := dist_bound sp 0 s (2^h) (by omega) (by omega) (by intro z _ hz; exact hc z hz)
  simp at hd
  have hb := Nat.mul_le_mul_right (2^h) hs
  omega

/-- A suffix-minimum spine exists starting from a minimum-ranked left endpoint.
    Induction is on interval length, not on an unbounded order. -/
theorem exists_spine (rank : Nat → Nat) (lo hi : Nat) (hl : lo ≤ hi)
    (hmin : ∀ v, lo≤v → v≤hi → rank lo≤rank v) :
    ∃ (s : Nat) (x : Nat → Nat), x 0=lo ∧ x s=hi ∧ Spine rank x s lo hi := by
  have aux : ∀ d lo, hi-lo=d → lo≤hi →
      (∀ v, lo≤v → v≤hi → rank lo≤rank v) →
      ∃ (s : Nat) (x : Nat → Nat), x 0=lo ∧ x s=hi ∧ Spine rank x s lo hi := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro lo heq hl hmin
      by_cases hz : lo=hi
      · subst lo
        refine ⟨0,fun _=>hi,rfl,rfl,?_⟩
        exact ⟨fun _ _=>⟨by omega,by omega⟩,fun i j hij hj=>by omega,
          fun j hj v hv hv'=>hmin v hv hv',fun j hj=>by omega⟩
      · obtain ⟨k,hk₁,hk₂,hk⟩ := interval_min rank (lo+1) (hi-lo) (by omega)
        have hkl : lo<k := by omega
        have hkh : k≤hi := by omega
        obtain ⟨s,x,hx0,hxs,sp⟩ := ih (hi-k) (by omega) k rfl hkh (by
          intro v hv₁ hv₂
          exact hk v (by omega) (by omega))
        let y : Nat→Nat := fun j=>match j with | 0=>lo | j+1=>x j
        refine ⟨s+1,y,rfl,hxs,?_⟩
        constructor
        · intro j hj
          cases j with
          | zero => exact ⟨Nat.le_refl _,hl⟩
          | succ j =>
            obtain ⟨ha,hb⟩ := sp.bounds j (by omega)
            exact ⟨by change lo≤x j; omega,hb⟩
        · intro i j hij hj
          cases j with
          | zero => omega
          | succ j =>
            cases i with
            | zero =>
              have hb := sp.bounds j (by omega)
              change lo<x j
              omega
            | succ i => exact sp.inc i j (by omega) (by omega)
        · intro j hj v hv₁ hv₂
          cases j with
          | zero => exact hmin v hv₁ hv₂
          | succ j => exact sp.minAt j (by omega) v hv₁ hv₂
        · intro j hj v hv₁ hv₂
          cases j with
          | zero =>
            change rank (x 0)≤rank v
            rw [hx0]
            exact hk v (by change lo<v at hv₁; omega) (by omega)
          | succ j => exact sp.nextMin j (by omega) v hv₁ hv₂
  exact aux (hi-lo) lo rfl hl hmin

theorem one_side_span (rank : Nat→Nat) (r h lo hi : Nat) (hm : 2^h<r)
    (hl : lo≤hi) (hmin : ∀ v, lo≤v → v≤hi → rank lo≤rank v)
    (hw : Width rank r (h+2) lo hi) : hi≤lo+(2^h*r)*2^h := by
  obtain ⟨s,x,hx₀,hxs,sp⟩ := exists_spine rank lo hi hl hmin
  have hs := spine_span sp r h hm hw
  rwa [hx₀,hxs] at hs

/-- Reflection preserves literal interval reachability, including distance. -/
theorem reach_reflect (rank : Nat→Nat) (r n v w : Nat) (hv : v≤n) (hw : w≤n)
    (hr : Reach (fun i=>rank (n-i)) r v w) : Reach rank r (n-v) (n-w) := by
  obtain ⟨hd,hmin⟩ := hr
  refine ⟨⟨by omega,by omega⟩,?_⟩
  intro x hx₁ hx₂
  have hx : x≤n := by omega
  have h := hmin (n-x) (by omega) (by omega)
  dsimp at h
  rwa [show n-(n-x)=x by omega] at h

theorem width_reflect (rank : Nat→Nat) (r q n : Nat) (hw : Width rank r q 0 n) :
    Width (fun i=>rank (n-i)) r q 0 n := by
  intro v hv hv' ws hn hs
  have hn' : (ws.map (fun i=>n-i)).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hn)
    intro a b ha hb hne
    have h₁ := (hs a ha).2.1
    have h₂ := (hs b hb).2.1
    omega
  have h := hw (n-v) (by omega) (by omega) (ws.map (fun i=>n-i)) hn' (by
    intro w hm
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    have hh := hs a ha
    exact ⟨by omega,by omega,reach_reflect rank r n v a hv' hh.2.1 hh.2.2⟩)
  simpa using h

/-- All orders on the literal path with vertices 0,...,n. This is the
    non-dyadic lower-bound obligation in A42's exact-maximum theorem. -/
theorem path_bound (rank : Nat→Nat) (r h n : Nat) (hm : 2^h<r)
    (hw : Width rank r (h+2) 0 n) : n≤2*((2^h*r)*2^h) := by
  obtain ⟨p,hp₁,hp₂,hmin⟩ := interval_min rank 0 (n+1) (by omega)
  have hp : p≤n := by omega
  have hr := one_side_span rank r h p n hm hp (by
    intro v hv hv'
    exact hmin v (by omega) (by omega)) (width_sub hw (by omega) (by omega))
  have hl := one_side_span (fun i=>rank (p-i)) r h 0 p hm (by omega) (by
    intro v hv hv'
    simp
    exact hmin (p-v) (by omega) (by omega)) (width_reflect rank r (h+2) p (width_sub hw (by omega) hp))
  omega

theorem no_order_above_bound (r h n : Nat) (hm : 2^h<r)
    (hn : 2*((2^h*r)*2^h)<n) : ¬∃ rank : Nat→Nat, Width rank r (h+2) 0 n := by
  intro ⟨rank,hw⟩
  have hb := path_bound rank r h n hm hw
  omega

end PathSpine80

#print axioms PathSpine80.finite_descent
#print axioms PathSpine80.backward_obstruction
#print axioms PathSpine80.spine_span

#print axioms PathSpine80.exists_spine
#print axioms PathSpine80.path_bound
#print axioms PathSpine80.no_order_above_bound
