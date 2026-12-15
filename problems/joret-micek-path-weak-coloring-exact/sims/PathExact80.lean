import TreeRank121
import PathSpine80

namespace PathExact80
open PathWeakCapacity42 PathGap121 GapUpper121 TreeRank121

/-- The order on the literal finite path uses injective natural ranks. -/
def InjOnPath (rank : Nat → Nat) (n : Nat) : Prop :=
  ∀ x y, x ≤ n → y ≤ n → rank x = rank y → x = y

def start (m x : Nat) : Nat := m * (x / m)

theorem start_mod (m x : Nat) : start m x + x % m = x := Nat.div_add_mod x m

theorem start_le (m x : Nat) : start m x ≤ x := by
  have H := start_mod m x
  omega

theorem lt_end {m : Nat} (hm : 0 < m) (x : Nat) : x < start m x + m := by
  have H := start_mod m x
  have H' := Nat.mod_lt x hm
  omega

theorem start_step {m x y : Nat} (h : x/m < y/m) : start m x + m ≤ start m y := by
  have H := Nat.mul_le_mul_left m (show x/m+1≤y/m by omega)
  rw [Nat.mul_add,Nat.mul_one] at H
  exact H

theorem start_two_step {m x y : Nat} (h : x/m+2 ≤ y/m) : start m x + 2*m ≤ start m y := by
  have H := Nat.mul_le_mul_left m h
  rw [Nat.mul_add,Nat.mul_comm m 2] at H
  exact H

theorem sep_start {m x : Nat} (hs : x % m = 0) : start m x = x := by
  have H := start_mod m x
  omega

theorem start_sep (m x : Nat) : start m x % m = 0 := by
  simp [start]

/-- All multiples of m come first, left to right. Within each open
    interval, use the same tree preorder, with disjoint rank ranges. -/
def periodicRank (n m : Nat) (t : Tree) (x : Nat) : Nat :=
  if x % m = 0 then x else n+1+start m x+treeRank t (x%m-1)

theorem rank_sep {n m t x} (hs : x % m = 0) : periodicRank n m t x = x := by
  simp [periodicRank,hs]

theorem rank_internal {n m t x} (hs : x % m ≠ 0) :
    n+1+start m x ≤ periodicRank n m t x := by
  simp [periodicRank,hs]

theorem rank_internal_end {n m t x} (hm : 0<m) (ht : size t=m-1) (hs : x%m≠0) :
    periodicRank n m t x < n+1+start m x+m := by
  have hi : x%m-1<size t := by have H := Nat.mod_lt x hm; omega
  have H := treeRank_lt_size t (x%m-1) hi
  simp [periodicRank,hs]
  omega

theorem periodic_injective (n m : Nat) (t : Tree) (hm : 0<m) (ht : size t=m-1) :
    InjOnPath (periodicRank n m t) n := by
  intro x y hx hy he
  by_cases hsx : x%m=0 <;> by_cases hsy : y%m=0
  · simpa [periodicRank,hsx,hsy] using he
  · have H := rank_internal (n:=n) (t:=t) hsy
    rw [rank_sep hsx] at he
    omega
  · have H := rank_internal (n:=n) (t:=t) hsx
    rw [rank_sep hsy] at he
    omega
  · have hq : x/m=y/m := by
      apply Classical.byContradiction
      intro hn
      rcases Nat.lt_or_gt_of_ne hn with hh | hh
      · have H := start_step hh
        have Hx := rank_internal_end (n:=n) hm ht hsx
        have Hy := rank_internal (n:=n) (t:=t) hsy
        omega
      · have H := start_step hh
        have Hx := rank_internal (n:=n) (t:=t) hsx
        have Hy := rank_internal_end (n:=n) hm ht hsy
        omega
    have hb : start m x=start m y := by simp [start,hq]
    have he' : treeRank t (x%m-1)=treeRank t (y%m-1) := by
      simp only [periodicRank,ite_eq_right hsx,ite_eq_right hsy] at he
      omega
    have hix : x%m-1<size t := by have H := Nat.mod_lt x hm; omega
    have hiy : y%m-1<size t := by have H := Nat.mod_lt y hm; omega
    have H := treeRank_inj t _ _ hix hiy he'
    have Hx := start_mod m x
    have Hy := start_mod m y
    omega

