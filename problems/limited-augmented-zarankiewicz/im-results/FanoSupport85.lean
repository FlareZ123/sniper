import Std
namespace FanoSupport85

abbrev Cell := Fin 9 × Fin 7
abbrev Edge := Cell × Cell

def rowMasks : List Nat := [3,5,6,25,97,42,82,76,52]
def base (c : Cell) : Bool := (rowMasks[c.1.val]!).testBit c.2.val

def ends {α : Type} (es : List (α × α)) : List α :=
  es.flatMap (fun e => [e.1,e.2])

def Legal (O : Cell → Prop) (e : Edge) : Prop :=
  (e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬ (O (e.1.1,e.2.2) ∧ O (e.2.1,e.1.2))) ∧
  ∀ k : Fin 9, ∀ l : Fin 7,
    k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
    ¬ (O (k,l) ∧ O (k,e.1.2) ∧ O (k,e.2.2) ∧ O (e.1.1,l) ∧ O (e.2.1,l))

def Pattern (e : Edge) (f : List Cell) : Prop :=
  (e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 ∧ f = [(e.1.1,e.2.2),(e.2.1,e.1.2)]) ∨
  ∃ k : Fin 9, ∃ l : Fin 7,
    k ≠ e.1.1 ∧ k ≠ e.2.1 ∧ l ≠ e.1.2 ∧ l ≠ e.2.2 ∧
    f = [(k,l),(k,e.1.2),(k,e.2.2),(e.1.1,l),(e.2.1,l)]

-- Literal strict C2/C3, including degenerate pairs, is exactly pattern avoidance.
theorem legal_iff_patterns (O : Cell → Prop) (e : Edge) :
    Legal O e ↔ ∀ f, Pattern e f → ¬ ∀ c ∈ f, O c := by
  constructor
  · intro h f hp hf
    rcases hp with ⟨hi,hj,rfl⟩ | ⟨k,l,hi,hp,hj,hq,rfl⟩
    · exact h.1 hi hj ⟨hf _ (by simp),hf _ (by simp)⟩
    · exact h.2 k l hi hp hj hq ⟨hf _ (by simp),hf _ (by simp),hf _ (by simp),hf _ (by simp),hf _ (by simp)⟩
  · intro h
    constructor
    · intro hi hj hh
      apply h _ (Or.inl ⟨hi,hj,rfl⟩)
      intro c hc
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
      rcases hc with rfl | rfl
      · exact hh.1
      · exact hh.2
    · intro k l hi hp hj hq hh
      apply h _ (Or.inr ⟨k,l,hi,hp,hj,hq,rfl⟩)
      intro c hc
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
      rcases hc with rfl | rfl | rfl | rfl | rfl
      · exact hh.1
      · exact hh.2.1
      · exact hh.2.2.1
      · exact hh.2.2.2.1
      · exact hh.2.2.2.2

-- The exact residual encoding used by the independent support search.
def residual (e : Edge) (f : List Cell) : List Cell :=
  f.filter (fun c => !base c && c != e.1 && c != e.2)

def Occupied (X : Cell → Prop) (c : Cell) : Prop := base c = true ∨ X c

theorem residual_exact (e : Edge) (f : List Cell) (X : Cell → Prop)
    (ha : X e.1) (hb : X e.2) :
    (∀ c ∈ f, Occupied X c) ↔ ∀ c ∈ residual e f, X c := by
  constructor
  · intro h c hc
    simp [residual] at hc
    rcases h c hc.1 with hbase | hx
    · simp_all
    · exact hx
  · intro h c hc
    by_cases hbase : base c = true
    · exact Or.inl hbase
    · right
      by_cases h1 : c = e.1
      · simpa [h1] using ha
      by_cases h2 : c = e.2
      · simpa [h2] using hb
      apply h c
      simp [residual,hc,hbase,h1,h2]

