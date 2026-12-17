import CycleLower121
import TreeRank121

namespace CycleUpper121
open PathGap121 PathWeakCapacity42 GapUpper121 TreeRank121 CycleLower121

/-- Rank functions represent orders by injectivity on the vertex interval. -/
def InjBelow (rank : Nat→Nat) (n : Nat) : Prop :=
  ∀ x y, x<n → y<n → rank x=rank y → x=y

/-- Different quotient blocks force a multiple of n on the lifted interval. -/
theorem crossing_zero (n a b : Nat) (hn : 0<n) (hd : a/n<b/n) :
    ∃ c, a≤c ∧ c≤b ∧ c%n=0 := by
  let c := n*(a/n+1)
  have H := Nat.mod_add_div a n
  have K := Nat.mod_add_div b n
  have H' := Nat.mod_lt a hn
  have hc : c=n*(a/n)+n := by dsimp [c]; rw [Nat.mul_add]; simp
  have hcb : c≤n*(b/n) := Nat.mul_le_mul_left n (by omega)
  refine ⟨c,by omega,by omega,?_⟩
  simp [c]

/-- When the global root at 0 is earlier than the reached nonroot vertex,
    no witnessing arc may cross 0. Hence the direct interval witnesses it. -/
theorem nonroot_direct_reach {rank : Nat→Nat} {n r v w : Nat} (hn : 0<n)
    (hroot : rank 0<rank w) (hc : CycleReach rank n r v w) : Reach rank r v w := by
  obtain ⟨a,b,ha,hb,_,_,hr⟩ := hc
  have hav : v<n := by rw [← ha]; exact Nat.mod_lt _ hn
  have hbw : w<n := by rw [← hb]; exact Nat.mod_lt _ hn
  have he : a/n=b/n := by
    apply Classical.byContradiction
    intro hne
    by_cases hlt : a/n<b/n
    · obtain ⟨c,hac,hcb,hc⟩ := crossing_zero n a b hn hlt
      have H := hr.2 c (by omega) (by omega)
      simp only [liftRank,hb,hc] at H
      omega
    · obtain ⟨c,hbc,hca,hc⟩ := crossing_zero n b a hn (by omega)
      have H := hr.2 c (by omega) (by omega)
      simp only [liftRank,hb,hc] at H
      omega
  let k := n*(a/n)
  have hA : a=v+k := by have H := Nat.mod_add_div a n; dsimp [k]; omega
  have hB : b=w+k := by have H := Nat.mod_add_div b n; rw [← he] at H; dsimp [k]; omega
  refine ⟨⟨by have H := hr.1; omega,by have H := hr.1; omega⟩,?_⟩
  intro x hx₁ hx₂
  have hx : x<n := by omega
  have H := hr.2 (x+k) (by omega) (by omega)
  have hm : (x+k)%n=x := by
    dsimp [k]
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hx]
  simpa only [liftRank,hb,hm] using H

/-- A root reachable on the cycle must be within radius in one direction. -/
theorem root_reach_dist {rank : Nat→Nat} {n r v : Nat} (_hn : 0<n)
    (hc : CycleReach rank n r v 0) : v≤r ∨ n≤v+r := by
  obtain ⟨a,b,ha,hb,_,_,hr⟩ := hc
  have hA : a=v+n*(a/n) := by have H := Nat.mod_add_div a n; omega
  have hB : b=n*(b/n) := by have H := Nat.mod_add_div b n; omega
  by_cases h : b/n≤a/n
  · have H := Nat.mul_le_mul_left n h
    have H' := hr.1
    omega
  · have H := Nat.mul_le_mul_left n (by omega : a/n+1≤b/n)
    rw [Nat.mul_add,Nat.mul_one] at H
    have H' := hr.1
    omega

theorem cycle_reach_rank {rank : Nat→Nat} {n r v w : Nat}
    (hc : CycleReach rank n r v w) : rank w≤rank v := by
  obtain ⟨a,b,ha,hb,_,_,hr⟩ := hc
  have H := hr.2 a (Nat.min_le_left _ _) (Nat.le_max_left _ _)
  simpa only [liftRank,ha,hb] using H

