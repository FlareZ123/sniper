import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace BinaryVector69

abbrev V := BitVec 6

def dot (a b : V) : Bool :=
  (a.getLsbD 0 && b.getLsbD 0) ^^ (a.getLsbD 1 && b.getLsbD 1) ^^
  (a.getLsbD 2 && b.getLsbD 2) ^^ (a.getLsbD 3 && b.getLsbD 3) ^^
  (a.getLsbD 4 && b.getLsbD 4) ^^ (a.getLsbD 5 && b.getLsbD 5)

theorem dot_zero (x : V) : dot x 0 = false := by simp [dot]

theorem dot_comm (x y : V) : dot x y = dot y x := by simp [dot, Bool.and_comm]

theorem dot_xor (a x y : V) : dot a (x ^^^ y) = (dot a x ^^ dot a y) := by
  simp [dot, Bool.and_xor_distrib_left, Bool.xor_left_comm]

theorem xor_invol (x u : V) : (x ^^^ u) ^^^ u = x := by simp [BitVec.xor_assoc]
theorem xor_ne_zero (x y : V) (h : x ≠ y) : x ^^^ y ≠ 0 := by
  intro he
  exact h (BitVec.xor_eq_zero_iff.mp he)
theorem xor_ne_left (x y : V) (h : y ≠ 0) : x ^^^ y ≠ x := by
  intro he
  exact h ((BitVec.xor_right_inj x).mp (he.trans (BitVec.xor_zero (x:=x)).symm))
theorem xor_ne_right (x y : V) (h : x ≠ 0) : x ^^^ y ≠ y := by
  intro he
  exact h ((BitVec.xor_left_inj y).mp (he.trans (BitVec.zero_xor (x:=y)).symm))

def allV : List V := (List.finRange 64).map BitVec.ofFin

theorem allV_nodup : allV.Nodup := by decide

theorem mem_allV (x : V) : x ∈ allV := by
  unfold allV
  apply List.mem_map.mpr
  exact ⟨x.toFin,List.mem_finRange _,by cases x; rfl⟩

theorem allV_length : allV.length = 64 := by decide

/-- Annihilator including the zero vector, for an arbitrary list of constraints. -/
def orth (s : List V) (v : V) : Bool := s.all (fun a => !dot a v)

def ann (s : List V) : List V := allV.filter (orth s)

def annNZ (s : List V) : List V := (ann s).filter (fun x => x != 0)

theorem mem_ann (s : List V) (v : V) : v ∈ ann s ↔ ∀ a ∈ s, dot a v = false := by
  unfold ann orth
  rw [List.mem_filter]
  simp [mem_allV, List.all_eq_true]

theorem ann_nodup (s : List V) : (ann s).Nodup := List.Nodup.sublist List.filter_sublist allV_nodup

theorem annNZ_nodup (s : List V) : (annNZ s).Nodup := List.Nodup.sublist List.filter_sublist (ann_nodup s)

theorem mem_annNZ (s : List V) (v : V) : v ∈ annNZ s ↔ v ≠ 0 ∧ ∀ a ∈ s, dot a v = false := by
  unfold annNZ
  rw [List.mem_filter, mem_ann]
  simp only [bne_iff_ne, ne_eq]
  constructor <;> intro h <;> exact ⟨h.2,h.1⟩

theorem zero_mem_ann (s : List V) : 0 ∈ ann s := (mem_ann s 0).mpr (by intro a _; exact dot_zero a)

theorem ann_xor (s : List V) (u v : V) (hu : u ∈ ann s) (hv : v ∈ ann s) : u ^^^ v ∈ ann s := by
  apply (mem_ann s _).mpr
  intro a ha
  rw [dot_xor, (mem_ann s u).mp hu a ha, (mem_ann s v).mp hv a ha]
  rfl