theorem legal_iff_residual (e : Edge) (X : Cell → Prop)
    (ha : X e.1) (hb : X e.2) :
    Legal (Occupied X) e ↔ ∀ f, Pattern e f → ¬ ∀ c ∈ residual e f, X c := by
  rw [legal_iff_patterns]
  constructor <;> intro h f hf hbad
  · exact h f hf ((residual_exact e f X ha hb).2 hbad)
  · exact h f hf ((residual_exact e f X ha hb).1 hbad)

-- A smaller residual makes any larger one redundant.
theorem discard_superset {α : Type} (X : α → Prop) (f g : List α)
    (sub : ∀ c ∈ f, c ∈ g) (ok : ¬ ∀ c ∈ f, X c) : ¬ ∀ c ∈ g, X c := by
  intro h; exact ok (fun c hc => h c (sub c hc))

-- Support assignment, isolation, and forced matching-edge propagation.
def Incident {α : Type} (x : α) (e : α × α) : Prop := x = e.1 ∨ x = e.2

theorem mem_ends_iff {α : Type} (es : List (α × α)) (x : α) :
    x ∈ ends es ↔ ∃ e ∈ es, Incident x e := by
  simp [ends, List.mem_flatMap, Incident]

theorem forced_partner {α : Type} (es ps : List (α × α)) (x : α) (p : α × α)
    (mandatory : x ∈ ends es) (sub : ∀ e ∈ es, e ∈ ps)
    (unique : ∀ e ∈ ps, Incident x e → e = p) :
    p ∈ es ∧ p.1 ∈ ends es ∧ p.2 ∈ ends es := by
  obtain ⟨e,he,hi⟩ := (mem_ends_iff es x).1 mandatory
  have eq := unique e (sub e he) hi
  subst e
  exact ⟨he,(mem_ends_iff es p.1).2 ⟨p,he,Or.inl rfl⟩,
    (mem_ends_iff es p.2).2 ⟨p,he,Or.inr rfl⟩⟩

theorem isolate_excluded {α : Type} (es ps : List (α × α)) (x : α)
    (sub : ∀ e ∈ es, e ∈ ps) (isol : ∀ e ∈ ps, ¬ Incident x e) : x ∉ ends es := by
  intro h; obtain ⟨e,he,hi⟩ := (mem_ends_iff es x).1 h
  exact isol e (sub e he) hi

theorem equal_cardinality_forces {α : Type} (mandatory support : List α)
    (nd : mandatory.Nodup) (sub : ∀ x ∈ mandatory, x ∈ support)
    (hlen : mandatory.length = support.length) : ∀ x ∈ support, x ∈ mandatory := by
  classical
  intro x hx
  apply Classical.byContradiction
  intro hn
  have hnd : (x::mandatory).Nodup := List.nodup_cons.mpr ⟨hn,nd⟩
  have hs : ∀ y ∈ x::mandatory, y ∈ support := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact sub y hy
  have h := hnd.length_le_of_subset hs
  simp only [List.length_cons] at h
  omega

theorem support_branch {α : Type} (support : List α) (x : α) :
    x ∈ support ∨ x ∉ support := Classical.em _

-- Independent literal witness, not a predicate inferred from pair-search code.
def mkCell (n : Nat) : Cell := (⟨n / 7 % 9, Nat.mod_lt _ (by decide)⟩, ⟨n % 7, Nat.mod_lt _ (by decide)⟩)
def mkEdge (e : Nat × Nat) : Edge := (mkCell e.1, mkCell e.2)
def witness : List Edge := ([(2,47),(14,62),(11,22),(29,44),(17,53),(31,56),(3,54),(12,41)] : List (Nat × Nat)).map mkEdge

def Admissible (es : List Edge) : Prop :=
  (ends es).Nodup ∧ (∀ c ∈ ends es, base c = false) ∧
  ∀ e ∈ es, Legal (Occupied (fun c => c ∈ ends es)) e

