import Std
import BinaryVector69
import RainbowCounts69

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace RainbowSmall69
open BinaryVector69
abbrev Shore := Fin 72
abbrev Colors := Shore → Fin 4

def allS : List Shore := List.finRange 72

def vec (i : Shore) : V := BitVec.ofNat 6 (if i.val < 63 then i.val+1 else 1)
def qblock (v : V) : Bool :=
  (v.getLsbD 0 && v.getLsbD 1) ^^ (v.getLsbD 2 && v.getLsbD 3) ^^ v.getLsbD 4

def block (i : Shore) : Bool := if i.val < 63 then qblock (vec i) else decide (66 ≤ i.val)
def ctrBlock (i : Shore) : Bool := decide (70 ≤ i.val)

/-- Five removed matching edges for each nonzero five-bit tail. -/
def remRows : Array (List Nat) := #[
  [20, 26, 14, 4, 16],
  [9, 20, 29, 8, 1],
  [24, 12, 20, 7, 31],
  [18, 9, 27, 16, 2],
  [16, 8, 24, 5, 21],
  [17, 24, 9, 15, 30],
  [11, 21, 30, 29, 22],
  [4, 18, 22, 1, 5],
  [13, 6, 11, 9, 4],
  [1, 16, 17, 10, 11],
  [19, 25, 10, 26, 9],
  [3, 17, 18, 31, 28],
  [5, 2, 7, 11, 14],
  [23, 11, 28, 27, 12],
  [31, 15, 16, 25, 6],
  [8, 4, 12, 2, 10],
  [21, 10, 31, 14, 27],
  [26, 13, 23, 18, 8],
  [12, 22, 26, 3, 15],
  [2, 1, 3, 21, 23],
  [15, 7, 8, 28, 19],
  [6, 19, 21, 20, 18],
  [25, 28, 5, 13, 20],
  [7, 3, 4, 30, 25],
  [28, 30, 2, 6, 26],
  [10, 5, 15, 23, 29],
  [22, 27, 13, 17, 7],
  [14, 23, 25, 22, 24],
  [29, 14, 19, 12, 17],
  [30, 31, 1, 19, 13],
  [27, 29, 6, 24, 3]]

def removed (i j : Shore) : Bool :=
  if (vec i).getLsbD 0 && (vec j).getLsbD 0 then
    if vec i == 1 && vec j == 1 then i != j
    else if vec i != 1 && vec j != 1 then
      (remRows[(vec i).toNat/2-1]!).contains ((vec j).toNat/2)
    else false
  else false

def coreEdge (i j : Shore) : Bool := dot (vec i) (vec j) && !removed i j

def edge (i j : Shore) : Bool :=
  if i.val < 68 then
    if j.val < 68 then coreEdge i j else block i == ctrBlock j
  else if j.val < 68 then ctrBlock i == block j else false

def orEdge (rev : Bool) (i j : Shore) : Bool := if rev then edge j i else edge i j

/-- The actual undirected graph on two copies of the 72-vertex shore. -/
abbrev Vertex := Bool × Shore

def adj (u v : Vertex) : Bool :=
  if u.1 == v.1 then false else if u.1 then edge v.2 u.2 else edge u.2 v.2

def neighbors (rev : Bool) (i : Shore) : List Shore := allS.filter (orEdge rev i)

theorem allS_nodup : allS.Nodup := List.nodup_finRange _
theorem mem_allS (i : Shore) : i ∈ allS := List.mem_finRange _
theorem allS_length : allS.length = 72 := List.length_finRange

theorem degree_rows : ∀ i : Shore, (neighbors false i).length = 34 := by decide
theorem degree_cols : ∀ i : Shore, (neighbors true i).length = 34 := by decide

theorem degree (rev : Bool) (i : Shore) : (neighbors rev i).length = 34 := by
  cases rev
  · exact degree_rows i
  · exact degree_cols i

theorem adj_symm (u v : Vertex) : adj u v = adj v u := by
  rcases u with ⟨b,i⟩
  rcases v with ⟨c,j⟩
  cases b <;> cases c <;> rfl

theorem adj_irrefl (u : Vertex) : adj u u = false := by cases u.1 <;> simp [adj, *]

