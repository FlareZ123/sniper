import PathSpine150

namespace PathUpper150
open PathWeakCapacity42 PathGap121 PathSpine150

/-- Preorder of the perfect binary interval tree on positions 1,...,2^h-1. -/
def localRank : Nat→Nat→Nat
  | 0, _ => 0
  | h+1,v =>
    let M:=2^h
    if v=M then 0 else if v<M then 1+localRank h v else M+localRank h (v-M)

def ancestors : Nat→Nat→List Nat
  | 0,_ => []
  | h+1,v =>
    let M:=2^h
    if v=M then [M] else if v<M then M::ancestors h v else M::(ancestors h (v-M)).map (fun x=>M+x)

theorem local_rank_lt (h v : Nat) (hv : 0<v) (hV : v<2^h) : localRank h v<2^h-1 := by
  induction h generalizing v with
  | zero => simp at hV; omega
  | succ h ih =>
    rw [Nat.pow_succ] at hV ⊢
    have hp := one_le_pow_two h
    simp only [localRank]
    split
    · omega
    · split
      · have hb := ih v hv (by omega)
        omega
      · have hb := ih (v-2^h) (by omega) (by omega)
        omega

theorem local_rank_inj (h v w : Nat) (hv : 0<v) (hV : v<2^h) (hw : 0<w) (hW : w<2^h)
    (he : localRank h v=localRank h w) : v=w := by
  induction h generalizing v w with
  | zero => simp at hV; omega
  | succ h ih =>
    rw [Nat.pow_succ] at hV hW
    have hp := one_le_pow_two h
    simp only [localRank] at he
    by_cases hvm : v=2^h
    · by_cases hwm : w=2^h
      · omega
      · simp only [hvm,hwm,ite_true,ite_false] at he
        split at he <;> omega
    · by_cases hwm : w=2^h
      · simp only [hvm,hwm,ite_true,ite_false] at he
        split at he <;> omega
      · simp only [hvm,hwm,ite_false] at he
        by_cases hvl : v<2^h
        · by_cases hwl : w<2^h
          · simp only [hvl,hwl,ite_true] at he
            exact ih v w hv hvl hw hwl (by omega)
          · simp only [hvl,hwl,ite_true,ite_false] at he
            have hb := local_rank_lt h v hv hvl
            omega
        · by_cases hwl : w<2^h
          · simp only [hvl,hwl,ite_true,ite_false] at he
            have hb := local_rank_lt h w hw hwl
            omega
          · simp only [hvl,hwl,ite_false] at he
            have hh := ih (v-2^h) (w-2^h) (by omega) (by omega) (by omega) (by omega) (by omega)
            omega

theorem ancestor_len (h v : Nat) : (ancestors h v).length≤h := by
  induction h generalizing v with
  | zero => simp [ancestors]
  | succ h ih =>
    simp only [ancestors]
    split
    · simp
    · split
      · simp only [List.length_cons]; have hh := ih v; omega
      · simp only [List.length_cons,List.length_map]; have hh := ih (v-2^h); omega

/-- Every weak reach inside one perfect-tree block lies on the ancestor list,
    even without a radius restriction. -/
theorem local_reach_mem (h v w : Nat) (hv : 0<v) (hV : v<2^h) (hw : 0<w) (hW : w<2^h)
    (H : ∀ u, min v w≤u → u≤max v w → localRank h w≤localRank h u) :
    w∈ancestors h v := by
  induction h generalizing v w with
  | zero => simp at hV; omega
  | succ h ih =>
    rw [Nat.pow_succ] at hV hW
    have hp := one_le_pow_two h
    by_cases hwm : w=2^h
    · subst w
      simp only [ancestors]
      split
      · simp
      · split <;> simp
    · have hnot : ¬(min v w≤2^h ∧ 2^h≤max v w) := by
        intro hh
        have hr := H (2^h) hh.1 hh.2
        simp only [localRank,hwm,ite_false,ite_true] at hr
        split at hr <;> omega
      have hs : (v<2^h ∧ w<2^h) ∨ (2^h<v ∧ 2^h<w) := by omega
      rcases hs with hl|hr
      · have hh := ih v w hv hl.1 hw hl.2 (by
          intro u hu₁ hu₂
          have hul : u<2^h := by omega
          have hne : u≠2^h := by omega
          have h := H u hu₁ hu₂
          simp only [localRank,hwm,ite_false,hl.2,ite_true,hne,hul] at h
          omega)
        have hne : v≠2^h := by omega
        simp only [ancestors,hne,ite_false,hl.1,ite_true,List.mem_cons]
        exact Or.inr hh
      · have ha := ih (v-2^h) (w-2^h) (by omega) (by omega) (by omega) (by omega) (by
          intro u hu₁ hu₂
          have hu : 2^h<u+2^h := by omega
          have he : u+2^h-2^h=u := by omega
          have hne : u+2^h≠2^h := by omega
          have hnl : ¬u+2^h<2^h := by omega
          have hwl : ¬w<2^h := by omega
          have hh := H (u+2^h) (by omega) (by omega)
          simp only [localRank,hwm,ite_false,hwl,hne,hnl,he] at hh
          omega)
        have hne : v≠2^h := by omega
        have hnl : ¬v<2^h := by omega
        simp only [ancestors,hne,ite_false,hnl,List.mem_cons,List.mem_map]
        exact Or.inr ⟨w-2^h,ha,by omega⟩

