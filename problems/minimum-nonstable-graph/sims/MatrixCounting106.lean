import Std

/-! Independent exact combinatorial bridge for the sparse-cover census.
No mathematical root/stability axiom is assumed here. -/
namespace MatrixCounting106

/-- The sublists indexed by all choices of positions. On a nodup vertex
list each one is exactly one ordinary subset in the given order. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (x :: ·)

def choose : Nat → Nat → Nat
  | 0, k => if k = 0 then 1 else 0
  | _n+1, 0 => 1
  | n+1, k+1 => choose n (k+1) + choose n k

def countLen {α : Type} (xs : List (List α)) (k : Nat) : Nat :=
  (xs.filter fun s => s.length == k).length

theorem filter_subsets {α : Type} (p : α → Bool) (xs : List α) :
    (subsets xs).filter (fun s => s.all p) = subsets (xs.filter p) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a <;>
      simp [subsets, List.filter_append, List.filter_map, List.all_cons, hp, ih,
        Function.comp_def]

@[simp] theorem countLen_append {α : Type} (xs ys : List (List α)) (k : Nat) :
    countLen (xs ++ ys) k = countLen xs k + countLen ys k := by
  simp [countLen, List.filter_append]

theorem countLen_cons_zero {α : Type} (xs : List (List α)) (a : α) :
    countLen (xs.map (a :: ·)) 0 = 0 := by
  simp [countLen, List.filter_map, Function.comp_def]

theorem countLen_cons_succ {α : Type} (xs : List (List α)) (a : α) (k : Nat) :
    countLen (xs.map (a :: ·)) (k+1) = countLen xs k := by
  simp [countLen, List.filter_map, Function.comp_def]

theorem count_subsets {α : Type} (xs : List α) (k : Nat) :
    countLen (subsets xs) k = choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons a xs ih =>
    cases k with
    | zero =>
      simp [subsets, countLen_cons_zero, ih, choose]
      cases xs.length <;> rfl
    | succ k => simp [subsets, countLen_cons_succ, ih, choose]

theorem all_subsets_le {α : Type} (xs : List α) (s : List α) (hs : s ∈ subsets xs) :
    s.length ≤ xs.length := by
  induction xs generalizing s with
  | nil => simp [subsets] at hs; subst s; simp
  | cons a xs ih =>
    simp only [subsets, List.mem_append, List.mem_map] at hs
    rcases hs with h | ⟨u, hu, rfl⟩
    · have h' := ih s h; simp; omega
    · have h' := ih u hu; simp; omega

theorem self_mem_subsets {α : Type} (xs : List α) : xs ∈ subsets xs := by
  induction xs with
  | nil => simp [subsets]
  | cons a xs ih =>
    simp only [subsets, List.mem_append, List.mem_map]
    exact Or.inr ⟨xs, ih, rfl⟩

/-- Every selected core vertex must avoid every selected exterior vertex. -/
def free {α β : Type} (cross : α → β → Bool) (s : List β) (a : α) : Bool :=
  s.all fun b => !cross a b

/-- Independent exterior set in the induced graph. For symmetric loopless
adjacency this is exactly absence of an edge among the selected vertices. -/
def indep {β : Type} (adj : β → β → Bool) : List β → Bool
  | [] => true
  | b::bs => (bs.all fun c => !adj b c) && indep adj bs

def coreChoices {α β : Type} (A : List α) (cross : α → β → Bool) (S : List β) :=
  (subsets A).filter (fun B => B.all (free cross S))

theorem exact_core_choices {α β : Type} (A : List α) (cross : α → β → Bool) (S : List β) :
    coreChoices A cross S = subsets (A.filter (free cross S)) :=
  filter_subsets (free cross S) A

def graphSets {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) : List (List α × List β) :=
  ((subsets T).filter (indep adj)).flatMap fun S =>
    (coreChoices A cross S).map fun B => (B, S)

def graphCoeff {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) (k : Nat) : Nat :=
  ((graphSets A T cross adj).filter (fun p => p.1.length + p.2.length == k)).length

theorem filter_length_flatMap {α β : Type} (xs : List α) (f : α → List β) (p : β → Bool) :
    ((xs.flatMap f).filter p).length = (xs.map fun x => ((f x).filter p).length).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [List.flatMap_cons, List.filter_append, ih]

