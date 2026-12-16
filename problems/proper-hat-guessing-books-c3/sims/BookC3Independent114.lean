import Std
namespace BookC3Independent114

abbrev Triple := Nat × Nat × Nat
abbrev Slot := Fin 3 × Nat × Nat

-- A labelled deleted-coordinate projection, not an unlabelled pair.
def slot (t : Triple) (i : Fin 3) : Slot :=
  if i.val = 0 then (i,t.2.1,t.2.2)
  else if i.val = 1 then (i,t.1,t.2.2)
  else (i,t.1,t.2.1)

def proper (t : Triple) : Prop :=
  t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2

instance (t : Triple) : Decidable (proper t) := by unfold proper; infer_instance

def Coverable (P : List Triple) : Prop :=
  ∃ f : Triple → Fin 3, ∀ t u, t ∈ P → u ∈ P → slot t (f t) = slot u (f u) → t = u

def allSlots (P : List Triple) : List Slot :=
  (P.flatMap fun t => [slot t 0, slot t 1, slot t 2]).eraseDups

def support (P : List Triple) : List Nat :=
  (P.flatMap fun t => [t.1,t.2.1,t.2.2]).eraseDups

theorem slot_mem (t : Triple) (i : Fin 3) (P : List Triple) (ht : t ∈ P) : slot t i ∈ allSlots P := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 := by
    have hb := i.isLt
    rcases (show i.val = 0 ∨ i.val = 1 ∨ i.val = 2 by omega) with h | h | h
    · exact Or.inl (Fin.ext h)
    · exact Or.inr (Or.inl (Fin.ext h))
    · exact Or.inr (Or.inr (Fin.ext h))
  unfold allSlots
  rw [List.mem_eraseDups]
  apply List.mem_flatMap_of_mem ht
  rcases hi with h | h | h <;> simp [h]

-- Prove the obstruction directly against every possible assignment,
-- not merely check a numerical Hall excess.
theorem cardinal_obstruction (P : List Triple) (hn : P.Nodup)
    (h : (allSlots P).length < P.length) : ¬ Coverable P := by
  rintro ⟨f,hf⟩
  let g : Triple → Slot := fun t => slot t (f t)
  have hmap : (P.map g).Nodup := by
    clear h
    induction P with
    | nil => simp
    | cons t ts ih =>
      rw [List.nodup_cons] at hn
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hm
        obtain ⟨u,hu,heq⟩ := List.mem_map.mp hm
        have he : u = t := hf u t (List.mem_cons_of_mem _ hu) (List.mem_cons_self ..) heq
        exact hn.1 (he ▸ hu)
      · apply ih hn.2
        intro u v hu hv eq
        exact hf u v (List.mem_cons_of_mem _ hu) (List.mem_cons_of_mem _ hv) eq
  have hsub : P.map g ⊆ allSlots P := by
    intro s hs
    obtain ⟨t,ht,heq⟩ := List.mem_map.mp hs
    rw [← heq]
    exact slot_mem t (f t) P ht
  have hc := List.Nodup.length_le_of_subset hmap hsub
  simp only [List.length_map] at hc
  omega

def witness : List Triple :=
  [0,1,2].flatMap fun x => [3,4,5].flatMap fun y =>
    [0,6,7,8].filterMap fun z => if x = z then none else some (x,y,z)

theorem witness_not_coverable : ¬ Coverable witness := by
  apply cardinal_obstruction <;> decide

theorem witness_cost : witness.length + (support witness).length = 42 := by decide

theorem witness_proper : ∀ t ∈ witness, proper t := by
  have h : witness.all (fun t => decide (proper t)) = true := by decide
  intro t ht
  exact of_decide_eq_true (List.all_eq_true.mp h t ht)

-- Canonical grid coverability; restriction to a subgrid is immediate.
def InGrid (a b c : Nat) (t : Triple) : Prop := t.1 < a ∧ t.2.1 < b ∧ t.2.2 < c

def GridCoverable (a b c : Nat) : Prop :=
  ∃ f : Triple → Fin 3, ∀ t u, InGrid a b c t → InGrid a b c u →
    slot t (f t) = slot u (f u) → t = u

