import Std

/-! Independent formalization of the uniform-cover/matroid-exchange bridge.
    Uses only Lean core/Std. No matroid classification is assumed or asserted
    as a Lean theorem here. Rows are predicates on a universe; lists represent
    finite index sets (duplicates do not change the cover).
-/
namespace TotalUniformAgent22

universe u v
variable {E : Type u} {U : Type v}

abbrev Row (E : Type u) (U : Type v) := E → U → Prop
abbrev Covered (U : Type v) := U → Prop

def empty : Covered U := fun _ => False

def step (R : Row E U) (C : Covered U) (x : E) : Covered U :=
  fun z => C z ∨ R x z

def run (R : Row E U) (C : Covered U) : List E → Covered U
  | [] => C
  | x :: xs => run R (step R C x) xs

def adds (R : Row E U) (C : Covered U) (x : E) : Prop :=
  ∃ z, R x z ∧ ¬ C z

def legal (R : Row E U) (C : Covered U) : List E → Prop
  | [] => True
  | x :: xs => adds R C x ∧ legal R (step R C x) xs

def full (C : Covered U) : Prop := ∀ z, C z

def union (R : Row E U) (xs : List E) : Covered U := run R empty xs

def closure (R : Row E U) (xs : List E) (x : E) : Prop :=
  ∀ z, R x z → union R xs z

def uniform (R : Row E U) (k : Nat) : Prop :=
  ∀ xs, legal R empty xs → full (union R xs) → xs.length = k

theorem run_append (R : Row E U) (C : Covered U) (xs ys : List E) :
    run R C (xs ++ ys) = run R (run R C xs) ys := by
  induction xs generalizing C with
  | nil => rfl
  | cons x xs ih => exact ih (step R C x)

theorem legal_append (R : Row E U) (C : Covered U) (xs ys : List E) :
    legal R C (xs ++ ys) ↔ legal R C xs ∧ legal R (run R C xs) ys := by
  induction xs generalizing C with
  | nil => simp [legal, run]
  | cons x xs ih => simp only [List.cons_append, legal, run, ih, and_assoc]

theorem run_mem (R : Row E U) (C : Covered U) (xs : List E) (z : U) :
    run R C xs z ↔ C z ∨ ∃ x, x ∈ xs ∧ R x z := by
  induction xs generalizing C with
  | nil => simp [run]
  | cons x xs ih =>
    rw [run, ih]
    simp only [step, List.mem_cons]
    constructor
    · intro h
      rcases h with (hc | hx) | ⟨y, hy, hr⟩
      · exact Or.inl hc
      · exact Or.inr ⟨x, Or.inl rfl, hx⟩
      · exact Or.inr ⟨y, Or.inr hy, hr⟩
    · intro h
      rcases h with hc | ⟨y, hy, hr⟩
      · exact Or.inl (Or.inl hc)
      · rcases hy with he | hm
        · subst y
          exact Or.inl (Or.inr hr)
        · exact Or.inr ⟨y, hm, hr⟩

theorem union_mem (R : Row E U) (xs : List E) (z : U) :
    union R xs z ↔ ∃ x, x ∈ xs ∧ R x z := by
  simp [union, run_mem, empty]

theorem step_redundant (R : Row E U) (C : Covered U) (x : E)
    (h : ¬ adds R C x) : step R C x = C := by
  classical
  funext z
  apply propext
  constructor
  · intro hz
    rcases hz with hc | hr
    · exact hc
    · apply Classical.byContradiction
      intro hn
      exact h ⟨z, hr, hn⟩
  · intro hc
    exact Or.inl hc

theorem prune (R : Row E U) (C : Covered U) (xs : List E) :
    ∃ ys : List E, legal R C ys ∧ run R C ys = run R C xs ∧ ys.length ≤ xs.length := by
  classical
  induction xs generalizing C with
  | nil => exact ⟨[], trivial, rfl, Nat.le_refl _⟩
  | cons x xs ih =>
    by_cases h : adds R C x
    · obtain ⟨ys, hl, hr, hb⟩ := ih (step R C x)
      exact ⟨x :: ys, ⟨h, hl⟩, hr, by simpa using Nat.succ_le_succ hb⟩
    · obtain ⟨ys, hl, hr, hb⟩ := ih C
      refine ⟨ys, hl, ?_, ?_⟩
      · simpa only [run, step_redundant R C x h] using hr
      · simp only [List.length_cons]; omega

theorem legal_nodup (R : Row E U) (C : Covered U) (xs : List E)
    (h : legal R C xs) : xs.Nodup := by
  induction xs generalizing C with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    simp only [legal] at h
    apply List.nodup_cons.mpr
    refine ⟨?_, ih _ h.2⟩
    intro hm
    -- Once a row is chosen its whole neighborhood stays covered.
    have aux : ∀ (ys : List E) (D : Covered U),
        (∀ z, R x z → D z) → legal R D ys → x ∉ ys := by
      intro ys
      induction ys with
      | nil => simp
      | cons y ys ih2 =>
        intro D hd hl
        simp only [legal] at hl
        intro hy
        rcases List.mem_cons.mp hy with he | hy
        · subst y
          obtain ⟨z, hr, hn⟩ := hl.1
          exact hn (hd z hr)
        · exact ih2 (step R D y) (fun z hz => Or.inl (hd z hz)) hl.2 hy
    exact aux xs (step R C x) (fun _ hz => Or.inr hz) h.2 hm