/-- Place the two gap endpoints first, then preorder ranks on their interiors. -/
def twoRank (a : Nat) (l s : Tree) (x : Nat) : Nat :=
  if x=0 then 0 else if x=a then 1
  else if x<a then 2+treeRank l (x-1)
  else 2+size l+treeRank s (x-a-1)

theorem twoRank_left {a : Nat} {l s : Tree} {i : Nat} (hl : size l=a-1) (hi : i<size l) :
    twoRank a l s (1+i)=2+treeRank l i := by
  simp [twoRank,show 1+i≠a by omega,show 1+i<a by omega,
    show 1+i-1=i by omega]

theorem twoRank_right {a : Nat} {l s : Tree} (i : Nat) :
    twoRank a l s (a+1+i)=2+size l+treeRank s i := by
  simp [twoRank,show a+1+i≠a by omega,show ¬a+1+i<a by omega,
    show a+1+i-a-1=i by omega]

theorem twoRank_at_least_two {a : Nat} {l s : Tree} {x : Nat} (hx : x≠0) (hxa : x≠a) :
    2≤twoRank a l s x := by
  simp only [twoRank,ite_eq_right hx,ite_eq_right hxa]
  split <;> omega

theorem twoRank_inj (a b : Nat) (l s : Tree) (ha : 0<a) (hb : 0<b)
    (hl : size l=a-1) (hs : size s=b-1) : InjBelow (twoRank a l s) (a+b) := by
  intro x y hx hy he
  have hclass : ∀ z, z<a+b → z=0 ∨ z=a ∨ (∃ i, i<size l ∧ z=1+i) ∨ (∃ i, i<size s ∧ z=a+1+i) := by
    intro z hz
    by_cases hz₀ : z=0
    · exact Or.inl hz₀
    · by_cases hza : z=a
      · exact Or.inr (Or.inl hza)
      · by_cases hzlt : z<a
        · exact Or.inr (Or.inr (Or.inl ⟨z-1,by omega,by omega⟩))
        · exact Or.inr (Or.inr (Or.inr ⟨z-a-1,by omega,by omega⟩))
  have hr0 : twoRank a l s 0=0 := by simp [twoRank]
  have hra : twoRank a l s a=1 := by simp [twoRank,show a≠0 by omega]
  rcases hclass x hx with rfl | rfl | ⟨i,hi,rfl⟩ | ⟨i,hi,rfl⟩ <;>
    rcases hclass y hy with rfl | rfl | ⟨j,hj,rfl⟩ | ⟨j,hj,rfl⟩
  all_goals try rfl
  all_goals try rw [hr0] at he
  all_goals try rw [hra] at he
  all_goals try rw [twoRank_left hl hi] at he
  all_goals try rw [twoRank_left hl hj] at he
  all_goals try simp only [twoRank_right] at he
  all_goals try omega
  · have H := treeRank_inj l i j hi hj (by omega)
    omega
  · have H := treeRank_lt_size l i hi
    omega
  · have H := treeRank_lt_size l j hj
    omega
  · have H := treeRank_inj s i j hi hj (by omega)
    omega

/-- Simple cardinality bound when each endpoint belongs to a candidate list. -/
theorem card_by_candidates {rank : Nat→Nat} {n r v q : Nat} {ws cand : List Nat}
    (hw : CycleWitnesses rank n r v ws) (hc : cand.length≤q)
    (hsub : ∀ w∈ws, w∈cand) : ws.length≤q :=
  Nat.le_trans (hw.1.length_le_of_subset hsub) hc

/-- The gap's candidate endpoints consist of in-radius ancestors plus its
    two boundary vertices when they meet the corresponding radius tests. -/
def gapCandidates (r d lo e₁ e₂ : Nat) (t : Tree) (i : Nat) : List Nat :=
  ancList r lo t i ++ (if i+1≤r then [e₁] else []) ++
    (if d≤i+1+r then [e₂] else [])

