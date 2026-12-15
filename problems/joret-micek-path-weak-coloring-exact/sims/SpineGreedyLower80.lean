import GreedyStates80

namespace SpineGreedyLower80
open PathWeakCapacity42 PathGap121 PathSpine80 WeightedCaps80 GreedyStates80

/-- Actual earlier spine endpoints at distance <=r, for a vertex v to their right. -/
def older (x : Nat→Nat) (r j v : Nat) : List Nat :=
  ((List.range j).map x).filter (fun w=>decide (v≤w+r))

def oldCount (x : Nat→Nat) (r j : Nat) : State :=
  fun i=>(older x r j (x j+i)).length

theorem mem_older {x : Nat→Nat} {r j v w : Nat} :
    w∈older x r j v ↔ ∃ k, k<j ∧ x k=w ∧ v≤w+r := by
  simp only [older,List.mem_filter,List.mem_map,List.mem_range,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨k,hk,hx⟩,hd⟩
    exact ⟨k,hk,hx,hd⟩
  · rintro ⟨k,hk,hx,hd⟩
    exact ⟨⟨k,hk,hx⟩,hd⟩

theorem older_antitone (x : Nat→Nat) (r j v w : Nat) (hv : v≤w) :
    (older x r j w).length≤(older x r j v).length := by
  unfold older
  have H : ∀ l : List Nat, (l.filter (fun a=>decide (w≤a+r))).length≤(l.filter (fun a=>decide (v≤a+r))).length := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      by_cases hw : w≤a+r <;> by_cases hv' : v≤a+r <;> simp [hw,hv'] <;> omega
  exact H _

theorem oldCount_antitone (x : Nat→Nat) (r j : Nat) : Antitone (oldCount x r j) := by
  intro i k hik
  exact older_antitone x r j _ _ (by omega)

theorem older_append (x : Nat→Nat) (r j v : Nat) :
    older x r (j+1) v = older x r j v ++ (if v≤x j+r then [x j] else []) := by
  simp only [older,List.range_succ,List.map_append,List.map_cons,List.map_nil,List.filter_append]
  by_cases hv : v≤x j+r <;> simp [hv]