instance (es : List Edge) (c : Cell) : Decidable (Occupied (fun c => c ∈ ends es) c) := by
  unfold Occupied; infer_instance
instance (O : Cell → Prop) [∀ c, Decidable (O c)] (e : Edge) : Decidable (Legal O e) := by
  unfold Legal; infer_instance
instance (es : List Edge) : Decidable (Admissible es) := by
  unfold Admissible; infer_instance

theorem witness_eight : witness.length = 8 ∧ Admissible witness ∧
    (∀ e ∈ witness, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2) := by decide

-- Coordinate permutations preserve every literal forbidden pattern.
def mapCell (r : Fin 9 → Fin 9) (c : Fin 7 → Fin 7) (x : Cell) : Cell := (r x.1,c x.2)
def mapEdge (r : Fin 9 → Fin 9) (c : Fin 7 → Fin 7) (e : Edge) : Edge :=
  (mapCell r c e.1,mapCell r c e.2)

theorem legal_transport (r : Fin 9 → Fin 9) (c : Fin 7 → Fin 7)
    (rs : ∀ i, ∃ j, r j = i) (cs : ∀ i, ∃ j, c j = i)
    (O O' : Cell → Prop) (hO : ∀ i j, O' (r i,c j) ↔ O (i,j))
    (e : Edge) (h : Legal O e) : Legal O' (mapEdge r c e) := by
  constructor
  · intro hi hj hh
    apply h.1 (fun eq => hi (congrArg r eq)) (fun eq => hj (congrArg c eq))
    exact ⟨(hO _ _).1 hh.1,(hO _ _).1 hh.2⟩
  · intro k l hi hp hj hq hh
    obtain ⟨k',rfl⟩ := rs k
    obtain ⟨l',rfl⟩ := cs l
    apply h.2 k' l' (fun eq => hi (congrArg r eq)) (fun eq => hp (congrArg r eq))
      (fun eq => hj (congrArg c eq)) (fun eq => hq (congrArg c eq))
    exact ⟨(hO _ _).1 hh.1,(hO _ _).1 hh.2.1,(hO _ _).1 hh.2.2.1,
      (hO _ _).1 hh.2.2.2.1,(hO _ _).1 hh.2.2.2.2⟩

-- All possible two-element column subsets, encoded by bit masks.
def pairMasks : List Nat := [3,5,9,17,33,65,6,10,18,34,66,12,20,36,68,24,40,72,48,80,96]
def mask (i : Fin 21) : Nat := pairMasks[i.val]!
def maskCard (x : Nat) : Nat := (List.finRange 7).countP (fun i => x.testBit i.val)
def incBit (i : Fin 7) (x : Nat) : Nat := if x.testBit i.val then 1 else 0

-- The three doubles must be a triangle: their even column degrees imply
-- their union has exactly three vertices. The input pair masks are distinct.
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem three_even_edges_triangle : ∀ i j k : Fin 21,
    i ≠ j → i ≠ k → j ≠ k →
    (∀ v : Fin 7, (incBit v (mask i) + incBit v (mask j) + incBit v (mask k)) % 2 = 0) →
    maskCard (mask i ||| mask j ||| mask k) = 3 := by decide

-- Every mask of size two on seven columns occurs in the enumeration.
set_option maxHeartbeats 0 in
theorem pair_masks_complete : ∀ m : Fin 128,
    maskCard m.val = 2 → ∃ i : Fin 21, mask i = m.val := by decide

#print axioms legal_iff_patterns
#print axioms residual_exact
#print axioms legal_iff_residual
#print axioms discard_superset
#print axioms mem_ends_iff
#print axioms forced_partner
#print axioms isolate_excluded
#print axioms equal_cardinality_forces
#print axioms support_branch
#print axioms witness_eight
#print axioms legal_transport
#print axioms three_even_edges_triangle
#print axioms pair_masks_complete
end FanoSupport85
