import Std

namespace RowPerfect

def Admissible {R C : Type} (O : R → C → Prop) (r : R) (j : C) (s : R) (q : C) : Prop :=
  (r ≠ s → j ≠ q → ¬ (O r q ∧ O s j)) ∧
  ∀ k l, k ≠ r → k ≠ s → l ≠ j → l ≠ q →
    ¬ (O k l ∧ O k j ∧ O k q ∧ O r l ∧ O s l)

/-- Missing-block criterion, including the literal five-cell condition. -/
theorem block_admissible {R C : Type} (O : R → C → Prop)
    (block : C → Fin 3) (miss : R → Fin 3)
    (h : ∀ r c, O r c → block c ≠ miss r)
    (r s : R) (j q : C) (hm : miss r ≠ miss s)
    (hj : block j = miss s) (hq : block q = miss r) :
    Admissible O r j s q := by
  constructor
  · intro _ _ hx
    exact h r q hx.1 hq
  · intro k l _ _ _ _ hx
    obtain ⟨hkl,hkj,hkq,hrl,hsl⟩ := hx
    have H1 := h k l hkl
    have H2 := h k j hkj
    have H3 := h k q hkq
    have H4 := h r l hrl
    have H5 := h s l hsl
    rw [hj] at H2
    rw [hq] at H3
    have neVal {a b : Fin 3} (hne : a ≠ b) : a.val ≠ b.val := fun he => hne (Fin.ext he)
    have := neVal H1
    have := neVal H2
    have := neVal H3
    have := neVal H4
    have := neVal H5
    have := neVal hm
    omega

-- Locality for copying a two-block construction to all unordered block pairs.
def inBlockPair {K : Type} (a b x : K) : Prop := x = a ∨ x = b

def rowIn {R K : Type} (rb : R → K × K) (a b : K) (r : R) : Prop :=
  inBlockPair a b (rb r).1 ∧ inBlockPair a b (rb r).2

def restrictOcc {R C K : Type} (O : R → C → Prop) (rb : R → K × K) (cb : C → K)
    (a b : K) (r : R) (c : C) : Prop := O r c ∧ rowIn rb a b r ∧ inBlockPair a b (cb c)

theorem cross_local {R C K : Type} (O : R → C → Prop) (rb : R → K × K) (cb : C → K)
    (h : ∀ r c, O r c → cb c = (rb r).1 ∨ cb c = (rb r).2)
    (r s : R) (j q : C) (a b : K) (hab : a ≠ b)
    (hr : rowIn rb a b r) (hs : rowIn rb a b s)
    (hj : cb j = a) (hq : cb q = b)
    (hloc : Admissible (restrictOcc O rb cb a b) r j s q) : Admissible O r j s q := by
  have jIn : inBlockPair a b (cb j) := Or.inl hj
  have qIn : inBlockPair a b (cb q) := Or.inr hq
  constructor
  · intro hn hc hx
    exact hloc.1 hn hc ⟨⟨hx.1,hr,qIn⟩,⟨hx.2,hs,jIn⟩⟩
  · intro k l hkr hks hlj hlq hx
    obtain ⟨hkl,hkj,hkq,hrl,hsl⟩ := hx
    have HJ := h k j hkj
    have HQ := h k q hkq
    rw [hj] at HJ
    rw [hq] at HQ
    have hk : rowIn rb a b k := by
      unfold rowIn inBlockPair
      rcases HJ with HJ | HJ <;> rcases HQ with HQ | HQ
      · exact False.elim (hab (HJ.trans HQ.symm))
      · exact ⟨Or.inl HJ.symm,Or.inr HQ.symm⟩
      · exact ⟨Or.inr HQ.symm,Or.inl HJ.symm⟩
      · exact False.elim (hab (HJ.trans HQ.symm))
    have lIn : inBlockPair a b (cb l) := by
      rcases h r l hrl with he | he
      · rw [he]; exact hr.1
      · rw [he]; exact hr.2
    exact hloc.2 k l hkr hks hlj hlq ⟨⟨hkl,hk,lIn⟩,⟨hkj,hk,jIn⟩,⟨hkq,hk,qIn⟩,⟨hrl,hr,lIn⟩,⟨hsl,hs,lIn⟩⟩

