import RainbowAll54

set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace RainbowLarge54
open RainbowAll54

-- Cyclic arithmetic on the half-size parity classes. The argument is uniform
-- in d, with no enumeration of large graphs.
def shift {d : Nat} (i : Fin d) (k : Int) : Fin d :=
  ⟨(((i.val : Int)+k) % (d:Int)).toNat, by
    have hd : (0:Int)<d := by have := i.isLt; omega
    have h := Int.emod_lt_of_pos ((i.val:Int)+k) hd
    omega⟩

theorem shift_val {d : Nat} (i : Fin d) (k : Int) :
    ((shift i k).val : Int) = ((i.val:Int)+k) % (d:Int) := by
  have hd : (d:Int)≠0 := by have := i.isLt; omega
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ hd)

theorem shift_zero {d : Nat} (i : Fin d) : shift i 0 = i := by
  apply Fin.ext
  have h := shift_val i 0
  simp only [Int.add_zero] at h
  rw [Int.emod_eq_of_lt (by omega) (by have := i.isLt; omega)] at h
  omega

theorem shift_comp {d : Nat} (i : Fin d) (a b : Int) :
    shift (shift i a) b = shift i (a+b) := by
  apply Fin.ext
  have h := shift_val (shift i a) b
  rw [shift_val i a,Int.emod_add_emod] at h
  have h' := shift_val i (a+b)
  rw [← Int.add_assoc] at h'
  omega

theorem shift_inv {d : Nat} (i : Fin d) (k : Int) : shift (shift i k) (-k) = i := by
  rw [shift_comp,show k + -k = 0 by omega,shift_zero]

theorem shift_eq_iff {d : Nat} (i j : Fin d) (k : Int) :
    shift i k = j ↔ shift j (-k) = i := by
  constructor
  · intro h; rw [← h,shift_inv]
  · intro h; rw [← h,shift_comp,show -k+k=0 by omega,shift_zero]

theorem small_shift_inj {d : Nat} (i : Fin d) (a b : Int)
    (lo : -(d:Int)<a-b) (hi : a-b<(d:Int)) : shift i a = shift i b ↔ a=b := by
  constructor
  · intro h
    have ha := shift_val i a; have hb := shift_val i b
    have he : ((i.val:Int)+a)%(d:Int) = ((i.val:Int)+b)%(d:Int) := by rw [←ha,←hb,h]
    have hd : (0:Int)<d := by have := i.isLt; omega
    by_cases hab : b≤a
    · have hmod := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he
      rw [show (i.val:Int)+a-((i.val:Int)+b)=a-b by omega,
          Int.emod_eq_of_lt (by omega) hi] at hmod
      omega
    · have hmod := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he.symm
      rw [show (i.val:Int)+b-((i.val:Int)+a)=b-a by omega,
          Int.emod_eq_of_lt (by omega) (by omega)] at hmod
      omega
  · intro h; rw [h]

-- Four holes in the same parity class; four consecutive cross-neighbors.
def holes {d : Nat} (i : Fin d) : List (Fin d) :=
  [shift i (-3),shift i (-1),shift i 1,shift i 3]

def cross {d : Nat} (p : Bool) (i : Fin d) : List (Fin d) :=
  if p then [shift i (-1),i,shift i 1,shift i 2]
  else [shift i (-2),shift i (-1),i,shift i 1]

theorem holes_len {d : Nat} (i : Fin d) : (holes i).length=4 := rfl

theorem cross_len {d : Nat} (p : Bool) (i : Fin d) : (cross p i).length=4 := by
  cases p <;> rfl