theorem left_common : ∀ i : Shore, ∃ j : Shore, edge 0 j = true ∧ edge i j = true := by decide

theorem right_nonempty : ∀ j : Shore, ∃ i : Shore, edge i j = true := by decide

/-- Literal neighbor-color requirement for one direction. -/
def Covers (q : Nat) (rev : Bool) (source target : Shore → Fin (q+1)) : Prop :=
  ∀ i : Shore, target i = 0 → ∀ c : Fin q, ∃ j : Shore, orEdge rev j i = true ∧ source j = c.succ

def Valid (q : Nat) (l r : Shore → Fin (q+1)) : Prop :=
  Covers q false l r ∧ Covers q true r l

def twoWitness (i : Shore) : Fin 3 :=
  if i.val < 68 then 0 else if i.val%2=0 then 1 else 2

def colored {q : Nat} (f : Shore → Fin (q+1)) : List Shore := allS.filter (fun i => f i != 0)
def uncolored {q : Nat} (f : Shore → Fin (q+1)) : List Shore := allS.filter (fun i => f i == 0)

theorem twoWitness_valid : Valid 2 twoWitness twoWitness := by unfold Valid Covers; decide
theorem twoWitness_weight : (colored twoWitness).length + (colored twoWitness).length = 8 := by decide

def coreBase : List Shore := allS.filter (fun i => decide (i.val < 68))
def ctrBase : List Shore := allS.filter (fun i => !(decide (i.val < 68)))
def colList {q : Nat} (base : List Shore) (f : Shore → Fin (q+1)) (c : Fin q) : List Shore := base.filter (fun i => f i == c.succ)
def support (f : Colors) : List V := (coreBase.filter (fun i => f i != 0)).map vec
def coreCol (f : Colors) (c : Fin 3) : List V := (colList coreBase f c).map vec
def ctrCol (f : Colors) (c : Fin 3) : List Shore := colList ctrBase f c

theorem mem_coreBase (i : Shore) : i ∈ coreBase ↔ i.val < 68 := by simp [coreBase,mem_allS]
theorem mem_ctrBase (i : Shore) : i ∈ ctrBase ↔ 68 ≤ i.val := by simp [ctrBase,mem_allS]
theorem ctrBase_length : ctrBase.length = 4 := by decide

theorem mem_colList {q : Nat} (base : List Shore) (f : Shore → Fin (q+1)) (c : Fin q) (i : Shore) :
  i ∈ colList base f c ↔ i ∈ base ∧ f i = c.succ := by simp [colList]

theorem support_mem (f : Colors) (i : Shore) (hi : i.val < 68) (hf : f i ≠ 0) : vec i ∈ support f := by
  apply List.mem_map.mpr
  exact ⟨i,List.mem_filter.mpr ⟨(mem_coreBase i).mpr hi,by simpa using hf⟩,rfl⟩

theorem coreCol_mem (f : Colors) (c : Fin 3) (i : Shore) (hi : i.val < 68) (hf : f i = c.succ) :
    vec i ∈ coreCol f c := by
  apply List.mem_map.mpr
  exact ⟨i,(mem_colList _ _ _ _).mpr ⟨(mem_coreBase i).mpr hi,hf⟩,rfl⟩

theorem ctrCol_mem (f : Colors) (c : Fin 3) (i : Shore) (hi : 68 ≤ i.val) (hf : f i = c.succ) :
    i ∈ ctrCol f c := (mem_colList _ _ _ _).mpr ⟨(mem_ctrBase i).mpr hi,hf⟩

theorem fin4_cases : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide

theorem color_partition (base : List Shore) (f : Colors) :
    (colList base f 0).length+(colList base f 1).length+(colList base f 2).length =
    (base.filter (fun i => f i != 0)).length := by
  induction base with
  | nil => rfl
  | cons i base ih =>
    rcases fin4_cases (f i) with h | h | h | h <;>
      simp [colList,h] at ih ⊢ <;> omega

theorem core_ctr_partition (p : Shore → Bool) :
    (coreBase.filter p).length+(ctrBase.filter p).length = (allS.filter p).length := by
  have h := count_partition (fun i : Shore => decide (i.val < 68)) (allS.filter p)
  simpa [coreBase,ctrBase,List.filter_filter,Bool.and_comm] using h