theorem grid_restrict (a b c A B C : Nat) (ha : a ≤ A) (hb : b ≤ B) (hc : c ≤ C)
    (h : GridCoverable A B C) : GridCoverable a b c := by
  obtain ⟨f,hf⟩ := h
  refine ⟨f, ?_⟩
  intro t u ht hu hslot
  exact hf t u ⟨Nat.lt_of_lt_of_le ht.1 ha, Nat.lt_of_lt_of_le ht.2.1 hb, Nat.lt_of_lt_of_le ht.2.2 hc⟩
    ⟨Nat.lt_of_lt_of_le hu.1 ha, Nat.lt_of_lt_of_le hu.2.1 hb, Nat.lt_of_lt_of_le hu.2.2 hc⟩ hslot

-- A singleton first coordinate makes deletion of that coordinate injective.
theorem grid_one (a b c : Nat) (ha : a ≤ 1) : GridCoverable a b c := by
  refine ⟨fun _ => 0, ?_⟩
  rintro ⟨x,y,z⟩ ⟨x',y',z'⟩ ht hu h
  simp [InGrid] at ht hu
  simp [slot] at h
  have hxx : x = x' := by omega
  exact Prod.ext hxx (Prod.ext h.1 h.2)

-- Two binary coordinates can cover any third-coordinate size.
def choose22 (t : Triple) : Fin 3 := if t.1 = t.2.1 then 0 else 1

theorem grid_two_two (c : Nat) : GridCoverable 2 2 c := by
  refine ⟨choose22, ?_⟩
  rintro ⟨x,y,z⟩ ⟨x',y',z'⟩ ht hu h
  simp [InGrid] at ht hu
  by_cases hxy : x = y <;> by_cases hxy' : x' = y' <;>
    simp [slot, choose22, hxy, hxy'] at h
  · rcases h with ⟨hy,hz⟩
    change y = y' at hy
    change z = z' at hz
    have hx : x = x' := by omega
    exact Prod.ext hx (Prod.ext hy hz)
  · rcases h with ⟨hx,hz⟩
    change x = x' at hx
    change z = z' at hz
    have hy : y = y' := by omega
    exact Prod.ext hx (Prod.ext hy hz)

-- Literal assignment tables found via augmenting paths.  Independently
-- verify every pair of grid tuples by the kernel, not by the search code.
def choose235 (t : Triple) : Fin 3 :=
  ([1,1,0,0,2, 0,2,0,1,0, 2,0,1,0,1,
    0,0,2,1,0, 1,0,1,0,1, 0,1,0,2,0] : List (Fin 3))[t.1*15+t.2.1*5+t.2.2]?.getD 0

def choose244 (t : Triple) : Fin 3 :=
  ([1,0,0,2, 0,2,1,0, 0,0,2,0, 2,1,0,1,
    0,2,1,0, 2,0,0,1, 1,1,0,2, 0,0,2,0] : List (Fin 3))[t.1*16+t.2.1*4+t.2.2]?.getD 0

def choose333 (t : Triple) : Fin 3 := ⟨(t.1+t.2.1+t.2.2)%3, by omega⟩

def tripleOf {a b c : Nat} (x : Fin a) (y : Fin b) (z : Fin c) : Triple := (x.val,y.val,z.val)

theorem grid_from_fin (a b c : Nat) (f : Triple → Fin 3)
    (h : ∀ (x x' : Fin a) (y y' : Fin b) (z z' : Fin c),
      slot (tripleOf x y z) (f (tripleOf x y z)) = slot (tripleOf x' y' z') (f (tripleOf x' y' z')) →
        tripleOf x y z = tripleOf x' y' z') : GridCoverable a b c := by
  refine ⟨f, ?_⟩
  intro t u ht hu hs
  exact h ⟨t.1,ht.1⟩ ⟨u.1,hu.1⟩ ⟨t.2.1,ht.2.1⟩ ⟨u.2.1,hu.2.1⟩ ⟨t.2.2,ht.2.2⟩ ⟨u.2.2,hu.2.2⟩ hs

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem grid235 : GridCoverable 2 3 5 := by
  apply grid_from_fin 2 3 5 choose235
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem grid244 : GridCoverable 2 4 4 := by
  apply grid_from_fin 2 4 4 choose244
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem grid333 : GridCoverable 3 3 3 := by
  apply grid_from_fin 3 3 3 choose333
  decide

-- Arithmetic classification of all sorted positive boxes costing at most 45.
def smallShapes (a b c : Nat) : Prop :=
  a ≤ 1 ∨ (a ≤ 2 ∧ b ≤ 2) ∨ (a ≤ 2 ∧ b ≤ 3 ∧ c ≤ 5) ∨
    (a ≤ 2 ∧ b ≤ 4 ∧ c ≤ 4) ∨ (a ≤ 3 ∧ b ≤ 3 ∧ c ≤ 3)
instance (a b c : Nat) : Decidable (smallShapes a b c) := by unfold smallShapes; infer_instance

theorem small_shape_classification (a b c : Nat) (ha : a ≤ b) (hb : b ≤ c)
    (hcost : a*b*c+a+b+c ≤ 45) : smallShapes a b c := by
  by_cases h : a ≤ 1
  · exact Or.inl h
  by_cases h2 : a ≤ 2 ∧ b ≤ 2
  · exact Or.inr (Or.inl h2)
  have hab : 6 ≤ a*b := by
    have ha2 : 2 ≤ a := by omega
    have hb3 : 3 ≤ b := by omega
    exact Nat.mul_le_mul ha2 hb3
  have hc : c < 7 := by
    have hh := Nat.mul_le_mul_right c hab
    omega
  have ha7 : a < 7 := by omega
  have hb7 : b < 7 := by omega
  have hh : ∀ a b c : Fin 7, a.val ≤ b.val → b.val ≤ c.val →
      a.val*b.val*c.val+a.val+b.val+c.val ≤ 45 → smallShapes a.val b.val c.val := by decide
  exact hh ⟨a,ha7⟩ ⟨b,hb7⟩ ⟨c,hc⟩ ha hb hcost

theorem sorted_small_boxes_coverable (a b c : Nat) (ha : a ≤ b) (hb : b ≤ c)
    (hcost : a*b*c+a+b+c ≤ 45) : GridCoverable a b c := by
  rcases small_shape_classification a b c ha hb hcost with h | h | h | h | h
  · exact grid_one a b c h
  · exact grid_restrict a b c 2 2 c h.1 h.2 (Nat.le_refl _) (grid_two_two c)
  · exact grid_restrict a b c 2 3 5 h.1 h.2.1 h.2.2 grid235
  · exact grid_restrict a b c 2 4 4 h.1 h.2.1 h.2.2 grid244
  · exact grid_restrict a b c 3 3 3 h.1 h.2.1 h.2.2 grid333

-- Coordinate permutation invariance, with the deletion labels permuted too.
theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have hb := i.isLt
  rcases (show i.val = 0 ∨ i.val = 1 ∨ i.val = 2 by omega) with h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Fin.ext h))