theorem shifted_core_count {α β : Type} (A : List α) (S : List β) (cross : α → β → Bool) (k : Nat) :
    (((coreChoices A cross S).map (fun B => (B,S))).filter
      (fun p => p.1.length + p.2.length == k)).length =
      if S.length ≤ k then choose (A.filter (free cross S)).length (k-S.length) else 0 := by
  rw [exact_core_choices]
  by_cases h : S.length ≤ k
  · simp only [h, ite_true, List.filter_map, List.length_map, Function.comp_def]
    rw [← count_subsets]
    unfold countLen
    congr 1
    apply List.filter_congr
    intro B _
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    omega
  · simp only [h, ite_false, List.filter_map, List.length_map, Function.comp_def]
    have he : (subsets (A.filter (free cross S))).filter
        (fun B => B.length + S.length == k) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro B _
      simp only [beq_iff_eq]
      omega
    rw [he]; rfl

/-- Literal coefficient identity for a graph with an independent core A.
This counts all independent subsets, not just maximal ones. -/
theorem graph_coefficient_formula {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) (k : Nat) :
    graphCoeff A T cross adj k =
      (((subsets T).filter (indep adj)).map fun S =>
        if S.length ≤ k then choose (A.filter (free cross S)).length (k-S.length) else 0).sum := by
  unfold graphCoeff graphSets
  rw [filter_length_flatMap]
  congr 1
  apply List.map_congr_left
  intro S _
  exact shifted_core_count A S cross k

/-- Exact maximum-independent-set check used before evaluating a packed
coefficient vector. -/
theorem maximum_core_iff {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) :
    (∀ p ∈ graphSets A T cross adj, p.1.length + p.2.length ≤ A.length) ↔
    (∀ S ∈ (subsets T).filter (indep adj),
      (A.filter (free cross S)).length + S.length ≤ A.length) := by
  constructor
  · intro h S hs
    apply h ((A.filter (free cross S)),S)
    unfold graphSets
    apply List.mem_flatMap.mpr
    refine ⟨S,hs,?_⟩
    apply List.mem_map.mpr
    refine ⟨A.filter (free cross S), ?_, rfl⟩
    rw [exact_core_choices]
    exact self_mem_subsets _
  · intro h p hp
    unfold graphSets at hp
    obtain ⟨S,hs,hp⟩ := List.mem_flatMap.mp hp
    obtain ⟨B,hB,rfl⟩ := List.mem_map.mp hp
    rw [exact_core_choices] at hB
    have hb := all_subsets_le (A.filter (free cross S)) B hB
    have hh := h S hs
    simp; omega

/-- Exact enumeration of positional sublists. -/
theorem mem_subsets_iff {α : Type} (xs s : List α) :
    s ∈ subsets xs ↔ s.Sublist xs := by
  induction xs generalizing s with
  | nil => simp [subsets]
  | cons a xs ih =>
    simp [subsets, List.sublist_cons_iff, ih, eq_comm, and_comm]

theorem subsets_nodup {α : Type} (xs : List α) (h : xs.Nodup) :
    (subsets xs).Nodup := by
  induction xs with
  | nil => simp [subsets]
  | cons a xs ih =>
    obtain ⟨ha,hx⟩ := List.nodup_cons.mp h
    have hn := ih hx
    rw [subsets, List.nodup_append]
    refine ⟨hn, ?_, ?_⟩
    · change List.Pairwise (· ≠ ·) (List.map (a :: ·) (subsets xs))
      rw [List.pairwise_map]
      exact hn.imp (fun h => fun he => h (List.cons.inj he).2)
    · intro u hu v hv he
      obtain ⟨w,_,rfl⟩ := List.mem_map.mp hv
      subst u
      exact ha ((mem_subsets_iff xs (a :: w)).mp hu |>.subset (by simp))

/-- The selected vertices of a literal graph are the disjoint union of
its two shores; no edges occur inside the first shore. -/
def fullAdj {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool) :
    Sum α β → Sum α β → Bool
  | .inl _, .inl _ => false
  | .inl a, .inr b => cross a b
  | .inr b, .inl a => cross a b
  | .inr b, .inr c => adj b c

def join {α β : Type} (B : List α) (S : List β) : List (Sum α β) :=
  B.map Sum.inl ++ S.map Sum.inr

theorem indep_iff_pairwise {β : Type} (adj : β → β → Bool) (S : List β) :
    indep adj S = true ↔ S.Pairwise (fun b c => adj b c = false) := by
  induction S with
  | nil => simp [indep]
  | cons b S ih => simp [indep, List.pairwise_cons, List.all_eq_true, ih]