theorem support_sum (f : Colors) :
    (coreCol f 0).length+(coreCol f 1).length+(coreCol f 2).length = (support f).length := by
  simp only [coreCol,support,List.length_map]
  exact color_partition coreBase f

theorem ctr_sum (f : Colors) :
    (ctrCol f 0).length+(ctrCol f 1).length+(ctrCol f 2).length =
    (ctrBase.filter (fun i => f i != 0)).length := color_partition ctrBase f

theorem ctr_sum_le (f : Colors) :
    (ctrCol f 0).length+(ctrCol f 1).length+(ctrCol f 2).length ≤ 4 := by
  rw [ctr_sum]
  exact Nat.le_trans (List.length_filter_le _ _) (by rw [ctrBase_length]; omega)

theorem colored_sum (f : Colors) :
    (support f).length + (ctrCol f 0).length+(ctrCol f 1).length+(ctrCol f 2).length = (colored f).length := by
  have h := core_ctr_partition (fun i => f i != 0)
  have h' := ctr_sum f
  simp only [support,List.length_map,colored] at *
  omega

theorem col_length_split (f : Colors) (c : Fin 3) :
    (coreCol f c).length+(ctrCol f c).length=(colList allS f c).length := by
  simp only [coreCol,ctrCol,List.length_map,colList]
  exact core_ctr_partition _

theorem uncolored_plus_colored {q : Nat} (f : Shore → Fin (q+1)) : (uncolored f).length+(colored f).length=72 := by
  have h := count_partition (fun i => f i == 0) allS
  change (uncolored f).length+(colored f).length = allS.length at h
  simpa [allS_length] using h

theorem uncolored_mem {q : Nat} (f : Shore → Fin (q+1)) (i : Shore) : i ∈ uncolored f ↔ f i = 0 := by simp [uncolored,mem_allS]

theorem single_equal {α : Type} (l : List α) (h : l.length ≤ 1) (u v : α) (hu : u ∈ l) (hv : v ∈ l) : u=v := by
  cases l with
  | nil => simp at hu
  | cons a t =>
    have ht : t = [] := by simpa using h
    subst t
    exact (List.eq_of_mem_singleton hu).trans (List.eq_of_mem_singleton hv).symm

theorem cover_two {q : Nat} (rev : Bool) (source target : Shore → Fin (q+1)) (hc : Covers q rev source target)
    (hw : (colored target).length ≤ 16) (c : Fin q) : 2 ≤ (colList allS source c).length := by
  by_cases h : 2 ≤ (colList allS source c).length
  · exact h
  · have hsmall : (colList allS source c).length ≤ 1 := by omega
    have hpart := uncolored_plus_colored target
    have hun : 56 ≤ (uncolored target).length := by omega
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (uncolored target) (by intro he; rw [he] at hun; simp at hun)
    obtain ⟨u,hu,huc⟩ := hc i ((uncolored_mem _ _).mp hi) c
    have hum : u ∈ colList allS source c := (mem_colList _ _ _ _).mpr ⟨mem_allS _,huc⟩
    have hsub : uncolored target ⊆ neighbors rev u := by
      intro v hv
      obtain ⟨u',hu',hu'c⟩ := hc v ((uncolored_mem _ _).mp hv) c
      have hm : u' ∈ colList allS source c := (mem_colList _ _ _ _).mpr ⟨mem_allS _,hu'c⟩
      have he := single_equal _ hsmall u' u hm hum
      subst u'
      exact List.mem_filter.mpr ⟨mem_allS _,hu'⟩
    have hnd : (uncolored target).Nodup := List.Nodup.sublist List.filter_sublist allS_nodup
    have hle := hnd.length_le_of_subset hsub
    rw [degree] at hle
    omega

theorem shore_six (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target)
    (hw : (colored target).length ≤ 16) : 6 ≤ (colored source).length := by
  have h0 := cover_two rev source target hc hw 0
  have h1 := cover_two rev source target hc hw 1
  have h2 := cover_two rev source target hc hw 2
  have hp := color_partition allS source
  change _ = (colored source).length at hp
  omega