theorem within_local {R C K : Type} (O : R → C → Prop) (rb : R → K × K) (cb : C → K)
    (h : ∀ r c, O r c → cb c = (rb r).1 ∨ cb c = (rb r).2)
    (r s : R) (j q : C) (a : K) (hr : rb r = (a,a)) (hs : rb s = (a,a))
    (hj : cb j = a) (hq : cb q = a)
    (hloc : ∀ b, Admissible (restrictOcc O rb cb a b) r j s q) : Admissible O r j s q := by
  have rIn (b : K) : rowIn rb a b r := by simp [rowIn,inBlockPair,hr]
  have sIn (b : K) : rowIn rb a b s := by simp [rowIn,inBlockPair,hs]
  constructor
  · intro hn hc hx
    exact (hloc a).1 hn hc ⟨⟨hx.1,rIn a,Or.inl hq⟩,⟨hx.2,sIn a,Or.inl hj⟩⟩
  · intro k l hkr hks hlj hlq hx
    obtain ⟨hkl,hkj,hkq,hrl,hsl⟩ := hx
    have HJ := h k j hkj
    rw [hj] at HJ
    have hex : ∃ b, rowIn rb a b k := by
      rcases HJ with HJ | HJ
      · exact ⟨(rb k).2,Or.inl HJ.symm,Or.inr rfl⟩
      · exact ⟨(rb k).1,Or.inr rfl,Or.inl HJ.symm⟩
    obtain ⟨b,hk⟩ := hex
    have hl := h r l hrl
    rw [hr] at hl
    have hla : cb l = a := hl.elim id id
    exact (hloc b).2 k l hkr hks hlj hlq ⟨⟨hkl,hk,Or.inl hla⟩,⟨hkj,hk,Or.inl hj⟩,⟨hkq,hk,Or.inl hq⟩,⟨hrl,rIn b,Or.inl hla⟩,⟨hsl,sIn b,Or.inl hla⟩⟩

abbrev Row := Fin 28
abbrev Col := Fin 8
abbrev Cell := Row × Col

def rows : List (Col × Col) := [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,3),(2,4),(2,5),(2,6),(2,7),(3,4),(3,5),(3,6),(3,7),(4,5),(4,6),(4,7),(5,6),(5,7),(6,7)]
def base (r : Row) (c : Col) : Bool := c == rows[r.val]!.1 || c == rows[r.val]!.2

def pairs : List (Cell × Cell) := [((26,3),(27,0)),((25,3),(17,0)),((24,6),(15,0)),((23,7),(14,0)),((22,6),(13,0)),((21,6),(10,0)),((20,7),(9,0)),((19,6),(8,0)),((18,6),(7,0)),((16,7),(4,3)),((12,6),(3,3)),((11,7),(2,4)),((6,6),(1,3)),((5,7),(0,3))]
def ends (E : List (Cell × Cell)) := E.flatMap (fun p => [p.1,p.2])
def endpoints := ends pairs
def occupied (B : Row → Col → Bool) (E : List (Cell × Cell)) (r : Row) (c : Col) : Prop :=
  B r c = true ∨ (r,c) ∈ ends E
def occ := occupied base pairs

def RectangleFree (B : Row → Col → Bool) : Prop :=
  ∀ r s j q, r ≠ s → j ≠ q → ¬ (B r j = true ∧ B r q = true ∧ B s j = true ∧ B s q = true)

def cols (B : Row → Col → Bool) (r : Row) : List Col := (List.finRange 8).filter (B r)
def area (B : Row → Col → Bool) : Nat := ((List.finRange 28).map fun r => (cols B r).length).sum

def star (l : List Col) : List (Col × Col) :=
  match l with
  | [] => []
  | a :: t => t.map fun b => (a,b)

