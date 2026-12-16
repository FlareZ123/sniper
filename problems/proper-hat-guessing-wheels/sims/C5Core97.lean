import Std
import Std.Tactic
import Std.Sat.CNF.Sat

namespace C5Review97
abbrev Vertex := Fin 5
abbrev World (q : Nat) := Vertex → Fin q
abbrev Rule (q : Nat) := Vertex → Fin q → Fin q → Fin q

def next (i : Vertex) : Vertex := i + 1
def prev (i : Vertex) : Vertex := i - 1

def Proper {q : Nat} (w : World q) : Prop := ∀ i, w i ≠ w (next i)
def Legal {q : Nat} (f : Rule q) : Prop := ∀ i a b, f i a b ≠ a ∧ f i a b ≠ b
def Wins {q : Nat} (f : Rule q) : Prop := ∀ w : World q, Proper w → ∃ i, f i (w (prev i)) (w (next i)) = w i

def CanWin (q : Nat) : Prop := ∃ f : Rule q, Wins f

def mkWorld {q : Nat} (a b c d e : Fin q) : World q := fun i =>
  if i = 0 then a else if i = 1 then b else if i = 2 then c else if i = 3 then d else e

private theorem fin5_cases (i : Vertex) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by
  have h := i.isLt
  have hh : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 := by omega
  rcases hh with hh|hh|hh|hh|hh <;> first | exact Or.inl (Fin.ext hh) | exact Or.inr (Or.inl (Fin.ext hh)) | exact Or.inr (Or.inr (Or.inl (Fin.ext hh))) | exact Or.inr (Or.inr (Or.inr (Or.inl (Fin.ext hh)))) | exact Or.inr (Or.inr (Or.inr (Or.inr (Fin.ext hh))))

theorem world_eq (w : World q) : mkWorld (w 0) (w 1) (w 2) (w 3) (w 4) = w := by
  funext i
  rcases fin5_cases i with h|h|h|h|h <;> subst i <;> simp [mkWorld]

-- A concrete four-color rule. Players 0 and 2 use the center (vertex 1),
-- players 3 and 4 can guess arbitrarily.
def center4 (a c : Fin 4) : Fin 4 :=
  if (0 : Fin 4) ≠ a ∧ 0 ≠ c ∧ a ≠ 0+1 ∧ c ≠ 0+2 then 0 else
  if (1 : Fin 4) ≠ a ∧ 1 ≠ c ∧ a ≠ 1+1 ∧ c ≠ 1+2 then 1 else
  if (2 : Fin 4) ≠ a ∧ 2 ≠ c ∧ a ≠ 2+1 ∧ c ≠ 2+2 then 2 else 3

def rule4 : Rule 4 := fun i a c =>
  if i = 0 then c+1 else if i = 1 then center4 a c else if i = 2 then a+2 else 0

theorem triple4 : ∀ a b c : Fin 4, a ≠ b → b ≠ c →
    b+1=a ∨ center4 a c=b ∨ b+2=c := by decide

theorem win4 : CanWin 4 := by
  refine ⟨rule4, ?_⟩
  intro w hp
  have h01 : w 0 ≠ w 1 := hp 0
  have h12 : w 1 ≠ w 2 := hp 1
  rcases triple4 (w 0) (w 1) (w 2) h01 h12 with h|h|h
  · exact ⟨0, h⟩
  · exact ⟨1, h⟩
  · exact ⟨2, h⟩

-- Restriction to a positive smaller palette. No legal-guess assumption is
-- needed; an out-of-palette guess is replaced by color zero.
def embed {k q : Nat} (h : k ≤ q) (c : Fin k) : Fin q := ⟨c.val, Nat.lt_of_lt_of_le c.isLt h⟩
def cut {k q : Nat} (hk : 0 < k) (c : Fin q) : Fin k :=
  if hc : c.val < k then ⟨c.val,hc⟩ else ⟨0,hk⟩
theorem embed_injective {k q : Nat} (h : k ≤ q) {a b : Fin k} : embed h a = embed h b → a=b := by
  intro h'; exact Fin.ext (congrArg (fun c : Fin q => c.val) h')
