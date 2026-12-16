import Std

namespace FanoDeficit27

-- Literal 9 x 7 grid, with exactly the strict source C2 and C3.
abbrev Cell := Fin 9 × Fin 7
abbrev Pair := Cell × Cell

def rows : List (List Nat) :=
  [[0,1],[0,2],[1,2],[0,3,4],[0,5,6],[1,3,5],[1,4,6],[2,3,6],[2,4,5]]
def base (c : Cell) : Bool := (rows[c.1.val]?.getD []).contains c.2.val

def pairOf (a b : Nat) : Pair :=
  ((Fin.ofNat 9 (a/7), Fin.ofNat 7 a), (Fin.ofNat 9 (b/7), Fin.ofNat 7 b))
def witness : List Pair :=
  [(47,59),(41,53),(20,49),(19,56),(11,37),(4,17),(8,23),(3,29)].map
    (fun p => pairOf p.1 p.2)
def endpoints (F : List Pair) : List Cell := F.flatMap (fun p => [p.1,p.2])
def occupied (F : List Pair) (c : Cell) : Prop := base c = true ∨ c ∈ endpoints F

def c2 (O : Cell → Prop) (e : Pair) : Prop :=
  e.1.1 ≠ e.2.1 → e.1.2 ≠ e.2.2 → ¬ (O (e.1.1,e.2.2) ∧ O (e.2.1,e.1.2))
def c3 (O : Cell → Prop) (e : Pair) : Prop :=
  ∀ k : Fin 9, ∀ l : Fin 7,
    k ≠ e.1.1 → k ≠ e.2.1 → l ≠ e.1.2 → l ≠ e.2.2 →
    ¬ (O (k,l) ∧ O (k,e.1.2) ∧ O (k,e.2.2) ∧ O (e.1.1,l) ∧ O (e.2.1,l))

-- All finite checks are ordinary kernel reduction, not native_decide.
def cells : List Cell := (List.finRange 9).flatMap (fun i => (List.finRange 7).map (fun j => (i,j)))
theorem base_size : (cells.filter base).length = 24 := by decide

theorem base_pair_exact : ∀ j q : Fin 7, j ≠ q →
    ((List.finRange 9).filter (fun i => base (i,j) && base (i,q))).length = 1 := by decide

theorem eight_pairs : witness.length = 8 := by decide

theorem distinct_holes : (endpoints witness).Nodup ∧
    (∀ c ∈ endpoints witness, base c = false) := by decide

theorem nondegenerate : ∀ e ∈ witness, e.1.1 ≠ e.2.1 ∧ e.1.2 ≠ e.2.2 := by decide

-- Use a decidable finite list of all potential C3 witnesses.  The following
-- Boolean definition is literal and includes degenerate pairs.
def occ (F : List Pair) (c : Cell) : Bool := base c || (endpoints F).contains c

def c2b (O : Cell → Bool) (e : Pair) : Bool :=
  e.1.1 == e.2.1 || e.1.2 == e.2.2 || !(O (e.1.1,e.2.2) && O (e.2.1,e.1.2))
def c3b (O : Cell → Bool) (e : Pair) : Bool :=
  cells.all (fun c =>
    c.1 == e.1.1 || c.1 == e.2.1 || c.2 == e.1.2 || c.2 == e.2.2 ||
    !(O c && O (c.1,e.1.2) && O (c.1,e.2.2) && O (e.1.1,c.2) && O (e.2.1,c.2)))

theorem all_cells (c : Cell) : c ∈ cells := by
  rcases c with ⟨i,j⟩
  simp [cells]

theorem occ_iff (F : List Pair) (c : Cell) : occ F c = true ↔ occupied F c := by
  simp [occ, occupied]

theorem c2_sound (O : Cell → Bool) (e : Pair) (h : c2b O e = true) :
    c2 (fun c => O c = true) e := by
  unfold c2 c2b at *
  intro hi hj hh
  simp [hi,hj,hh.1,hh.2] at h

theorem c3_sound (O : Cell → Bool) (e : Pair) (h : c3b O e = true) :
    c3 (fun c => O c = true) e := by
  unfold c3b at h
  intro k l hi hp hj hq hh
  have t := (List.all_eq_true.mp h) (k,l) (all_cells (k,l))
  simp [hi,hp,hj,hq,hh.1,hh.2.1,hh.2.2.1,hh.2.2.2.1,hh.2.2.2.2] at t