theorem count_partition {α : Type} (p : α → Bool) (l : List α) :
  (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases h:p a <;> simp [h] <;> omega

theorem nodup_map_inj {α β : Type} (l : List α) (f : α → β) (hn : l.Nodup)
    (hi : ∀ a b, f a = f b → a = b) : (l.map f).Nodup := by
  change List.Pairwise (fun a b => a ≠ b) (l.map f)
  rw [List.pairwise_map]
  exact hn.imp (fun h he => h (hi _ _ he))

theorem ann_step (a : V) (s : List V) : (ann s).length ≤ 2*(ann (a::s)).length := by
  let yes := (ann s).filter (dot a)
  let no := (ann s).filter (fun x => !dot a x)
  have he : no = ann (a::s) := by
    unfold no ann orth
    rw [List.filter_filter]
    simp only [List.all_cons]
  have hpart : yes.length + no.length = (ann s).length := count_partition (dot a) (ann s)
  by_cases hn : yes = []
  · rw [hn] at hpart
    simp at hpart
    rw [← he]
    omega
  · obtain ⟨u,hu⟩ : ∃ u, u ∈ yes := by
      cases h:yes with
      | nil => exact False.elim (hn h)
      | cons u us => exact ⟨u,by simp⟩
    have hum := List.mem_filter.mp hu
    let shifted := yes.map (fun x => x ^^^ u)
    have hnd : shifted.Nodup := by
      apply nodup_map_inj
      · exact List.Nodup.sublist List.filter_sublist (ann_nodup s)
      · intro x y h
        have hh := congrArg (fun z : V => z ^^^ u) h
        simpa [xor_invol] using hh
    have hsub : shifted ⊆ no := by
      intro x hx
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hx
      have hvm := List.mem_filter.mp hv
      apply List.mem_filter.mpr
      refine ⟨ann_xor s v u hvm.1 hum.1,?_⟩
      rw [dot_xor,hvm.2,hum.2]
      rfl
    have hle := hnd.length_le_of_subset hsub
    change (yes.map (fun x => x ^^^ u)).length ≤ no.length at hle
    rw [List.length_map] at hle
    rw [← he]
    omega

theorem ann_power (s : List V) : 64 ≤ 2^s.length * (ann s).length := by
  induction s with
  | nil => decide
  | cons a s ih =>
    have hs := ann_step a s
    have hm := Nat.mul_le_mul_left (2^s.length) hs
    simp only [List.length_cons,Nat.pow_succ,Nat.mul_assoc]
    exact Nat.le_trans ih hm

theorem annNZ_count (s : List V) : (annNZ s).length + 1 = (ann s).length := by
  let l := (ann s).filter (fun x => x == 0)
  have hnd : l.Nodup := List.Nodup.sublist List.filter_sublist (ann_nodup s)
  have hz : (0 : V) ∈ l := List.mem_filter.mpr ⟨zero_mem_ann s, by decide⟩
  have hsub : l ⊆ [0] := by
    intro x hx
    have hx0 := (List.mem_filter.mp hx).2
    simpa using hx0
  have hle : l.length ≤ 1 := hnd.length_le_of_subset hsub
  have hge : 0 < l.length := List.length_pos_of_mem hz
  have h := count_partition (fun x : V => x == 0) (ann s)
  change l.length + (annNZ s).length = (ann s).length at h
  omega

theorem annNZ_bound (s : List V) (k : Nat) (hk : s.length ≤ k) : 64 ≤ 2^k * ((annNZ s).length+1) := by
  have h := ann_power s
  rw [← annNZ_count] at h
  exact Nat.le_trans h (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide : 0<2) hk))

theorem annNZ_le3 (s : List V) (h : s.length ≤ 3) : 7 ≤ (annNZ s).length := by
  have hh := annNZ_bound s 3 h
  omega

theorem annNZ_le4 (s : List V) (h : s.length ≤ 4) : 3 ≤ (annNZ s).length := by
  have hh := annNZ_bound s 4 h
  omega

theorem annNZ_le2 (s : List V) (h : s.length ≤ 2) : 15 ≤ (annNZ s).length := by
  have hh := annNZ_bound s 2 h
  omega

theorem annNZ_le1 (s : List V) (h : s.length ≤ 1) : 31 ≤ (annNZ s).length := by
  have hh := annNZ_bound s 1 h
  omega

theorem annNZ_nil : (annNZ []).length = 63 := by decide

/-- If the list of constraints contains two distinct nonzero vectors and their sum,
    one may remove the third constraint without changing the annihilator. -/
theorem erase_dependent_ann (s : List V) (u v : V)
    (hu : u ∈ s) (hv : v ∈ s) (_hw : u ^^^ v ∈ s)
    (hu0 : u ≠ 0) (hv0 : v ≠ 0) :
    ∀ x : V, x ∈ annNZ (s.erase (u ^^^ v)) ↔ x ∈ annNZ s := by
  intro x
  rw [mem_annNZ,mem_annNZ]
  constructor
  · intro ⟨hx0,hx⟩
    refine ⟨hx0,?_⟩
    have he_u : u ∈ s.erase (u ^^^ v) := (List.mem_erase_of_ne (Ne.symm (xor_ne_left u v hv0))).mpr hu
    have he_v : v ∈ s.erase (u ^^^ v) := (List.mem_erase_of_ne (Ne.symm (xor_ne_right u v hu0))).mpr hv
    intro a ha
    by_cases h : a = u ^^^ v
    · subst a
      rw [dot_comm, dot_xor, dot_comm x u, dot_comm x v, hx u he_u, hx v he_v]
      rfl
    · exact hx a ((List.mem_erase_of_ne h).mpr ha)
  · intro ⟨hx0,hx⟩
    exact ⟨hx0,fun a ha => hx a (List.erase_subset ha)⟩

