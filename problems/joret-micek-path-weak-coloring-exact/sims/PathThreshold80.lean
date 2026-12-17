import SpineGreedyUpper80

namespace PathThreshold80
open PathWeakCapacity42 PathGap121 PathSpine80 PathExact80
open WeightedCaps80 GreedyStates80 SpineGreedyLower80 SpineGreedyUpper80

/-- Join two reflected copies at their common earliest endpoint.
    Parity keeps all ranks distinct across the two sides. -/
def joinRank (rank : Nat→Nat) (a v : Nat) : Nat :=
  if v≤a then 2*rank (a-v) else 2*rank (v-a)+1

theorem join_left (rank : Nat→Nat) (a v : Nat) (hv : v≤a) :
    joinRank rank a v=2*rank (a-v) := by simp [joinRank,hv]

theorem join_right (rank : Nat→Nat) (a v : Nat) (hv : a<v) :
    joinRank rank a v=2*rank (v-a)+1 := by simp [joinRank,show ¬v≤a by omega]

theorem rank_positive {rank : Nat→Nat} {a v : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (hv : 0<v) (hva : v≤a) : 0<rank v := by
  by_cases H : rank v=0
  · have H' := hi v 0 hva (by omega) (by omega)
    omega
  · omega

theorem join_zero {rank : Nat→Nat} {a : Nat} (h0 : rank 0=0) : joinRank rank a a=0 := by
  simp [joinRank,h0]

theorem join_positive {rank : Nat→Nat} {a v : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (_hv : v≤2*a) (hne : v≠a) : 0<joinRank rank a v := by
  by_cases h : v≤a
  · rw [join_left rank a v h]
    have H := rank_positive hi h0 (v:=a-v) (by omega) (by omega)
    omega
  · rw [join_right rank a v (by omega)]
    omega

theorem join_injective {rank : Nat→Nat} {a : Nat} (hi : InjOnPath rank a) :
    InjOnPath (joinRank rank a) (2*a) := by
  intro v w hv hw he
  by_cases hv' : v≤a <;> by_cases hw' : w≤a
  · rw [join_left rank a v hv',join_left rank a w hw'] at he
    have H := hi (a-v) (a-w) (by omega) (by omega) (by omega)
    omega
  · rw [join_left rank a v hv',join_right rank a w (by omega)] at he
    omega
  · rw [join_right rank a v (by omega),join_left rank a w hw'] at he
    omega
  · rw [join_right rank a v (by omega),join_right rank a w (by omega)] at he
    have H := hi (v-a) (w-a) (by omega) (by omega) (by omega)
    omega

theorem join_right_order {rank : Nat→Nat} {a v w : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (hv : a≤v) (hv' : v≤2*a) (hw : a≤w) (hw' : w≤2*a) :
    joinRank rank a v≤joinRank rank a w → rank (v-a)≤rank (w-a) := by
  intro H
  by_cases hev : v=a
  · subst v; simp [h0]
  · by_cases hew : w=a
    · subst w
      have H' := join_positive hi h0 hv' hev
      rw [join_zero h0] at H
      omega
    · rw [join_right rank a v (by omega),join_right rank a w (by omega)] at H
      omega

theorem join_left_reach {rank : Nat→Nat} {r a v w : Nat} (hv : v≤a) (hw : w≤a)
    (H : Reach (joinRank rank a) r v w) : Reach rank r (a-v) (a-w) := by
  obtain ⟨hd,hmin⟩ := H
  refine ⟨⟨by omega,by omega⟩,?_⟩
  intro x hx hx'
  have hxa : x≤a := by omega
  have H := hmin (a-x) (by omega) (by omega)
  rw [join_left rank a w hw,join_left rank a (a-x) (by omega),show a-(a-x)=x by omega] at H
  omega

theorem join_right_reach {rank : Nat→Nat} {r a v w : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (hv : a≤v) (hv' : v≤2*a) (hw : a≤w) (hw' : w≤2*a)
    (H : Reach (joinRank rank a) r v w) : Reach rank r (v-a) (w-a) := by
  obtain ⟨hd,hmin⟩ := H
  refine ⟨⟨by omega,by omega⟩,?_⟩
  intro x hx hx'
  have H := hmin (a+x) (by omega) (by omega)
  have H' := join_right_order hi h0 hw hw' (by omega : a≤a+x) (by omega : a+x≤2*a) H
  rwa [show a+x-a=x by omega] at H'

theorem join_no_cross {rank : Nat→Nat} {r a v w : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (hw : w≤2*a) (H : Reach (joinRank rank a) r v w) :
    (v≤a → w≤a) ∧ (a≤v → a≤w) := by
  constructor
  · intro hv
    by_cases hw' : w≤a
    · exact hw'
    · have Hr := H.2 a (by omega) (by omega)
      rw [join_zero h0] at Hr
      have Hp := join_positive hi h0 hw (by omega)
      omega
  · intro hv
    by_cases hw' : a≤w
    · exact hw'
    · have Hr := H.2 a (by omega) (by omega)
      rw [join_zero h0] at Hr
      have Hp := join_positive hi h0 hw (by omega)
      omega

theorem join_width {rank : Nat→Nat} {r q a : Nat} (hi : InjOnPath rank a) (h0 : rank 0=0)
    (hw : Width rank r q 0 a) : Width (joinRank rank a) r q 0 (2*a) := by
  intro v _ hv ws hn hws
  by_cases hvl : v≤a
  · have hwl : ∀ w∈ws, w≤a := by
      intro w hm
      have H := hws w hm
      exact (join_no_cross hi h0 H.2.1 H.2.2).1 hvl
    have Hn : (ws.map (fun w=>a-w)).Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hn)
      intro x y hx hy hne
      have Hx := hwl x hx
      have Hy := hwl y hy
      omega
    have H := hw (a-v) (by omega) (by omega) (ws.map (fun w=>a-w)) Hn (by
      intro w hm
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hm
      have Hx := hws x hx
      exact ⟨by omega,by omega,join_left_reach hvl (hwl x hx) Hx.2.2⟩)
    simpa using H
  · have hwr : ∀ w∈ws, a≤w := by
      intro w hm
      have H := hws w hm
      exact (join_no_cross hi h0 H.2.1 H.2.2).2 (by omega)
    have Hn : (ws.map (fun w=>w-a)).Nodup := by
      rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp hn)
      intro x y hx hy hne
      have Hx := hwr x hx
      have Hy := hwr y hy
      omega
    have H := hw (v-a) (by omega) (by omega) (ws.map (fun w=>w-a)) Hn (by
      intro w hm
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hm
      have Hx := hws x hx
      exact ⟨by omega,by omega,join_right_reach hi h0 (by omega) hv (hwr x hx) Hx.2.1 Hx.2.2⟩)
    simpa using H

/-- The actual greedy algorithm halts by its finite fuel bound; no
    unsupported termination assumption and no finite enumeration axiom. -/
theorem greedy_terminates (r h : Nat) (hm : 2^h<r) :
    greedyGap r h empty (2^h*r)=0 := by
  by_cases H : greedyGap r h empty (2^h*r)=0
  · exact H
  · have Hpos : ∀ j, j<2^h*r+1 → 0<greedyGap r h empty j := by
      intro j hj
      have H' := greedy_gap_nonincreasing r h (show j≤2^h*r by omega)
      omega
    obtain ⟨rank,_,hw,_,sp⟩ := feasible_realized r h (greedyGap r h empty) (2^h*r+1) hm
      (greedy_feasible_of_positive r h _ Hpos)
    have H' := spine_step_bound sp r h hm hw
    omega

theorem thresholdSpan_realized (r h : Nat) (hm : 2^h<r) :
    ∃ rank : Nat→Nat, InjOnPath rank (2*thresholdSpan r h) ∧
      Width rank r (h+2) 0 (2*thresholdSpan r h) := by
  obtain ⟨s,_,hf,ht⟩ := greedy_positive_prefix r h (2^h*r)
  obtain ⟨rank,hi,hw,h0,_⟩ := feasible_realized r h (greedyGap r h empty) s hm hf
  change total (greedyGap r h empty) s=thresholdSpan r h at ht
  rw [ht] at hi hw
  exact ⟨joinRank rank (thresholdSpan r h),join_injective hi,join_width hi h0 hw⟩

/-- Exact finite-length characterization. The path has n+1 vertices;
    at width h+2 and r>2^h, the last feasible n equals twice the greedy span. -/
theorem path_threshold_iff (r h n : Nat) (hm : 2^h<r) :
    (∃ rank : Nat→Nat, InjOnPath rank n ∧ Width rank r (h+2) 0 n) ↔ n≤2*thresholdSpan r h := by
  constructor
  · rintro ⟨rank,_,hw⟩
    exact path_greedy_bound rank r h n hm hw
  · intro H
    obtain ⟨rank,hi,hw⟩ := thresholdSpan_realized r h hm
    exact ⟨rank,fun x y hx hy he=>hi x y (by omega) (by omega) he,width_sub hw (by omega) H⟩

/-- Same statement expressed in cardinalities of the actual weak reach sets. -/
theorem path_threshold_cardinality_iff (r h n : Nat) (hm : 2^h<r) :
    (∃ rank : Nat→Nat, InjOnPath rank n ∧
      ∀ v, v≤n → (weakReachList rank r n v).length≤h+2) ↔ n≤2*thresholdSpan r h := by
  constructor
  · rintro ⟨rank,hi,hw⟩
    exact (path_threshold_iff r h n hm).mp ⟨rank,hi,(width_iff_cardinality rank r _ n).mpr hw⟩
  · intro H
    obtain ⟨rank,hi,hw⟩ := (path_threshold_iff r h n hm).mpr H
    exact ⟨rank,hi,(width_iff_cardinality rank r _ n).mp hw⟩

/-- In a dyadic bracket, the first number of vertices attaining the maximum
    h+3 is exactly 2*T+2, and all longer paths attain that maximum. -/
theorem path_attains_max_iff (r h n : Nat) (hlo : 2^h<r) (hhi : r≤2^(h+1)) :
    ((∀ rank : Nat→Nat, InjOnPath rank n → ∃ v, v≤n ∧ h+3≤(weakReachList rank r n v).length) ∧
     (∃ rank : Nat→Nat, InjOnPath rank n ∧ ∀ v, v≤n → (weakReachList rank r n v).length≤h+3))
    ↔ 2*thresholdSpan r h+1≤n := by
  have Hu := (path_sharp_bracket r h hlo hhi).1 n
  obtain ⟨rankU,hUi,hUw⟩ := Hu
  have hU := (width_iff_cardinality rankU r _ n).mp hUw
  constructor
  · rintro ⟨H,_⟩
    by_cases hN : n≤2*thresholdSpan r h
    · obtain ⟨rank,hi,hw⟩ := (path_threshold_cardinality_iff r h n hlo).mpr hN
      obtain ⟨v,hv,hbig⟩ := H rank hi
      have H' := hw v hv
      omega
    · omega
  · intro H
    refine ⟨?_,⟨rankU,hUi,hU⟩⟩
    intro rank hi
    apply Classical.byContradiction
    intro Hn
    have hsmall : ∀ v, v≤n → (weakReachList rank r n v).length≤h+2 := by
      intro v hv
      by_cases hle : (weakReachList rank r n v).length≤h+2
      · exact hle
      · exact False.elim (Hn ⟨v,hv,by omega⟩)
    have H' := (path_threshold_cardinality_iff r h n hlo).mp ⟨rank,hi,hsmall⟩
    omega

end PathThreshold80

#print axioms PathThreshold80.join_width
#print axioms PathThreshold80.greedy_terminates
#print axioms PathThreshold80.thresholdSpan_realized
#print axioms PathThreshold80.path_threshold_iff
#print axioms PathThreshold80.path_threshold_cardinality_iff
#print axioms PathThreshold80.path_attains_max_iff