theorem closure_iff_not_adds (R : Row E U) (xs : List E) (x : E) :
    closure R xs x ↔ ¬ adds R (union R xs) x := by
  classical
  constructor
  · intro h ⟨z, hz, hn⟩
    exact hn (h z hz)
  · intro h z hz
    apply Classical.byContradiction
    intro hn
    exact h ⟨z, hz, hn⟩

theorem covers_mono (R : Row E U) (C : Covered U) (xs : List E)
    (h : full (union R xs)) : full (run R C xs) := by
  intro z
  have hz := (union_mem R xs z).mp (h z)
  exact (run_mem R C xs z).mpr (Or.inr hz)

/-- Literal finite closure exchange: y is newly spanned by adding x. -/
def exchange (R : Row E U) : Prop :=
  ∀ (s : List E) (x y : E), closure R (s ++ [x]) y →
    ¬ closure R s y → closure R (s ++ [y]) x

/-- Uniform completion forces closure exchange. The proof constructs two
    completed legal sequences with a common tail and lengths differing by 1. -/
theorem uniform_implies_exchange (R : Row E U) (all : List E)
    (hfull : full (union R all)) (k : Nat) (hu : uniform R k) : exchange R := by
  classical
  intro s x y hxy hny
  apply Classical.byContradiction
  intro hnx
  obtain ⟨t, ht, hcov, _⟩ := prune R empty s
  let C := union R s
  have hy : adds R C y := by
    apply Classical.byContradiction
    intro hn
    exact hny ((closure_iff_not_adds R s y).mpr hn)
  have hxAfter : adds R (step R C y) x := by
    apply Classical.byContradiction
    intro hn
    apply hnx
    apply (closure_iff_not_adds R (s ++ [y]) x).mpr
    simpa only [C, union, run_append, run] using hn
  have hx : adds R C x := by
    obtain ⟨z, hr, hn⟩ := hxAfter
    exact ⟨z, hr, fun hc => hn (Or.inl hc)⟩
  have same : step R (step R C y) x = step R C x := by
    funext z
    apply propext
    constructor
    · intro h
      rcases h with (hc | hyz) | hxz
      · exact Or.inl hc
      · have hz := hxy z hyz
        simpa only [union, run_append, run, step, C] using hz
      · exact Or.inr hxz
    · intro h
      rcases h with hc | hxz
      · exact Or.inl (Or.inl hc)
      · exact Or.inr hxz
  have hcov' : union R t = C := hcov
  obtain ⟨tail, hl, hr, _⟩ := prune R (step R C x) all
  have hf : full (run R (step R C x) tail) := by
    rw [hr]
    exact covers_mono R _ all hfull
  have hl1 : legal R empty (t ++ [x] ++ tail) := by
    rw [legal_append, legal_append]
    refine ⟨⟨ht, ?_⟩, ?_⟩
    · change legal R (union R t) [x]
      rw [hcov']
      exact ⟨hx, trivial⟩
    · rw [run_append]
      change legal R (step R (union R t) x) tail
      rw [hcov']
      exact hl
  have hl2 : legal R empty (t ++ [y,x] ++ tail) := by
    rw [legal_append, legal_append]
    refine ⟨⟨ht, ?_⟩, ?_⟩
    · change legal R (union R t) [y,x]
      rw [hcov']
      exact ⟨hy, hxAfter, trivial⟩
    · rw [run_append]
      change legal R (step R (step R (union R t) y) x) tail
      rw [hcov', same]
      exact hl
  have hf1 : full (union R (t ++ [x] ++ tail)) := by
    unfold union
    rw [run_append, run_append]
    change full (run R (step R (union R t) x) tail)
    rw [hcov']
    exact hf
  have hf2 : full (union R (t ++ [y,x] ++ tail)) := by
    unfold union
    rw [run_append, run_append]
    change full (run R (step R (step R (union R t) y) x) tail)
    rw [hcov', same]
    exact hf
  have h1 := hu _ hl1 hf1
  have h2 := hu _ hl2 hf2
  simp only [List.length_append, List.length_cons, List.length_nil] at h1 h2
  omega

/-- Adding a singleton to the list corresponds to a single coverage update. -/
theorem union_snoc (R : Row E U) (s : List E) (x : E) :
    union R (s ++ [x]) = step R (union R s) x := by
  simp only [union, run_append, run]

theorem step_comm (R : Row E U) (C : Covered U) (x y : E) :
    step R (step R C x) y = step R (step R C y) x := by
  funext z
  apply propext
  simp only [step]
  constructor <;> intro h
  · rcases h with (hc | hx) | hy
    · exact Or.inl (Or.inl hc)
    · exact Or.inr hx
    · exact Or.inl (Or.inr hy)
  · rcases h with (hc | hy) | hx
    · exact Or.inl (Or.inl hc)
    · exact Or.inr hy
    · exact Or.inl (Or.inr hx)

/-- Exchange yields the ordinary one-row replacement in any spanning list. -/
theorem replace_cover (R : Row E U) (he : exchange R)
    (s ys : List E) (x : E) (hx : adds R (union R s) x)
    (hf : full (run R (union R s) ys)) :
    ∃ zs : List E, zs.length + 1 = ys.length ∧
      full (run R (step R (union R s) x) zs) := by
  classical
  induction ys generalizing s with
  | nil =>
    obtain ⟨z, _, hn⟩ := hx
    exact False.elim (hn (hf z))
  | cons y ys ih =>
    by_cases hxy : closure R (s ++ [y]) x
    · have hnx : ¬ closure R s x := fun h => (closure_iff_not_adds R s x).mp h hx
      have hyx := he s y x hxy hnx
      have hsame : step R (union R s) x = step R (union R s) y := by
        funext z
        apply propext
        constructor
        · intro hz
          rcases hz with hc | hxr
          · exact Or.inl hc
          · rw [← union_snoc]
            exact hxy z hxr
        · intro hz
          rcases hz with hc | hyr
          · exact Or.inl hc
          · rw [← union_snoc]
            exact hyx z hyr
      refine ⟨ys, by simp, ?_⟩
      rw [hsame]
      exact hf
    · have hx' : adds R (union R (s ++ [y])) x := by
        apply Classical.byContradiction
        intro h
        exact hxy ((closure_iff_not_adds R (s ++ [y]) x).mpr h)
      have hf' : full (run R (union R (s ++ [y])) ys) := by
        rw [union_snoc]
        exact hf
      obtain ⟨zs, hlen, hz⟩ := ih (s ++ [y]) hx' hf'
      refine ⟨y :: zs, ?_, ?_⟩
      · simp only [List.length_cons]; omega
      · rw [run, step_comm]
        rw [union_snoc] at hz
        exact hz

/-- The greedy length bound: every legal list is no longer than any list
    spanning the same whole universe from the common prefix. -/
theorem legal_le_cover (R : Row E U) (he : exchange R)
    (s xs ys : List E) (hl : legal R (union R s) xs)
    (hf : full (run R (union R s) ys)) : xs.length ≤ ys.length := by
  induction xs generalizing s ys with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨zs, hlen, hz⟩ := replace_cover R he s ys x hl.1 hf
    have hl' : legal R (union R (s ++ [x])) xs := by
      rw [union_snoc]
      exact hl.2
    have hz' : full (run R (union R (s ++ [x])) zs) := by
      rw [union_snoc]
      exact hz
    have h := ih (s ++ [x]) zs hl' hz'
    simp only [List.length_cons]; omega

/-- Complete equivalence, not merely one implication of the cover lemma. -/
theorem exchange_iff_uniform (R : Row E U) (all : List E)
    (hfull : full (union R all)) : exchange R ↔ ∃ k, uniform R k := by
  constructor
  · intro he
    obtain ⟨t, ht, hc, _⟩ := prune R empty all
    have hf : full (union R t) := by
      unfold union; rw [hc]; exact hfull
    refine ⟨t.length, ?_⟩
    intro xs hl hfx
    have h1 := legal_le_cover R he [] xs t hl hf
    have h2 := legal_le_cover R he [] t xs ht hfx
    omega
  · intro ⟨k, hk⟩
    exact uniform_implies_exchange R all hfull k hk

/-- The source's minimum total domination number: a minimum-cardinality
    (distinct-vertex) total dominating set. -/
def isMinTotal (R : Row E U) (k : Nat) : Prop :=
  (∃ xs : List E, xs.Nodup ∧ full (union R xs) ∧ xs.length = k) ∧
  ∀ xs : List E, xs.Nodup → full (union R xs) → k ≤ xs.length

/-- The source's Grundy total domination number: a maximum legal total
    dominating sequence. -/
def isMaxTotal (R : Row E U) (k : Nat) : Prop :=
  (∃ xs : List E, legal R empty xs ∧ full (union R xs) ∧ xs.length = k) ∧
  ∀ xs : List E, legal R empty xs → full (union R xs) → xs.length ≤ k

theorem uniform_iff_source_numbers (R : Row E U) (all : List E)
    (hfull : full (union R all)) (k : Nat) :
    uniform R k ↔ isMinTotal R k ∧ isMaxTotal R k := by
  constructor
  · intro hu
    obtain ⟨t, ht, hc, _⟩ := prune R empty all
    have hf : full (union R t) := by
      unfold union; rw [hc]; exact hfull
    have hlen := hu t ht hf
    refine ⟨⟨⟨t, legal_nodup R empty t ht, hf, hlen⟩, ?_⟩,
      ⟨⟨t, ht, hf, hlen⟩, ?_⟩⟩
    · intro xs _ hfx
      obtain ⟨ys, hl, hr, hle⟩ := prune R empty xs
      have hfy : full (union R ys) := by
        unfold union; rw [hr]; exact hfx
      have hy := hu ys hl hfy
      omega
    · intro xs hl hfx
      exact Nat.le_of_eq (hu xs hl hfx)
  · intro ⟨hmin, hmax⟩ xs hl hfx
    have h1 := hmin.2 xs (legal_nodup R empty xs hl) hfx
    have h2 := hmax.2 xs hl hfx
    omega

/-- For a finite graph, the graph relation is symmetric, irreflexive, and
    every vertex has an open neighbor. `all` enumerates the entire vertex set. -/
theorem finite_graph_equivalence (R : Row E E) (all : List E)
    (henum : ∀ x : E, x ∈ all) (_hsym : ∀ x y, R x y ↔ R y x)
    (_hloop : ∀ x, ¬ R x x) (hnoiso : ∀ z, ∃ x, R x z) :
    exchange R ↔ ∃ k, isMinTotal R k ∧ isMaxTotal R k := by
  have hf : full (union R all) := by
    intro z
    obtain ⟨x, hx⟩ := hnoiso z
    exact (union_mem R all z).mpr ⟨x, henum x, hx⟩
  constructor
  · intro he
    obtain ⟨k, hk⟩ := (exchange_iff_uniform R all hf).mp he
    exact ⟨k, (uniform_iff_source_numbers R all hf k).mp hk⟩
  · intro ⟨k, hk⟩
    exact uniform_implies_exchange R all hf k ((uniform_iff_source_numbers R all hf k).mpr hk)

/-- Reversing the private witnesses of a legal list gives a legal list
    for the transposed relation, with independently prescribed exclusions. -/
theorem transpose_witnesses (R : Row E U) (C : Covered U) (D : Covered E)
    (xs : List E) (hl : legal R C xs)
    (hd : ∀ x, x ∈ xs → ¬ D x) :
    ∃ ys : List U, legal (fun y x => R x y) D ys ∧
      ys.length = xs.length ∧ (∀ y, y ∈ ys → ¬ C y) := by
  induction xs generalizing C with
  | nil => exact ⟨[], trivial, rfl, by simp⟩
  | cons x xs ih =>
    obtain ⟨z, hr, hn⟩ := hl.1
    obtain ⟨ys, hys, hlen, hy⟩ := ih (step R C x) hl.2
      (fun a ha => hd a (List.mem_cons_of_mem _ ha))
    refine ⟨ys ++ [z], ?_, by simp [hlen], ?_⟩
    · apply (legal_append _ _ _ _).mpr
      refine ⟨hys, ⟨⟨x, hr, ?_⟩, trivial⟩⟩
      intro h
      rcases (run_mem (fun y x => R x y) D ys x).mp h with hD | ⟨y, hm, hR⟩
      · exact hd x (List.mem_cons_self ..) hD
      · exact hy y hm (Or.inr hR)
    · intro y hm
      rcases List.mem_append.mp hm with hm | hm
      · exact fun h => hy y hm (Or.inl h)
      · have : y = z := by simpa using hm
        subst y; exact hn

/-- Every legal prefix can be completed using an enumerated cover. -/
theorem completion (R : Row E U) (all s : List E) (hf : full (union R all))
    (hl : legal R empty s) : ∃ t : List E, legal R (union R s) t ∧
      legal R empty (s ++ t) ∧ full (union R (s ++ t)) := by
  obtain ⟨t, ht, hcov, _⟩ := prune R (union R s) all
  refine ⟨t, ht, (legal_append R empty s t).mpr ⟨hl, ht⟩, ?_⟩
  unfold union
  rw [run_append]
  change full (run R (union R s) t)
  rw [hcov]
  exact covers_mono R _ all hf

/-- In a symmetric uniform covering system, the maximum size of a legal
    list using only vertices not covered by a legal prefix s is k-|s|.
    No matroid theorem or cardinality assumption is used in this proof. -/
theorem complementary_rank (R : Row E E) (all : List E)
    (hf : full (union R all)) (hsym : ∀ x y, R x y ↔ R y x)
    (k : Nat) (hu : uniform R k) (s : List E) (hs : legal R empty s) :
    (∃ u : List E, legal R empty u ∧ (∀ x, x ∈ u → ¬ union R s x) ∧
      s.length + u.length = k) ∧
    (∀ u : List E, legal R empty u → (∀ x, x ∈ u → ¬ union R s x) →
      s.length + u.length ≤ k) := by
  have htrans : (fun y x => R x y) = R := by
    funext y x; exact propext (hsym x y)
  constructor
  · obtain ⟨t, ht, hst, hfull⟩ := completion R all s hf hs
    obtain ⟨u, hlu, hlen, hunc⟩ := transpose_witnesses R (union R s) empty t ht
      (fun _ _ h => h)
    rw [htrans] at hlu
    have h := hu _ hst hfull
    rw [List.length_append] at h
    exact ⟨u, hlu, hunc, by omega⟩
  · intro u hlu hunc
    obtain ⟨t, hlt, hlen, _⟩ := transpose_witnesses R empty (union R s) u hlu hunc
    rw [htrans] at hlt
    have hst := (legal_append R empty s t).mpr ⟨hs, hlt⟩
    obtain ⟨v, _, hstv, hf'⟩ := completion R all (s ++ t) hf hst
    have h := hu _ hstv hf'
    simp only [List.length_append] at h
    omega

/-- Ordinary domination uses the selected vertices together with the open cover. -/
def openDominating (R : Row E E) (s : List E) : Prop :=
  ∀ x, x ∈ s ∨ union R s x

/-- Twin rows cannot both appear in a legal list. -/
theorem legal_no_twins (R : Row E U) (C : Covered U) (s : List E)
    (hl : legal R C s) (x y : E) (hx : x ∈ s) (hy : y ∈ s)
    (ht : ∀ z, R x z ↔ R y z) : x = y := by
  induction s generalizing C with
  | nil => simp at hx
  | cons a s ih =>
    rcases List.mem_cons.mp hx with hx | hx <;>
      rcases List.mem_cons.mp hy with hy | hy
    · exact hx.trans hy.symm
    · subst x
      have aux : ∀ (t : List E) (D : Covered U),
          (∀ z, R y z → D z) → legal R D t → y ∉ t := by
        intro t
        induction t with
        | nil => simp
        | cons b t ih2 =>
          intro D hD hlt hm
          rcases List.mem_cons.mp hm with he | hm
          · subst y
            obtain ⟨z, hr, hn⟩ := hlt.1
            exact hn (hD z hr)
          · exact ih2 (step R D b) (fun z hz => Or.inl (hD z hz)) hlt.2 hm
      exact False.elim (aux s (step R C a) (fun z hz => Or.inr ((ht z).mpr hz)) hl.2 hy)
    · subst y
      have aux : ∀ (t : List E) (D : Covered U),
          (∀ z, R x z → D z) → legal R D t → x ∉ t := by
        intro t
        induction t with
        | nil => simp
        | cons b t ih2 =>
          intro D hD hlt hm
          rcases List.mem_cons.mp hm with he | hm
          · subst x
            obtain ⟨z, hr, hn⟩ := hlt.1
            exact hn (hD z hr)
          · exact ih2 (step R D b) (fun z hz => Or.inl (hD z hz)) hlt.2 hm
      exact False.elim (aux s (step R C a) (fun z hz => Or.inr ((ht z).mp hz)) hl.2 hx)
    · exact ih (step R C a) hl.2 hx hy

/-- All legal ordinary dominating lists are total precisely when no
    singleton false-twin class exists, for a finite simple isolate-free graph
    whose total dominating lists have uniform length. -/
theorem open_uniform_iff_no_singletons (R : Row E E) (all : List E)
    (henum : ∀ x : E, x ∈ all) (hsym : ∀ x y, R x y ↔ R y x)
    (hloop : ∀ x, ¬ R x x) (hnoiso : ∀ x, ∃ y, R x y)
    (k : Nat) (hu : uniform R k) :
    (∀ s : List E, legal R empty s → openDominating R s → s.length = k) ↔
    ∀ x : E, ∃ y : E, y ≠ x ∧ (∀ z, R x z ↔ R y z) := by
  classical
  constructor
  · intro ho x
    apply Classical.byContradiction
    intro hn
    have hsingle : ∀ y, (∀ z, R x z ↔ R y z) → y = x := by
      intro y ht
      apply Classical.byContradiction
      intro hne
      exact hn ⟨y, hne, ht⟩
    -- Enumerate the vertices nonadjacent to x, retaining x as the first row.
    letI : DecidablePred (fun y : E => ¬ R x y) := fun _ => Classical.propDecidable _
    let a := all.filter (fun y => decide (¬ R x y))
    have ha : ∀ y : E, y ∈ a ↔ ¬ R x y := by
      intro y
      simp [a, henum y]
    obtain ⟨q, hq⟩ := hnoiso x
    have hx : legal R empty [x] := ⟨⟨q, hq, fun h => h⟩, trivial⟩
    obtain ⟨t, ht, hcov, _⟩ := prune R (union R [x]) a
    let s := [x] ++ t
    have hs : legal R empty s := (legal_append _ _ _ _).mpr ⟨hx, ht⟩
    have hcov' : union R s = union R ([x] ++ a) := by
      simp only [s, union, run_append]
      exact hcov
    have hnot : ¬ union R s x := by
      rw [hcov']
      intro h
      obtain ⟨y, hm, hr⟩ := (union_mem R _ _).mp h
      rcases List.mem_append.mp hm with hm | hm
      · have : y = x := by simpa using hm
        subst y; exact hloop x hr
      · exact (ha y).mp hm ((hsym y x).mp hr)
    have hcovered : ∀ y : E, y ≠ x → union R s y := by
      intro y hne
      apply Classical.byContradiction
      intro hny
      have hincl : ∀ z, R y z → R x z := by
        intro z hyz
        apply Classical.byContradiction
        intro hxz
        apply hny
        rw [hcov']
        exact (union_mem R _ _).mpr ⟨z, List.mem_append_right _ ((ha z).mpr hxz), (hsym y z).mp hyz⟩
      -- Uniformity rules out proper containment between two nonempty rows.
      have hrev : ∀ z, R x z → R y z := by
        intro z hxz
        apply Classical.byContradiction
        intro hyz
        obtain ⟨w, hw⟩ := hnoiso y
        have hex := uniform_implies_exchange R all (by
          intro v; obtain ⟨b, hb⟩ := hnoiso v
          exact (union_mem R all v).mpr ⟨b, henum b, (hsym v b).mp hb⟩) k hu
        have hc : closure R [x] y := by
          intro v hv; exact (union_mem R _ _).mpr ⟨x, by simp, hincl v hv⟩
        have hnc : ¬ closure R [] y := by
          intro h; exact (union_mem R [] w).mp (h w hw) |>.elim (fun b hb => by simp at hb)
        have hxy := hex [] x y hc hnc z hxz
        obtain ⟨b, hb, hr⟩ := (union_mem R _ _).mp hxy
        have : b = y := by simpa using hb
        subst b; exact hyz hr
      exact hne (hsingle y (fun z => ⟨hrev z, hincl z⟩))
    have hdom : openDominating R s := by
      intro y
      by_cases he : y = x
      · subst y; exact Or.inl (by simp [s])
      · exact Or.inr (hcovered y he)
    have hlen := ho s hs hdom
    have hadd : adds R (union R s) q := ⟨x, (hsym x q).mp hq, hnot⟩
    have hs' : legal R empty (s ++ [q]) :=
      (legal_append _ _ _ _).mpr ⟨hs, hadd, trivial⟩
    have hf' : full (union R (s ++ [q])) := by
      intro y
      rw [union_snoc]
      by_cases he : y = x
      · subst y; exact Or.inr ((hsym x q).mp hq)
      · exact Or.inl (hcovered y he)
    have hlen' := hu _ hs' hf'
    simp only [List.length_append, List.length_cons, List.length_nil] at hlen'
    omega
  · intro ht s hs hd
    apply hu s hs
    intro x
    apply Classical.byContradiction
    intro hn
    obtain ⟨y, hne, htw⟩ := ht x
    have hny : ¬ union R s y := by
      intro hy
      obtain ⟨b, hm, hr⟩ := (union_mem R _ _).mp hy
      exact hn ((union_mem R _ _).mpr ⟨b, hm, (hsym x b).mp ((htw b).mpr ((hsym b y).mp hr))⟩)
    have hx := (hd x).resolve_right hn
    have hy := (hd y).resolve_right hny
    exact hne (legal_no_twins R empty s hs x y hx hy htw).symm

#print axioms finite_graph_equivalence
#print axioms complementary_rank
#print axioms open_uniform_iff_no_singletons

theorem legal_smaller_cover (R : Row E U) (C D : Covered U) (s : List E)
    (hCD : ∀ z, C z → D z) (hs : legal R D s) : legal R C s := by
  induction s generalizing C D with
  | nil => trivial
  | cons x s ih =>
    obtain ⟨z, hr, hn⟩ := hs.1
    exact ⟨⟨z, hr, fun hc => hn (hCD z hc)⟩,
      ih (step R C x) (step R D x) (fun a h => h.elim (fun hc => Or.inl (hCD a hc)) Or.inr) hs.2⟩

theorem legal_sublist (R : Row E U) (C : Covered U) (s t : List E)
    (hsub : t.Sublist s) (hs : legal R C s) : legal R C t := by
  induction hsub generalizing C with
  | slnil => trivial
  | cons x h ih =>
    exact legal_smaller_cover R C (step R C x) _ (fun z hz => Or.inl hz) (ih _ hs.2)
  | cons_cons x h ih => exact ⟨hs.1, ih _ hs.2⟩

/-- The length deficit of an ordinary dominating legal list is exactly the
    number of vertices that it leaves uncovered by open neighborhoods.
    An explicit sublist `u` enumerates those vertices. -/
theorem open_deficit (R : Row E E) (all s : List E)
    (hf : full (union R all)) (hsym : ∀ x y, R x y ↔ R y x)
    (k : Nat) (hu : uniform R k) (hs : legal R empty s)
    (hd : openDominating R s) :
    ∃ u : List E, u.Sublist s ∧ (∀ x, x ∈ u ↔ ¬ union R s x) ∧
      s.length + u.length = k := by
  classical
  letI : DecidablePred (fun x : E => ¬ union R s x) := fun _ => Classical.propDecidable _
  let u := s.filter (fun x => decide (¬ union R s x))
  have hsub : u.Sublist s := List.filter_sublist
  have hmem : ∀ x : E, x ∈ u ↔ ¬ union R s x := by
    intro x
    simp only [u, List.mem_filter, decide_eq_true_eq]
    exact ⟨And.right, fun hn => ⟨(hd x).resolve_right hn, hn⟩⟩
  have hlegal := legal_sublist R empty s u hsub hs
  obtain ⟨⟨v, hv, hunc, hlen⟩, hmax⟩ := complementary_rank R all hf hsym k hu s hs
  have hupper := hmax u hlegal (fun x hx => (hmem x).mp hx)
  have hle : v.length ≤ u.length := (legal_nodup R empty v hv).length_le_of_subset
    (fun _ hx => (hmem _).mpr (hunc _ hx))
  exact ⟨u, hsub, hmem, by omega⟩

#print axioms open_deficit

/-- A list is closed when its membership set equals neighborhood closure. -/
def closedList (R : Row E U) (u : List E) : Prop :=
  ∀ x, closure R u x → x ∈ u

def independentVertices (R : Row E E) (u : List E) : Prop :=
  ∀ x, x ∈ u → ∀ y, y ∈ u → ¬ R x y

/-- Exact characterization of feasible open-domination deficits by closed,
    graph-independent legal vertex sets. -/
theorem open_deficit_witness_iff (R : Row E E) (all : List E)
    (henum : ∀ x : E, x ∈ all) (hf : full (union R all))
    (hsym : ∀ x y, R x y ↔ R y x) (k d : Nat) (hu : uniform R k) :
    (∃ s : List E, legal R empty s ∧ openDominating R s ∧ s.length + d = k) ↔
    (∃ u : List E, legal R empty u ∧ independentVertices R u ∧ closedList R u ∧
      u.length = d) := by
  classical
  constructor
  · intro ⟨s, hs, hd, hlen⟩
    obtain ⟨u, hsub, hmem, hlen'⟩ := open_deficit R all s hf hsym k hu hs hd
    refine ⟨u, legal_sublist R empty s u hsub hs, ?_, ?_, by omega⟩
    · intro x hx y hy hR
      exact (hmem y).mp hy ((union_mem R s y).mpr ⟨x, hsub.subset hx, hR⟩)
    · intro x hx
      apply (hmem x).mpr
      intro h
      obtain ⟨a, ha, hr⟩ := (union_mem R s x).mp h
      obtain ⟨b, hb, hbR⟩ := (union_mem R u a).mp (hx a ((hsym a x).mp hr))
      exact (hmem b).mp hb ((union_mem R s b).mpr ⟨a, ha, (hsym b a).mp hbR⟩)
  · intro ⟨u, hlu, hind, hclosed, hlen⟩
    letI : DecidablePred (fun x : E => ¬ union R u x) := fun _ => Classical.propDecidable _
    let a := all.filter (fun x => decide (¬ union R u x))
    have ha : ∀ x : E, x ∈ a ↔ ¬ union R u x := by
      intro x; simp [a, henum x]
    obtain ⟨t, hlt, hcov, _⟩ := prune R (union R u) a
    let s := u ++ t
    have hs : legal R empty s := (legal_append R empty u t).mpr ⟨hlu, hlt⟩
    have hcov' : union R s = union R (u ++ a) := by
      simp only [s, union, run_append]
      exact hcov
    have hmem : ∀ x : E, x ∈ u ↔ ¬ union R s x := by
      intro x
      constructor
      · intro hx h
        rw [hcov'] at h
        obtain ⟨y, hy, hr⟩ := (union_mem R _ _).mp h
        rcases List.mem_append.mp hy with hy | hy
        · exact hind y hy x hx hr
        · exact (ha y).mp hy ((union_mem R u y).mpr ⟨x, hx, (hsym y x).mp hr⟩)
      · intro hn
        apply hclosed x
        intro y hr
        apply Classical.byContradiction
        intro hny
        apply hn
        rw [hcov']
        exact (union_mem R _ _).mpr ⟨y, List.mem_append_right _ ((ha y).mpr hny), (hsym x y).mp hr⟩
    have hd : openDominating R s := by
      intro x
      by_cases h : union R s x
      · exact Or.inr h
      · exact Or.inl (List.mem_append_left _ ((hmem x).mpr h))
    obtain ⟨v, hsub, hvmem, hvlen⟩ := open_deficit R all s hf hsym k hu hs hd
    have huv : u.length ≤ v.length := (legal_nodup R empty u hlu).length_le_of_subset
      (fun x hx => (hvmem x).mpr ((hmem x).mp hx))
    have hvu : v.length ≤ u.length := (List.Nodup.sublist hsub (legal_nodup R empty s hs)).length_le_of_subset
      (fun x hx => (hmem x).mpr ((hvmem x).mp hx))
    exact ⟨s, hs, hd, by omega⟩

/-- If a selected legal row is spanned by a subset of the selected rows,
    that subset must contain the row. This is independence in the covering
    matroid, but the proof only uses uniform completion. -/
theorem independent_no_redundant (R : Row E U) (all u v : List E)
    (hf : full (union R all)) (k : Nat) (hu : uniform R k)
    (hlu : legal R empty u) (hv : v ⊆ u) (x : E) (hx : x ∈ u)
    (hcl : closure R v x) : x ∈ v := by
  classical
  apply Classical.byContradiction
  intro hnx
  obtain ⟨a, b, hub⟩ := List.mem_iff_append.mp hx
  subst u
  let w := a ++ b
  have hsub : w.Sublist (a ++ x :: b) :=
    (List.Sublist.cons x (List.Sublist.refl b)).append_left a
  have hw : legal R empty w := legal_sublist R empty _ _ hsub hlu
  have hvw : v ⊆ w := by
    intro y hy
    rcases List.mem_append.mp (hv hy) with hy' | hy'
    · exact List.mem_append_left _ hy'
    · rcases List.mem_cons.mp hy' with he | hb
      · subst y; exact False.elim (hnx hy)
      · exact List.mem_append_right _ hb
  have hc : union R (a ++ x :: b) = union R w := by
    funext z
    apply propext
    constructor
    · intro h
      obtain ⟨y, hy, hr⟩ := (union_mem R _ _).mp h
      rcases List.mem_append.mp hy with ha | hb
      · exact (union_mem R _ _).mpr ⟨y, List.mem_append_left _ ha, hr⟩
      · rcases List.mem_cons.mp hb with he | hb'
        · subst y
          obtain ⟨c, hc, hcr⟩ := (union_mem R v z).mp (hcl z hr)
          exact (union_mem R w z).mpr ⟨c, hvw hc, hcr⟩
        · exact (union_mem R _ _).mpr ⟨y, List.mem_append_right _ hb', hr⟩
    · intro h
      obtain ⟨y, hy, hr⟩ := (union_mem R _ _).mp h
      exact (union_mem R _ _).mpr ⟨y, hsub.subset hy, hr⟩
  obtain ⟨t, hlt, hfullList, hfull⟩ := completion R all _ hf hlu
  have hlt' : legal R (union R w) t := hc ▸ hlt
  have hw' : legal R empty (w ++ t) := (legal_append _ _ _ _).mpr ⟨hw, hlt'⟩
  have hf' : full (union R (w ++ t)) := by
    unfold union at hfull ⊢
    rw [run_append] at hfull ⊢
    change full (run R (union R w) t)
    rw [← hc]
    exact hfull
  have h1 := hu _ hfullList hfull
  have h2 := hu _ hw' hf'
  simp only [w, List.length_append, List.length_cons] at h1 h2
  omega

/-- Every sublist of a closed legal set is closed in a uniform system. -/
theorem closed_legal_sublist (R : Row E U) (all u v : List E)
    (hf : full (union R all)) (k : Nat) (hu : uniform R k)
    (hlu : legal R empty u) (hcu : closedList R u) (hsub : v.Sublist u) :
    closedList R v := by
  intro x hx
  have hxu : closure R u x := by
    intro z hz
    obtain ⟨y, hy, hr⟩ := (union_mem R v z).mp (hx z hz)
    exact (union_mem R u z).mpr ⟨y, hsub.subset hy, hr⟩
  exact independent_no_redundant R all u v hf k hu hlu hsub.subset x (hcu x hxu) hx

/-- Every intermediate open-domination deficit is attained. -/
theorem open_deficit_interval (R : Row E E) (all : List E)
    (henum : ∀ x : E, x ∈ all) (hf : full (union R all))
    (hsym : ∀ x y, R x y ↔ R y x) (k d e : Nat) (hu : uniform R k)
    (hde : e ≤ d)
    (hd : ∃ s : List E, legal R empty s ∧ openDominating R s ∧ s.length + d = k) :
    ∃ s : List E, legal R empty s ∧ openDominating R s ∧ s.length + e = k := by
  obtain ⟨u, hlu, hi, hc, hlen⟩ := (open_deficit_witness_iff R all henum hf hsym k d hu).mp hd
  let v := u.take e
  have hsub : v.Sublist u := List.take_sublist _ _
  apply (open_deficit_witness_iff R all henum hf hsym k e hu).mpr
  refine ⟨v, legal_sublist R empty u v hsub hlu, ?_,
    closed_legal_sublist R all u v hf k hu hlu hc hsub, ?_⟩
  · intro x hx y hy; exact hi x (hsub.subset hx) y (hsub.subset hy)
  · simp [v, hlen, Nat.min_eq_left hde]

#print axioms open_deficit_witness_iff
#print axioms open_deficit_interval
end TotalUniformAgent22