/-- An annihilator containing at least two nonzero elements contains a dependent triple. -/
theorem annNZ_triple (s : List V) (h : 2 ≤ (annNZ s).length) :
    ∃ u v : V, u ∈ annNZ s ∧ v ∈ annNZ s ∧ u ^^^ v ∈ annNZ s ∧ u ≠ 0 ∧ v ≠ 0 := by
  cases hlist:annNZ s with
  | nil => simp [hlist] at h
  | cons u t =>
    cases ht:t with
    | nil => simp [hlist,ht] at h
    | cons v ts =>
      have hu : u ∈ annNZ s := by rw [hlist,ht]; simp
      have hv : v ∈ annNZ s := by rw [hlist,ht]; simp
      have hnd := annNZ_nodup s
      rw [hlist,ht,List.nodup_cons] at hnd
      have huv : u ≠ v := by intro e; exact hnd.1 (by simp [e])
      have hu0 := ((mem_annNZ s u).mp hu).1
      have hv0 := ((mem_annNZ s v).mp hv).1
      have hw : u ^^^ v ∈ annNZ s := by
        apply (mem_annNZ s _).mpr
        refine ⟨xor_ne_zero u v huv,?_⟩
        intro a ha
        rw [dot_xor, ((mem_annNZ s u).mp hu).2 a ha, ((mem_annNZ s v).mp hv).2 a ha]
        rfl
      rw [hlist,ht] at hu hv hw
      exact ⟨u,v,hu,hv,hw,hu0,hv0⟩

theorem small_ann_ten (s t : List V) (hs : s.length ≤ 3) (hsub : annNZ s ⊆ t) :
    10 ≤ s.length+t.length := by
  have hle := (annNZ_nodup s).length_le_of_subset hsub
  by_cases hh : s.length ≤ 2
  · have := annNZ_le2 s hh
    omega
  · have := annNZ_le3 s hs
    omega

theorem four_five_impossible (s t : List V) (hs : s.length ≤ 4) (ht : t.length ≤ 5)
    (h1 : annNZ s ⊆ t) (h2 : annNZ t ⊆ s) : False := by
  have h3 := annNZ_le4 s hs
  obtain ⟨u,v,hu,hv,hw,hu0,hv0⟩ := annNZ_triple s (by omega)
  have hmem := h1 hw
  have hlen : (t.erase (u ^^^ v)).length ≤ 4 := by
    rw [List.length_erase_of_mem hmem]
    omega
  have h3' := annNZ_le4 (t.erase (u ^^^ v)) hlen
  obtain ⟨a,b,ha,hb,hc,ha0,hb0⟩ := annNZ_triple (t.erase (u ^^^ v)) (by omega)
  have he := erase_dependent_ann t u v (h1 hu) (h1 hv) hmem hu0 hv0
  have hsa := h2 ((he a).mp ha)
  have hsb := h2 ((he b).mp hb)
  have hsc := h2 ((he (a ^^^ b)).mp hc)
  have hlen' : (s.erase (a ^^^ b)).length ≤ 3 := by
    rw [List.length_erase_of_mem hsc]
    omega
  have h7 := annNZ_le3 (s.erase (a ^^^ b)) hlen'
  have hsub : annNZ (s.erase (a ^^^ b)) ⊆ t := by
    intro x hx
    exact h1 ((erase_dependent_ann s a b hsa hsb hsc ha0 hb0 x).mp hx)
  have hle := (annNZ_nodup _).length_le_of_subset hsub
  omega

/-- Opposite nonzero annihilators contained in the selected vectors force ten selections.
    No independence or no-duplicate assumption on the selection lists is needed. -/
theorem mutual_ann_ten (s t : List V) (h1 : annNZ s ⊆ t) (h2 : annNZ t ⊆ s) : 10 ≤ s.length+t.length := by
  by_cases hn : 10 ≤ s.length+t.length
  · exact hn
  · exfalso
    by_cases hs : s.length ≤ 3
    · have := small_ann_ten s t hs h1
      omega
    by_cases ht : t.length ≤ 3
    · have := small_ann_ten t s ht h2
      omega
    by_cases hs4 : s.length ≤ 4
    · exact four_five_impossible s t hs4 (by omega) h1 h2
    · exact four_five_impossible t s (by omega) (by omega) h2 h1

#print axioms dot_xor
#print axioms ann_power
#print axioms annNZ_bound
#print axioms erase_dependent_ann
#print axioms mutual_ann_ten
end BinaryVector69