theorem gapCandidates_length (r d lo e₁ e₂ : Nat) (t : Tree) (i : Nat) :
    (gapCandidates r d lo e₁ e₂ t i).length=gapCost r d t i := by
  simp only [gapCandidates,List.length_append,ancList_length,gapCost,leftCost,rightCost]
  split <;> split <;> simp

theorem gapCandidates_left {r d lo e₁ e₂ : Nat} {t : Tree} {i : Nat} (h : i+1≤r) :
    e₁∈gapCandidates r d lo e₁ e₂ t i := by simp [gapCandidates,h]

theorem gapCandidates_right {r d lo e₁ e₂ : Nat} {t : Tree} {i : Nat} (h : d≤i+1+r) :
    e₂∈gapCandidates r d lo e₁ e₂ t i := by simp [gapCandidates,h]

theorem gapCandidates_anc {r d lo e₁ e₂ : Nat} {t : Tree} {i w : Nat}
    (h : w∈ancList r lo t i) : w∈gapCandidates r d lo e₁ e₂ t i := by
  simp [gapCandidates,h]

/-- Both gaps at least the radius: no extra endpoint is gained by wrapping.
    The explicit preorder rank therefore realizes the certified gap costs. -/
theorem two_gap_upper (a b r q : Nat) (ha : 0<a) (hb : 0<b) (hra : r≤a) (hrb : r≤b)
    (hq : 3≤q) (l s : Tree) (hl : GapGood r q a l) (hs : GapGood r q b s) :
    InjBelow (twoRank a l s) (a+b) ∧ CycleWidth (twoRank a l s) (a+b) r q := by
  refine ⟨twoRank_inj a b l s ha hb hl.1 hs.1,?_⟩
  let rank := twoRank a l s
  have hroot : rank 0=0 := by simp [rank,twoRank]
  have hsecond : rank a=1 := by simp [rank,twoRank,show a≠0 by omega]
  have hpos : ∀ x, x≠0 → x≠a → 2≤rank x := fun x hx hxa => twoRank_at_least_two hx hxa
  have haL : RankAgrees rank 1 2 l := fun i hi => twoRank_left hl.1 hi
  have haR : RankAgrees rank (a+1) (2+size l) s := fun i _ => twoRank_right i
  change CycleWidth rank (a+b) r q
  intro v hv ws hw
  by_cases hv0 : v=0
  · subst v
    apply card_by_candidates hw (cand:=[0,a]) (by simp; omega)
    intro w hm
    have H := cycle_reach_rank (hw.2 w hm).2
    by_cases hw0 : w=0
    · simp [hw0]
    · by_cases hwa : w=a
      · simp [hwa]
      · have H' := hpos w hw0 hwa
        omega
  · by_cases hva : v=a
    · subst v
      apply card_by_candidates hw (cand:=[0,a]) (by simp; omega)
      intro w hm
      have H := cycle_reach_rank (hw.2 w hm).2
      by_cases hw0 : w=0
      · simp [hw0]
      · by_cases hwa : w=a
        · simp [hwa]
        · have H' := hpos w hw0 hwa
          omega
    · by_cases hvl : v<a
      · let i := v-1
        have hi : i<size l := by have H := hl.1; dsimp [i]; omega
        have hvi : v=1+i := by dsimp [i]; omega
        apply card_by_candidates hw (cand:=gapCandidates r a 1 0 a l i)
          (by rw [gapCandidates_length]; exact hl.2 i hi)
        intro w hm
        obtain ⟨hwn,hreach⟩ := hw.2 w hm
        by_cases hw0 : w=0
        · subst w
          apply gapCandidates_left
          have H := root_reach_dist (by omega : 0<a+b) hreach
          omega
        · have hrk : rank 0<rank w := by
            by_cases hwa : w=a
            · rw [hwa,hroot,hsecond]; omega
            · have H := hpos w hw0 hwa; omega
          have hdir := nonroot_direct_reach (by omega : 0<a+b) hrk hreach
          by_cases hwa : w=a
          · subst w
            apply gapCandidates_right
            have H := hdir.1
            omega
          · have hwl : w<a := by
              apply Classical.byContradiction
              intro h
              have H := hdir.2 a (by omega) (by omega)
              have H' := hpos w hw0 hwa
              omega
            let j := w-1
            have hj : j<size l := by have H := hl.1; dsimp [j]; omega
            have hwj : w=1+j := by dsimp [j]; omega
            apply gapCandidates_anc
            rw [hwj]
            exact ancestor_upper rank r 1 2 l haL i j hi hj (by rwa [← hvi,← hwj])
      · let i := v-a-1
        have hi : i<size s := by have H := hs.1; dsimp [i]; omega
        have hvi : v=a+1+i := by dsimp [i]; omega
        apply card_by_candidates hw (cand:=gapCandidates r b (a+1) a 0 s i)
          (by rw [gapCandidates_length]; exact hs.2 i hi)
        intro w hm
        obtain ⟨hwn,hreach⟩ := hw.2 w hm
        by_cases hw0 : w=0
        · subst w
          apply gapCandidates_right
          have H := root_reach_dist (by omega : 0<a+b) hreach
          omega
        · have hrk : rank 0<rank w := by
            by_cases hwa : w=a
            · rw [hwa,hroot,hsecond]; omega
            · have H := hpos w hw0 hwa; omega
          have hdir := nonroot_direct_reach (by omega : 0<a+b) hrk hreach
          by_cases hwa : w=a
          · subst w
            apply gapCandidates_left
            have H := hdir.1
            omega
          · have hwr : a<w := by
              apply Classical.byContradiction
              intro h
              have H := hdir.2 a (by omega) (by omega)
              have H' := hpos w hw0 hwa
              omega
            let j := w-a-1
            have hj : j<size s := by have H := hs.1; dsimp [j]; omega
            have hwj : w=a+1+j := by dsimp [j]; omega
            apply gapCandidates_anc
            rw [hwj]
            have H := ancestor_upper rank r (a+1) (2+size l) s haR i j hi hj
              (by rwa [← hvi,← hwj])
            simpa [Nat.add_assoc] using H