def xySwap (t : Triple) : Triple := (t.2.1,t.1,t.2.2)
def yzSwap (t : Triple) : Triple := (t.1,t.2.2,t.2.1)
def xyLabel (i : Fin 3) : Fin 3 := if i = 0 then 1 else if i = 1 then 0 else 2
def yzLabel (i : Fin 3) : Fin 3 := if i = 0 then 0 else if i = 1 then 2 else 1

theorem xy_slot (t u : Triple) (i j : Fin 3)
    (h : slot t (xyLabel i) = slot u (xyLabel j)) : slot (xySwap t) i = slot (xySwap u) j := by
  rcases t with ⟨x,y,z⟩
  rcases u with ⟨x',y',z'⟩
  rcases fin3_cases i with hi | hi | hi <;> rcases fin3_cases j with hj | hj | hj <;>
    simp [hi,hj,slot,xySwap,xyLabel] at h ⊢ <;> grind

theorem yz_slot (t u : Triple) (i j : Fin 3)
    (h : slot t (yzLabel i) = slot u (yzLabel j)) : slot (yzSwap t) i = slot (yzSwap u) j := by
  rcases t with ⟨x,y,z⟩
  rcases u with ⟨x',y',z'⟩
  rcases fin3_cases i with hi | hi | hi <;> rcases fin3_cases j with hj | hj | hj <;>
    simp [hi,hj,slot,yzSwap,yzLabel] at h ⊢ <;> grind