-- Structural consequences of the actual graph definition.
theorem core_edge_dot (rev : Bool) (i j : Shore) (hi : i.val < 68) (hj : j.val < 68)
    (he : orEdge rev i j = true) : dot (vec i) (vec j) = true := by
  cases rev
  · simp [orEdge,edge,hi,hj,coreEdge] at he
    exact he.1
  · simp [orEdge,edge,hi,hj,coreEdge] at he
    rw [dot_comm]
    exact he.1

theorem ctr_edge_block (rev : Bool) (i j : Shore) (hi : 68 ≤ i.val) (hj : j.val < 68)
    (he : orEdge rev i j = true) : ctrBlock i = block j := by
  have hn : ¬ i.val < 68 := by omega
  cases rev
  · simpa [orEdge,edge,hn,hj] using he
  · have hh : block j = ctrBlock i := by simpa [orEdge,edge,hn,hj] using he
    exact hh.symm

theorem ctr_triple_impossible (i j k : Shore) (hi : 68 ≤ i.val) (hj : 68 ≤ j.val) (hk : 68 ≤ k.val)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (h1 : ctrBlock i = ctrBlock j) (h2 : ctrBlock i = ctrBlock k) : False := by
  have hne1 : i.val ≠ j.val := fun h => hij (Fin.eq_of_val_eq h)
  have hne2 : i.val ≠ k.val := fun h => hik (Fin.eq_of_val_eq h)
  have hne3 : j.val ≠ k.val := fun h => hjk (Fin.eq_of_val_eq h)
  have hil := i.isLt
  have hjl := j.isLt
  have hkl := k.isLt
  unfold ctrBlock at h1 h2
  by_cases h : 70 ≤ i.val
  · simp [h] at h1 h2
    omega
  · simp [h] at h1 h2
    omega

/-- The nonzero vector has an original residue representative (not a duplicate). -/
def orig (v : V) : Shore := ⟨v.toNat-1,by have h:=v.toFin.isLt; change v.toNat < 64 at h; omega⟩

theorem orig_lt (v : V) : (orig v).val < 63 := by
  have h := v.toFin.isLt
  change v.toNat < 64 at h
  unfold orig
  simp
  omega

theorem vec_orig (v : V) (hv : v ≠ 0) : vec (orig v) = v := by
  have hlt := orig_lt v
  have hvlt := v.toFin.isLt
  change v.toNat < 64 at hvlt
  have hn : v.toNat ≠ 0 := by
    intro h
    apply hv
    exact BitVec.eq_of_toNat_eq (by simp [h])
  apply BitVec.eq_of_toNat_eq
  unfold vec
  rw [ite_eq_left hlt]
  change (BitVec.ofNat 6 (v.toNat-1+1)).toNat = v.toNat
  rw [BitVec.toNat_ofNat, Nat.sub_add_cancel (by omega : 1 ≤ v.toNat)]
  exact Nat.mod_eq_of_lt hvlt

theorem block_orig (v : V) (hv : v ≠ 0) : block (orig v) = qblock v := by
  simp [block,orig_lt,vec_orig v hv]

/-- Three colors and two center neighbors force a colored core neighbor at every
    uncolored core vertex, so opposite annihilator lists are included in support. -/