/-- Root first and a height-bounded Cartesian tree on the remaining path. -/
def rootRank (t : Tree) (x : Nat) : Nat := if x=0 then 0 else 1+treeRank t (x-1)

theorem root_tree_upper (n r h : Nat) (hn : 0<n) (t : Tree)
    (ht : size t=n-1) (hh : height t≤h) :
    InjBelow (rootRank t) n ∧ CycleWidth (rootRank t) n r (h+1) := by
  have hroot : rootRank t 0=0 := by simp [rootRank]
  have hpos : ∀ x, x≠0 → 0<rootRank t x := by intro x hx; simp [rootRank,hx]; omega
  constructor
  · intro x y hx hy he
    by_cases hx0 : x=0 <;> by_cases hy0 : y=0
    · omega
    · have H := hpos y hy0
      rw [hx0,hroot] at he
      omega
    · have H := hpos x hx0
      rw [hy0,hroot] at he
      omega
    · have H : treeRank t (x-1)=treeRank t (y-1) := by simp [rootRank,hx0,hy0] at he; exact he
      have H' := treeRank_inj t _ _ (by omega) (by omega) H
      omega
  · intro v hv ws hw
    by_cases hv0 : v=0
    · subst v
      apply card_by_candidates hw (cand:=[0]) (by simp)
      intro w hm
      have H := cycle_reach_rank (hw.2 w hm).2
      by_cases hw0 : w=0
      · simp [hw0]
      · have H' := hpos w hw0
        omega
    · let i := v-1
      have hi : i<size t := by dsimp [i]; omega
      have hvi : v=1+i := by dsimp [i]; omega
      have hag : RankAgrees (rootRank t) 1 1 t := by
        intro j _
        simp [rootRank,show 1+j-1=j by omega]
      refine card_by_candidates hw (cand:=0::ancList r 1 t i) ?_ ?_
      · simp only [List.length_cons,ancList_length]
        have H := ancCount_le_depth r t i hi
        have H' := depth_le_height t i hi
        omega
      · intro w hm
        obtain ⟨hwn,hreach⟩ := hw.2 w hm
        by_cases hw0 : w=0
        · simp [hw0]
        · have hdir := nonroot_direct_reach hn (by rw [hroot]; exact hpos w hw0) hreach
          let j := w-1
          have hj : j<size t := by dsimp [j]; omega
          have hwj : w=1+j := by dsimp [j]; omega
          apply List.mem_cons.mpr
          right
          rw [hwj]
          exact ancestor_upper _ r 1 1 t hag i j hi hj (by rwa [← hvi,← hwj])