theorem holes_nd {d : Nat} (hd : 11≤d) (i : Fin d) : (holes i).Nodup := by
  simp only [holes,List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
  repeat' constructor
  all_goals first | decide | (rw [small_shift_inj i _ _ (by omega) (by omega)]; decide)

theorem cross_nd {d : Nat} (hd : 11≤d) (p : Bool) (i : Fin d) : (cross p i).Nodup := by
  cases p <;> simp only [cross,Bool.false_eq_true,ite_false,ite_true,List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
  all_goals rw [←shift_zero i]
  all_goals simp only [shift_comp,Int.zero_add]
  all_goals repeat' constructor
  all_goals first | decide | (rw [small_shift_inj i _ _ (by omega) (by omega)]; decide)

theorem self_not_hole {d : Nat} (hd : 11≤d) (i : Fin d) : i ∉ holes i := by
  simp only [holes,List.mem_cons,List.mem_nil_iff,or_false,not_or]
  rw [←shift_zero i]
  simp only [shift_comp,Int.zero_add]
  repeat' constructor
  all_goals first | decide | (rw [small_shift_inj i _ _ (by omega) (by omega)]; decide)

theorem hole_symm {d : Nat} (i j : Fin d) : j∈holes i ↔ i∈holes j := by
  simp only [holes,List.mem_cons,List.mem_nil_iff,or_false]
  constructor <;> intro h
  · rcases h with h|h|h|h
    · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff i j (-3)).mp h.symm).symm))
    · exact Or.inr (Or.inr (Or.inl ((shift_eq_iff i j (-1)).mp h.symm).symm))
    · exact Or.inr (Or.inl ((shift_eq_iff i j 1).mp h.symm).symm)
    · exact Or.inl ((shift_eq_iff i j 3).mp h.symm).symm
  · rcases h with h|h|h|h
    · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff j i (-3)).mp h.symm).symm))
    · exact Or.inr (Or.inr (Or.inl ((shift_eq_iff j i (-1)).mp h.symm).symm))
    · exact Or.inr (Or.inl ((shift_eq_iff j i 1).mp h.symm).symm)
    · exact Or.inl ((shift_eq_iff j i 3).mp h.symm).symm

theorem cross_symm {d : Nat} (p : Bool) (i j : Fin d) : j∈cross p i ↔ i∈cross (!p) j := by
  cases p
  · simp only [cross,Bool.false_eq_true,ite_false,Bool.not_false,ite_true,List.mem_cons,List.mem_nil_iff,or_false]
    constructor <;> intro h
    · rcases h with h|h|h|h
      · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff i j (-2)).mp h.symm).symm))
      · exact Or.inr (Or.inr (Or.inl ((shift_eq_iff i j (-1)).mp h.symm).symm))
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inl ((shift_eq_iff i j 1).mp h.symm).symm
    · rcases h with h|h|h|h
      · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff j i (-1)).mp h.symm).symm))
      · exact Or.inr (Or.inr (Or.inl h.symm))
      · exact Or.inr (Or.inl ((shift_eq_iff j i 1).mp h.symm).symm)
      · exact Or.inl ((shift_eq_iff j i 2).mp h.symm).symm
  · simp only [cross,ite_true,Bool.not_true,Bool.false_eq_true,ite_false,List.mem_cons,List.mem_nil_iff,or_false]
    constructor <;> intro h
    · rcases h with h|h|h|h
      · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff i j (-1)).mp h.symm).symm))
      · exact Or.inr (Or.inr (Or.inl h.symm))
      · exact Or.inr (Or.inl ((shift_eq_iff i j 1).mp h.symm).symm)
      · exact Or.inl ((shift_eq_iff i j 2).mp h.symm).symm
    · rcases h with h|h|h|h
      · exact Or.inr (Or.inr (Or.inr ((shift_eq_iff j i (-2)).mp h.symm).symm))
      · exact Or.inr (Or.inr (Or.inl ((shift_eq_iff j i (-1)).mp h.symm).symm))
      · exact Or.inr (Or.inl h.symm)
      · exact Or.inl ((shift_eq_iff j i 1).mp h.symm).symm

-- No two holes are cyclic neighbors. A pair of consecutive vertices in
-- either cross neighborhood therefore cannot both be holes.
theorem holes_nonconsecutive {d : Nat} (hd : 11≤d) (i j : Fin d)
    (hj : j∈holes i) : shift j 1 ∉ holes i := by
  simp only [holes,List.mem_cons,List.mem_nil_iff,or_false] at hj ⊢
  rcases hj with hj|hj|hj|hj <;> subst j <;> simp only [shift_comp]
  all_goals intro hc
  all_goals rcases hc with h|h|h|h
  all_goals have he := (small_shift_inj i _ _ (by omega) (by omega)).mp h
  all_goals omega