theorem support_ann_subset (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target) :
    annNZ (support source) ⊆ support target := by
  intro v hv
  obtain ⟨hv0,horth⟩ := (mem_annNZ _ _).mp hv
  let j := orig v
  have hj : j.val < 68 := by have := orig_lt v; omega
  have hvj : vec j = v := vec_orig v hv0
  by_cases ht : target j = 0
  · exfalso
    have centers (c : Fin 3) (i : Shore) (hei : orEdge rev i j = true) (hfi : source i = c.succ) : 68 ≤ i.val := by
      by_cases hi : i.val < 68
      · have hm := support_mem source i hi (by rw [hfi]; exact Fin.succ_ne_zero c)
        have hno := horth (vec i) hm
        have hy := core_edge_dot rev i j hi hj hei
        rw [hvj,hno] at hy
        contradiction
      · omega
    obtain ⟨i0,he0,hc0⟩ := hc j ht 0
    obtain ⟨i1,he1,hc1⟩ := hc j ht 1
    obtain ⟨i2,he2,hc2⟩ := hc j ht 2
    have h0 := centers 0 i0 he0 hc0
    have h1 := centers 1 i1 he1 hc1
    have h2 := centers 2 i2 he2 hc2
    have h01 : i0 ≠ i1 := by intro he; rw [he,hc1] at hc0; contradiction
    have h02 : i0 ≠ i2 := by intro he; rw [he,hc2] at hc0; contradiction
    have h12 : i1 ≠ i2 := by intro he; rw [he,hc2] at hc1; contradiction
    exact ctr_triple_impossible i0 i1 i2 h0 h1 h2 h01 h02 h12
      ((ctr_edge_block rev i0 j h0 hj he0).trans (ctr_edge_block rev i1 j h1 hj he1).symm)
      ((ctr_edge_block rev i0 j h0 hj he0).trans (ctr_edge_block rev i2 j h2 hj he2).symm)
  · have hm := support_mem target j hj ht
    rwa [hvj] at hm

theorem core_support_ten (l r : Colors) (hv : Valid 3 l r) :
    10 ≤ (support l).length+(support r).length :=
  mutual_ann_ten _ _ (support_ann_subset false l r hv.1) (support_ann_subset true r l hv.2)

/-- If the centers of a given color miss the original vector's block, every
    nonzero annihilator vector must itself be colored in the target shore. -/
theorem ann_uncovered (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target)
    (c : Fin 3) (v : V) (hv : v ∈ annNZ (coreCol source c))
    (hmiss : ∀ i ∈ ctrCol source c, ctrBlock i ≠ qblock v) : v ∈ support target := by
  obtain ⟨hv0,horth⟩ := (mem_annNZ _ _).mp hv
  let j := orig v
  have hj : j.val < 68 := by have := orig_lt v; omega
  have hvj : vec j = v := vec_orig v hv0
  by_cases ht : target j = 0
  · exfalso
    obtain ⟨i,hei,hfi⟩ := hc j ht c
    by_cases hi : i.val < 68
    · have hno := horth (vec i) (coreCol_mem source c i hi hfi)
      have hy := core_edge_dot rev i j hi hj hei
      rw [hvj,hno] at hy
      contradiction
    · have hge : 68 ≤ i.val := by omega
      have he := ctr_edge_block rev i j hge hj hei
      change ctrBlock i = block (orig v) at he
      rw [block_orig v hv0] at he
      exact hmiss i (ctrCol_mem source c i hge hfi) he
  · have hm := support_mem target j hj ht
    rwa [hvj] at hm

theorem ann_no_center (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target)
    (c : Fin 3) (h0 : (ctrCol source c).length=0) :
    annNZ (coreCol source c) ⊆ support target := by
  intro v hv
  apply ann_uncovered rev source target hc c v hv
  intro i hi
  have := List.length_pos_of_mem hi
  omega

def blockAnn (s : List V) (b : Bool) : List V := (annNZ s).filter (fun v => qblock v == b)

theorem blockAnn_nodup (s : List V) (b : Bool) : (blockAnn s b).Nodup :=
  List.Nodup.sublist List.filter_sublist (annNZ_nodup s)

/-- Every hyperplane contains at least eleven original nonzero vectors in each
    block. This checks all 64 possible linear functionals, both block values. -/
theorem blockAnn_single : ∀ a : Fin 64, ∀ b : Bool, 11 ≤ (blockAnn [BitVec.ofFin a] b).length := by decide
theorem blockAnn_empty : ∀ b : Bool, 11 ≤ (blockAnn [] b).length := by decide

theorem blockAnn_le1 (s : List V) (b : Bool) (hs : s.length ≤ 1) : 11 ≤ (blockAnn s b).length := by
  cases s with
  | nil => exact blockAnn_empty b
  | cons a t =>
    have ht : t = [] := by simpa using hs
    subst t
    exact blockAnn_single a.toFin b

