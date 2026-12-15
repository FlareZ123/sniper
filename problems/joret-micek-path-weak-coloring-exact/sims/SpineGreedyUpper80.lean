import SpineGreedyLower80

namespace SpineGreedyUpper80
open PathWeakCapacity42 PathGap121 GapUpper121 TreeRank121 PathSpine80 PathExact80
open WeightedCaps80 GreedyStates80 SpineGreedyLower80

/-- A literal one-sided spine and one Cartesian tree per open gap. -/
structure Plan (r h s : Nat) (x : Nat→Nat) (ts : Nat→Tree) : Prop where
  zero : x 0=0
  inc : ∀ i j, i<j → j≤s → x i<x j
  tree_size : ∀ j, j<s → size (ts j)=x (j+1)-x j-1
  tree_cap : ∀ j, j<s → ∀ i, i<size (ts j) → depthAt (ts j) i+oldCount x r j (i+1)≤h
  end_cap : ∀ j, j≤s → (older x r j (x j)).length≤h+1

theorem pos_le {x : Nat→Nat} {s : Nat} (hi : ∀ i j, i<j → j≤s → x i<x j)
    {i j : Nat} (hij : i≤j) (hj : j≤s) : x i≤x j := by
  by_cases he : i=j
  · simp [he]
  · exact Nat.le_of_lt (hi i j (by omega) hj)

