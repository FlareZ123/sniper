import Std

/-! Independent definition-level verification of Wang--Yang--Lu Conjecture 1.15.
Agent 8, 2026-12-14. No rank theorem or transitivity/acyclicity equivalence is assumed.
A positive directed walk from a vertex to itself is the literal cyclic obstruction. -/
namespace BlowupWalk8
abbrev Digraph (V : Type) := V → V → Bool
abbrev SetB (V : Type) := V → Bool

def Tournament {V : Type} (G : Digraph V) : Prop :=
  (∀ u, G u u = false) ∧ (∀ u v, u ≠ v → G u v = !(G v u))

def inversion {V : Type} (G : Digraph V) (X : SetB V) : Digraph V :=
  fun u v => if X u && X v then G v u else G u v

def perform {V : Type} (G : Digraph V) : List (SetB V) → Digraph V
  | [] => G
  | X :: xs => perform (inversion G X) xs

inductive Walk {V : Type} (G : Digraph V) : V → V → Prop
  | arc {u v} : G u v = true → Walk G u v
  | cons {u v w} : G u v = true → Walk G v w → Walk G u w

def Acyclic {V : Type} (G : Digraph V) : Prop := ∀ u, ¬ Walk G u u

def ExactInv {V : Type} (G : Digraph V) (k : Nat) : Prop :=
  (∃ xs : List (SetB V), xs.length = k ∧ Acyclic (perform G xs)) ∧
  (∀ xs : List (SetB V), xs.length < k → ¬ Acyclic (perform G xs))

def InvLE {V : Type} (G : Digraph V) (k : Nat) : Prop :=
  ∃ xs : List (SetB V), xs.length ≤ k ∧ Acyclic (perform G xs)

theorem walk_increases {V : Type} {G : Digraph V} (rank : V → Nat)
    (h : ∀ u v, G u v = true → rank u < rank v) {u v : V} (w : Walk G u v) : rank u < rank v := by
  induction w with
  | arc e => exact h _ _ e
  | cons e _ ih => exact Nat.lt_trans (h _ _ e) ih

theorem acyclic_of_increases {V : Type} {G : Digraph V} (rank : V → Nat)
    (h : ∀ u v, G u v = true → rank u < rank v) : Acyclic G := by
  intro u w
  exact Nat.lt_irrefl _ (walk_increases rank h w)

theorem triangle_not_acyclic {V : Type} {G : Digraph V} {u v w : V}
    (h1 : G u v = true) (h2 : G v w = true) (h3 : G w u = true) : ¬ Acyclic G := by
  intro h
  exact h u (.cons h1 (.cons h2 (.arc h3)))

-- Apex 0 loses to 2,4, beats 1,3; all positive arcs increase.
def base : Digraph (Fin 5) := fun u v =>
  if u = v then false else if u = 0 then decide (v.val % 2 = 1)
  else if v = 0 then decide (u.val % 2 = 0) else decide (u < v)

theorem base_tournament : Tournament base := by unfold Tournament; decide

def bset (a b c d e : Bool) : SetB (Fin 5) := fun i =>
  if i = 0 then a else if i = 1 then b else if i = 2 then c else if i = 3 then d else e

theorem any_bset (X : SetB (Fin 5)) : bset (X 0) (X 1) (X 2) (X 3) (X 4) = X := by
  funext i
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
  rcases h with h | h | h | h | h <;> subst i <;> rfl

-- All 2^5 sets tested, with a literal positive three-edge walk for each.
theorem all_bits_cycle : ∀ a b c d e : Bool, ∃ u v w : Fin 5,
    inversion base (bset a b c d e) u v = true ∧
    inversion base (bset a b c d e) v w = true ∧
    inversion base (bset a b c d e) w u = true := by decide

theorem no_single (X : SetB (Fin 5)) : ¬ Acyclic (inversion base X) := by
  obtain ⟨u,v,w,h1,h2,h3⟩ := all_bits_cycle (X 0) (X 1) (X 2) (X 3) (X 4)
  rw [any_bset X] at h1 h2 h3
  exact triangle_not_acyclic h1 h2 h3

def baseSets : List (SetB (Fin 5)) :=
  [bset true false true false true, bset false false true false true]

theorem base_forward : ∀ u v : Fin 5, perform base baseSets u v = true → u.val < v.val := by decide

theorem base_exact : ExactInv base 2 := by
  constructor
  · exact ⟨baseSets, rfl, acyclic_of_increases Fin.val base_forward⟩
  · intro xs hx
    cases xs with
    | nil => exact triangle_not_acyclic (u := (0 : Fin 5)) (v := 1) (w := 2) (by decide) (by decide) (by decide)
    | cons X xs =>
      cases xs with
      | nil => exact no_single X
      | cons Y ys => simp at hx; omega

-- Identical cyclic isomorphism type in every factor, reversed labeling at block zero.
def factor (i : Fin 5) : Digraph (Fin 3) := fun u v =>
  if i = 0 then decide ((v.val + 1) % 3 = u.val)
  else decide ((u.val + 1) % 3 = v.val)

