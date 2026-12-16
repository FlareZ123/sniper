import Std

namespace ChordalGreedy3

variable {V : Type}

/-- Compatibility includes equality. For distinct vertices it is adjacency in the
complement graph. The scan is the greedy maximal-clique scan. -/
def step (c : V → V → Bool) (s : List V) (x : V) : List V :=
  if s.all (c x) then x :: s else s

def scan (c : V → V → Bool) : List V → List V → List V
  | [], s => s
  | x :: xs, s => scan c xs (step c s x)

def Clique (c : V → V → Bool) (s : List V) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, c x y = true

theorem step_old (c : V → V → Bool) (s : List V) (x y : V)
    (hy : y ∈ s) : y ∈ step c s x := by
  unfold step
  split <;> simp_all

theorem scan_old (c : V → V → Bool) (xs s : List V) (y : V)
    (hy : y ∈ s) : y ∈ scan c xs s := by
  induction xs generalizing s with
  | nil => exact hy
  | cons x xs ih => exact ih _ (step_old c s x y hy)

theorem scan_append (c : V → V → Bool) (xs ys s : List V) :
    scan c (xs ++ ys) s = scan c ys (scan c xs s) := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp only [List.cons_append, scan]; exact ih _

theorem step_subset (c : V → V → Bool) (s : List V) (x y : V)
    (h : y ∈ step c s x) : y = x ∨ y ∈ s := by
  unfold step at h
  split at h
  · simpa using h
  · exact Or.inr h

theorem scan_subset (c : V → V → Bool) (xs s : List V) (y : V)
    (h : y ∈ scan c xs s) : y ∈ xs ∨ y ∈ s := by
  induction xs generalizing s with
  | nil => exact Or.inr h
  | cons x xs ih =>
    rcases ih (step c s x) h with h | h
    · exact Or.inl (List.mem_cons_of_mem _ h)
    · rcases step_subset c s x y h with h | h
      · exact Or.inl (by simp [h])
      · exact Or.inr h

theorem step_clique (c : V → V → Bool) (hrefl : ∀ x, c x x = true)
    (hsym : ∀ x y, c x y = c y x) (s : List V) (x : V)
    (hs : Clique c s) : Clique c (step c s x) := by
  unfold step
  split
  · rename_i h
    have hall : ∀ y ∈ s, c x y = true := List.all_eq_true.mp h
    intro a ha b hb
    simp only [List.mem_cons] at ha hb
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · exact hrefl _
    · exact hall b hb
    · rw [hsym]; exact hall a ha
    · exact hs a ha b hb
  · exact hs

theorem scan_clique (c : V → V → Bool) (hrefl : ∀ x, c x x = true)
    (hsym : ∀ x y, c x y = c y x) (xs s : List V)
    (hs : Clique c s) : Clique c (scan c xs s) := by
  induction xs generalizing s with
  | nil => exact hs
  | cons x xs ih => exact ih _ (step_clique c hrefl hsym s x hs)

/-- A rejected vertex retains an incompatible witness in the final state. -/
theorem scan_maximal (c : V → V → Bool) (xs s : List V) (z : V)
    (hz : z ∈ xs) (hout : z ∉ scan c xs s) :
    ∃ y ∈ scan c xs s, c z y = false := by
  induction xs generalizing s with
  | nil => simp at hz
  | cons x xs ih =>
    simp only [List.mem_cons] at hz
    rcases hz with rfl | hz
    · by_cases h : s.all (c z) = true
      · have hx : z ∈ step c s z := by simp [step, h]
        exact False.elim (hout (scan_old c xs _ z hx))
      · have hex : ∃ y ∈ s, c z y = false := by
          apply Classical.byContradiction
          intro hn
          apply h
          apply List.all_eq_true.mpr
          intro y hy
          cases hh : c z y
          · exact False.elim (hn ⟨y,hy,hh⟩)
          · rfl
        obtain ⟨y, hy, hxy⟩ := hex
        exact ⟨y, scan_old c xs _ y (step_old c s z y hy), hxy⟩
    · exact ih (step c s x) hz hout

/-- Literal deterministic insertion coupling. Either the inserted simplicial
vertex is rejected and the old output is unchanged, or the final output is
exactly its closed neighborhood within the scanned vertices. -/
theorem simplicial_insert (c : V → V → Bool) (hrefl : ∀ x, c x x = true)
    (hsym : ∀ x y, c x y = c y x) (v : V)
    (hsimp : ∀ a b, c v a = true → c v b = true → c a b = true)
    (pre post : List V) :
    let old := scan c (pre ++ post) []
    let new := scan c (pre ++ v :: post) []
    new = old ∨ (∀ x, x ∈ new ↔ x ∈ pre ++ v :: post ∧ c v x = true) := by
  dsimp
  rw [scan_append, scan_append]
  let s := scan c pre []
  change scan c post (step c s v) = scan c post s ∨ _
  by_cases h : s.all (c v) = true
  · right
    have hv : v ∈ scan c post (step c s v) :=
      scan_old c post _ v (by simp [step,h])
    have heq : scan c (pre ++ v :: post) [] = scan c post (step c s v) := by
      rw [scan_append]; rfl
    have hcl := scan_clique c hrefl hsym (pre ++ v :: post) [] (by simp [Clique])
    intro x
    change x ∈ scan c post (step c s v) ↔ _
    constructor
    · intro hx
      have hx' : x ∈ scan c (pre ++ v :: post) [] := heq ▸ hx
      have hv' : v ∈ scan c (pre ++ v :: post) [] := heq ▸ hv
      have hm := scan_subset c (pre ++ v :: post) [] x hx'
      exact ⟨hm.resolve_right (by simp), hcl v hv' x hx'⟩
    · intro ⟨hx, hcx⟩
      apply Classical.byContradiction
      intro hn
      have hn' : x ∉ scan c (pre ++ v :: post) [] := by simpa [heq] using hn
      obtain ⟨y, hy, hxy⟩ := scan_maximal c (pre ++ v :: post) [] x hx hn'
      have hv' : v ∈ scan c (pre ++ v :: post) [] := heq ▸ hv
      have hcy := hcl v hv' y hy
      have hcxy := hsimp x y hcx hcy
      rw [hcxy] at hxy
      contradiction
  · left
    simp [step,h]

/-- If every terminal vertex belongs to the induced core, deleting all other
vertices from the scan leaves the entire accepted list unchanged. -/
theorem scan_filter_core (c : V → V → Bool) (keep : V → Bool) (xs s : List V)
    (hfin : ∀ x ∈ scan c xs s, keep x = true) :
    scan c (xs.filter keep) s = scan c xs s := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    by_cases hk : keep x = true
    · simp only [List.filter_cons, hk, ite_true, scan]
      exact ih (step c s x) hfin
    · have hrej : s.all (c x) ≠ true := by
        intro hacc
        have hx : x ∈ step c s x := by simp [step,hacc]
        exact hk (hfin x (scan_old c xs _ x hx))
      have hs : step c s x = s := by simp [step,hrej]
      simp only [List.filter_cons, hk, scan, hs] at *
      exact ih s hfin

/-- The acceptance decision depends only on the already accepted prefix. -/
theorem inserted_rejected (c : V → V → Bool) (pre post : List V) (v : V)
    (h : (scan c pre []).all (c v) ≠ true) :
    scan c (pre ++ v :: post) [] = scan c (pre ++ post) [] := by
  simp [scan_append, scan, step, h]

#print axioms scan_filter_core
#print axioms inserted_rejected
#print axioms simplicial_insert
#print axioms scan_maximal

end ChordalGreedy3