/-- The rightmost spine endpoint no greater than v, searching only 0..s. -/
def block (x : Nat→Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | s+1, v => if x (s+1)≤v then s+1 else block x s v

theorem block_spec (x : Nat→Nat) (s v : Nat) (h0 : x 0≤v) :
    block x s v≤s ∧ x (block x s v)≤v ∧
      ∀ k, block x s v<k → k≤s → v<x k := by
  induction s with
  | zero => exact ⟨by simp [block],h0,by intro k hk hk'; simp [block] at hk; omega⟩
  | succ s ih =>
    by_cases H : x (s+1)≤v
    · simp [block,H]
      intro k hk hk'
      omega
    · simp only [block,ite_eq_right H]
      refine ⟨by have H' := ih.1; omega,ih.2.1,?_⟩
      intro k hk hk'
      by_cases he : k=s+1
      · subst k; omega
      · exact ih.2.2 k hk (by omega)

theorem block_eq {x : Nat→Nat} {s j v : Nat} (h0 : x 0≤v)
    (hi : ∀ i j, i<j → j≤s → x i<x j) (hj : j≤s) (hv : x j≤v)
    (hnext : j<s → v<x (j+1)) : block x s v=j := by
  obtain ⟨hb,hbv,hafter⟩ := block_spec x s v h0
  apply Classical.byContradiction
  intro hn
  rcases Nat.lt_or_gt_of_ne hn with hl | hr
  · have H := hafter j hl hj
    omega
  · have H := hnext (by omega)
    have H' := pos_le hi (show j+1≤block x s v by omega) hb
    omega

/-- Rank all spine endpoints first (in increasing position order). Each
    open gap receives a disjoint preorder rank interval after the endpoints. -/
def planRank (x : Nat→Nat) (ts : Nat→Tree) (s v : Nat) : Nat :=
  let j := block x s v
  if v=x j then v else x s+1+x j+treeRank (ts j) (v-x j-1)

theorem plan_rank_endpoint {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j : Nat) (hj : j≤s) : planRank x ts s (x j)=x j := by
  have H := block_eq (v:=x j) (j:=j) (by rw [P.zero]; omega) P.inc hj (Nat.le_refl _) (by
    intro H; exact P.inc j (j+1) (by omega) (by omega))
  simp [planRank,H]

theorem plan_rank_interior {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j v : Nat) (hj : j<s) (hv : x j<v) (hv' : v<x (j+1)) :
    planRank x ts s v=x s+1+x j+treeRank (ts j) (v-x j-1) := by
  have H := block_eq (v:=v) (j:=j) (by rw [P.zero]; omega) P.inc (by omega) (by omega) (fun _=>hv')
  simp [planRank,H,show v≠x j by omega]

theorem plan_rank_interior_bounds {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j v : Nat) (hj : j<s) (hv : x j<v) (hv' : v<x (j+1)) :
    x s+1+x j≤planRank x ts s v ∧ planRank x ts s v<x s+1+x (j+1) := by
  rw [plan_rank_interior P j v hj hv hv']
  have hs := P.tree_size j hj
  have H := treeRank_lt_size (ts j) (v-x j-1) (by omega)
  omega

theorem plan_cover {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (v : Nat) (hv : v≤x s) :
    (∃ j, j≤s ∧ v=x j) ∨ ∃ j, j<s ∧ x j<v ∧ v<x (j+1) := by
  let j := block x s v
  obtain ⟨hj,hjv,hafter⟩ := block_spec x s v (by rw [P.zero]; omega)
  change j≤s at hj
  change x j≤v at hjv
  by_cases H : v=x j
  · exact Or.inl ⟨j,hj,H⟩
  · have hjs : j<s := by
      by_cases he : j=s
      · rw [he] at hjv H; omega
      · omega
    exact Or.inr ⟨j,hjs,by omega,hafter (j+1) (by omega) (by omega)⟩

theorem plan_injective {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) : InjOnPath (planRank x ts s) (x s) := by
  intro v w hv hw he
  rcases plan_cover P v hv with ⟨i,hi,rfl⟩ | ⟨i,hi,hvi,hvi'⟩ <;>
    rcases plan_cover P w hw with ⟨j,hj,rfl⟩ | ⟨j,hj,hwj,hwj'⟩
  · rwa [plan_rank_endpoint P i hi,plan_rank_endpoint P j hj] at he
  · have H := (plan_rank_interior_bounds P j w hj hwj hwj').1
    rw [plan_rank_endpoint P i hi] at he
    omega
  · have H := (plan_rank_interior_bounds P i v hi hvi hvi').1
    rw [plan_rank_endpoint P j hj] at he
    omega
  · have hij : i=j := by
      apply Classical.byContradiction
      intro hn
      rcases Nat.lt_or_gt_of_ne hn with hh | hh
      · have H₁ := (plan_rank_interior_bounds P i v hi hvi hvi').2
        have H₂ := (plan_rank_interior_bounds P j w hj hwj hwj').1
        have H := pos_le P.inc (show i+1≤j by omega) (show j≤s by omega)
        omega
      · have H₁ := (plan_rank_interior_bounds P j w hj hwj hwj').2
        have H₂ := (plan_rank_interior_bounds P i v hi hvi hvi').1
        have H := pos_le P.inc (show j+1≤i by omega) (show i≤s by omega)
        omega
    subst j
    rw [plan_rank_interior P i v hi hvi hvi',plan_rank_interior P i w hi hwj hwj'] at he
    have Hs := P.tree_size i hi
    have H := treeRank_inj (ts i) (v-x i-1) (w-x i-1) (by omega) (by omega) (by omega)
    omega

theorem plan_spine {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) : Spine (planRank x ts s) x s 0 (x s) := by
  constructor
  · intro j hj
    exact ⟨by omega,pos_le P.inc hj (Nat.le_refl _)⟩
  · exact P.inc
  · intro j hj v hv hv'
    rw [plan_rank_endpoint P j hj]
    rcases plan_cover P v hv' with ⟨k,hk,rfl⟩ | ⟨k,hk,hv₁,hv₂⟩
    · rwa [plan_rank_endpoint P k hk]
    · have H := (plan_rank_interior_bounds P k v hk hv₁ hv₂).1
      have H' := pos_le P.inc hj (Nat.le_refl _)
      omega
  · intro j hj v hv hv'
    rw [plan_rank_endpoint P (j+1) (by omega)]
    rcases plan_cover P v hv' with ⟨k,hk,rfl⟩ | ⟨k,hk,hv₁,hv₂⟩
    · rw [plan_rank_endpoint P k hk]
      have H : j<k := by
        by_cases H : k≤j
        · have H' := pos_le P.inc H (show j≤s by omega)
          omega
        · omega
      exact pos_le P.inc (by omega) hk
    · have H := (plan_rank_interior_bounds P k v hk hv₁ hv₂).1
      have H' := pos_le P.inc (show j+1≤s by omega) (Nat.le_refl _)
      omega

theorem plan_agrees {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j : Nat) (hj : j<s) :
    RankAgrees (planRank x ts s) (x j+1) (x s+1+x j) (ts j) := by
  intro i hi
  have Hs := P.tree_size j hj
  rw [plan_rank_interior P j (x j+1+i) hj (by omega) (by omega),show x j+1+i-x j-1=i by omega]

theorem plan_endpoint_subset {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j w : Nat) (hj : j≤s) (hw : w≤x s)
    (H : Reach (planRank x ts s) r (x j) w) : w∈x j::older x r j (x j) := by
  have Hrank := reach_rank_le H
  rw [plan_rank_endpoint P j hj] at Hrank
  rcases plan_cover P w hw with ⟨k,hk,rfl⟩ | ⟨k,hk,hwl,hwr⟩
  · rw [plan_rank_endpoint P k hk] at Hrank
    by_cases he : k=j
    · subst k; simp
    · have hkj : k<j := by
        by_cases h : j<k
        · have H' := P.inc j k h hk
          omega
        · omega
      apply List.mem_cons.mpr
      right
      exact mem_older.mpr ⟨k,hkj,rfl,H.1.1⟩
  · have H' := (plan_rank_interior_bounds P k w hk hwl hwr).1
    have H'' := pos_le P.inc hj (Nat.le_refl _)
    omega

theorem plan_interior_subset {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) (j v w : Nat) (hj : j<s) (hvl : x j<v) (hvr : v<x (j+1))
    (hw : w≤x s) (H : Reach (planRank x ts s) r v w) :
    w∈([x j,x (j+1)]++older x r j v++ancList r (x j+1) (ts j) (v-x j-1)) := by
  rcases plan_cover P w hw with ⟨k,hk,rfl⟩ | ⟨k,hk,hwl,hwr⟩
  · by_cases he : k=j
    · subst k; simp
    · by_cases he' : k=j+1
      · subst k; simp
      · by_cases hkj : k<j
        · have Hmem : x k∈older x r j v := mem_older.mpr ⟨k,hkj,rfl,H.1.1⟩
          simp [Hmem]
        · have hgt : j+1<k := by omega
          have Hlt := P.inc (j+1) k hgt hk
          have Hrank := H.2 (x (j+1)) (by omega) (by omega)
          rw [plan_rank_endpoint P k hk,plan_rank_endpoint P (j+1) (by omega)] at Hrank
          omega
  · have hkj : k=j := by
      apply Classical.byContradiction
      intro hn
      rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
      · have Hsep := pos_le P.inc (show k+1≤j by omega) (show j≤s by omega)
        have Hrank := H.2 (x j) (by omega) (by omega)
        rw [plan_rank_endpoint P j (by omega)] at Hrank
        have H' := (plan_rank_interior_bounds P k w hk hwl hwr).1
        have H'' := pos_le P.inc (show j≤s by omega) (Nat.le_refl _)
        omega
      · have Hsep := pos_le P.inc (show j+1≤k by omega) (show k≤s by omega)
        have Hrank := H.2 (x (j+1)) (by omega) (by omega)
        rw [plan_rank_endpoint P (j+1) (by omega)] at Hrank
        have H' := (plan_rank_interior_bounds P k w hk hwl hwr).1
        have H'' := pos_le P.inc (show j+1≤s by omega) (Nat.le_refl _)
        omega
    subst k
    let i := v-x j-1
    let z := w-x j-1
    have Hs := P.tree_size j hj
    have hi : i<size (ts j) := by dsimp [i]; omega
    have hz : z<size (ts j) := by dsimp [z]; omega
    have hvEq : x j+1+i=v := by dsimp [i]; omega
    have hwEq : x j+1+z=w := by dsimp [z]; omega
    have H' := ancestor_upper (planRank x ts s) r (x j+1) (x s+1+x j) (ts j)
      (plan_agrees P j hj) i z hi hz (by rwa [hvEq,hwEq])
    rw [hwEq] at H'
    simp [i] at H'
    simp [H']

theorem plan_width {r h s : Nat} {x : Nat→Nat} {ts : Nat→Tree}
    (P : Plan r h s x ts) : Width (planRank x ts s) r (h+2) 0 (x s) := by
  intro v hv₀ hv ws hn hw
  rcases plan_cover P v hv with ⟨j,hj,rfl⟩ | ⟨j,hj,hvl,hvr⟩
  · have Hsub : ws ⊆ x j::older x r j (x j) := by
      intro w hm
      have H := hw w hm
      exact plan_endpoint_subset P j w hj H.2.1 H.2.2
    have Hlen := hn.length_le_of_subset Hsub
    have Hcap := P.end_cap j hj
    simp only [List.length_cons] at Hlen
    omega
  · have Hsub : ws ⊆ ([x j,x (j+1)]++older x r j v++ancList r (x j+1) (ts j) (v-x j-1)) := by
      intro w hm
      have H := hw w hm
      exact plan_interior_subset P j v w hj hvl hvr H.2.1 H.2.2
    have Hlen := hn.length_le_of_subset Hsub
    have Hs := P.tree_size j hj
    let i := v-x j-1
    have hi : i<size (ts j) := by dsimp [i]; omega
    have Hdepth := P.tree_cap j hj i hi
    have Hanc := ancCount_le_depth r (ts j) i hi
    have Hv : x j+(i+1)=v := by dsimp [i]; omega
    simp only [oldCount,Hv] at Hdepth
    simp only [List.length_append,List.length_cons,List.length_nil,ancList_length] at Hlen
    change ws.length≤2+(older x r j v).length+ancCount r (ts j) i at Hlen
    omega

/-- The abstract feasible sequence has a literal ranked path realizing it. -/
theorem feasible_realized (r h : Nat) (g : Nat→Nat) (s : Nat) (hm : 2^h<r)
    (hf : Feasible r h empty g s) :
    ∃ rank : Nat→Nat, InjOnPath rank (total g s) ∧ Width rank r (h+2) 0 (total g s) ∧
      rank 0=0 ∧ Spine rank (total g) s 0 (total g s) := by
  let x := total g
  have hx0 : x 0=0 := rfl
  have hpos : ∀ j, j<s → 0<g j := fun j hj=>(hf j hj).1
  have hinc : ∀ i j, i<j → j≤s → x i<x j := by intro i j hij hj; exact total_strict g hpos hij hj
  have hstep : ∀ j, j<s → x (j+1)=x j+g j := by intro j _; rfl
  have hsOld := stateAt_oldCount x g r s hstep
  have Htree : ∀ j, j<s → ∃ t : Tree, size t=g j-1 ∧
      ∀ i, i<g j-1 → depthAt t i+oldCount x r j (i+1)≤h := by
    intro j hj
    have H := (hf j hj).2.2.2
    rw [hsOld j (by omega)] at H
    exact weighted_tree_exists h (g j-1) (fun i=>oldCount x r j (i+1)) H
  let ts : Nat→Tree := fun j=>if hj : j<s then Classical.choose (Htree j hj) else .empty
  have Hts : ∀ j, j<s → size (ts j)=g j-1 ∧ ∀ i, i<g j-1 → depthAt (ts j) i+oldCount x r j (i+1)≤h := by
    intro j hj
    simpa [ts,hj] using Classical.choose_spec (Htree j hj)
  have P : Plan r h s x ts := by
    constructor
    · exact hx0
    · exact hinc
    · intro j hj
      rw [(Hts j hj).1,hstep j hj]
      omega
    · intro j hj i hi
      have H := Hts j hj
      exact H.2 i (by omega)
    · intro j hj
      cases j with
      | zero => simp [older]
      | succ j =>
        have H := hf j (by omega)
        have Hg := H.2.1
        have Hcap := H.2.2.1
        rw [hsOld j (by omega)] at Hcap
        have He := congrFun (oldCount_next x r j (g j) (hstep j (by omega))) 0
        simp only [oldCount,next,Nat.add_zero] at He
        rw [ite_eq_left (show g j≤r by omega)] at He
        unfold oldCount at Hcap
        omega
  refine ⟨planRank x ts s,plan_injective P,plan_width P,?_,plan_spine P⟩
  have H := plan_rank_endpoint P 0 (Nat.zero_le _)
  rwa [hx0] at H

end SpineGreedyUpper80

#print axioms SpineGreedyUpper80.plan_injective
#print axioms SpineGreedyUpper80.plan_width
#print axioms SpineGreedyUpper80.feasible_realized