#print axioms shift_comp
#print axioms small_shift_inj
#print axioms holes_nd
#print axioms cross_nd
#print axioms self_not_hole
#print axioms hole_symm
#print axioms cross_symm
#print axioms holes_nonconsecutive


theorem filter_partition {V : Type} (p : V → Bool) (L : List V) :
    (L.filter p).length+(L.filter (fun v => !p v)).length=L.length := by
  induction L with
  | nil => rfl
  | cons a t ih =>
    cases h:p a <;> simp [h] <;> omega

theorem filter_nd {V : Type} {L : List V} (nd : L.Nodup) (p : V → Bool) :
    (L.filter p).Nodup := (List.filter_sublist ..).nodup nd

def own {d : Nat} (i : Fin d) : List (Fin d) :=
  (List.finRange d).filter (fun j => !(holes i).contains j)

theorem mem_own {d : Nat} (i j : Fin d) : j∈own i ↔ j∉holes i := by
  simp [own,List.mem_finRange]

theorem own_len {d : Nat} (hd : 11≤d) (i : Fin d) : (own i).length=d-4 := by
  let L := (List.finRange d).filter (fun j => (holes i).contains j)
  have sub : L ⊆ holes i := by intro v hv; simpa using (List.mem_filter.mp hv).2
  have sub' : holes i ⊆ L := by intro v hv; simp [L,hv,List.mem_finRange]
  have a := (filter_nd (List.nodup_finRange d) _).length_le_of_subset sub
  have b := (holes_nd hd i).length_le_of_subset sub'
  rw [holes_len] at a b
  change L.length≤4 at a
  change 4≤L.length at b
  have h := filter_partition (fun j => (holes i).contains j) (List.finRange d)
  rw [List.length_finRange] at h
  change L.length+(own i).length=d at h
  omega

-- Vertex representation: two centers, and two cyclic shores of d leaves.
abbrev V (d : Nat) := Sum Bool (Bool × Fin d)
def cen {d : Nat} (p : Bool) : V d := .inl p
def leaf {d : Nat} (p : Bool) (i : Fin d) : V d := .inr (p,i)
def shore {d : Nat} (p : Bool) : List (V d) := (List.finRange d).map (leaf p)

theorem leaf_inj {d : Nat} (p : Bool) (i j : Fin d) : leaf p i = leaf p j ↔ i=j := by simp [leaf]

theorem map_leaf_nd {d : Nat} (p : Bool) {L : List (Fin d)} (h : L.Nodup) :
    (L.map (leaf p)).Nodup := h.map _ (fun a b ne eq => ne ((leaf_inj p a b).mp eq))

theorem map_leaf_mem {d : Nat} (p : Bool) (i : Fin d) (L : List (Fin d)) :
    leaf p i ∈ L.map (leaf p) ↔ i ∈ L := by simp [leaf,List.mem_map]

theorem other_leaf_mem {d : Nat} (p q : Bool) (i : Fin d) (L : List (Fin d)) (h : p≠q) :
    leaf p i ∉ L.map (leaf q) := by simp [leaf,List.mem_map,Ne.symm h]

theorem map_leaf_disjoint {d : Nat} (p q : Bool) (h : p≠q) (L M : List (Fin d)) :
    ∀ a ∈ L.map (leaf p), ∀ b ∈ M.map (leaf q), a≠b := by
  intro a ha b hb he
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp ha
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
  exact h (show p=q ∧ i=j from by simpa [leaf] using he).1

def vertices (d : Nat) : List (V d) := [cen false,cen true] ++ shore false ++ shore true

theorem vertices_all {d : Nat} (v : V d) : v∈vertices d := by
  rcases v with p | ⟨p,i⟩ <;> cases p <;> simp [vertices,cen,shore,leaf,List.mem_finRange,List.mem_map]