theorem grid_xy_swap (a b c : Nat) (h : GridCoverable b a c) : GridCoverable a b c := by
  obtain ⟨f,hf⟩ := h
  refine ⟨fun t => xyLabel (f (xySwap t)), ?_⟩
  intro t u ht hu hs
  have hst : InGrid b a c (xySwap t) := ⟨ht.2.1,ht.1,ht.2.2⟩
  have hsu : InGrid b a c (xySwap u) := ⟨hu.2.1,hu.1,hu.2.2⟩
  have he := hf (xySwap t) (xySwap u) hst hsu (xy_slot t u _ _ hs)
  have hh := congrArg xySwap he
  exact hh

theorem grid_yz_swap (a b c : Nat) (h : GridCoverable a c b) : GridCoverable a b c := by
  obtain ⟨f,hf⟩ := h
  refine ⟨fun t => yzLabel (f (yzSwap t)), ?_⟩
  intro t u ht hu hs
  have hst : InGrid a c b (yzSwap t) := ⟨ht.1,ht.2.2,ht.2.1⟩
  have hsu : InGrid a c b (yzSwap u) := ⟨hu.1,hu.2.2,hu.2.1⟩
  have he := hf (yzSwap t) (yzSwap u) hst hsu (yz_slot t u _ _ hs)
  have hh := congrArg yzSwap he
  exact hh

theorem small_boxes_coverable (a b c : Nat) (h : a*b*c+a+b+c ≤ 45) : GridCoverable a b c := by
  by_cases hab : a ≤ b
  · by_cases hbc : b ≤ c
    · exact sorted_small_boxes_coverable a b c hab hbc h
    · by_cases hac : a ≤ c
      · apply grid_yz_swap
        apply sorted_small_boxes_coverable a c b hac (by omega)
        simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using h
      · apply grid_yz_swap
        apply grid_xy_swap
        apply sorted_small_boxes_coverable c a b (by omega) hab
        simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using h
  · by_cases hac : a ≤ c
    · apply grid_xy_swap
      apply sorted_small_boxes_coverable b a c (by omega) hac
      simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using h
    · by_cases hbc : b ≤ c
      · apply grid_xy_swap
        apply grid_yz_swap
        apply sorted_small_boxes_coverable b c a hbc (by omega)
        simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using h
      · apply grid_xy_swap
        apply grid_yz_swap
        apply grid_xy_swap
        apply sorted_small_boxes_coverable c b a (by omega) (by omega)
        simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using h

-- Transfer grid assignments to arbitrary finite color lists via their indices.
def reindex (A B C : List Nat) (t : Triple) : Triple := (A.idxOf t.1,B.idxOf t.2.1,C.idxOf t.2.2)

def FullBox (P : List Triple) : Prop := ∃ A B C : List Nat,
  A.Nodup ∧ B.Nodup ∧ C.Nodup ∧ ∀ t : Triple, t ∈ P ↔ t.1 ∈ A ∧ t.2.1 ∈ B ∧ t.2.2 ∈ C

theorem idxOf_inj_mem {A : List Nat} {x y : Nat} (hx : x ∈ A) (hy : y ∈ A)
    (h : A.idxOf x = A.idxOf y) : x = y := by
  have h1 := List.getElem_idxOf (List.idxOf_lt_length_of_mem hx)
  have h2 := List.getElem_idxOf (List.idxOf_lt_length_of_mem hy)
  grind

theorem reindex_inj (A B C : List Nat) (t u : Triple)
    (ht : t.1 ∈ A ∧ t.2.1 ∈ B ∧ t.2.2 ∈ C)
    (hu : u.1 ∈ A ∧ u.2.1 ∈ B ∧ u.2.2 ∈ C)
    (h : reindex A B C t = reindex A B C u) : t = u := by
  rcases t with ⟨x,y,z⟩
  rcases u with ⟨x',y',z'⟩
  simp [reindex] at h
  exact Prod.ext (idxOf_inj_mem ht.1 hu.1 h.1)
    (Prod.ext (idxOf_inj_mem ht.2.1 hu.2.1 h.2.1) (idxOf_inj_mem ht.2.2 hu.2.2 h.2.2))