/-- Width cap h+2 is always feasible for cycles of length at most 2^(h+1). -/
theorem small_cycle_upper (n r h : Nat) (hn : 0<n) (hm : n≤2*2^h) :
    ∃ rank, InjBelow rank n ∧ CycleWidth rank n r (h+2) := by
  obtain ⟨t,ht,hh,_⟩ := capped_tree_exists (h+1) (n-1) 0 (by omega) (by
    rw [Nat.pow_succ]; omega)
  exact ⟨rootRank t,root_tree_upper n r (h+1) hn t ht hh⟩

/-- Long cycles admit the explicit two-gap construction whenever the radius
    is below the dyadic cap, or at the cap when the length is even. -/
theorem long_cycle_upper (n r h : Nat) (hh : 1≤h) (hn : 2*2^h<n)
    (hr : r≤2^h) (hpar : r<2^h ∨ n%2=0) :
    ∃ rank, InjBelow rank n ∧ CycleWidth rank n r (h+2) := by
  let m := 2^h
  have hm : 0<m := by dsimp [m]; exact Nat.pow_pos (by decide)
  have hme : m%2=0 := by
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hh
    dsimp [m]
    rw [hk,show 1+k=k+1 by omega,Nat.pow_succ]
    omega
  have hclass : n-m≤2^h ∨ r<2^h ∨ (n-m)%2=0 := by
    rcases hpar with hlt | he
    · exact Or.inr (Or.inl hlt)
    · exact Or.inr (Or.inr (by omega))
  obtain ⟨l,hl⟩ := short_gap_tree r h m hm (Nat.le_refl _)
  obtain ⟨s,hs⟩ := gap_good_exists r h (n-m) hh hr (by omega) hclass
  have H := two_gap_upper m (n-m) r (h+2) hm (by omega) hr (by omega) (by omega) l s hl hs
  have he : m+(n-m)=n := by omega
  rw [he] at H
  exact ⟨twoRank m l s,H⟩

/-- EXACT cycle weak-coloring feasibility: for every integer h>=1, the
    least-width predicate at h+2 has this complete arithmetic classification.
    No finite enumeration and no unproved hypotheses. -/
theorem cycle_feasible_iff (n r h : Nat) (hn : 3≤n) (hh : 1≤h) :
    (∃ rank : Nat→Nat, InjBelow rank n ∧ CycleWidth rank n r (h+2)) ↔
    n≤2*2^h ∨ r<2^h ∨ (r=2^h ∧ n%2=0) := by
  constructor
  · rintro ⟨rank,_,hw⟩
    by_cases hs : n≤2*2^h
    · exact Or.inl hs
    · by_cases hl : r<2^h
      · exact Or.inr (Or.inl hl)
      · have he : r=2^h := by
          by_cases H : 2^h<r
          · have H' := strict_cycle_lower rank n r h hn H hw
            omega
          · omega
        subst r
        exact Or.inr (Or.inr ⟨rfl,dyadic_cycle_parity rank n h hh (by omega) hw⟩)
  · intro hcase
    rcases hcase with hs | hl | ⟨he,hpar⟩
    · exact small_cycle_upper n r h (by omega) hs
    · by_cases hs : n≤2*2^h
      · exact small_cycle_upper n r h (by omega) hs
      · exact long_cycle_upper n r h hh (by omega) (by omega) (Or.inl hl)
    · by_cases hs : n≤2*2^h
      · exact small_cycle_upper n r h (by omega) hs
      · exact long_cycle_upper n r h hh (by omega) (by omega) (Or.inr hpar)