theorem periodic_agrees (n m k : Nat) (t : Tree) (hm : 0<m) (ht : size t=m-1) :
    RankAgrees (periodicRank n m t) (m*k+1) (n+1+m*k) t := by
  intro i hi
  have hh : i+1<m := by omega
  have he : m*k+1+i=m*k+(i+1) := by omega
  rw [he]
  have hmod : (m*k+(i+1))%m=i+1 := by rw [Nat.mul_add_mod,Nat.mod_eq_of_lt hh]
  have hdiv : (m*k+(i+1))/m=k := by rw [Nat.mul_add_div hm,Nat.div_eq_of_lt hh,Nat.add_zero]
  simp [periodicRank,hmod,start,hdiv]

theorem reach_rank_le {rank : Nat → Nat} {r v w : Nat} (hr : Reach rank r v w) : rank w ≤ rank v :=
  hr.2 v (Nat.min_le_left _ _) (Nat.le_max_left _ _)

/-- At a separator, every reachable vertex is that separator or the
    immediately preceding one. -/
theorem sep_candidates {n m r v w : Nat} {t : Tree} (_hm : 0<m) (hrm : r≤m)
    (hv : v≤n) (hs : v%m=0) (hr : Reach (periodicRank n m t) r v w) :
    w=v ∨ w=v-m := by
  have H := reach_rank_le hr
  rw [rank_sep hs] at H
  have hws : w%m=0 := by
    apply Classical.byContradiction
    intro hn
    have H' := rank_internal (n:=n) (t:=t) hn
    omega
  rw [rank_sep hws] at H
  by_cases he : w=v
  · exact Or.inl he
  · right
    have hq : w/m<v/m := by
      have hb₁ := sep_start hs
      have hb₂ := sep_start hws
      apply Classical.byContradiction
      intro hn
      have hle : v/m≤w/m := by omega
      have H' := Nat.mul_le_mul_left m hle
      change start m v≤start m w at H'
      omega
    have hstep := start_step hq
    have hb₁ := sep_start hs
    have hb₂ := sep_start hws
    have hd := hr.1.1
    omega