theorem vertices_nd (d : Nat) : (vertices d).Nodup := by
  unfold vertices
  apply List.nodup_append.mpr
  refine ⟨?_,map_leaf_nd true (List.nodup_finRange d),?_⟩
  · apply List.nodup_append.mpr
    refine ⟨?_,map_leaf_nd false (List.nodup_finRange d),?_⟩
    · simp [cen]
    · intro a ha b hb
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at ha
      change b ∈ (List.finRange d).map (leaf false) at hb
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
      rcases ha with ha|ha <;> subst a <;> simp [cen,leaf]
  · intro a ha b hb
    rcases List.mem_append.mp ha with ha|ha
    · simp only [List.mem_cons,List.mem_nil_iff,or_false] at ha
      change b ∈ (List.finRange d).map (leaf true) at hb
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
      rcases ha with ha|ha <;> subst a <;> simp [cen,leaf]
    · exact map_leaf_disjoint false true (by decide) _ _ a ha b hb

def closed {d : Nat} : V d → List (V d)
  | .inl p => cen p :: shore p
  | .inr (p,i) => cen p :: ((own i).map (leaf p) ++ (cross p i).map (leaf (!p)))

def graph (d : Nat) : Model (V d) := ⟨vertices d,vertices_all,vertices_nd d,closed⟩

theorem center_center {d : Nat} (p q : Bool) : cen q ∈ closed (cen p : V d) ↔ q=p := by
  simp [closed,cen,shore,leaf,List.mem_map]

theorem center_leaf {d : Nat} (p q : Bool) (j : Fin d) : leaf q j ∈ closed (cen p) ↔ q=p := by
  simp [closed,cen,shore,leaf,List.mem_map,List.mem_finRange,eq_comm]

theorem leaf_center {d : Nat} (p q : Bool) (i : Fin d) : cen q ∈ closed (leaf p i) ↔ q=p := by
  simp [closed,cen,leaf,List.mem_map]

theorem leaf_same {d : Nat} (p : Bool) (i j : Fin d) : leaf p j ∈ closed (leaf p i) ↔ j∉holes i := by
  cases p <;> simp [closed,cen,leaf,List.mem_map,mem_own]

theorem leaf_cross {d : Nat} (p : Bool) (i j : Fin d) : leaf (!p) j ∈ closed (leaf p i) ↔ j∈cross p i := by
  cases p <;> simp [closed,cen,leaf,List.mem_map]

theorem graph_order (d : Nat) : (graph d).vertices.length=2*d+2 := by
  simp [graph,vertices,shore]; omega

theorem graph_self {d : Nat} (hd : 11≤d) (v : V d) : v∈(graph d).closed v := by
  rcases v with p|⟨p,i⟩
  · exact (center_center p p).mpr rfl
  · exact (leaf_same p i i).mpr (self_not_hole hd i)

theorem graph_symm {d : Nat} (u v : V d) : v∈(graph d).closed u ↔ u∈(graph d).closed v := by
  rcases u with p|⟨p,i⟩ <;> rcases v with q|⟨q,j⟩
  · exact (center_center p q).trans ((eq_comm).trans (center_center q p).symm)
  · exact (center_leaf p q j).trans ((eq_comm).trans (leaf_center q p j).symm)
  · exact (leaf_center p q i).trans ((eq_comm).trans (center_leaf q p i).symm)
  · cases p <;> cases q
    · exact (leaf_same false i j).trans ((not_congr (hole_symm i j)).trans (leaf_same false j i).symm)
    · exact (leaf_cross false i j).trans ((cross_symm false i j).trans (leaf_cross true j i).symm)
    · exact (leaf_cross true i j).trans ((cross_symm true i j).trans (leaf_cross false j i).symm)
    · exact (leaf_same true i j).trans ((not_congr (hole_symm i j)).trans (leaf_same true j i).symm)