theorem full_indep_iff {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool)
    (B : List α) (S : List β) :
    (join B S).Pairwise (fun x y => fullAdj cross adj x y = false) ↔
    indep adj S = true ∧ B.all (free cross S) = true := by
  rw [indep_iff_pairwise]
  have hb : B.Pairwise (fun _ _ => True) := by
    induction B with
    | nil => simp
    | cons b B ih => simp [List.pairwise_cons, ih]
  simp [join, List.pairwise_append, List.pairwise_map, fullAdj, free, List.all_eq_true, hb]

/-- This is the exact independent-set predicate of the ordinary graph on
A ⊔ T, not merely a sufficient condition for its coefficient tuple. -/
theorem graph_member_literal {α β : Type} (A B : List α) (T S : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) :
    (B,S) ∈ graphSets A T cross adj ↔
    B.Sublist A ∧ S.Sublist T ∧
      (join B S).Pairwise (fun x y => fullAdj cross adj x y = false) := by
  rw [full_indep_iff]
  constructor
  · intro h
    obtain ⟨S',hS,hp⟩ := List.mem_flatMap.mp h
    obtain ⟨B',hB,he⟩ := List.mem_map.mp hp
    cases he
    rw [List.mem_filter, mem_subsets_iff] at hS
    unfold coreChoices at hB
    rw [List.mem_filter, mem_subsets_iff] at hB
    exact ⟨hB.1,hS.1,hS.2,hB.2⟩
  · rintro ⟨hB,hS,hI,hC⟩
    apply List.mem_flatMap.mpr
    refine ⟨S, List.mem_filter.mpr ⟨(mem_subsets_iff T S).mpr hS,hI⟩, ?_⟩
    apply List.mem_map.mpr
    exact ⟨B,List.mem_filter.mpr ⟨(mem_subsets_iff A B).mpr hB,hC⟩,rfl⟩

theorem paired_flatmap_nodup {α β : Type} (xs : List β) (f : β → List α)
    (hx : xs.Nodup) (hf : ∀ s ∈ xs, (f s).Nodup) :
    (xs.flatMap fun s => (f s).map fun b => (b,s)).Nodup := by
  induction xs with
  | nil => simp
  | cons s xs ih =>
    obtain ⟨hs,hx⟩ := List.nodup_cons.mp hx
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_,ih hx (fun u hu => hf u (by simp [hu])),?_⟩
    · change List.Pairwise (· ≠ ·) ((f s).map fun b => (b,s))
      rw [List.pairwise_map]
      exact (hf s (by simp)).imp (fun h => fun he => h (Prod.mk.inj he).1)
    · intro p hp q hq he
      obtain ⟨b,_,rfl⟩ := List.mem_map.mp hp
      obtain ⟨u,hu,hq⟩ := List.mem_flatMap.mp hq
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp hq
      exact hs ((Prod.mk.inj he).2 ▸ hu)

theorem graph_sets_nodup {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool)
    (hA : A.Nodup) (hT : T.Nodup) : (graphSets A T cross adj).Nodup := by
  apply paired_flatmap_nodup
  · exact (subsets_nodup T hT).filter _
  · intro S _
    exact (subsets_nodup A hA).filter _

/-- Disjoint graph shores make the ordered list representation injective. -/
def takeA {α β : Type} : Sum α β → Option α
  | .inl a => some a
  | .inr _ => none

def takeT {α β : Type} : Sum α β → Option β
  | .inl _ => none
  | .inr b => some b

@[simp] theorem takeA_join {α β : Type} (B : List α) (S : List β) :
    (join B S).filterMap takeA = B := by
  have h : (S.map (Sum.inr : β → Sum α β)).filterMap takeA = [] := by
    induction S with
    | nil => rfl
    | cons b S ih => simp [takeA]
  simp [join, List.filterMap_append, h, List.filterMap_map, Function.comp_def, takeA]

@[simp] theorem takeT_join {α β : Type} (B : List α) (S : List β) :
    (join B S).filterMap takeT = S := by
  have h : (B.map (Sum.inl : α → Sum α β)).filterMap takeT = [] := by
    induction B with
    | nil => rfl
    | cons a B ih => simp [takeT]
  simp [join, List.filterMap_append, h, List.filterMap_map, Function.comp_def, takeT]

