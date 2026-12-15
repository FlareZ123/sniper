import PathThreshold80

namespace PathAllWidths80
open PathWeakCapacity42 PathGap121 GapUpper121 TreeRank121 PathSpine80 PathExact80
open GreedyStates80 PathThreshold80

/-- A rank-order feasibility predicate on the literal path 0..n. -/
def HasWidth (r n q : Nat) : Prop :=
  ∃ rank : Nat→Nat, InjOnPath rank n ∧ Width rank r q 0 n

theorem width_mono {rank r q q' lo hi} (hw : Width rank r q lo hi) (hle : q≤q') : Width rank r q' lo hi := by
  intro v hv hv' ws hn hs
  exact Nat.le_trans (hw v hv hv' ws hn hs) hle

theorem self_reach (rank : Nat→Nat) (r v : Nat) : Reach rank r v v := by
  refine ⟨⟨by omega,by omega⟩,?_⟩
  intro x hx hx'
  simp at hx hx'
  have he : x=v := by omega
  simp [he]

theorem no_width_zero (r n : Nat) : ¬HasWidth r n 0 := by
  rintro ⟨rank,_,hw⟩
  have H := hw 0 (by omega) (by omega) [0] (by simp) (by
    intro w hm
    simp at hm
    subst w
    exact ⟨by omega,by omega,self_reach rank r 0⟩)
  simp at H

/-- Full-radius tree-depth upper bound, valid for every radius. -/
theorem tree_upper (r q n : Nat) (hc : n+1<2^q) : HasWidth r n q := by
  obtain ⟨t,ht,hh,_⟩ := capped_tree_exists q (n+1) 0 (by omega) (by omega)
  refine ⟨treeRank t,?_,?_⟩
  · intro x y hx hy he
    exact treeRank_inj t x y (by omega) (by omega) he
  · intro v _ hv ws hn hws
    have Hsub : ws ⊆ ancList r 0 t v := by
      intro w hm
      have H := hws w hm
      have H' := ancestor_upper (treeRank t) r 0 0 t (by intro i _; simp) v w
        (by omega) (by omega) (by simpa using H.2.2)
      simpa using H'
    have Hlen := hn.length_le_of_subset Hsub
    rw [ancList_length] at Hlen
    exact Nat.le_trans Hlen (Nat.le_trans (ancCount_le_depth r t v (by omega))
      (Nat.le_trans (depth_le_height t v (by omega)) hh))

/-- A block of 2^h vertices immediately after an earlier minimum gives an
    h+2-witness vertex when the radius is at least 2^h. -/
theorem adjacent_block_obstruction (rank : Nat→Nat) (r h a n : Nat) (hr : 2^h≤r)
    (ha : a+2^h≤n) (hmin : ∀ v, a≤v → v≤a+2^h → rank a≤rank v) :
    ¬Width rank r (h+1) 0 n := by
  intro hw
  let m := 2^h
  have hm : 0<m := Nat.pow_pos (by decide)
  obtain ⟨t,ht,ho⟩ := ordered_exists rank m (a+1)
  have hdepth : ∀ i, i<size t → depthAt t i≤h := by
    intro i hi
    obtain ⟨ws,hws,hlen⟩ := ancestors_witness rank r (a+1) t ho (by omega) i hi
    let v := a+1+i
    have hv : a<v := by dsimp [v]; omega
    have hv' : v≤a+m := by dsimp [v]; omega
    have hreach : Reach rank r v a := by
      refine ⟨⟨by omega,by omega⟩,?_⟩
      intro x hx hx'
      exact hmin x (by omega) (by dsimp [m] at hv'; omega)
    have hnot : a∉ws := by
      intro H
      have H' := (hws.2 a H).1
      omega
    have hws' := witness_enlarge hws (a:=0) (b:=n) (by omega) (by omega)
    have H := witness_cons hws' hnot (by omega) (by omega) hreach
    have Hlen := witness_length_le hw (by omega : 0≤v) (by omega : v≤n) H
    simp only [List.length_cons,hlen] at Hlen
    omega
  have Hcap := size_prefix_capacity h t (height_from_depths t h hdepth)
  rw [ht] at Hcap
  dsimp [m] at Hcap
  omega

/-- If r>=2^h, every path with at least 2^(h+1) vertices needs width h+2.
    The root-minimum argument examines one adjacent block within radius. -/
theorem large_radius_lower (rank : Nat→Nat) (r h n : Nat) (hr : 2^h≤r)
    (hn : 2^(h+1)≤n+1) : ¬Width rank r (h+1) 0 n := by
  intro hw
  let m := 2^h
  have hm : 0<m := Nat.pow_pos (by decide)
  have Hn : 2*m≤n+1 := by dsimp [m]; rw [Nat.pow_succ,Nat.mul_comm] at hn; exact hn
  let b := 2*m-1
  have hb : b≤n := by dsimp [b]; omega
  obtain ⟨a,_,ha,hmin⟩ := interval_min rank 0 (b+1) (by omega)
  have ha' : a≤b := by omega
  by_cases H : a+m≤b
  · apply adjacent_block_obstruction rank r h a n hr (by dsimp [m] at H; omega) _ hw
    intro v hv hv'
    exact hmin v (by omega) (by dsimp [m] at H; omega)
  · have Hleft : m≤a := by dsimp [b] at *; omega
    have hw' := width_reflect rank r (h+1) b (width_sub hw (by omega) hb)
    apply adjacent_block_obstruction (fun v=>rank (b-v)) r h (b-a) b hr (by dsimp [m] at Hleft; omega) _ hw'
    intro v hv hv'
    have Hr := hmin (b-v) (by omega) (by omega)
    simpa [show b-(b-a)=a by omega] using Hr

theorem large_radius_iff (r h n : Nat) (hr : 2^h≤r) :
    HasWidth r n (h+1) ↔ n+1<2^(h+1) := by
  constructor
  · rintro ⟨rank,_,hw⟩
    by_cases H : n+1<2^(h+1)
    · exact H
    · exact False.elim (large_radius_lower rank r h n hr (by omega) hw)
  · exact tree_upper r (h+1) n

/-- The exact weak coloring number of every finite nonempty path, in terms
    of one executable threshold evaluation at the only potentially
    ambiguous width. n is the highest vertex label, so |V|=n+1. -/
def pathValue (r n : Nat) : Nat :=
  let k := ceilLog₂ r
  let cap := if 0<k ∧ n≤2*thresholdSpan r (k-1) then k+1 else k+2
  min (ceilLog₂ (n+2)) cap

theorem ceilLog₂_pos (n : Nat) (hn : 1<n) : 0<ceilLog₂ n := by
  by_cases H : ceilLog₂ n=0
  · have H' := (ceilLog₂_le_iff n 0 (by omega)).mp (by omega)
    simp at H'
    omega
  · omega

theorem pathValue_positive (r n : Nat) : 0<pathValue r n := by
  have H := ceilLog₂_pos (n+2) (by omega)
  unfold pathValue
  dsimp only
  split <;> omega

/-- This establishes the exact minimum over all total orders, not merely
    an upper bound or a test of the largest attainable value. -/
theorem pathValue_feasible_iff (r n q : Nat) (hr : 0<r) : HasWidth r n q ↔ pathValue r n≤q := by
  let k := ceilLog₂ r
  let d := ceilLog₂ (n+2)
  have hkr : r≤2^k := (ceilLog₂_le_iff r k hr).mp (Nat.le_refl _)
  have hdpos : 0<d := ceilLog₂_pos (n+2) (by omega)
  have hd (q : Nat) : d≤q ↔ n+1<2^q := by
    have H := ceilLog₂_le_iff (n+2) q (by omega)
    exact H.trans (by omega)
  change HasWidth r n q ↔ min d (if 0<k ∧ n≤2*thresholdSpan r (k-1) then k+1 else k+2)≤q
  by_cases hqhigh : k+2≤q
  · have H : HasWidth r n q := by
      obtain ⟨rank,hi,hw⟩ := path_uniform_upper r k n hkr
      exact ⟨rank,hi,width_mono hw hqhigh⟩
    have H' : min d (if 0<k ∧ n≤2*thresholdSpan r (k-1) then k+1 else k+2)≤q := by split <;> omega
    exact ⟨fun _=>H',fun _=>H⟩
  · by_cases hqlo : q≤k
    · by_cases hq0 : q=0
      · subst q
        have H : ¬min d (if 0<k ∧ n≤2*thresholdSpan r (k-1) then k+1 else k+2)≤0 := by split <;> omega
        exact ⟨fun h=>False.elim (no_width_zero r n h),fun h=>False.elim (H h)⟩
      · let h := q-1
        have hqh : h+1=q := by dsimp [h]; omega
        have hrad : 2^h≤r := by
          by_cases H : r≤2^h
          · have H' := (ceilLog₂_le_iff r h hr).mpr H
            change k≤h at H'
            omega
          · omega
        have H := large_radius_iff r h n hrad
        rw [hqh] at H
        rw [H,←hd q]
        split <;> omega
    · have hq : q=k+1 := by omega
      by_cases hk0 : k=0
      · have hq1 : q=1 := by omega
        have H := large_radius_iff r 0 n (by simp; omega)
        rw [show 0+1=q by omega] at H
        rw [H,←hd q]
        simp [hk0,hq1]
        omega
      · let h := k-1
        have hkh : h+1=k := by dsimp [h]; omega
        have hrad : 2^h<r := by
          by_cases H : r≤2^h
          · have H' := (ceilLog₂_le_iff r h hr).mpr H
            change k≤h at H'
            omega
          · omega
        have H := path_threshold_iff r h n hrad
        change HasWidth r n (h+2) ↔ n≤2*thresholdSpan r h at H
        rw [show h+2=q by omega] at H
        change HasWidth r n q ↔ n≤2*thresholdSpan r (k-1) at H
        rw [H]
        by_cases Hsmall : n≤2*thresholdSpan r (k-1)
        · simp [show 0<k by omega,Hsmall,hq]
          omega
        · have Hd : ¬d≤q := by
            intro Hd
            have Htree := tree_upper r q n ((hd q).mp Hd)
            exact Hsmall (H.mp Htree)
          simp [Hsmall]
          omega

/-- The numerical value is attained, and every total order has a vertex
    with at least that many literal weakly reachable vertices. -/
theorem pathValue_exact (r n : Nat) (hr : 0<r) :
    (∃ rank : Nat→Nat, InjOnPath rank n ∧
      ∀ v, v≤n → (weakReachList rank r n v).length≤pathValue r n) ∧
    (∀ rank : Nat→Nat, InjOnPath rank n →
      ∃ v, v≤n ∧ pathValue r n≤(weakReachList rank r n v).length) := by
  obtain ⟨rank,hi,hw⟩ := (pathValue_feasible_iff r n (pathValue r n) hr).mpr (Nat.le_refl _)
  refine ⟨⟨rank,hi,(width_iff_cardinality rank r _ n).mp hw⟩,?_⟩
  intro rank' hi'
  apply Classical.byContradiction
  intro H
  have hpos := pathValue_positive r n
  have Hsmall : ∀ v, v≤n → (weakReachList rank' r n v).length≤pathValue r n-1 := by
    intro v hv
    by_cases H' : (weakReachList rank' r n v).length≤pathValue r n-1
    · exact H'
    · exact False.elim (H ⟨v,hv,by omega⟩)
  have Hw := (width_iff_cardinality rank' r _ n).mpr Hsmall
  have H' := (pathValue_feasible_iff r n (pathValue r n-1) hr).mp ⟨rank',hi',Hw⟩
  omega

end PathAllWidths80

#print axioms PathAllWidths80.large_radius_iff
#print axioms PathAllWidths80.pathValue_feasible_iff
#print axioms PathAllWidths80.pathValue_exact