theorem finRange_sorted : (List.finRange 8).Pairwise (fun a b => a < b) := by decide +kernel

theorem cols_sorted (B : Row → Col → Bool) (r : Row) :
    (cols B r).Pairwise (fun a b => a < b) :=
  List.pairwise_filter.mpr (finRange_sorted.imp (fun h _ _ => h))

theorem star_mem {l : List Col} {a b : Col} (h : (a,b) ∈ star l) :
    a ∈ l ∧ b ∈ l := by
  cases l with
  | nil => simp [star] at h
  | cons c t =>
    simp [star, List.mem_map] at h
    obtain ⟨x,hx,hcx,hxb⟩ := h
    simp_all

theorem star_lt {l : List Col} (hs : l.Pairwise (fun a b => a < b))
    {a b : Col} (h : (a,b) ∈ star l) : a < b := by
  cases l with
  | nil => simp [star] at h
  | cons c t =>
    simp [star, List.mem_map] at h
    obtain ⟨x,hx,hcx,hxb⟩ := h
    exact (List.pairwise_cons.mp hs).1 _ x

theorem star_nodup {l : List Col} (hs : l.Pairwise (fun a b => a < b)) : (star l).Nodup := by
  cases l with
  | nil => simp [star]
  | cons a t =>
    rw [star, List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact (List.pairwise_cons.mp hs).2.imp (fun h h' => (by have hh := congrArg Prod.snd h'; exact Fin.ne_of_lt h hh))

def stars (B : Row → Col → Bool) (rs : List Row) := rs.flatMap fun r => star (cols B r)