theorem cut_embed {k q : Nat} (hk : 0 < k) (h : k ≤ q) (c : Fin k) : cut hk (embed h c) = c := by
  simp [cut,embed,c.isLt]

theorem monotone {k q : Nat} (hk : 0 < k) (h : k ≤ q) : CanWin q → CanWin k := by
  rintro ⟨f,hf⟩
  refine ⟨fun i a b => cut hk (f i (embed h a) (embed h b)), ?_⟩
  intro w hw
  let w' : World q := fun i => embed h (w i)
  have hp : Proper w' := by
    intro i he; exact hw i (embed_injective h he)
  obtain ⟨i,hi⟩ := hf w' hp
  refine ⟨i,?_⟩
  change cut hk (f i (embed h (w (prev i))) (embed h (w (next i)))) = w i
  change f i (embed h (w (prev i))) (embed h (w (next i))) = embed h (w i) at hi
  rw [hi,cut_embed]

-- Legalization of guesses on five colors: all proper-world successes survive.
def fallback5 (a b : Fin 5) : Fin 5 :=
  if (0 : Fin 5) ≠ a ∧ 0 ≠ b then 0 else if (1 : Fin 5) ≠ a ∧ 1 ≠ b then 1 else 2

theorem fallback5_legal : ∀ a b, fallback5 a b ≠ a ∧ fallback5 a b ≠ b := by decide

def normalize5 (f : Rule 5) : Rule 5 := fun i a b =>
  if f i a b ≠ a ∧ f i a b ≠ b then f i a b else fallback5 a b

theorem normalize5_legal (f : Rule 5) : Legal (normalize5 f) := by
  intro i a b; unfold normalize5; split
  · assumption
  · exact fallback5_legal a b

theorem prev_next : ∀ i : Vertex, next (prev i) = i := by decide

theorem normalize5_wins {f : Rule 5} (h : Wins f) : Wins (normalize5 f) := by
  intro w hw
  obtain ⟨i,hi⟩ := h w hw
  have h1 : w i ≠ w (prev i) := by
    have h' := hw (prev i)
    rw [prev_next] at h'
    exact Ne.symm h'
  have h2 := hw i
  refine ⟨i,?_⟩
  simp [normalize5,hi,h1,h2]

-- A kernel-checked exact profile implication. The ten lower bounds are
-- the sums over all three-element subsets of the five color counts.
theorem profile_constraints (a b c d e : Nat)
    (ha : 4 ≤ a) (hb : 4 ≤ b) (hc : 4 ≤ c) (hd : 4 ≤ d) (he : 4 ≤ e)
    (hs : a+b+c+d+e=25)
    (h1 : 14 ≤ a+b+c) (h2 : 14 ≤ a+b+d) (h3 : 14 ≤ a+b+e)
    (h4 : 14 ≤ a+c+d) (h5 : 14 ≤ a+c+e) (h6 : 14 ≤ a+d+e)
    (h7 : 14 ≤ b+c+d) (h8 : 14 ≤ b+c+e) (h9 : 14 ≤ b+d+e) (h10 : 14 ≤ c+d+e) :
    a≤6 ∧ b≤6 ∧ c≤6 ∧ d≤6 ∧ e≤6 ∧
    (5≤a∨5≤b) ∧ (5≤a∨5≤c) ∧ (5≤a∨5≤d) ∧ (5≤a∨5≤e) ∧
    (5≤b∨5≤c) ∧ (5≤b∨5≤d) ∧ (5≤b∨5≤e) ∧
    (5≤c∨5≤d) ∧ (5≤c∨5≤e) ∧ (5≤d∨5≤e) := by omega

theorem sorted_profiles (a b c d e : Nat)
    (ha : 4≤a) (hab : a≤b) (hbc : b≤c) (hcd : c≤d) (hde : d≤e)
    (hs : a+b+c+d+e=25) (ht : 14≤a+b+c) :
    (a=5 ∧ b=5 ∧ c=5 ∧ d=5 ∧ e=5) ∨ (a=4 ∧ b=5 ∧ c=5 ∧ d=5 ∧ e=6) := by omega