theorem graph_nd {d : Nat} (hd : 11≤d) (v : V d) : ((graph d).closed v).Nodup := by
  rcases v with p|⟨p,i⟩
  · change (cen p :: shore p : List (V d)).Nodup
    refine List.nodup_cons.mpr ⟨?_,map_leaf_nd p (List.nodup_finRange d)⟩
    simp [cen,shore,leaf,List.mem_map]
  · change (cen p :: ((own i).map (leaf p) ++ (cross p i).map (leaf (!p)))).Nodup
    refine List.nodup_cons.mpr ⟨?_,List.nodup_append.mpr ⟨map_leaf_nd p (filter_nd (List.nodup_finRange d) _),map_leaf_nd (!p) (cross_nd hd p i),?_⟩⟩
    · simp [cen,leaf,List.mem_map]
    · apply map_leaf_disjoint p (!p) (by cases p <;> decide)

theorem graph_reg {d : Nat} (hd : 11≤d) (v : V d) : ((graph d).closed v).length=d+1 := by
  rcases v with p|⟨p,i⟩
  · simp [graph,closed,shore]
  · simp [graph,closed,own_len hd,cross_len]; omega

-- Two consecutive points contribute at most one to the intersection with holes.
theorem pair_inter {d : Nat} (hd : 11≤d) (i a : Fin d) :
    ([a,shift a 1].filter (fun j => (holes i).contains j)).length≤1 := by
  by_cases ha : a∈holes i
  · have hb := holes_nonconsecutive hd i a ha
    simp [ha,hb]
  · by_cases hb : shift a 1∈holes i <;> simp [ha,hb]

theorem cross_inter {d : Nat} (hd : 11≤d) (p : Bool) (i j : Fin d) :
    ((cross p j).filter (fun x => (holes i).contains x)).length≤2 := by
  cases p
  · have h1 := pair_inter hd i (shift j (-2))
    have h2 := pair_inter hd i j
    rw [shift_comp,show (-2:Int)+1 = -1 by decide] at h1
    have he : cross false j = [shift j (-2),shift j (-1)] ++ [j,shift j 1] := rfl
    rw [he,List.filter_append,List.length_append]
    omega
  · have h1 := pair_inter hd i (shift j (-1))
    have h2 := pair_inter hd i (shift j 1)
    rw [shift_comp,show (-1:Int)+1=0 by decide,shift_zero] at h1
    rw [shift_comp,show (1:Int)+1 = 2 by decide] at h2
    have he : cross true j = [shift j (-1),j] ++ [shift j 1,shift j 2] := rfl
    rw [he,List.filter_append,List.length_append]
    omega

def bad {d : Nat} (p : Bool) (i j : Fin d) : List (Fin d) :=
  (holes i).filter (fun x => !(cross p j).contains x)

theorem bad_len {d : Nat} (hd : 11≤d) (p : Bool) (i j : Fin d) : 2≤(bad p i j).length := by
  let L := (holes i).filter (fun x => (cross p j).contains x)
  let M := (cross p j).filter (fun x => (holes i).contains x)
  have sub : L ⊆ M := by intro v hv; simp [L,M] at hv ⊢; exact ⟨hv.2,hv.1⟩
  have nd : L.Nodup := filter_nd (holes_nd hd i) _
  have h1 := nd.length_le_of_subset sub
  have h2 : M.length≤2 := cross_inter hd p i j
  have h3 := filter_partition (fun x => (cross p j).contains x) (holes i)
  change L.length+(bad p i j).length=4 at h3
  omega


-- A cover by two closed neighborhoods and two extra vertices.
def PairCover {d : Nat} (a b c e : V d) : Prop :=
  ∀ v, v∈[c,e] ∨ v∈closed a ∨ v∈closed b

theorem pair_cover_of {d : Nat} (a b c e : V d)
    (h : ∀ v, v∈[c,e] ∨ ∃ u∈[a,b], v∈(graph d).closed u) : PairCover a b c e := by
  intro v
  rcases h v with hv|⟨u,hu,hv⟩
  · exact Or.inl hv
  · simp at hu
    rcases hu with hu|hu <;> subst u
    · exact Or.inr (Or.inl hv)
    · exact Or.inr (Or.inr hv)

