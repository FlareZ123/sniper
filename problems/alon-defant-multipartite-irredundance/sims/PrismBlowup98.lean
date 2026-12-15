import Std

namespace PrismBlowup98
set_option maxRecDepth 8192
set_option maxHeartbeats 0

/-- Integer x is the six-digit base-three label of a cell, 0 <= x < 729. -/
def digit (x i : Nat) : Nat := x / (3^i) % 3

def adjacent (x y : Nat) : Bool :=
  (digit x 0 != digit y 0) && (digit x 1 != digit y 1) &&
  (digit x 2 != digit y 2) && (digit x 3 != digit y 3) &&
  (digit x 4 != digit y 4) && (digit x 5 != digit y 5)

def cells : List Nat := List.range 729

def lonely : List Nat := [19,42,83,87,143,145,191,225,239,245,254,257,260,263,272,297,298,299,300,301,302,303,304,305,306,315,335,338,341,353,362,369,370,371,372,375,385,387,388,389,412,416,419,420,421,422,430,432,433,434,436,439,466,468,530,570,631,677,711]

def social : List Nat := [0,364,728]
def privateN : List Nat := [404,648,40]
def prism : List Nat := [0,40,364,404,648,728]

def commonNonneighbors (a : List Nat) : List Nat :=
  cells.filter (fun x => a.all (fun y => !(adjacent x y)))

def Independent (a : List Nat) : Prop :=
  ∀ x ∈ a, ∀ y ∈ a, adjacent x y = false

def checkInd (a : List Nat) : Bool := a.all (fun x => a.all (fun y => !(adjacent x y)))

theorem checkInd_spec (a : List Nat) : checkInd a = true ↔ Independent a := by
  simp [checkInd, Independent, List.all_eq_true]

theorem adjacency_symm (x y : Nat) : adjacent x y = adjacent y x := by
  simp [adjacent, bne_comm]

theorem adjacency_irrefl (x : Nat) : adjacent x x = false := by simp [adjacent]

theorem lonely_nodup : lonely.Nodup := by decide

theorem lonely_count : lonely.length = 59 := rfl

theorem lonely_valid : lonely.all (fun x => x < 729) = true := by decide

theorem lonely_independent : Independent lonely := by
  apply (checkInd_spec lonely).mp
  decide

theorem exact_common : commonNonneighbors lonely =
  [0,19,40,42,83,87,143,145,191,225,239,245,254,257,260,263,272,297,298,299,300,301,302,303,304,305,306,315,335,338,341,353,362,364,369,370,371,372,375,385,387,388,389,404,412,416,419,420,421,422,430,432,433,434,436,439,466,468,530,570,631,648,677,711,728] := by decide

theorem partition_exact : ∀ x ∈ cells,
    x ∈ commonNonneighbors lonely ↔ x ∈ lonely ∨ x ∈ prism := by
  decide

theorem disjoint_parts : ∀ x ∈ lonely, x ∉ prism := by decide

theorem social_prism : ∀ x ∈ social, x ∈ prism := by decide

theorem witness_prism : ∀ x ∈ privateN, x ∈ prism := by decide

theorem social_clique : ∀ x ∈ social, ∀ y ∈ social, x ≠ y → adjacent x y = true := by decide

theorem private_clique : ∀ x ∈ privateN, ∀ y ∈ privateN, x ≠ y → adjacent x y = true := by decide

theorem cross_matching : (social.map (fun x => privateN.map (adjacent x))) =
  [[true,false,false],[false,true,false],[false,false,true]] := by decide

theorem prism_cover : ∀ x ∈ prism, x ∈ social ∨ x ∈ privateN := by decide

theorem social_private_disjoint : ∀ x ∈ social, x ∉ privateN := by decide

theorem prism_no_independent_triple : ∀ x ∈ prism, ∀ y ∈ prism, ∀ z ∈ prism,
    x ≠ y → x ≠ z → y ≠ z →
    adjacent x y = true ∨ adjacent x z = true ∨ adjacent y z = true := by decide

theorem prism_independent_pair : adjacent 0 648 = false := by decide


-- Concrete clone vertices, rather than a weighted-cell relaxation. A vertex
-- is a cell label x together with a clone label j in [0, weight x).
abbrev Vertex := Nat × Nat

def multiplicity (x : Nat) : Nat := if lonely.contains x then 729 else 1

def Valid (v : Vertex) : Prop := v.1 < 729 ∧ v.2 < multiplicity v.1

def Adj (u v : Vertex) : Prop := adjacent u.1 v.1 = true

def Indep (vs : List Vertex) : Prop := ∀ u ∈ vs, ∀ v ∈ vs, ¬ Adj u v