theorem reindex_slot (A B C : List Nat) (t u : Triple) (i j : Fin 3)
    (h : slot t i = slot u j) : slot (reindex A B C t) i = slot (reindex A B C u) j := by
  rcases t with ⟨x,y,z⟩
  rcases u with ⟨x',y',z'⟩
  rcases fin3_cases i with hi | hi | hi <;> rcases fin3_cases j with hj | hj | hj <;>
    simp [hi,hj,slot,reindex] at h ⊢ <;> grind

theorem transfer_grid (P : List Triple) (A B C : List Nat)
    (hmem : ∀ t ∈ P, t.1 ∈ A ∧ t.2.1 ∈ B ∧ t.2.2 ∈ C)
    (h : GridCoverable A.length B.length C.length) : Coverable P := by
  obtain ⟨f,hf⟩ := h
  refine ⟨fun t => f (reindex A B C t), ?_⟩
  intro t u ht hu he
  have ht' := hmem t ht
  have hu' := hmem u hu
  have gt : InGrid A.length B.length C.length (reindex A B C t) :=
    ⟨List.idxOf_lt_length_of_mem ht'.1,List.idxOf_lt_length_of_mem ht'.2.1,List.idxOf_lt_length_of_mem ht'.2.2⟩
  have gu : InGrid A.length B.length C.length (reindex A B C u) :=
    ⟨List.idxOf_lt_length_of_mem hu'.1,List.idxOf_lt_length_of_mem hu'.2.1,List.idxOf_lt_length_of_mem hu'.2.2⟩
  exact reindex_inj A B C t u ht' hu' (hf _ _ gt gu (reindex_slot A B C _ _ _ _ he))

def productList (A B C : List Nat) : List Triple :=
  A.flatMap fun a => B.flatMap fun b => C.map fun c => (a,b,c)

theorem mem_productList (A B C : List Nat) (t : Triple) :
    t ∈ productList A B C ↔ t.1 ∈ A ∧ t.2.1 ∈ B ∧ t.2.2 ∈ C := by
  rcases t with ⟨x,y,z⟩
  simp [productList]
  grind