theorem cover_swap {d : Nat} {a b c e : V d} (h : PairCover a b c e) : PairCover b a c e := by
  intro v; rcases h v with hv|hv|hv
  · exact Or.inl hv
  · exact Or.inr (Or.inr hv)
  · exact Or.inr (Or.inl hv)

theorem shore_nd {d : Nat} (p : Bool) : (shore (d:=d) p).Nodup :=
  map_leaf_nd p (List.nodup_finRange d)

theorem shore_len {d : Nat} (p : Bool) : (shore (d:=d) p).length=d := by simp [shore]

theorem same_centers_impossible {d : Nat} (hd : 11≤d) (p : Bool) (c e : V d) :
    ¬ PairCover (cen p) (cen p) c e := by
  intro h
  have sub : shore (!p) ⊆ [c,e] := by
    intro v hv
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hv
    have hn : leaf (!p) j ∉ closed (cen p) := by
      rw [center_leaf]; cases p <;> decide
    rcases h (leaf (!p) j) with hv|hv|hv
    · exact hv
    · exact (hn hv).elim
    · exact (hn hv).elim
  have cap := (shore_nd (!p)).length_le_of_subset sub
  simp [shore_len] at cap
  omega

theorem same_leaf_cover_impossible {d : Nat} (hd : 11≤d) (p : Bool) (i j : Fin d) (c e : V d) :
    ¬ PairCover (leaf p i) (leaf p j) c e := by
  intro h
  have sub : shore (!p) ⊆ [c,e] ++ (cross p i).map (leaf (!p)) ++ (cross p j).map (leaf (!p)) := by
    intro v hv
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp hv
    rcases h (leaf (!p) k) with hv|hv|hv
    · exact List.mem_append_left _ (List.mem_append_left _ hv)
    · exact List.mem_append_left _ (List.mem_append_right _ ((map_leaf_mem _ _ _).mpr ((leaf_cross p i k).mp hv)))
    · exact List.mem_append_right _ ((map_leaf_mem _ _ _).mpr ((leaf_cross p j k).mp hv))
  have cap := (shore_nd (!p)).length_le_of_subset sub
  simp [shore_len,cross_len] at cap
  omega

theorem center_leaf_cover_impossible {d : Nat} (hd : 11≤d) (p q : Bool) (i : Fin d) (c e : V d) :
    ¬ PairCover (cen p) (leaf q i) c e := by
  intro h
  by_cases hp : p=q
  · subst q
    have sub : shore (!p) ⊆ [c,e] ++ (cross p i).map (leaf (!p)) := by
      intro v hv
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hv
      have hn : leaf (!p) j ∉ closed (cen p) := by
        rw [center_leaf]; cases p <;> decide
      rcases h (leaf (!p) j) with hv|hv|hv
      · exact List.mem_append_left _ hv
      · exact (hn hv).elim
      · exact List.mem_append_right _ ((map_leaf_mem _ _ _).mpr ((leaf_cross p i j).mp hv))
    have cap := (shore_nd (!p)).length_le_of_subset sub
    simp [shore_len,cross_len] at cap
    omega
  · have sub : (holes i).map (leaf q) ⊆ [c,e] := by
      intro v hv
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hv
      rcases h (leaf q j) with hv|hv|hv
      · exact hv
      · exact (hp ((center_leaf p q j).mp hv).symm).elim
      · exact ((leaf_same q i j).mp hv hj).elim
    have cap := (map_leaf_nd q (holes_nd hd i)).length_le_of_subset sub
    simp [holes_len] at cap