def Irredundant (vs : List Vertex) : Prop :=
  ∀ u ∈ vs, (∀ v ∈ vs, ¬ Adj u v) ∨
    ∃ p : Vertex, Valid p ∧ p ∉ vs ∧ Adj u p ∧
      ∀ v ∈ vs, v ≠ u → ¬ Adj v p

def heavyVertices (a : List Nat) : List Vertex :=
  a.flatMap (fun x => (List.range 729).map (fun j => (x,j)))

def lightVertices (a : List Nat) : List Vertex := a.map (fun x => (x,0))

theorem mem_heavy {a : List Nat} {v : Vertex} :
    v ∈ heavyVertices a ↔ v.1 ∈ a ∧ v.2 < 729 := by
  rcases v with ⟨x,j⟩
  constructor
  · intro h
    obtain ⟨y,hy,hy'⟩ := List.mem_flatMap.mp h
    obtain ⟨k,hk,e⟩ := List.mem_map.mp hy'
    cases e
    exact ⟨hy,List.mem_range.mp hk⟩
  · intro h
    exact List.mem_flatMap.mpr ⟨x,h.1,List.mem_map.mpr ⟨j,List.mem_range.mpr h.2,rfl⟩⟩

theorem mem_light {a : List Nat} {v : Vertex} :
    v ∈ lightVertices a ↔ v.1 ∈ a ∧ v.2 = 0 := by
  rcases v with ⟨x,j⟩
  constructor
  · intro h
    obtain ⟨y,hy,e⟩ := List.mem_map.mp h
    cases e
    exact ⟨hy,rfl⟩
  · intro h
    exact List.mem_map.mpr ⟨x,h.1,Prod.ext rfl h.2.symm⟩

theorem heavy_length (a : List Nat) : (heavyVertices a).length = 729 * a.length := by
  induction a with
  | nil => simp [heavyVertices]
  | cons x a ih =>
    change ((List.range 729).map (fun j => (x,j)) ++ heavyVertices a).length = 729 * (x::a).length
    rw [List.length_append,List.length_map,List.length_range,ih,List.length_cons,Nat.mul_succ]
    omega

theorem light_length (a : List Nat) : (lightVertices a).length = a.length := by simp [lightVertices]

theorem heavy_nodup (a : List Nat) (h : a.Nodup) : (heavyVertices a).Nodup := by
  rw [heavyVertices, List.nodup_iff_pairwise_ne, List.pairwise_flatMap]
  constructor
  · intro x _
    rw [List.pairwise_map]
    exact (List.nodup_range : (List.range 729).Nodup).imp (by
      intro i j hne he
      exact hne (congrArg Prod.snd he))
  · exact h.imp (by
      intro x y hne u hu v hv he
      obtain ⟨i,_,ei⟩ := List.mem_map.mp hu
      obtain ⟨j,_,ej⟩ := List.mem_map.mp hv
      exact hne (congrArg Prod.fst (ei.trans (he.trans ej.symm))))

theorem light_nodup (a : List Nat) (h : a.Nodup) : (lightVertices a).Nodup := by
  rw [lightVertices,List.nodup_iff_pairwise_ne,List.pairwise_map]
  exact h.imp (by intro x y hne he; exact hne (congrArg Prod.fst he))

theorem heavy_valid {v : Vertex} (h : v ∈ heavyVertices lonely) : Valid v := by
  have hh := mem_heavy.mp h
  have hb : v.1 < 729 := of_decide_eq_true ((List.all_eq_true.mp lonely_valid) _ hh.1)
  exact ⟨hb,by simpa [multiplicity,hh.1] using hh.2⟩

theorem prism_valid {v : Vertex} (h : v ∈ lightVertices prism) : Valid v := by
  have hh := mem_light.mp h
  have hnot : v.1 ∉ lonely := fun hm => disjoint_parts _ hm hh.1
  have hb : ∀ x ∈ prism, x < 729 := by decide
  exact ⟨hb _ hh.1,by simp [multiplicity,hnot,hh.2]⟩

theorem common_spec {x : Nat} : x ∈ commonNonneighbors lonely ↔
    x < 729 ∧ ∀ y ∈ lonely, adjacent x y = false := by
  simp [commonNonneighbors,cells,List.all_eq_true]

theorem lonely_prism_noedge {x y : Nat} (hx : x ∈ lonely) (hy : y ∈ prism) :
    adjacent x y = false := by
  have hvalid : ∀ t ∈ prism, t ∈ cells := by decide
  have hc := (partition_exact y (hvalid y hy)).2 (Or.inr hy)
  rw [adjacency_symm]
  exact (common_spec.mp hc).2 x hx

theorem witness_data : ∀ x ∈ social, ∃ p ∈ privateN,
    adjacent x p = true ∧ ∀ y ∈ social, y ≠ x → adjacent y p = false := by decide

-- All lonely clones and the three social clique vertices are selected.
def witness : List Vertex := heavyVertices lonely ++ lightVertices social