theorem stars_nodup (B : Row → Col → Bool) (hb : RectangleFree B) (rs : List Row) (hr : rs.Nodup) :
    (stars B rs).Nodup := by
  induction rs with
  | nil => simp [stars]
  | cons r rs ih =>
    have hp := List.pairwise_cons.mp hr
    rw [stars, List.flatMap_cons, List.nodup_append]
    refine ⟨star_nodup (cols_sorted B r), ih hp.2, ?_⟩
    intro u hu v hv heq
    subst v
    obtain ⟨s,hs,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a,b⟩ := u
    have hlt := star_lt (cols_sorted B r) hu
    have hne : a ≠ b := Fin.ne_of_lt hlt
    obtain ⟨ha,hb'⟩ := star_mem hu
    obtain ⟨hc,hd⟩ := star_mem hv
    exact hb r s a b (hp.1 _ hs) hne ⟨(List.mem_filter.mp ha).2,(List.mem_filter.mp hb').2,(List.mem_filter.mp hc).2,(List.mem_filter.mp hd).2⟩

theorem rows_complete : ∀ a b : Col, a < b → (a,b) ∈ rows := by decide +kernel

theorem stars_subset (B : Row → Col → Bool) (rs : List Row) : stars B rs ⊆ rows := by
  intro p hp
  obtain ⟨r,_,h⟩ := List.mem_flatMap.mp hp
  exact rows_complete _ _ (star_lt (cols_sorted B r) h)

theorem star_length (l : List Col) : l.length ≤ (star l).length + 1 := by
  cases l <;> simp [star]

theorem area_bound_aux (B : Row → Col → Bool) (rs : List Row) :
    (rs.map fun r => (cols B r).length).sum ≤ (stars B rs).length + rs.length := by
  induction rs with
  | nil => simp [stars]
  | cons r rs ih =>
    have h := star_length (cols B r)
    simp [stars, List.flatMap_cons] at ih ⊢
    omega

theorem maximum_base_bound (B : Row → Col → Bool) (hb : RectangleFree B) : area B ≤ 56 := by
  have h := area_bound_aux B (List.finRange 28)
  have hs := (stars_nodup B hb _ (List.nodup_finRange 28)).length_le_of_subset (stars_subset B _)
  have he : rows.length = 28 := by decide +kernel
  rw [he] at hs
  simp at h
  unfold area
  omega

theorem base_area : area base = 56 := by decide +kernel
theorem base_rectangle_free : RectangleFree base := by unfold RectangleFree; decide +kernel
theorem endpoint_rows : (endpoints.map Prod.fst).Nodup := by decide +kernel
theorem endpoint_count : endpoints.length = 28 := by decide +kernel
theorem added_count : pairs.length = 14 := by decide +kernel
theorem endpoints_holes : ∀ p : Cell, p ∈ endpoints → base p.1 p.2 = false := by
  decide +kernel

def block (c : Col) : Fin 3 := if c.val < 3 then 0 else if c.val < 6 then 1 else 2

-- The missing block is computed by ordinary natural arithmetic.
def missing : List (Fin 3) := (List.finRange 28).map fun r =>
  let a := (block rows[r.val]!.1).val
  let b := (block rows[r.val]!.2).val
  if a = b then ⟨(a+2)%3, Nat.mod_lt _ (by decide)⟩
  else ⟨(3-a-b)%3, Nat.mod_lt _ (by decide)⟩

def missingBlock (r : Row) : Fin 3 := missing[r.val]!

theorem base_avoids : ∀ r c, base r c = true → block c ≠ missingBlock r := by decide +kernel

theorem endpoints_avoid : ∀ p : Cell, p ∈ endpoints → block p.2 ≠ missingBlock p.1 := by decide +kernel

theorem occ_avoids : ∀ r c, occ r c → block c ≠ missingBlock r := by
  intro r c h
  rcases h with h | h
  · exact base_avoids r c h
  · exact endpoints_avoid (r,c) h

theorem pair_blocks : ∀ p : Cell × Cell, p ∈ pairs →
    missingBlock p.1.1 ≠ missingBlock p.2.1 ∧
    block p.1.2 = missingBlock p.2.1 ∧ block p.2.2 = missingBlock p.1.1 := by
  intro p hp
  simp only [pairs, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst p <;> decide +kernel

theorem witness_admissible : ∀ p : Cell × Cell, p ∈ pairs → Admissible occ p.1.1 p.1.2 p.2.1 p.2.2 := by
  intro p hp
  obtain ⟨h1,h2,h3⟩ := pair_blocks p hp
  exact block_admissible occ block missingBlock occ_avoids _ _ _ _ h1 h2 h3

def Good (B : Row → Col → Bool) (E : List (Cell × Cell)) : Prop :=
    (ends E).Nodup ∧ (∀ p : Cell, p ∈ ends E → B p.1 p.2 = false) ∧
    (∀ p : Cell × Cell, p ∈ E → Admissible (occupied B E) p.1.1 p.1.2 p.2.1 p.2.2)

def Maximum (B : Row → Col → Bool) : Prop :=
  RectangleFree B ∧ ∀ B' : Row → Col → Bool, RectangleFree B' → area B' ≤ area B

theorem base_maximum : Maximum base := by
  refine ⟨base_rectangle_free, ?_⟩
  intro B' hb
  rw [base_area]
  exact maximum_base_bound B' hb

theorem ends_nodup : endpoints.Nodup := by decide +kernel

theorem counterexample : ∃ (B : Row → Col → Bool) (E : List (Cell × Cell)),
    Maximum B ∧ Good B E ∧ ((ends E).map Prod.fst).Nodup ∧
    (ends E).length = 28 ∧ E.length > 4*2*2-2*2 := by
  refine ⟨base, pairs, base_maximum, ⟨ends_nodup, endpoints_holes, witness_admissible⟩,
    endpoint_rows, endpoint_count, ?_⟩
  decide +kernel

def occBool (B : Row → Col → Bool) (E : List (Cell × Cell)) (r : Row) (c : Col) : Bool :=
  B r c || (ends E).contains (r,c)

theorem occBool_iff (B : Row → Col → Bool) (E : List (Cell × Cell)) (r : Row) (c : Col) :
    occBool B E r c = true ↔ occupied B E r c := by simp [occBool, occupied]

def admissibleBool (O : Row → Col → Bool) (p : Cell × Cell) : Bool :=
  let (r,j) := p.1
  let (s,q) := p.2
  (r == s || j == q || !(O r q && O s j)) &&
  (List.finRange 28).all (fun k => (List.finRange 8).all fun l =>
    k == r || k == s || l == j || l == q || !(O k l && O k j && O k q && O r l && O s l))

theorem admissibleBool_sound (B : Row → Col → Bool) (E : List (Cell × Cell)) (p : Cell × Cell)
    (h : admissibleBool (occBool B E) p = true) :
    Admissible (occupied B E) p.1.1 p.1.2 p.2.1 p.2.2 := by
  obtain ⟨⟨r,j⟩,⟨s,q⟩⟩ := p
  simp [admissibleBool, Bool.and_eq_true, Bool.or_eq_true, List.all_eq_true] at h
  simp only [Admissible]
  constructor
  · intro hrs hjq hx
    obtain ⟨h1,h2⟩ := hx
    have hb1 := (occBool_iff B E _ _).mpr h1
    have hb2 := (occBool_iff B E _ _).mpr h2
    simp_all
  · intro k l hkr hks hlj hlq hx
    have hh := h.2 k l
    obtain ⟨h1,h2,h3,h4,h5⟩ := hx
    have hb1 := (occBool_iff B E _ _).mpr h1
    have hb2 := (occBool_iff B E _ _).mpr h2
    have hb3 := (occBool_iff B E _ _).mpr h3
    have hb4 := (occBool_iff B E _ _).mpr h4
    have hb5 := (occBool_iff B E _ _).mpr h5
    simp_all

def original : List (Cell × Cell) := [((0, 2), (1, 3)), ((8, 0), (13, 1)), ((22, 6), (23, 7)), ((26, 4), (27, 5)), ((4, 6), (11, 3)), ((11, 7), (17, 0)), ((17, 4), (18, 1)), ((18, 5), (4, 2)), ((9, 2), (15, 7)), ((15, 3), (20, 4)), ((20, 0), (6, 5)), ((6, 1), (9, 6))]
def patch : List (Cell × Cell) := [((3, 3), (10, 7)), ((12, 4), (19, 2)), ((5, 5), (12, 0)), ((3, 6), (10, 2)), ((5, 3), (14, 7)), ((9, 0), (21, 6)), ((16, 5), (21, 1)), ((5, 4), (14, 1)), ((6, 2), (16, 4)), ((12, 2), (19, 6))]
def extension := original ++ patch

theorem extension_nodup : (ends extension).Nodup := by decide +kernel
theorem extension_holes : ∀ p : Cell, p ∈ ends extension → base p.1 p.2 = false := by decide +kernel
theorem extension_test : extension.all (admissibleBool (occBool base extension)) = true := by decide +kernel
theorem extension_good : Good base extension := by
  refine ⟨extension_nodup, extension_holes, ?_⟩
  intro p hp
  exact admissibleBool_sound base extension p ((List.all_eq_true.mp extension_test) p hp)
theorem extension_count : extension.length = 22 := by decide +kernel
theorem extension_non_degenerate : ∀ p ∈ extension, p.1.1 ≠ p.2.1 ∧ p.1.2 ≠ p.2.2 := by
  have h : extension.all (fun p => p.1.1 != p.2.1 && p.1.2 != p.2.2) = true := by decide +kernel
  intro p hp
  simpa using (List.all_eq_true.mp h) p hp

#print axioms admissibleBool_sound
#print axioms extension_good
#print axioms extension_count
#print axioms extension_non_degenerate
#print axioms block_admissible
#print axioms cross_local
#print axioms within_local
#print axioms maximum_base_bound
#print axioms base_area
#print axioms base_rectangle_free
#print axioms endpoint_rows
#print axioms endpoint_count
#print axioms added_count
#print axioms endpoints_holes
#print axioms witness_admissible
#print axioms counterexample
end RowPerfect