theorem oldCount_next (x : Nat→Nat) (r j L : Nat) (hx : x (j+1)=x j+L) :
    oldCount x r (j+1)=next r (oldCount x r j) L := by
  funext i
  simp only [oldCount,older_append,List.length_append,next,hx]
  rw [show x j+L+i=x j+(L+i) by omega]
  by_cases hd : L+i≤r
  · have hd' : x j+(L+i)≤x j+r := by omega
    simp only [ite_eq_left hd,ite_eq_left hd',List.length_cons,List.length_nil]
    omega
  · have hd' : ¬x j+(L+i)≤x j+r := by omega
    simp [hd,hd']

theorem stateAt_oldCount (x g : Nat→Nat) (r s : Nat) (hx : ∀ j, j<s → x (j+1)=x j+g j) :
    ∀ j, j≤s → stateAt r empty g j=oldCount x r j := by
  intro j
  induction j with
  | zero => intro _; funext i; simp [stateAt,empty,oldCount,older]
  | succ j ih =>
    intro hj
    rw [stateAt,ih (by omega),oldCount_next x r j (g j) (hx j (by omega))]

theorem older_nodup (x : Nat→Nat) (r j v : Nat)
    (hi : ∀ a b, a<b → b<j → x a<x b) : (older x r j v).Nodup := by
  have H : ((List.range j).map x).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.pairwise_lt_range
    intro a b ha hb hab
    rw [List.mem_range] at ha hb
    exact Nat.ne_of_lt (hi a b hab hb)
  exact (List.filter_sublist.nodup H)


/-- Every counted earlier endpoint is genuinely weakly reachable. -/
theorem older_witnesses {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi)
    (r j v : Nat) (hj : j≤s) (hv : x j≤v) (hv' : v≤hi) :
    Witnesses rank r lo hi v (older x r j v) := by
  refine ⟨older_nodup x r j v (by intro a b hab hb; exact sp.inc a b hab (by omega)),?_⟩
  intro w hw
  obtain ⟨k,hk,rfl,hd⟩ := mem_older.mp hw
  have hkb := sp.bounds k (by omega)
  have hlt := sp.inc k j hk hj
  refine ⟨hkb.1,hkb.2,⟨hd,by omega⟩,?_⟩
  intro u hu hu'
  exact sp.minAt k (by omega) u (by omega) (by omega)

theorem older_before {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi)
    (r j v w : Nat) (hj : j≤s) (hw : w∈older x r j v) : w<x j := by
  obtain ⟨k,hk,rfl,_⟩ := mem_older.mp hw
  exact sp.inc k j hk hj

theorem spine_gap_cap {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi)
    (r h : Nat) (hm : 2^h<r) (hw : Width rank r (h+2) lo hi) :
    ∀ j, j<s → gap x j≤2^h := by
  intro j hj
  exact no_long_gap rank r h (gap x j) (x j) (x (j+1)) hm rfl (spine_early sp j hj)
    (width_sub hw (sp.bounds j (by omega)).1 (sp.bounds (j+1) (by omega)).2)

theorem spine_step_bound {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi)
    (r h : Nat) (hm : 2^h<r) (hw : Width rank r (h+2) lo hi) : s≤2^h*r := by
  have hc := spine_gap_cap sp r h hm hw
  apply finite_descent (gap x) s (2^h) r (Nat.zero_lt_of_lt hm) (by
    intro j hj
    have H := sp.inc j (j+1) (by omega) (by omega)
    unfold gap; omega) hc
  intro j hj hjr
  apply Classical.byContradiction
  intro hn
  apply backward_obstruction sp r h j hm hj hjr hw (hc j hj)
  intro i hi hi'
  exact Nat.le_of_not_gt (fun hg=>hn ⟨i,hi,hi',hg⟩)

theorem spine_step_eq {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi) :
    ∀ j, j<s → x (j+1)=x j+gap x j := by
  intro j hj
  have H := sp.inc j (j+1) (by omega) (by omega)
  unfold gap
  omega

theorem spine_total {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi) :
    ∀ j, j≤s → x j=x 0+total (gap x) j := by
  intro j
  induction j with
  | zero => simp [total]
  | succ j ih =>
    intro hj
    rw [spine_step_eq sp j (by omega),ih (by omega),total]
    omega

/-- The state load and endpoint inequalities are necessary for every
    actual suffix-minimum spine of a path order with width <=h+2. -/
theorem spine_good {rank x : Nat→Nat} {s lo hi : Nat} (sp : Spine rank x s lo hi)
    (r h : Nat) (hm : 2^h<r) (hw : Width rank r (h+2) lo hi) :
    Feasible r h empty (gap x) s := by
  intro j hj
  rw [stateAt_oldCount x (gap x) r s (spine_step_eq sp) j (by omega)]
  let L := gap x j
  have hinc := sp.inc j (j+1) (by omega) (by omega)
  have hpos : 0<L := by dsimp [L,gap]; omega
  have hcap : L≤2^h := spine_gap_cap sp r h hm hw j hj
  have heq : x (j+1)=x j+L := spine_step_eq sp j hj
  have hxb := sp.bounds j (by omega)
  have hyb := sp.bounds (j+1) (by omega)
  refine ⟨hpos,hcap,?_,?_⟩
  · have hs := older_witnesses sp r (j+1) (x (j+1)) (by omega) (by omega) hyb.2
    have hn : x (j+1)∉older x r (j+1) (x (j+1)) := by
      intro H
      have HH := older_before sp r (j+1) (x (j+1)) _ (by omega) H
      omega
    have Hreach : Reach rank r (x (j+1)) (x (j+1)) := by
      refine ⟨⟨by omega,by omega⟩,?_⟩
      intro v hv hv'
      simp at hv hv'
      have H : v=x (j+1) := by omega
      simp [H]
    have hs' := witness_cons hs hn hyb.1 hyb.2 Hreach
    have hlen := witness_length_le hw hyb.1 hyb.2 hs'
    have H := congrFun (oldCount_next x r j L heq) 0
    simp only [oldCount,Nat.add_zero,next] at H
    rw [ite_eq_left (show L≤r by omega)] at H
    simp only [List.length_cons] at hlen
    change (older x r j (x j+L)).length≤h
    omega
  · obtain ⟨t,ht,htw⟩ := gap_tree rank r (x j) (x (j+1)) hinc (by omega) (spine_early sp j hj)
    have hts : size t=L-1 := by dsimp [L,gap]; omega
    have hdepth : ∀ i, i<size t → depthAt t i+oldCount x r j (i+1)≤h := by
      intro i hi'
      let v := x j+1+i
      have hv : x j<v := by dsimp [v]; omega
      have hv' : v<x (j+1) := by dsimp [v]; omega
      obtain ⟨ws,hws,hlen⟩ := htw i hi'
      have hws' := witness_enlarge hws hxb.1 hyb.2
      have hold := older_witnesses sp r j v (by omega) (by omega) (by omega)
      have hd : ∀ a∈ws, ∀ b∈older x r j v, a≠b := by
        intro a ha b hb
        have H := (hws.2 a ha).1
        have H' := older_before sp r j v b (by omega) hb
        omega
      have hjoin := append_witnesses hws' hold hd
      have H := witness_length_le hw (by omega : lo≤v) (by omega : v≤hi) hjoin
      simp only [List.length_append,hlen] at H
      have He : oldCount x r j (i+1)=(older x r j v).length := by simp [oldCount,v,Nat.add_comm i 1,Nat.add_assoc]
      omega
    have H := weighted_tree_necessary h t (fun i=>oldCount x r j (i+1))
      (by intro i k hik _; exact oldCount_antitone x r j (i+1) (k+1) (by omega)) hdepth
    rwa [hts] at H

/-- Every one-sided interval starting at its minimum has length <=the
    executable greedy maximum, not merely the coarse spine bound. -/
theorem one_side_greedy_bound (rank : Nat→Nat) (r h lo hi : Nat) (hm : 2^h<r)
    (hl : lo≤hi) (hmin : ∀ v, lo≤v → v≤hi → rank lo≤rank v)
    (hw : Width rank r (h+2) lo hi) : hi≤lo+thresholdSpan r h := by
  obtain ⟨s,x,hx0,hxs,sp⟩ := exists_spine rank lo hi hl hmin
  have hs := spine_step_bound sp r h hm hw
  have hf := spine_good sp r h hm hw
  have H := greedy_span_max r h (gap x) s (2^h*r) hs hf
  have H' := spine_total sp s (by omega)
  rw [hx0,hxs] at H'
  unfold thresholdSpan
  omega

/-- Two-sided exact necessary bound for a literal path. -/
theorem path_greedy_bound (rank : Nat→Nat) (r h n : Nat) (hm : 2^h<r)
    (hw : Width rank r (h+2) 0 n) : n≤2*thresholdSpan r h := by
  obtain ⟨a,ha,han,hmin⟩ := interval_min rank 0 (n+1) (by omega)
  have hn : a≤n := by omega
  have hr := one_side_greedy_bound rank r h a n hm hn (by
    intro v hv hv'; exact hmin v (by omega) (by omega)) (width_sub hw (by omega) (by omega))
  have hwr := width_reflect rank r (h+2) n hw
  have hl := one_side_greedy_bound (fun v=>rank (n-v)) r h (n-a) n hm (by omega) (by
    intro v hv hv'
    have H := hmin (n-v) (by omega) (by omega)
    simpa [show n-(n-a)=a by omega] using H) (width_sub hwr (by omega) (by omega))
  omega

end SpineGreedyLower80

#print axioms SpineGreedyLower80.spine_good
#print axioms SpineGreedyLower80.one_side_greedy_bound
#print axioms SpineGreedyLower80.path_greedy_bound