/-- Separator spacing m=2^h; all separators precede all interiors. -/
def blockRank (h b i : Nat) : Nat :=
  let m:=2^h
  if i%m=0 then i else b+1+(i/m)*m+localRank h (i%m)

theorem block_rank_inj (h b v w : Nat) (hv : v≤b) (hw : w≤b)
    (he : blockRank h b v=blockRank h b w) : v=w := by
  let m:=2^h
  have hm : 0<m := by dsimp [m]; exact Nat.pow_pos (by decide)
  change (if v%m=0 then v else b+1+(v/m)*m+localRank h (v%m)) =
    (if w%m=0 then w else b+1+(w/m)*m+localRank h (w%m)) at he
  by_cases hvz : v%m=0
  · by_cases hwz : w%m=0
    · simpa [hvz,hwz] using he
    · simp [hvz,hwz] at he; omega
  · by_cases hwz : w%m=0
    · simp [hvz,hwz] at he; omega
    · simp only [hvz,hwz,ite_false] at he
      have hvr := local_rank_lt h (v%m) (by omega) (Nat.mod_lt _ hm)
      have hwr := local_rank_lt h (w%m) (by omega) (Nat.mod_lt _ hm)
      change localRank h (v%m)<m-1 at hvr
      change localRank h (w%m)<m-1 at hwr
      have hq : v/m=w/m := by
        by_cases hq : v/m=w/m
        · exact hq
        · exfalso
          rcases Nat.lt_or_gt_of_ne hq with hlt|hgt
          · have hh := Nat.mul_le_mul_right m (show v/m+1≤w/m by omega)
            rw [Nat.add_mul,Nat.one_mul] at hh
            omega
          · have hh := Nat.mul_le_mul_right m (show w/m+1≤v/m by omega)
            rw [Nat.add_mul,Nat.one_mul] at hh
            omega
      rw [hq] at he
      have hr := local_rank_inj h (v%m) (w%m) (by omega) (Nat.mod_lt _ hm) (by omega) (Nat.mod_lt _ hm) (by omega)
      have h1 := Nat.mod_add_div v m
      have h2 := Nat.mod_add_div w m
      rw [hq,hr] at h1
      omega

/-- Base coordinate of a periodic block. -/
def base (m v : Nat) := (v/m)*m

theorem base_mod (m v : Nat) : base m v%m=0 := by simp [base]
theorem base_add_mod (m v : Nat) : base m v+v%m=v := by
  simpa [base,Nat.mul_comm,Nat.add_comm] using Nat.mod_add_div v m

theorem block_mod_div (m q i : Nat) (hm : 0<m) (hi : i<m) :
    (q*m+i)%m=i ∧ (q*m+i)/m=q := by
  rw [Nat.add_comm,Nat.mul_comm q m,Nat.add_mul_mod_self_left,Nat.add_mul_div_left i q hm,
    Nat.mod_eq_of_lt hi,Nat.div_eq_of_lt hi,Nat.zero_add]
  exact ⟨rfl,rfl⟩

theorem block_base_le (m v : Nat) : base m v≤v := by
  have h := base_add_mod m v; omega

theorem block_base_mono (m v w : Nat) (h : v≤w) : base m v≤base m w :=
  Nat.mul_le_mul_right m (Nat.div_le_div_right h)