theorem join_injective {α β : Type} (p q : List α × List β)
    (h : join p.1 p.2 = join q.1 q.2) : p = q := by
  apply Prod.ext
  · have he := congrArg (List.filterMap takeA) h; simpa using he
  · have he := congrArg (List.filterMap takeT) h; simpa using he

/-- Upper bound on every coefficient, needed for lossless 16-bit SIMD
addition. It follows by an injection into all subsets of the literal
n-vertex universe, not by inspecting the observed final coefficients. -/
theorem graph_coeff_bound {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool) (k : Nat)
    (hA : A.Nodup) (hT : T.Nodup) :
    graphCoeff A T cross adj k ≤ choose (A.length+T.length) k := by
  let P := (graphSets A T cross adj).filter (fun p => p.1.length + p.2.length == k)
  let U := (subsets (join A T)).filter (fun s => s.length == k)
  let F := fun (p : List α × List β) => join p.1 p.2
  have hn : (P.map F).Nodup := by
    change List.Pairwise (· ≠ ·) (P.map F)
    rw [List.pairwise_map]
    exact ((graph_sets_nodup A T cross adj hA hT).filter _).imp
      (fun h => fun he => h (join_injective _ _ he))
  have hs : P.map F ⊆ U := by
    intro s hs
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hs
    obtain ⟨hp,hk⟩ := List.mem_filter.mp hp
    obtain ⟨hb,ht,_⟩ := (graph_member_literal A p.1 T p.2 cross adj).mp hp
    apply List.mem_filter.mpr
    refine ⟨(mem_subsets_iff _ _).mpr ((hb.map Sum.inl).append (ht.map Sum.inr)),?_⟩
    simpa [F,join] using hk
  have hlen := hn.length_le_of_subset hs
  simp only [List.length_map] at hlen
  have hu : U.length = choose (A.length+T.length) k := by
    change countLen (subsets (join A T)) k = _
    rw [count_subsets]
    simp [join]
  rw [hu] at hlen
  exact hlen

/-- For the exact order-17 census, every possible coefficient fits a
16-bit unsigned lane. The all-subset bound also bounds every partial
sum of disjoint contributions. -/
theorem choose17_lane : ∀ k : Fin 18, choose 17 k.val < 65536 := by decide