-- Exact semantics of the one-hot formula, expressed on typed atoms rather
-- than DIMACS variable names. This is the direction needed for UNSAT.
open Std.Sat
structure Atom where
  i : Vertex
  a : Fin 5
  b : Fin 5
  c : Fin 5
  deriving DecidableEq

def assignment (f : Rule 5) (v : Atom) : Bool := decide (f v.i v.a v.b = v.c)
def outputs (a b : Fin 5) : List (Fin 5) := (List.finRange 5).filter (fun c => c != a && c != b)
def rowClause (i : Vertex) (a b : Fin 5) : CNF.Clause Atom :=
  CNF.Clause.ofLiterals ((outputs a b).map (fun c => (⟨i,a,b,c⟩,true)))
def pairClause (i : Vertex) (a b c d : Fin 5) : CNF.Clause Atom :=
  CNF.Clause.ofLiterals [(⟨i,a,b,c⟩,false),(⟨i,a,b,d⟩,false)]
def worldClause (w : World 5) : CNF.Clause Atom :=
  CNF.Clause.ofLiterals ((List.finRange 5).map (fun i => (⟨i,w (prev i),w (next i),w i⟩,true)))

theorem row_sat (f : Rule 5) (h : Legal f) (i : Vertex) (a b : Fin 5) :
    CNF.Clause.Sat (assignment f) (rowClause i a b) := by
  simp [CNF.Clause.sat_def,CNF.Clause.eval,rowClause,outputs,assignment,List.any_eq_true]
  exact h i a b

theorem pair_sat (f : Rule 5) (i : Vertex) (a b c d : Fin 5) (h : c ≠ d) :
    CNF.Clause.Sat (assignment f) (pairClause i a b c d) := by
  simp [CNF.Clause.sat_def,CNF.Clause.eval,pairClause,assignment]
  by_cases hc : f i a b = c
  · exact Or.inr (fun hd => h (hc.symm.trans hd))
  · exact Or.inl hc

theorem world_sat (f : Rule 5) (h : Wins f) (w : World 5) (hp : Proper w) :
    CNF.Clause.Sat (assignment f) (worldClause w) := by
  obtain ⟨i,hi⟩ := h w hp
  simp [CNF.Clause.sat_def,CNF.Clause.eval,worldClause,assignment,List.any_eq_true]
  exact ⟨i,hi⟩

-- The counter's four clauses are equivalent to the claimed Boolean recurrence.
theorem threshold_gate (x u v t : Bool) :
    ((!u || t) && (!x || !v || t) && (!t || u || x) && (!t || u || v)) =
      (t == (u || (x && v))) := by cases x <;> cases u <;> cases v <;> cases t <;> decide

def hits (xs : List Bool) : Nat := xs.count true

theorem count_step (x : Bool) (xs : List Bool) (k : Nat) :
    decide (k+1 ≤ hits (x::xs)) = (decide (k+1 ≤ hits xs) || (x && decide (k ≤ hits xs))) := by
  cases x
  · simp [hits]
    by_cases h : k+1 ≤ List.count true xs <;> simp [h]
  · simp [hits]
    by_cases h : k ≤ List.count true xs
    · simp [h]
    · have h' : ¬ (k+1 ≤ List.count true xs) := by omega
      simp [h,h']

-- If the finite five-color upper certificate holds, this is precisely the
-- original largest-palette assertion, not a restricted strategy statement.
theorem exact_from_five (h5 : ¬CanWin 5) : CanWin 4 ∧ ∀ q, 5 ≤ q → ¬CanWin q := by
  refine ⟨win4,?_⟩
  intro q hq hwin
  exact h5 (monotone (by decide : 0 < 5) hq hwin)

#print axioms win4
#print axioms monotone
#print axioms normalize5_wins
#print axioms profile_constraints
#print axioms sorted_profiles
#print axioms row_sat
#print axioms pair_sat
#print axioms world_sat
#print axioms threshold_gate
#print axioms count_step
#print axioms exact_from_five
end C5Review97