theorem literal_checks : witness.all (fun e => c2b (occ witness) e && c3b (occ witness) e) = true := by decide

theorem literal_witness : ∀ e ∈ witness, c2 (occupied witness) e ∧ c3 (occupied witness) e := by
  intro e he
  have h := List.all_eq_true.mp literal_checks e he
  have hh : c2b (occ witness) e = true ∧ c3b (occ witness) e = true := by simpa using h
  have h2 := c2_sound (occ witness) e hh.1
  have h3 := c3_sound (occ witness) e hh.2
  simpa only [c2,c3,occ_iff] using And.intro h2 h3

-- Analytic pair-count budget: sum over rows of choose(s,2) >= 2 sum(s)-3r.
-- An integer square factor (s-2)(s-3) is nonnegative for each natural s.
def choose2 (s : Nat) := s*(s-1)/2

theorem row_budget : ∀ s : Fin 8, 2*s.val ≤ choose2 s.val + 3 := by decide

theorem row_budget_equality : ∀ s : Fin 8, 2*s.val = choose2 s.val + 3 ↔
    s.val = 2 ∨ s.val = 3 := by decide

-- Logical residual equivalence: this is independent of bit representation.
theorem residual_exact {α : Type} (F B E X : α → Prop) :
    (∀ z, F z → B z ∨ E z ∨ X z) ↔
    (∀ z, F z → ¬ B z → ¬ E z → X z) := by
  classical
  constructor
  · intro h z hf hb he
    rcases h z hf with b | e | x
    · exact False.elim (hb b)
    · exact False.elim (he e)
    · exact x
  · intro h z hf
    by_cases b : B z
    · exact Or.inl b
    by_cases e : E z
    · exact Or.inr (Or.inl e)
    exact Or.inr (Or.inr (h z hf b e))

theorem deficit_exact {α : Type} (F X E : α → Prop) :
    (∀ z, F z → X z ∨ E z) ↔ (∀ z, F z → ¬ X z → E z) := by
  classical
  constructor
  · intro h z hf hx
    exact (h z hf).resolve_left hx
  · intro h z hf
    by_cases hx : X z
    · exact Or.inl hx
    · exact Or.inr (h z hf hx)

theorem singleton_deficit {α : Type} (D : α → Prop) (a u v : α)
    (h : ∀ z, D z ↔ z = a) :
    (∀ z, D z → z = u ∨ z = v) ↔ a = u ∨ a = v := by
  constructor
  · intro hh; exact hh a ((h a).mpr rfl)
  · intro hh z hz; rw [(h z).mp hz]; exact hh

theorem double_deficit {α : Type} (D : α → Prop) (a b u v : α)
    (hab : a ≠ b) (h : ∀ z, D z ↔ z = a ∨ z = b) :
    (∀ z, D z → z = u ∨ z = v) ↔ (a = u ∧ b = v) ∨ (a = v ∧ b = u) := by
  constructor
  · intro hh
    rcases hh a ((h a).mpr (Or.inl rfl)) with au | av <;>
      rcases hh b ((h b).mpr (Or.inr rfl)) with bu | bv
    · exact False.elim (hab (au.trans bu.symm))
    · exact Or.inl ⟨au,bv⟩
    · exact Or.inr ⟨av,bu⟩
    · exact False.elim (hab (av.trans bv.symm))
  · intro hh z hz
    rcases (h z).mp hz with za | zb <;> rcases hh with ⟨au,bv⟩ | ⟨av,bu⟩
    · exact Or.inl (za.trans au)
    · exact Or.inr (za.trans av)
    · exact Or.inr (zb.trans bv)
    · exact Or.inl (zb.trans bu)

theorem hereditary {α β : Type} (patterns : β → α → Prop) (X Y : α → Prop)
    (hsub : ∀ z, X z → Y z) (e : β)
    (h : ¬ ∀ z, patterns e z → Y z) : ¬ ∀ z, patterns e z → X z := by
  intro hx
  exact h (fun z hz => hsub z (hx z hz))

#print axioms base_size
#print axioms base_pair_exact
#print axioms eight_pairs
#print axioms distinct_holes
#print axioms nondegenerate
#print axioms c2_sound
#print axioms c3_sound
#print axioms literal_witness
#print axioms row_budget
#print axioms row_budget_equality
#print axioms residual_exact
#print axioms deficit_exact
#print axioms singleton_deficit
#print axioms double_deficit
#print axioms hereditary
end FanoDeficit27