/-- Every cycle at positive radius has weak-coloring width at least three. -/
theorem cycle_width_ge_three (rank : Nat→Nat) (n r q : Nat) (hn : 3≤n) (hr : 1≤r)
    (hw : CycleWidth rank n r q) : 3≤q := by
  -- A maximum-rank vertex sees both distinct neighbors and itself.
  have max_exists : ∀ k, 0<k → ∃ v, v<k ∧ ∀ x, x<k → rank x≤rank v := by
    intro k hk
    induction k with
    | zero => omega
    | succ k ih =>
      by_cases h : k=0
      · refine ⟨0,by omega,?_⟩
        intro x hx
        have e : x=0 := by omega
        simp [e]
      · obtain ⟨v,hv,hm⟩ := ih (by omega)
        by_cases H : rank k≤rank v
        · refine ⟨v,by omega,?_⟩
          intro x hx
          by_cases he : x=k
          · simpa [he] using H
          · exact hm x (by omega)
        · refine ⟨k,by omega,?_⟩
          intro x hx
          by_cases he : x=k
          · simp [he]
          · exact Nat.le_trans (hm x (by omega)) (by omega)
  obtain ⟨v,hv,hmax⟩ := max_exists n (by omega)
  let u := (v+n-1)%n
  let w := (v+1)%n
  have huv : u≠v := by
    intro he
    have H := mod_inj_short n (v+n-1) v (by omega) (by omega)
      (by rw [Nat.mod_eq_of_lt hv]; exact he)
    omega
  have hwv : w≠v := by
    intro he
    have H := mod_inj_short n (v+1) v (by omega) (by omega)
      (by rw [Nat.mod_eq_of_lt hv]; exact he)
    omega
  have huw : u≠w := by
    intro he
    have H := mod_inj_short n (v+n-1) (v+1) (by omega) (by omega) he
    omega
  have hself : CycleReach rank n r v v := by
    refine ⟨v,v,Nat.mod_eq_of_lt hv,Nat.mod_eq_of_lt hv,by omega,by omega,?_⟩
    refine ⟨⟨by omega,by omega⟩,?_⟩
    intro x h₁ h₂
    have he : x=v := by omega
    simp [he]
  have hright : CycleReach rank n r v w := by
    refine ⟨v,v+1,Nat.mod_eq_of_lt hv,rfl,by omega,by omega,?_⟩
    refine ⟨⟨by omega,by omega⟩,?_⟩
    intro x hx₁ hx₂
    have H : x=v ∨ x=v+1 := by omega
    rcases H with rfl | rfl
    · unfold liftRank
      rw [Nat.mod_eq_of_lt hv]
      exact hmax _ (Nat.mod_lt _ (by omega))
    · exact Nat.le_refl _
  have hleft : CycleReach rank n r v u := by
    refine ⟨v+n,v+n-1,by rw [Nat.add_mod_right,Nat.mod_eq_of_lt hv],rfl,by omega,by omega,?_⟩
    refine ⟨⟨by omega,by omega⟩,?_⟩
    intro x hx₁ hx₂
    have H : x=v+n ∨ x=v+n-1 := by omega
    rcases H with rfl | rfl
    · unfold liftRank
      rw [Nat.add_mod_right,Nat.mod_eq_of_lt hv]
      exact hmax _ (Nat.mod_lt _ (by omega))
    · exact Nat.le_refl _
  have H := hw v hv [v,u,w] ?_
  · simpa using H
  · refine ⟨by simp [Ne.symm huv,Ne.symm hwv,huw],?_⟩
    intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨hv,hself⟩
    · exact ⟨Nat.mod_lt _ (by omega),hleft⟩
    · exact ⟨Nat.mod_lt _ (by omega),hright⟩

#print axioms cycle_feasible_iff
#print axioms cycle_width_ge_three
end CycleUpper121