/-- Distinct block bases are separated by at least m. -/
theorem base_separation (m v w : Nat) (_hm : 0<m) (H : base m v<base m w) :
    base m v+m≤base m w := by
  unfold base at H ⊢
  have hh := Nat.lt_of_mul_lt_mul_right H
  have ht := Nat.mul_le_mul_right m (show v/m+1≤w/m by omega)
  rwa [Nat.add_mul,Nat.one_mul] at ht

/-- Shift an interior vertex within its own block: preorder rank is the
    local tree rank plus one fixed constant. -/
theorem interior_rank (h b q i : Nat) (hi : 0<i) (hI : i<2^h) :
    blockRank h b (q*2^h+i)=b+1+q*2^h+localRank h i := by
  obtain ⟨hm,hd⟩ := block_mod_div (2^h) q i (Nat.pow_pos (by decide)) hI
  simp [blockRank,hm,hd,show i≠0 by omega]

theorem sep_base {m v : Nat} (hv : v%m=0) : base m v=v := by
  have h := base_add_mod m v
  omega

theorem next_base_mod (m v : Nat) (_hm : 0<m) : (base m v+m)%m=0 := by
  have he : base m v+m=(v/m+1)*m := by simp [base,Nat.add_mul]
  rw [he,Nat.mul_mod_left]

theorem next_base (m v : Nat) (hm : 0<m) : base m (base m v+m)=base m v+m :=
  sep_base (next_base_mod m v hm)

/-- At a separator at most its two neighboring separators are within range. -/
theorem sep_neighbors (m v w : Nat) (hm : 0<m) (hv : v%m=0) (hw : w%m=0)
    (hd₁ : v≤w+m) (hd₂ : w≤v+m) : w=v-m ∨ w=v ∨ w=v+m := by
  have hvb := sep_base hv
  have hwb := sep_base hw
  by_cases he : w=v
  · exact Or.inr (Or.inl he)
  · rcases Nat.lt_or_gt_of_ne he with hl|hr
    · have h := base_separation m w v hm (by omega)
      exact Or.inl (by omega)
    · have h := base_separation m v w hm (by omega)
      exact Or.inr (Or.inr (by omega))

/-- An interior can see only the separators on its own two boundaries. -/
theorem interior_neighbors (m v w : Nat) (hm : 0<m) (hv : 0<v%m) (hw : w%m=0)
    (hd₁ : v≤w+m) (hd₂ : w≤v+m) : w=base m v ∨ w=base m v+m := by
  have hmod := Nat.mod_lt v hm
  have hvb := base_add_mod m v
  have hwb := sep_base hw
  by_cases hl : w<base m v
  · have h := base_separation m w v hm (by omega)
    omega
  · by_cases he : w=base m v
    · exact Or.inl he
    · have h := base_separation m v w hm (by omega)
      by_cases hg : base m v+m<w
      · have hb := next_base m v hm
        have hs := base_separation m (base m v+m) w hm (by omega)
        omega
      · exact Or.inr (by omega)

/-- An interior in a different block is screened by an earlier separator. -/
theorem interior_same_base (h b r v w : Nat) (hv : v≤b) (hw : w≤b)
    (hvz : 0<v%(2^h)) (hwz : 0<w%(2^h))
    (H : Reach (blockRank h b) r v w) : base (2^h) v=base (2^h) w := by
  let m:=2^h
  have hm : 0<m := Nat.pow_pos (by decide)
  change 0<v%m at hvz
  change 0<w%m at hwz
  have hvm := Nat.mod_lt v hm
  have hwm := Nat.mod_lt w hm
  have hvb := base_add_mod m v
  have hwb := base_add_mod m w
  have hrw : b<blockRank h b w := by
    change b < (if w%m=0 then w else b+1+(w/m)*m+localRank h (w%m))
    rw [ite_eq_right (by omega)]
    omega
  by_cases he : base m v=base m w
  · exact he
  · exfalso
    rcases Nat.lt_or_gt_of_ne he with hl|hr
    · have hs := base_separation m v w hm hl
      have hc : base m w≤b := by omega
      have hsep : blockRank h b (base m w)=base m w := by
        change (if base m w%m=0 then base m w else _) = base m w
        rw [ite_eq_left (base_mod m w)]
      have hn := H.2 (base m w) (by omega) (by omega)
      omega
    · have hs := base_separation m w v hm hr
      have hc : base m v≤b := by omega
      have hsep : blockRank h b (base m v)=base m v := by
        change (if base m v%m=0 then base m v else _) = base m v
        rw [ite_eq_left (base_mod m v)]
      have hn := H.2 (base m v) (by omega) (by omega)
      omega