theorem witness_nodup : witness.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨heavy_nodup _ lonely_nodup,light_nodup _ (by decide),?_⟩
  intro u hu v hv he
  have h := mem_heavy.mp hu
  have k := mem_light.mp hv
  exact disjoint_parts _ h.1 (by rw [he]; exact social_prism _ k.1)

theorem witness_valid : ∀ v ∈ witness, Valid v := by
  intro v hv
  rcases List.mem_append.mp hv with h|h
  · exact heavy_valid h
  · exact prism_valid (mem_light.mpr ⟨social_prism _ (mem_light.mp h).1,(mem_light.mp h).2⟩)

theorem witness_size : witness.length = 43014 := by
  simp [witness,heavy_length,light_length,lonely_count,social]

theorem witness_irredundant : Irredundant witness := by
  intro u hu
  rcases List.mem_append.mp hu with hm|hm
  · left
    intro v hv ha
    have hl := (mem_heavy.mp hm).1
    rcases List.mem_append.mp hv with hm2|hm2
    · have h := lonely_independent _ hl _ (mem_heavy.mp hm2).1
      exact Bool.noConfusion (h.symm.trans ha)
    · have h := lonely_prism_noedge hl (social_prism _ (mem_light.mp hm2).1)
      exact Bool.noConfusion (h.symm.trans ha)
  · right
    have hs := mem_light.mp hm
    obtain ⟨p,hp,hup,hother⟩ := witness_data _ hs.1
    refine ⟨(p,0),prism_valid (mem_light.mpr ⟨witness_prism _ hp,rfl⟩),?_,hup,?_⟩
    · intro h
      rcases List.mem_append.mp h with hh|hh
      · exact disjoint_parts p (mem_heavy.mp hh).1 (witness_prism _ hp)
      · exact social_private_disjoint p (mem_light.mp hh).1 hp
    · intro v hv hne ha
      rcases List.mem_append.mp hv with hh|hh
      · exact Bool.noConfusion ((lonely_prism_noedge (mem_heavy.mp hh).1 (witness_prism _ hp)).symm.trans ha)
      · have hv' := mem_light.mp hh
        have hcell : v.1 ≠ u.1 := by
          intro he
          apply hne
          exact Prod.ext he (hv'.2.trans hs.2.symm)
        exact Bool.noConfusion ((hother _ hv'.1 hcell).symm.trans ha)

-- Independent clone sets split into heavy and light lists. If any heavy cell
-- is missing, its entire block of 729 clones is unavailable. Otherwise all
-- light cells must belong to the six-cell prism, which has independence 2.
def heavyPart (s : List Vertex) : List Vertex := s.filter (fun v => lonely.contains v.1)
def lightPart (s : List Vertex) : List Vertex := s.filter (fun v => !(lonely.contains v.1))

theorem parts_length (s : List Vertex) : s.length = (heavyPart s).length + (lightPart s).length := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    by_cases e : a.1 ∈ lonely <;> simp [heavyPart,lightPart,e] at * <;> omega

theorem heavyPart_nodup {s : List Vertex} (h : s.Nodup) : (heavyPart s).Nodup :=
  List.Nodup.sublist List.filter_sublist h

theorem lightPart_nodup {s : List Vertex} (h : s.Nodup) : (lightPart s).Nodup :=
  List.Nodup.sublist List.filter_sublist h

theorem heavyPart_sub {s : List Vertex} (hv : ∀ v ∈ s, Valid v) : heavyPart s ⊆ heavyVertices lonely := by
  intro v h
  have hh := List.mem_filter.mp h
  have hval := hv _ hh.1
  have hm := List.contains_iff_mem.mp hh.2
  exact mem_heavy.mpr ⟨hm,by simpa [multiplicity,hm] using hval.2⟩

theorem lightPart_sub {s : List Vertex} (hv : ∀ v ∈ s, Valid v) : lightPart s ⊆ lightVertices cells := by
  intro v h
  have hh := List.mem_filter.mp h
  have hval := hv _ hh.1
  have hnot : v.1 ∉ lonely := by simpa using hh.2
  have hz : v.2 = 0 := by
    have h := hval.2
    simp [multiplicity,hnot] at h
    exact h
  exact mem_light.mpr ⟨List.mem_range.mpr hval.1,hz⟩

theorem prism_light_bound (s : List Vertex) (hn : s.Nodup) (hi : Indep s)
    (hs : s ⊆ lightVertices prism) : s.length ≤ 2 := by
  apply Classical.byContradiction
  intro h
  have h0 : 0 < s.length := by omega
  have h1 : 1 < s.length := by omega
  have h2 : 2 < s.length := by omega
  let u := s[0]
  let v := s[1]
  let w := s[2]
  have hu : u ∈ s := List.getElem_mem h0
  have hv : v ∈ s := List.getElem_mem h1
  have hw : w ∈ s := List.getElem_mem h2
  have pu := mem_light.mp (hs hu)
  have pv := mem_light.mp (hs hv)
  have pw := mem_light.mp (hs hw)
  have huv : u ≠ v := by intro e; have h' := (hn.getElem_inj (hi:=h0) (hj:=h1)).mp e; omega
  have huw : u ≠ w := by intro e; have h' := (hn.getElem_inj (hi:=h0) (hj:=h2)).mp e; omega
  have hvw : v ≠ w := by intro e; have h' := (hn.getElem_inj (hi:=h1) (hj:=h2)).mp e; omega
  have huv' : u.1 ≠ v.1 := fun e => huv (Prod.ext e (pu.2.trans pv.2.symm))
  have huw' : u.1 ≠ w.1 := fun e => huw (Prod.ext e (pu.2.trans pw.2.symm))
  have hvw' : v.1 ≠ w.1 := fun e => hvw (Prod.ext e (pv.2.trans pw.2.symm))
  rcases prism_no_independent_triple _ pu.1 _ pv.1 _ pw.1 huv' huw' hvw' with h|h|h
  · exact hi _ hu _ hv h
  · exact hi _ hu _ hw h
  · exact hi _ hv _ hw h

theorem independent_upper (s : List Vertex) (hn : s.Nodup)
    (hv : ∀ v ∈ s, Valid v) (hi : Indep s) : s.length ≤ 43013 := by
  classical
  have hh := (heavyPart_nodup hn).length_le_of_subset (heavyPart_sub hv)
  rw [heavy_length,lonely_count] at hh
  have hl := (lightPart_nodup hn).length_le_of_subset (lightPart_sub hv)
  rw [light_length] at hl
  change (lightPart s).length ≤ 729 at hl
  have hsum := parts_length s
  by_cases all : ∀ a ∈ lonely, ∃ u ∈ s, u.1 = a
  · have hs : lightPart s ⊆ lightVertices prism := by
      intro v h
      have hm := List.mem_filter.mp h
      have hval := hv _ hm.1
      have hnot : v.1 ∉ lonely := by simpa using hm.2
      have hc : v.1 ∈ commonNonneighbors lonely := common_spec.mpr ⟨hval.1,by
        intro a ha
        obtain ⟨u,hu,he⟩ := all a ha
        have hn := hi v hm.1 u hu
        change ¬ adjacent v.1 u.1 = true at hn
        rw [he] at hn
        exact Bool.eq_false_iff.mpr hn⟩
      have hp := (partition_exact _ (List.mem_range.mpr hval.1)).mp hc
      exact mem_light.mpr ⟨hp.resolve_left hnot,(mem_light.mp (lightPart_sub hv h)).2⟩
    have hb := prism_light_bound _ (lightPart_nodup hn) (by
      intro u hu v hv; exact hi _ (List.mem_filter.mp hu).1 _ (List.mem_filter.mp hv).1) hs
    omega
  · have missing : ∃ a ∈ lonely, ∀ u ∈ s, u.1 ≠ a := by
      apply Classical.byContradiction
      intro h
      apply all
      intro a ha
      apply Classical.byContradiction
      intro hnone
      apply h
      exact ⟨a,ha,fun u hu he => hnone ⟨u,hu,he⟩⟩
    obtain ⟨a,ha,hm⟩ := missing
    have hsub : heavyPart s ⊆ heavyVertices (lonely.erase a) := by
      intro v h
      have hh := mem_heavy.mp (heavyPart_sub hv h)
      have he : v.1 ≠ a := hm _ (List.mem_filter.mp h).1
      exact mem_heavy.mpr ⟨(lonely_nodup.mem_erase_iff).mpr ⟨he,hh.1⟩,hh.2⟩
    have hb := (heavyPart_nodup hn).length_le_of_subset hsub
    rw [heavy_length,List.length_erase_of_mem ha,lonely_count] at hb
    omega

-- Literal graph-level counterexample: an irredundant set has greater size
-- than every independent set in the same finite positive-clone graph.
theorem arbitrary_blowup_counterexample :
    ∃ s : List Vertex, s.Nodup ∧ (∀ v ∈ s, Valid v) ∧ Irredundant s ∧
      ∀ t : List Vertex, t.Nodup → (∀ v ∈ t, Valid v) → Indep t → t.length < s.length := by
  refine ⟨witness,witness_nodup,witness_valid,witness_irredundant,?_⟩
  intro t h1 h2 h3
  have h := independent_upper t h1 h2 h3
  rw [witness_size]
  omega

#print axioms lonely_independent
#print axioms exact_common
#print axioms partition_exact
#print axioms cross_matching
#print axioms prism_no_independent_triple
#print axioms witness_irredundant
#print axioms independent_upper
#print axioms arbitrary_blowup_counterexample
end PrismBlowup98