theorem length_productList (A B C : List Nat) :
    (productList A B C).length = A.length*B.length*C.length := by
  simp [productList,List.length_flatMap,List.map_const',List.sum_replicate_nat,Nat.mul_assoc]

theorem nodup_productList (A B C : List Nat) (ha : A.Nodup) (hb : B.Nodup) (hc : C.Nodup) :
    (productList A B C).Nodup := by
  unfold productList
  rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
  constructor
  · intro a _
    rw [List.pairwise_flatMap]
    constructor
    · intro b _
      rw [List.pairwise_map]
      apply hc.imp
      intro c c' hne he
      exact hne (congrArg (fun t : Triple => t.2.2) he)
    · apply hb.imp
      intro b b' hne t ht u hu he
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp ht
      obtain ⟨c',_,rfl⟩ := List.mem_map.mp hu
      exact hne (congrArg (fun t : Triple => t.2.1) he)
  · apply ha.imp
    intro a a' hne t ht u hu he
    obtain ⟨b,_,hbt⟩ := List.mem_flatMap.mp ht
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp hbt
    obtain ⟨b',_,hbu⟩ := List.mem_flatMap.mp hu
    obtain ⟨c',_,rfl⟩ := List.mem_map.mp hbu
    exact hne (congrArg (fun t : Triple => t.1) he)

theorem color_mem_support (P : List Triple) (t : Triple) (ht : t ∈ P) :
    t.1 ∈ support P ∧ t.2.1 ∈ support P ∧ t.2.2 ∈ support P := by
  unfold support
  simp only [List.mem_eraseDups]
  exact ⟨List.mem_flatMap_of_mem ht (by simp),List.mem_flatMap_of_mem ht (by simp),List.mem_flatMap_of_mem ht (by simp)⟩

-- The exact source setting: a proper full product of arbitrary finite color
-- sets, not just a numerical model with disjoint sides assumed in advance.
theorem proper_fullbox_cost_le45_coverable (P : List Triple) (hp : ∀ t ∈ P, proper t)
    (hb : FullBox P) (hcost : P.length + (support P).length ≤ 45) : Coverable P := by
  by_cases hempty : P = []
  · subst P
    exact ⟨fun _ => 0, by simp⟩
  obtain ⟨A,B,C,ha,hb,hc,hmem⟩ := hb
  obtain ⟨t,ht⟩ := List.exists_mem_of_ne_nil P hempty
  have ht' := (hmem t).mp ht
  have disAB : ∀ a ∈ A, ∀ b ∈ B, a ≠ b := by
    intro a hA b hB
    exact (hp (a,b,t.2.2) ((hmem _).mpr ⟨hA,hB,ht'.2.2⟩)).1
  have disAC : ∀ a ∈ A, ∀ c ∈ C, a ≠ c := by
    intro a hA c hC
    exact (hp (a,t.2.1,c) ((hmem _).mpr ⟨hA,ht'.2.1,hC⟩)).2.1
  have disBC : ∀ b ∈ B, ∀ c ∈ C, b ≠ c := by
    intro b hB c hC
    exact (hp (t.1,b,c) ((hmem _).mpr ⟨ht'.1,hB,hC⟩)).2.2
  have hnd : (A ++ B ++ C).Nodup := by
    rw [List.nodup_append,List.nodup_append]
    refine ⟨⟨ha,hb,disAB⟩,hc,?_⟩
    intro a hA c hC
    rcases List.mem_append.mp hA with hA | hA
    · exact disAC a hA c hC
    · exact disBC a hA c hC
  have hsub : A ++ B ++ C ⊆ support P := by
    intro a hA
    rcases List.mem_append.mp hA with hAB | hC
    · rcases List.mem_append.mp hAB with hA | hB
      · exact (color_mem_support P (a,t.2.1,t.2.2) ((hmem _).mpr ⟨hA,ht'.2.1,ht'.2.2⟩)).1
      · exact (color_mem_support P (t.1,a,t.2.2) ((hmem _).mpr ⟨ht'.1,hB,ht'.2.2⟩)).2.1
    · exact (color_mem_support P (t.1,t.2.1,a) ((hmem _).mpr ⟨ht'.1,ht'.2.1,hC⟩)).2.2
  have hslen := List.Nodup.length_le_of_subset hnd hsub
  simp only [List.length_append] at hslen
  have hprodsub : productList A B C ⊆ P := by
    intro u hu
    exact (hmem u).mpr ((mem_productList A B C u).mp hu)
  have hplen := List.Nodup.length_le_of_subset (nodup_productList A B C ha hb hc) hprodsub
  rw [length_productList] at hplen
  have hs : A.length*B.length*C.length+A.length+B.length+C.length ≤ 45 := by omega
  exact transfer_grid P A B C (fun u hu => (hmem u).mp hu) (small_boxes_coverable _ _ _ hs)

theorem proper_fullbox_noncoverable_cost_ge46 (P : List Triple) (hp : ∀ t ∈ P, proper t)
    (hb : FullBox P) (hn : ¬ Coverable P) : 46 ≤ P.length + (support P).length := by
  by_cases h : 46 ≤ P.length + (support P).length
  · exact h
  · exact False.elim (hn (proper_fullbox_cost_le45_coverable P hp hb (by omega)))

-- A standalone kernel-checked counterexample to universal full-box extremality.
-- No global lower bound on C_3 is needed for this particular original question.
theorem box_extremality_counterexample : ∃ P : List Triple,
    P.Nodup ∧ (∀ t ∈ P, proper t) ∧ ¬ Coverable P ∧
    ∀ Q : List Triple, Q.Nodup → (∀ t ∈ Q, proper t) → FullBox Q → ¬ Coverable Q →
      P.length + (support P).length < Q.length + (support Q).length := by
  refine ⟨witness,by decide,witness_proper,witness_not_coverable,?_⟩
  intro Q _ hp hb hn
  rw [witness_cost]
  have h := proper_fullbox_noncoverable_cost_ge46 Q hp hb hn
  omega

#print axioms cardinal_obstruction
#print axioms witness_not_coverable
#print axioms witness_cost
#print axioms witness_proper
#print axioms grid235
#print axioms grid244
#print axioms grid333
#print axioms sorted_small_boxes_coverable
#print axioms proper_fullbox_noncoverable_cost_ge46
#print axioms box_extremality_counterexample
end BookC3Independent114