/-- An interior weak reach is one of the local tree ancestors translated
    to its actual block. -/
theorem interior_reach_mem (h b r v w : Nat) (hv : v≤b) (hw : w≤b)
    (hvz : 0<v%(2^h)) (hwz : 0<w%(2^h))
    (H : Reach (blockRank h b) r v w) :
    w∈(ancestors h (v%(2^h))).map (fun i=>base (2^h) v+i) := by
  let m:=2^h
  have hm : 0<m := Nat.pow_pos (by decide)
  have he := interior_same_base h b r v w hv hw hvz hwz H
  change base m v=base m w at he
  change 0<v%m at hvz
  change 0<w%m at hwz
  have hvm := Nat.mod_lt v hm
  have hwm := Nat.mod_lt w hm
  have hvb := base_add_mod m v
  have hwb := base_add_mod m w
  have ha := local_reach_mem h (v%m) (w%m) hvz hvm hwz hwm (by
    intro u hu₁ hu₂
    have hu : 0<u ∧ u<m := by omega
    have hreach := H.2 (base m v+u) (by omega) (by omega)
    have hRankU : blockRank h b (base m v+u)=b+1+base m v+localRank h u :=
      interior_rank h b (v/m) u hu.1 hu.2
    have hRankW : blockRank h b w=b+1+base m w+localRank h (w%m) := by
      change (if w%m=0 then w else b+1+base m w+localRank h (w%m)) = _
      rw [ite_eq_right (by omega)]
    omega)
  change w∈(ancestors h (v%m)).map (fun i=>base m v+i)
  apply List.mem_map.mpr
  exact ⟨w%m,ha,by omega⟩

/-- Uniform constructive upper bound for h>=1.  No finite enumeration. -/
theorem block_width_pos (h b r : Nat) (hh : 1≤h) (hr : r≤2^h) :
    Width (blockRank h b) r (h+2) 0 b := by
  intro v hv₁ hv₂ ws hn hws
  let m:=2^h
  have hm : 0<m := Nat.pow_pos (by decide)
  change r≤m at hr
  by_cases hvz : v%m=0
  · have hRankV : blockRank h b v=v := by
      change (if v%m=0 then v else _) = v
      rw [ite_eq_left hvz]
    have hsub : ws ⊆ [v-m,v,v+m] := by
      intro w hw
      obtain ⟨hw₁,hw₂,H⟩ := hws w hw
      have hwz : w%m=0 := by
        by_cases he : w%m=0
        · exact he
        · have hb : b<blockRank h b w := by
            change b < (if w%m=0 then w else b+1+(w/m)*m+localRank h (w%m))
            rw [ite_eq_right he]
            omega
          have hh := H.2 v (by omega) (by omega)
          omega
      have hh := sep_neighbors m v w hm hvz hwz (by have := H.1.1; omega) (by have := H.1.2; omega)
      simpa using hh
    have hlen := hn.length_le_of_subset hsub
    simp only [List.length_cons,List.length_nil] at hlen
    omega
  · let ys := [base m v,base m v+m] ++ (ancestors h (v%m)).map (fun i=>base m v+i)
    have hsub : ws ⊆ ys := by
      intro w hw
      obtain ⟨hw₁,hw₂,H⟩ := hws w hw
      by_cases hwz : w%m=0
      · have he := interior_neighbors m v w hm (by omega) hwz (by have := H.1.1; omega) (by have := H.1.2; omega)
        apply List.mem_append.mpr
        left
        simp [he]
      · apply List.mem_append.mpr
        right
        have hvz' : 0<v%(2^h) := by change 0<v%m; omega
        have hwz' : 0<w%(2^h) := by change 0<w%m; omega
        exact interior_reach_mem h b r v w hv₂ hw₂ hvz' hwz' H
    have hlen := hn.length_le_of_subset hsub
    have ha := ancestor_len h (v%m)
    simp [ys] at hlen
    omega