theorem ann_one_center (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target)
    (c : Fin 3) (h1 : (ctrCol source c).length=1) (ha : (coreCol source c).length ≤ 1) :
    11 ≤ (support target).length := by
  obtain ⟨u,hu⟩ := List.exists_mem_of_ne_nil (ctrCol source c) (by intro he; rw [he] at h1; simp at h1)
  let b := !ctrBlock u
  have h11 := blockAnn_le1 (coreCol source c) b ha
  have hsub : blockAnn (coreCol source c) b ⊆ support target := by
    intro v hv
    have hm := List.mem_filter.mp hv
    apply ann_uncovered rev source target hc c v hm.1
    intro i hi
    have he := single_equal _ (by omega : (ctrCol source c).length ≤ 1) i u hi hu
    subst i
    have hq : qblock v = b := by simpa using hm.2
    rw [hq]
    unfold b
    cases ctrBlock u <;> decide
  have hle := (blockAnn_nodup _ _).length_le_of_subset hsub
  omega

theorem category (rev : Bool) (source target : Colors) (hc : Covers 3 rev source target)
    (c : Fin 3) (hb : (support target).length ≤ 10) :
    RainbowCounts69.cat (coreCol source c).length (ctrCol source c).length (support target).length := by
  unfold RainbowCounts69.cat
  by_cases h0 : (ctrCol source c).length=0
  · left
    have hsub := ann_no_center rev source target hc c h0
    have hle := (annNZ_nodup _).length_le_of_subset hsub
    refine ⟨h0,?_,?_⟩
    · by_cases ha : (coreCol source c).length ≤ 2
      · have := annNZ_le2 (coreCol source c) ha
        omega
      · omega
    · intro he
      have := annNZ_le3 (coreCol source c) (by omega)
      omega
  · right
    by_cases h1 : (ctrCol source c).length=1
    · left
      refine ⟨h1,?_⟩
      by_cases ha : (coreCol source c).length ≤ 1
      · have := ann_one_center rev source target hc c h1 ha
        omega
      · omega
    · right
      omega

/-- Exact universal lower bound for the actual graph: not a certificate for
    just the arithmetic relaxation and not an enumeration of selected samples. -/
theorem three_weight_ge17 (l r : Colors) (hv : Valid 3 l r) :
    17 ≤ (colored l).length+(colored r).length := by
  by_cases h : 17 ≤ (colored l).length+(colored r).length
  · exact h
  · exfalso
    have h6l := shore_six false l r hv.1 (by omega)
    have h6r := shore_six true r l hv.2 (by omega)
    have hcl := colored_sum l
    have hcr := colored_sum r
    have hsl := support_sum l
    have hsr := support_sum r
    have h10 := core_support_ten l r hv
    have hl : (support l).length ≤ 10 := by omega
    have hr : (support r).length ≤ 10 := by omega
    have hl0 := category false l r hv.1 0 hr
    have hl1 := category false l r hv.1 1 hr
    have hl2 := category false l r hv.1 2 hr
    have hr0 := category true r l hv.2 0 hl
    have hr1 := category true r l hv.2 1 hl
    have hr2 := category true r l hv.2 2 hl
    rw [← hsr] at hl0 hl1 hl2
    rw [← hsl] at hr0 hr1 hr2
    exact RainbowCounts69.counts_impossible _ _ _ _ _ _ _ _ _ _ _ _
      (ctr_sum_le l) (ctr_sum_le r) (by omega) (by omega) hl0 hl1 hl2 hr0 hr1 hr2

theorem fin3_cases : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide

theorem color_partition2 (base : List Shore) (f : Shore → Fin 3) :
    (colList base f 0).length+(colList base f 1).length =
    (base.filter (fun i => f i != 0)).length := by
  induction base with
  | nil => rfl
  | cons i base ih =>
    rcases fin3_cases (f i) with h | h | h <;>
      simp [colList,h] at ih ⊢ <;> omega

theorem two_weight_ge8 (l r : Shore → Fin 3) (hv : Valid 2 l r) :
    8 ≤ (colored l).length+(colored r).length := by
  by_cases h : 8 ≤ (colored l).length+(colored r).length
  · exact h
  · have hl0 := cover_two false l r hv.1 (by omega) 0
    have hl1 := cover_two false l r hv.1 (by omega) 1
    have hr0 := cover_two true r l hv.2 (by omega) 0
    have hr1 := cover_two true r l hv.2 (by omega) 1
    have hp := color_partition2 allS l
    have hq := color_partition2 allS r
    change _ = (colored l).length at hp
    change _ = (colored r).length at hq
    omega