/-- The selected exterior vertices form an independent set, so their
union of cross neighborhoods has size at least their own size whenever A
is a maximum independent set. This is the Hall prune at e=0. -/
theorem filter_complement_length {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : p a <;> simp [h] <;> omega

theorem hall_necessary {α β : Type} (A : List α) (T : List β)
    (cross : α → β → Bool) (adj : β → β → Bool)
    (hmax : ∀ p ∈ graphSets A T cross adj, p.1.length+p.2.length ≤ A.length)
    (S : List β) (hS : S.Sublist T) (hI : indep adj S = true) :
    S.length ≤ (A.filter (fun a => !free cross S a)).length := by
  have h := (maximum_core_iff A T cross adj).mp hmax S
    (List.mem_filter.mpr ⟨(mem_subsets_iff T S).mpr hS,hI⟩)
  have he := filter_complement_length (free cross S) A
  omega

/-- Reachability via an arbitrary relation, including the zero-edge walk. -/
inductive Reach {α : Type} (R : α → α → Prop) (a : α) : α → Prop where
  | refl : Reach R a a
  | step {x y} : Reach R a x → R x y → Reach R a y

def allCuts {α : Type} (R : α → α → Prop) (a : α) : Prop :=
  ∀ S : α → Prop, ¬S a → (∃ x, S x) →
    ∃ u v, ¬S u ∧ S v ∧ R u v

/-- The cut test is exact. In a finite undirected graph it suffices to
check nonempty sides excluding a designated root, as in the bitmask code. -/
theorem reach_iff_cuts {α : Type} (R : α → α → Prop) (a : α) :
    (∀ x, Reach R a x) ↔ allCuts R a := by
  classical
  constructor
  · intro h S ha ⟨x,hx⟩
    apply Classical.byContradiction
    intro hn
    have no : ∀ {u v}, ¬S u → R u v → ¬S v := by
      intro u v hu huv hv
      exact hn ⟨u,v,hu,hv,huv⟩
    have every : ∀ {y}, Reach R a y → ¬S y := by
      intro y hy
      induction hy with
      | refl => exact ha
      | step _ he ih => exact no ih he
    exact every (h x) hx
  · intro h x
    apply Classical.byContradiction
    intro hx
    let S := fun y => ¬Reach R a y
    have hroot : ¬S a := fun hh => hh Reach.refl
    obtain ⟨u,v,hu,hv,he⟩ := h S hroot ⟨x,hx⟩
    have hru : Reach R a u := Classical.byContradiction hu
    exact hv (.step hru he)

def projAdj {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool)
    (b c : β) : Prop :=
    adj b c = true ∨ ∃ a, cross a b = true ∧ cross a c = true

def gRel {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool) :=
  fun (u v : Sum α β) => fullAdj cross adj u v = true

/-- Every graph walk with exterior start projects to a walk in the
exterior graph augmented by pairs sharing a core neighbor. -/
theorem project_walk {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool)
    (root : β) (v : Sum α β) (h : Reach (gRel cross adj) (.inr root) v) :
    match v with
    | .inl a => ∃ b, cross a b = true ∧ Reach (projAdj cross adj) root b
    | .inr b => Reach (projAdj cross adj) root b := by
  induction h with
  | refl => exact Reach.refl
  | @step u v hu he ih =>
    cases u <;> cases v
    · simp [gRel,fullAdj] at he
    · obtain ⟨b,hb,hr⟩ := ih
      exact .step hr (Or.inr ⟨_,hb,he⟩)
    · exact ⟨_,he,ih⟩
    · exact .step ih (Or.inl he)

theorem lift_walk {α β : Type} (cross : α → β → Bool) (adj : β → β → Bool)
    (root b : β) (h : Reach (projAdj cross adj) root b) :
    Reach (gRel cross adj) (.inr root) (.inr b) := by
  induction h with
  | refl => exact Reach.refl
  | @step x y _ he ih =>
    rcases he with he | ⟨a,ha,hb⟩
    · exact .step ih he
    · have hmid : Reach (gRel cross adj) (Sum.inr root) (Sum.inl a) :=
        .step ih (show gRel cross adj (Sum.inr x) (Sum.inl a) from ha)
      exact .step hmid (show gRel cross adj (Sum.inl a) (Sum.inr y) from hb)

/-- The exact connectivity filter. All core vertices have a nonempty
cross neighborhood (necessary in a connected graph of order >1). -/
theorem full_connectivity_iff_projection {α β : Type}
    (cross : α → β → Bool) (adj : β → β → Bool) (root : β)
    (hneigh : ∀ a, ∃ b, cross a b = true) :
    (∀ v, Reach (gRel cross adj) (.inr root) v) ↔
    allCuts (projAdj cross adj) root := by
  rw [← reach_iff_cuts]
  constructor
  · intro h b
    exact project_walk cross adj root (.inr b) (h _)
  · intro h v
    cases v with
    | inr b => exact lift_walk cross adj root b (h b)
    | inl a =>
      obtain ⟨b,hb⟩ := hneigh a
      exact .step (lift_walk cross adj root b (h b)) hb

/-- Positive row rescaling changes a Routh numerator by a positive common
factor; no rational division or floating point is involved. -/
theorem routh_rescale (a0 a1 b0 b1 u v : Int) :
    (v*b0)*(u*a1) - (u*a0)*(v*b1) = (u*v)*(b0*a1-a0*b1) := by
  simp [Int.mul_sub, Int.mul_comm, Int.mul_left_comm]

/-- Prefix blocks: if two sorted binary row numbers agree before the
next bit, that next bit is decreasing. `w` is the power of two below it. -/
theorem prefix_bit_decreasing (x y w : Nat) (_hw : 0 < w) (hxy : y ≤ x)
    (hpre : (x / w) / 2 = (y / w) / 2) : (y / w) % 2 ≤ (x / w) % 2 := by
  have h := Nat.div_le_div_right (c := w) hxy
  omega

#print axioms filter_subsets
#print axioms count_subsets
#print axioms graph_coefficient_formula
#print axioms maximum_core_iff
#print axioms graph_member_literal
#print axioms graph_sets_nodup
#print axioms graph_coeff_bound
#print axioms hall_necessary
#print axioms reach_iff_cuts
#print axioms full_connectivity_iff_projection
#print axioms choose17_lane
#print axioms routh_rescale
#print axioms prefix_bit_decreasing
end MatrixCounting106