theorem factors_tournament : ∀ i : Fin 5, Tournament (factor i) := by unfold Tournament; decide

def factorSets (i : Fin 5) : List (SetB (Fin 3)) :=
  [fun u => if i = 0 then (u == 0 || u == 1) else (u == 0 || u == 2)]

-- Ranks for block 0 after reversing 1->0: order 0,2,1. Others: 0,1,2.
def fr (i : Fin 5) (u : Fin 3) : Nat :=
  if i = 0 then if u = 1 then 2 else if u = 2 then 1 else 0 else u.val

theorem factor_forward : ∀ i : Fin 5, ∀ u v : Fin 3,
    perform (factor i) (factorSets i) u v = true → fr i u < fr i v := by decide

theorem factors_cycle : ∀ i : Fin 5, ∃ u v w : Fin 3,
    factor i u v = true ∧ factor i v w = true ∧ factor i w u = true := by decide

theorem factors_exact : ∀ i : Fin 5, ExactInv (factor i) 1 := by
  intro i
  constructor
  · exact ⟨factorSets i, rfl, acyclic_of_increases (fr i) (factor_forward i)⟩
  · intro xs hx
    cases xs with
    | nil =>
      obtain ⟨u,v,w,h1,h2,h3⟩ := factors_cycle i
      exact triangle_not_acyclic h1 h2 h3
    | cons X xs => simp at hx

-- Source Definition 1.6, on the disjoint product vertex set.
def blowup {I V : Type} [DecidableEq I] (T : Digraph I) (D : I → Digraph V) : Digraph (I × V) :=
  fun u v => if u.1 = v.1 then D u.1 u.2 v.2 else T u.1 v.1

abbrev Vertex := Fin 5 × Fin 3

def idx (u : Vertex) : Nat := 3 * u.1.val + u.2.val

-- Six explicit actual vertex sets, transposed from A43's 15 label masks.
-- Each membership list is a subset of the 15 vertices, in the block-major index.
def S0 : SetB Vertex := fun u => [1,3,5,6,7,8,12,13,14].contains (idx u)
def S1 : SetB Vertex := fun u => [0,2,3,5,6,7,8,12,13,14].contains (idx u)
def S2 : SetB Vertex := fun u => [0,1,2,3,5].contains (idx u)
def S3 : SetB Vertex := fun u => [6,8].contains (idx u)
def S4 : SetB Vertex := fun u => [9,11].contains (idx u)
def S5 : SetB Vertex := fun u => [12,14].contains (idx u)
def sixSets : List (SetB Vertex) := [S0,S1,S2,S3,S4,S5]

theorem blowup_forward : ∀ i j : Fin 5, ∀ a b : Fin 3,
    perform (blowup base factor) sixSets (i,a) (j,b) = true → idx (i,a) < idx (j,b) := by decide

theorem blowup_acyclic : Acyclic (perform (blowup base factor) sixSets) := by
  apply acyclic_of_increases idx
  intro ⟨i,a⟩ ⟨j,b⟩
  exact blowup_forward i j a b

theorem blowup_le_six : InvLE (blowup base factor) 6 := ⟨sixSets, by decide, blowup_acyclic⟩

theorem blowup_not_seven : ¬ ExactInv (blowup base factor) 7 := by
  intro h
  exact h.2 sixSets (by decide) blowup_acyclic

-- The literal original is universally quantified over all orders and factors.
-- Its restriction to these orders already fails, with even k=2, n=5.
theorem conjecture_1_15_false : ¬ (∀ (T : Digraph (Fin 5)) (D : Fin 5 → Digraph (Fin 3)),
    Tournament T → ExactInv T 2 → (∀ i, Tournament (D i) ∧ ExactInv (D i) 1) →
    ExactInv (blowup T D) (5+2)) := by
  intro h
  exact blowup_not_seven (h base factor base_tournament base_exact
    (fun i => ⟨factors_tournament i, factors_exact i⟩))

-- A second statement preserves the arbitrary n,m,k quantifiers and evenness.
def Oriented {V : Type} (G : Digraph V) : Prop :=
  (∀ u, G u u = false) ∧ (∀ u v, G u v = true → G v u = false)

theorem factors_oriented : ∀ i : Fin 5, Oriented (factor i) := by unfold Oriented; decide

theorem even_conjecture_false : ¬ (∀ (n m k : Nat) (T : Digraph (Fin n))
    (D : Fin n → Digraph (Fin m)), 2 ≤ k → k % 2 = 0 → Tournament T →
    ExactInv T k → (∀ i, Oriented (D i) ∧ ExactInv (D i) 1) →
    ExactInv (blowup T D) (n+k)) := by
  intro h
  exact blowup_not_seven (h 5 3 2 base factor (by decide) (by decide) base_tournament
    base_exact (fun i => ⟨factors_oriented i, factors_exact i⟩))

#print axioms base_tournament
#print axioms all_bits_cycle
#print axioms base_exact
#print axioms factors_tournament
#print axioms factors_exact
#print axioms blowup_forward
#print axioms blowup_le_six
#print axioms conjecture_1_15_false
#print axioms even_conjecture_false
end BlowupWalk8