/-- Connectedness of the literal undirected graph. -/
inductive Reachable : Vertex → Vertex → Prop
  | refl (v : Vertex) : Reachable v v
  | tail {u v w : Vertex} : Reachable u v → adj v w = true → Reachable u w

theorem reachable_root (v : Vertex) : Reachable (false,0) v := by
  have left (i : Shore) : Reachable (false,0) (false,i) := by
    obtain ⟨j,h0,hi⟩ := left_common i
    have hreach : Reachable (false,0) (true,j) := Reachable.tail (Reachable.refl _) h0
    exact Reachable.tail hreach hi
  rcases v with ⟨b,i⟩
  cases b
  · exact left i
  · obtain ⟨j,hj⟩ := right_nonempty i
    exact Reachable.tail (left j) hj

/-- Single function on the actual graph, with the original singleton-color predicate. -/
def GraphValid (q : Nat) (f : Vertex → Fin (q+1)) : Prop :=
  ∀ v : Vertex, f v = 0 → ∀ c : Fin q, ∃ u : Vertex, adj v u = true ∧ f u = c.succ

def graphWeight {q : Nat} (f : Vertex → Fin (q+1)) : Nat :=
  (colored (fun i => f (false,i))).length+(colored (fun i => f (true,i))).length

theorem valid_equiv {q : Nat} (f : Vertex → Fin (q+1)) :
    GraphValid q f ↔ Valid q (fun i => f (false,i)) (fun i => f (true,i)) := by
  constructor
  · intro h
    constructor
    · intro i hi c
      obtain ⟨⟨b,j⟩,he,hc⟩ := h (true,i) hi c
      cases b
      · exact ⟨j,he,hc⟩
      · contradiction
    · intro i hi c
      obtain ⟨⟨b,j⟩,he,hc⟩ := h (false,i) hi c
      cases b
      · contradiction
      · exact ⟨j,he,hc⟩
  · intro h v hv c
    rcases v with ⟨b,i⟩
    cases b
    · obtain ⟨j,he,hc⟩ := h.2 i hv c
      exact ⟨(true,j),he,hc⟩
    · obtain ⟨j,he,hc⟩ := h.1 i hv c
      exact ⟨(false,j),he,hc⟩

theorem literal_graph_disproof :
    (∃ f : Vertex → Fin 3, GraphValid 2 f ∧ graphWeight f = 8) ∧
    (∀ f : Vertex → Fin 3, GraphValid 2 f → 8 ≤ graphWeight f) ∧
    (∀ f : Vertex → Fin 4, GraphValid 3 f → 16 < graphWeight f) := by
  refine ⟨⟨fun v => twoWitness v.2,?_ ,twoWitness_weight⟩,?_,?_⟩
  · exact (valid_equiv _).mpr twoWitness_valid
  · intro f hf
    exact two_weight_ge8 _ _ ((valid_equiv f).mp hf)
  · intro f hf
    exact three_weight_ge17 _ _ ((valid_equiv f).mp hf)

#print axioms two_weight_ge8
#print axioms reachable_root
#print axioms valid_equiv
#print axioms literal_graph_disproof

/-- A direct literal disproof of the source inequality r3 <= 2 r2. -/
theorem literal_disproof :
    (∃ l r : Shore → Fin 3, Valid 2 l r ∧ (colored l).length+(colored r).length ≤ 8) ∧
    (∀ l r : Colors, Valid 3 l r → 16 < (colored l).length+(colored r).length) := by
  constructor
  · exact ⟨twoWitness,twoWitness,twoWitness_valid,by rw [twoWitness_weight]; omega⟩
  · intro l r hv
    have := three_weight_ge17 l r hv
    omega

#print axioms core_support_ten
#print axioms blockAnn_single
#print axioms ann_one_center
#print axioms category
#print axioms three_weight_ge17
#print axioms literal_disproof
#print axioms degree_rows
#print axioms degree_cols
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms left_common
#print axioms right_nonempty
#print axioms twoWitness_valid
#print axioms twoWitness_weight
end RainbowSmall69