/-- h=0 means radius at most one; the increasing order has width <=2. -/
theorem width_one (b r : Nat) (hr : r≤1) : Width (fun i=>i) r 2 0 b := by
  intro v hv₁ hv₂ ws hn hws
  have hsub : ws ⊆ [v-1,v] := by
    intro w hw
    obtain ⟨hw₁,hw₂,H⟩ := hws w hw
    have hle := H.2 v (by omega) (by omega)
    change w≤v at hle
    have hdist := H.1.1
    have h : w=v-1 ∨ w=v := by omega
    simpa using h
  have hh := hn.length_le_of_subset hsub
  simpa using hh

/-- Exact threshold in radius: all finite paths admit an injective rank order
    of width h+2 if and only if r<=2^h. This combines the new lower bound
    with an explicit perfect-tree periodic upper order. -/
theorem exact_path_radius (r h : Nat) :
    (∀ b, ∃ rank : Nat→Nat, (∀ v w, v≤b → w≤b → rank v=rank w → v=w) ∧ Width rank r (h+2) 0 b) ↔ r≤2^h := by
  constructor
  · intro H
    by_cases hr : r≤2^h
    · exact hr
    · exfalso
      obtain ⟨rank,_,hw⟩ := H (2*(2^h*r*2^h)+1)
      exact path_lower_witness r h (by omega) rank hw
  · intro hr b
    cases h with
    | zero =>
      refine ⟨fun i=>i,by intro v w _ _ e; exact e,?_⟩
      exact width_one b r (by simpa using hr)
    | succ h =>
      refine ⟨blockRank (h+1) b,?_,block_width_pos (h+1) b r (by omega) hr⟩
      intro v w hv hw he
      exact block_rank_inj (h+1) b v w hv hw he

/-- A two-vertex path has width at least two at every positive radius. -/
theorem edge_lower (rank : Nat→Nat) (r : Nat) (hr : 0<r) : ¬Width rank r 1 0 1 := by
  intro hw
  by_cases he : rank 0≤rank 1
  · have H := hw 1 (by omega) (by omega) [0,1] (by decide) (by
      intro w hm
      have hm' : w=0 ∨ w=1 := by simpa using hm
      rcases hm' with rfl|rfl
      · refine ⟨by omega,by omega,⟨⟨by omega,by omega⟩,?_⟩⟩
        intro x hx₁ hx₂
        have hx : x=0 ∨ x=1 := by omega
        rcases hx with rfl|rfl <;> omega
      · refine ⟨by omega,by omega,⟨⟨by omega,by omega⟩,?_⟩⟩
        intro x hx₁ hx₂
        have hx : x=1 := by omega
        simp [hx])
    simp at H
  · have H := hw 0 (by omega) (by omega) [0,1] (by decide) (by
      intro w hm
      have hm' : w=0 ∨ w=1 := by simpa using hm
      rcases hm' with rfl|rfl
      · refine ⟨by omega,by omega,⟨⟨by omega,by omega⟩,?_⟩⟩
        intro x hx₁ hx₂
        have hx : x=0 := by omega
        simp [hx]
      · refine ⟨by omega,by omega,⟨⟨by omega,by omega⟩,?_⟩⟩
        intro x hx₁ hx₂
        have hx : x=0 ∨ x=1 := by omega
        rcases hx with rfl|rfl <;> omega)
    simp at H

/-- Source theorem in discrete dyadic form: h=ceil(log2 r), r>=1.
    All paths admit width h+2, and one finite path admits no width h+1 order.
    The upper rank is injective, so these are genuine vertex orderings. -/
theorem exact_maximum (r h : Nat) (hr : 0<r) (hup : r≤2^h)
    (hmin : h=0 ∨ 2^(h-1)<r) :
    (∀ b, ∃ rank : Nat→Nat, (∀ v w, v≤b → w≤b → rank v=rank w → v=w) ∧ Width rank r (h+2) 0 b) ∧
    (∃ b, ∀ rank : Nat→Nat, ¬Width rank r (h+1) 0 b) := by
  refine ⟨(exact_path_radius r h).2 hup,?_⟩
  cases h with
  | zero => exact ⟨1,fun rank=>edge_lower rank r hr⟩
  | succ h =>
    have hr' : 2^h<r := by
      rcases hmin with hzero|hn
      · omega
      · simpa using hn
    exact ⟨2*(2^h*r*2^h)+1,path_lower_witness r h hr'⟩

#print axioms local_reach_mem
#print axioms block_rank_inj
#print axioms exact_path_radius
#print axioms exact_maximum

end PathUpper150