theorem opposite_leaf_cover_impossible {d : Nat} (hd : 11≤d) (p : Bool) (i j : Fin d) (c e : V d) :
    ¬ PairCover (leaf p i) (leaf (!p) j) c e := by
  intro h
  have hsub : (bad (!p) i j).map (leaf p) ⊆ [c,e] := by
    intro v hv
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hv
    have hk' : k∈holes i ∧ k∉cross (!p) j := by simpa [bad] using hk
    rcases h (leaf p k) with hv|hv|hv
    · exact hv
    · exact ((leaf_same p i k).mp hv hk'.1).elim
    · have he : leaf p k ∈ closed (leaf (!p) j) ↔ k∈cross (!p) j := by
        cases p <;> exact leaf_cross _ _ _
      exact (hk'.2 (he.mp hv)).elim
  have hsub' : (bad p j i).map (leaf (!p)) ⊆ [c,e] := by
    intro v hv
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hv
    have hk' : k∈holes j ∧ k∉cross p i := by simpa [bad] using hk
    rcases h (leaf (!p) k) with hv|hv|hv
    · exact hv
    · exact (hk'.2 ((leaf_cross p i k).mp hv)).elim
    · exact ((leaf_same (!p) j k).mp hv hk'.1).elim
  have nd : ((bad (!p) i j).map (leaf p) ++ (bad p j i).map (leaf (!p))).Nodup :=
    List.nodup_append.mpr ⟨map_leaf_nd p (filter_nd (holes_nd hd i) _),
      map_leaf_nd (!p) (filter_nd (holes_nd hd j) _),map_leaf_disjoint p (!p) (by cases p <;> decide) _ _⟩
  have sub : ((bad (!p) i j).map (leaf p) ++ (bad p j i).map (leaf (!p))) ⊆ [c,e] := by
    intro v hv
    rcases List.mem_append.mp hv with hv|hv
    · exact hsub hv
    · exact hsub' hv
  have cap := nd.length_le_of_subset sub
  simp only [List.length_append,List.length_map,List.length_cons,List.length_nil] at cap
  have a := bad_len hd (!p) i j
  have b := bad_len hd p j i
  omega

theorem cover_centers {d : Nat} (hd : 11≤d) (a b c e : V d) (h : PairCover a b c e) :
    (a=cen false ∧ b=cen true) ∨ (a=cen true ∧ b=cen false) := by
  rcases a with p|⟨p,i⟩ <;> rcases b with q|⟨q,j⟩
  · cases p <;> cases q
    · exact (same_centers_impossible hd false c e h).elim
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,rfl⟩
    · exact (same_centers_impossible hd true c e h).elim
  · exact (center_leaf_cover_impossible hd p q j c e h).elim
  · exact (center_leaf_cover_impossible hd q p i c e (cover_swap h)).elim
  · cases p <;> cases q
    · exact (same_leaf_cover_impossible hd false i j c e h).elim
    · exact (opposite_leaf_cover_impossible hd false i j c e h).elim
    · exact (opposite_leaf_cover_impossible hd true i j c e h).elim
    · exact (same_leaf_cover_impossible hd true i j c e h).elim

theorem graph_noquad {d : Nat} (hd : 11≤d) (a b c e : V d) : ¬ Rainbow (graph d) [a,b] [c,e] := by
  intro h
  have h1 := cover_centers hd a b c e (pair_cover_of a b c e h.2.1)
  have h2 := cover_centers hd c e a b (pair_cover_of c e a b h.2.2)
  rcases h1 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> rcases h2 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  all_goals exact h.1 (cen false) (by simp) (by simp)


-- A five-vertex rainbow certificate, uniformly in the degree.
theorem even_holes_disjoint {d : Nat} (hd : 11≤d) (z i : Fin d) :
    i∈holes z → i∉holes (shift z 3) := by
  intro h1 h2
  simp only [holes,List.mem_cons,List.mem_nil_iff,or_false] at h1 h2
  simp only [shift_comp] at h2
  rcases h1 with h1|h1|h1|h1 <;> rcases h2 with h2|h2|h2|h2
  all_goals have he := (small_shift_inj z _ _ (by omega) (by omega)).mp (h1.symm.trans h2)
  all_goals omega

theorem odd_holes_covered {d : Nat} (z i : Fin d) :
    i∈holes (shift z 1) → i∈cross false z ∨ i∈cross false (shift z 3) := by
  intro h
  simp only [holes,List.mem_cons,List.mem_nil_iff,or_false,shift_comp] at h
  simp only [cross,Bool.false_eq_true,ite_false,List.mem_cons,List.mem_nil_iff,or_false,shift_comp]
  rcases h with h|h|h|h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr (Or.inr (Or.inl (h.trans (shift_zero z)))))
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))

theorem graph_dom (d : Nat) : Dom (graph d) [cen false,cen true] := by
  intro v
  rcases v with p|⟨p,i⟩
  · refine ⟨cen p,?_,(center_center p p).mpr rfl⟩
    cases p <;> simp
  · refine ⟨cen p,?_,(center_leaf p p i).mpr rfl⟩
    cases p <;> simp

theorem graph_rainbow {d : Nat} (hd : 11≤d) (z : Fin d) :
    Rainbow (graph d) [cen false,cen true] [leaf false z,leaf false (shift z 3),leaf true (shift z 1)] := by
  refine ⟨?_,?_,?_⟩
  · intro v hv
    simp at hv
    rcases hv with rfl|rfl <;> simp [cen,leaf]
  · intro v; exact Or.inr (graph_dom d v)
  · intro v
    rcases v with p|⟨p,i⟩
    · exact Or.inl (by cases p <;> simp [cen])
    · apply Or.inr
      cases p
      · by_cases hi : i∈holes z
        · exact ⟨leaf false (shift z 3),by simp,(leaf_same false (shift z 3) i).mpr (even_holes_disjoint hd z i hi)⟩
        · exact ⟨leaf false z,by simp,(leaf_same false z i).mpr hi⟩
      · by_cases hi : i∈holes (shift z 1)
        · rcases odd_holes_covered z i hi with hi|hi
          · exact ⟨leaf false z,by simp,(leaf_cross false z i).mpr hi⟩
          · exact ⟨leaf false (shift z 3),by simp,(leaf_cross false (shift z 3) i).mpr hi⟩
        · exact ⟨leaf true (shift z 1),by simp,(leaf_same true (shift z 1) i).mpr hi⟩

def rootPath {d : Nat} (z : Fin d) : V d → List (V d)
  | .inl false => [cen false]
  | .inl true => [cen false,leaf false z,leaf true z,cen true]
  | .inr (false,i) => [cen false,leaf false i]
  | .inr (true,i) => [cen false,leaf false z,leaf true z,cen true,leaf true i]

theorem graph_conn {d : Nat} (z : Fin d) : rootPaths (graph d) (cen false) (rootPath z) := by
  intro v
  rcases v with p|⟨p,i⟩ <;> cases p
  all_goals simp [rootPath,walk,graph,closed,cen,leaf,shore,List.mem_map,List.mem_finRange,cross]

theorem exactLarge {d : Nat} (hd : 11≤d) : Exact (graph d) d := by
  let z : Fin d := ⟨0,by omega⟩
  exact exact_of_data (graph d) d (by omega) (graph_order d) (graph_self hd) (graph_symm)
    (graph_nd hd) (graph_reg hd) ⟨cen false,rootPath z,graph_conn z⟩
    (cen false) (cen true) (by simp [cen]) (graph_dom d)
    [cen false,cen true] [leaf false z,leaf false (shift z 3),leaf true (shift z 1)] rfl
    (graph_rainbow hd z) (graph_noquad hd)

#print axioms graph_self
#print axioms graph_symm
#print axioms graph_nd
#print axioms graph_reg
#print axioms bad_len
#print axioms cover_centers
#print axioms graph_noquad
#print axioms graph_rainbow
#print axioms graph_conn
#print axioms exactLarge

-- Combined theorem over every integer degree, including the actual finite graph model.
theorem all_degrees (d : Nat) (hd : 4≤d) :
    ∃ (W : Type) (dec : DecidableEq W) (G : @Model W dec), @Exact W dec G d := by
  have h : d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 ∨ d=9 ∨ d=10 ∨ 11≤d := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|h
  · exact ⟨_,_,_,exact4⟩
  · exact ⟨_,_,_,exact5⟩
  · exact ⟨_,_,_,exact6⟩
  · exact ⟨_,_,_,exact7⟩
  · exact ⟨_,_,_,exact8⟩
  · exact ⟨_,_,_,exact9⟩
  · exact ⟨_,_,_,exact10⟩
  · exact ⟨_,_,_,exactLarge h⟩

#print axioms all_degrees
end RainbowLarge54