/-- An interior vertex reaches only the two bordering separators. -/
theorem interior_sep_candidates {n m r v w : Nat} {t : Tree} (hm : 0<m) (hrm : r≤m)
    (hv : v%m≠0) (hw : w%m=0) (hr : Reach (periodicRank n m t) r v w) :
    w=start m v ∨ w=start m v+m := by
  have hb := sep_start hw
  have hvs : start m v < v := by have H := start_mod m v; omega
  have hve := lt_end hm v
  have hd := hr.1
  have hq : v/m≤w/m := by
    apply Classical.byContradiction
    intro hn
    have H := start_step (show w/m<v/m by omega)
    omega
  have hq' : w/m≤v/m+1 := by
    apply Classical.byContradiction
    intro hn
    have H := start_two_step (show v/m+2≤w/m by omega)
    omega
  by_cases he : w/m=v/m
  · left
    simpa [start,he] using hb.symm
  · right
    have he' : w/m=v/m+1 := by omega
    rw [← hb]
    simp [start,he',Nat.mul_add]

/-- An interior weak endpoint must lie in the same open interval. -/
theorem interior_same_block {n m r v w : Nat} {t : Tree} (hm : 0<m)
    (hv : v≤n) (_hw : w≤n) (_hvs : v%m≠0) (hws : w%m≠0)
    (hr : Reach (periodicRank n m t) r v w) : v/m=w/m := by
  apply Classical.byContradiction
  intro hn
  have Hrank := rank_internal (n:=n) (t:=t) hws
  have hvb := start_le m v
  have hwb := start_le m w
  have hve := lt_end hm v
  have hwe := lt_end hm w
  rcases Nat.lt_or_gt_of_ne hn with hh | hh
  · have hstep := start_step hh
    have H := hr.2 (start m w) (by omega) (by omega)
    rw [rank_sep (start_sep m w)] at H
    omega
  · have hstep := start_step hh
    have H := hr.2 (start m v) (by omega) (by omega)
    rw [rank_sep (start_sep m v)] at H
    omega

theorem periodic_width (n m r h : Nat) (t : Tree) (hm : 0<m) (hrm : r≤m)
    (ht : size t=m-1) (hh : height t≤h) : Width (periodicRank n m t) r (h+2) 0 n := by
  intro v _hv₀ hv ws hn hws
  by_cases hvs : v%m=0
  · have H : ws ⊆ [v,v-m] := by
      intro w hw
      have H := sep_candidates hm hrm hv hvs (hws w hw).2.2
      simpa using H
    have H' := hn.length_le_of_subset H
    simp at H'
    omega
  · let b := start m v
    let i := v%m-1
    have hi : i<size t := by dsimp [i]; have H := Nat.mod_lt v hm; omega
    have hvi : v=b+1+i := by have H := start_mod m v; dsimp [b,i]; omega
    let cand := [b,b+m] ++ ancList r (b+1) t i
    have Hsub : ws ⊆ cand := by
      intro w hw
      have hwr := hws w hw
      by_cases hsep : w%m=0
      · have H := interior_sep_candidates hm hrm hvs hsep hwr.2.2
        rcases H with H|H <;> simp [cand,b,H]
      · have Hq := interior_same_block hm hv hwr.2.1 hvs hsep hwr.2.2
        let j := w%m-1
        have hj : j<size t := by dsimp [j]; have H := Nat.mod_lt w hm; omega
        have Hbw : start m w=b := by simp [start,b,Hq]
        have hwj : w=b+1+j := by have H := start_mod m w; dsimp [j]; omega
        have Hag : RankAgrees (periodicRank n m t) (b+1) (n+1+b) t :=
          periodic_agrees n m (v/m) t hm ht
        have Hr : Reach (periodicRank n m t) r (b+1+i) (b+1+j) := by rw [←hvi,←hwj]; exact hwr.2.2
        have H := ancestor_upper _ r (b+1) (n+1+b) t Hag i j hi hj Hr
        have H' : w∈ancList r (b+1) t i := by rwa [←hwj] at H
        simp [cand,H']
    have Hlen := hn.length_le_of_subset Hsub
    have Ha := ancCount_le_depth r t i hi
    have Hd := depth_le_height t i hi
    simp [cand,ancList_length] at Hlen
    omega

/-- The published upper bound, proved for every finite literal path. -/
theorem path_uniform_upper (r h n : Nat) (hr : r≤2^h) :
    ∃ rank : Nat→Nat, InjOnPath rank n ∧ Width rank r (h+2) 0 n := by
  have hm := one_le_pow_two h
  obtain ⟨t,ht,hh,_⟩ := capped_tree_exists h (2^h-1) 0 (by omega) (by omega)
  exact ⟨periodicRank n (2^h) t, periodic_injective n _ t (by omega) ht,
    periodic_width n _ r h t (by omega) hr ht hh⟩

/-- An order realizing width 1 on an edge is impossible at positive radius. -/
theorem edge_lower (r : Nat) (hr : 0<r) (rank : Nat→Nat) : ¬Width rank r 1 0 1 := by
  intro H
  obtain ⟨v,hv,hm⟩ : ∃ v, v≤1 ∧ ∀ x, x≤1 → rank x≤rank v := by
    by_cases h : rank 0≤rank 1
    · refine ⟨1,by omega,?_⟩
      intro x hx
      have Hx : x=0 ∨ x=1 := by omega
      rcases Hx with rfl|rfl <;> omega
    · refine ⟨0,by omega,?_⟩
      intro x hx
      have Hx : x=0 ∨ x=1 := by omega
      rcases Hx with rfl|rfl <;> omega
  have hw : Witnesses rank r 0 1 v [0,1] := by
    refine ⟨by simp,?_⟩
    intro w hw
    have hwb : w≤1 := by simp at hw; omega
    refine ⟨by omega,hwb,⟨⟨by omega,by omega⟩,?_⟩⟩
    intro x hx hx'
    have he : x=v ∨ x=w := by omega
    rcases he with rfl|rfl
    · exact hm w hwb
    · exact Nat.le_refl _
  have H' := witness_length_le H (by omega) hv hw
  simp at H'

/-- Sharp maximum in a dyadic bracket. This includes the upper endpoint,
    so all radii >=2 are covered, without a real-valued logarithm. -/
theorem path_sharp_bracket (r h : Nat) (hlo : 2^h<r) (hhi : r≤2^(h+1)) :
    (∀ n, ∃ rank : Nat→Nat, InjOnPath rank n ∧ Width rank r (h+3) 0 n) ∧
    (∃ n, ∀ rank : Nat→Nat, ¬Width rank r (h+2) 0 n) := by
  constructor
  · intro n
    simpa [Nat.add_assoc] using path_uniform_upper r (h+1) n hhi
  · refine ⟨2*((2^h*r)*2^h)+1,?_⟩
    intro rank H
    have Hb := PathSpine80.path_bound rank r h _ hlo H
    omega

/-- Ceiling binary logarithm, characterized solely by the positive-radius
    interval. The r=1 case uses q=2. -/
def ceilLog₂ (r : Nat) : Nat := if r≤1 then 0 else (r-1).log2+1

/-- The ceiling logarithm is exactly the least dyadic exponent bounding r. -/
theorem ceilLog₂_le_iff (r k : Nat) (hr : 0<r) : ceilLog₂ r≤k ↔ r≤2^k := by
  by_cases h : r=1
  · subst r
    simp [ceilLog₂, one_le_pow_two]
  · have hpos : r-1≠0 := by omega
    obtain ⟨hlo,hhi⟩ := (Nat.log2_eq_iff hpos).mp (rfl : (r-1).log2=(r-1).log2)
    simp only [ceilLog₂,ite_eq_right (show ¬r≤1 by omega)]
    constructor
    · intro H
      have hp := Nat.pow_le_pow_right (by decide : 0<2) H
      omega
    · intro H
      by_cases hk : (r-1).log2+1≤k
      · exact hk
      · have hp := Nat.pow_le_pow_right (by decide : 0<2) (show k≤(r-1).log2 by omega)
        omega

theorem path_exact_max (r : Nat) (hr : 0<r) :
    (∀ n, ∃ rank : Nat→Nat, InjOnPath rank n ∧ Width rank r (ceilLog₂ r+2) 0 n) ∧
    (∃ n, ∀ rank : Nat→Nat, ¬Width rank r (ceilLog₂ r+1) 0 n) := by
  by_cases h : r=1
  · subst r
    simp only [ceilLog₂, Nat.le_refl,ite_true,Nat.zero_add]
    exact ⟨fun n=>path_uniform_upper 1 0 n (by decide), ⟨1,edge_lower 1 (by decide)⟩⟩
  · have hpos : r-1≠0 := by omega
    obtain ⟨hlo,hhi⟩ := (Nat.log2_eq_iff hpos).mp (rfl : (r-1).log2=(r-1).log2)
    have H := path_sharp_bracket r ((r-1).log2) (by omega) (by omega)
    simp only [ceilLog₂,ite_eq_right (show ¬r≤1 by omega)]
    simpa [Nat.add_assoc] using H

/-- Executable literal weak-reach test: the unique path from v to w
    has length at most r, and w is minimum-ranked on that interval. -/
def reachBool (rank : Nat→Nat) (r v w : Nat) : Bool :=
  decide (v≤w+r ∧ w≤v+r) &&
    (List.range (max v w+1)).all (fun x => decide (min v w≤x → rank w≤rank x))

theorem reachBool_iff (rank : Nat→Nat) (r v w : Nat) :
    reachBool rank r v w=true ↔ Reach rank r v w := by
  simp only [reachBool,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range,Reach]
  constructor
  · intro ⟨hd,H⟩
    exact ⟨hd,fun x hx hx' => H x (by omega) hx⟩
  · intro ⟨hd,H⟩
    exact ⟨hd,fun x hx hx' => H x hx' (by omega)⟩

def weakReachList (rank : Nat→Nat) (r n v : Nat) : List Nat :=
  (List.range (n+1)).filter (fun w => reachBool rank r v w)

theorem mem_weakReachList (rank : Nat→Nat) (r n v w : Nat) :
    w∈weakReachList rank r n v ↔ w≤n ∧ Reach rank r v w := by
  simp [weakReachList,reachBool_iff,Nat.lt_succ_iff]

theorem width_iff_cardinality (rank : Nat→Nat) (r q n : Nat) :
    Width rank r q 0 n ↔ ∀ v, v≤n → (weakReachList rank r n v).length≤q := by
  constructor
  · intro H v hv
    apply H v (by omega) hv _ (List.filter_sublist.nodup List.nodup_range)
    intro w hw
    obtain ⟨hb,hr⟩ := (mem_weakReachList rank r n v w).mp hw
    exact ⟨by omega,hb,hr⟩
  · intro H v _ hv ws hn hws
    apply Nat.le_trans (hn.length_le_of_subset ?_) (H v hv)
    intro w hw
    obtain ⟨_,hb,hr⟩ := hws w hw
    exact (mem_weakReachList rank r n v w).mpr ⟨hb,hr⟩

/-- The exact maximum expressed using cardinalities of the actual finite
    weak-reach sets, rather than a list-witness abstraction. -/
theorem path_exact_max_cardinality (r : Nat) (hr : 0<r) :
    (∀ n, ∃ rank : Nat→Nat, InjOnPath rank n ∧
      ∀ v, v≤n → (weakReachList rank r n v).length≤ceilLog₂ r+2) ∧
    (∃ n, ∀ rank : Nat→Nat, ∃ v, v≤n ∧
      ceilLog₂ r+2≤(weakReachList rank r n v).length) := by
  obtain ⟨hu,hl⟩ := path_exact_max r hr
  constructor
  · intro n
    obtain ⟨rank,hi,hw⟩ := hu n
    exact ⟨rank,hi,(width_iff_cardinality rank r _ n).mp hw⟩
  · obtain ⟨n,hn⟩ := hl
    refine ⟨n,?_⟩
    intro rank
    have H := hn rank
    rw [width_iff_cardinality] at H
    apply Classical.byContradiction
    intro H'
    apply H
    intro v hv
    by_cases Hle : (weakReachList rank r n v).length≤ceilLog₂ r+1
    · exact Hle
    · exact False.elim (H' ⟨v,hv,by omega⟩)

end PathExact80

#print axioms PathExact80.periodic_injective
#print axioms PathExact80.periodic_width
#print axioms PathExact80.path_uniform_upper
#print axioms PathExact80.edge_lower
#print axioms PathExact80.path_sharp_bracket
#print axioms PathExact80.path_exact_max

#print axioms PathExact80.ceilLog₂_le_iff
#print axioms PathExact80.width_iff_cardinality
#print axioms PathExact80.path_exact_max_cardinality
