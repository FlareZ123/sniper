import Std

namespace DualLift99

-- A kernel-checked certificate calculus for the linear-disequality system.
-- An equation is a bit mask, interpreted as a mod-2 dot product with rhs 1.
def dotN (m a : BitVec n) : Nat → Bool
  | 0 => false
  | k+1 => dotN m a k ^^ (m.getLsbD k && a.getLsbD k)

def dot (m a : BitVec n) : Bool := dotN m a n

def xorRows : List (BitVec n) → BitVec n
  | [] => 0
  | m::ms => m ^^^ xorRows ms

theorem dotN_xor (m k a : BitVec n) (i : Nat) :
    dotN (m ^^^ k) a i = (dotN m a i ^^ dotN k a i) := by
  induction i with
  | zero => rfl
  | succ i ih =>
    simp only [dotN, ih, BitVec.getLsbD_xor]
    generalize h1 : dotN m a i = b1
    generalize h2 : dotN k a i = b2
    generalize h3 : m.getLsbD i = b3
    generalize h4 : k.getLsbD i = b4
    generalize h5 : a.getLsbD i = b5
    cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> decide

theorem dot_xor (m k a : BitVec n) :
    dot (m ^^^ k) a = (dot m a ^^ dot k a) := dotN_xor m k a n

theorem dotN_zero (a : BitVec n) (i : Nat) : dotN 0 a i = false := by
  induction i with
  | zero => rfl
  | succ i ih =>
    change (dotN (0 : BitVec n) a i ^^ ((0 : BitVec n).getLsbD i && a.getLsbD i)) = false
    rw [ih]
    simp

theorem dot_zero (a : BitVec n) : dot 0 a = false := dotN_zero a n

-- Use an explicitly recursive parity so the proof does not rely on arithmetic
-- or an external SAT solver.
def parity : List α → Bool
  | [] => false
  | _::xs => !parity xs

theorem all_true_xor (a : BitVec n) (ms : List (BitVec n))
    (h : ∀ m ∈ ms, dot m a = true) :
    dot (xorRows ms) a = parity ms := by
  induction ms with
  | nil => exact dot_zero a
  | cons m ms ih =>
    have hm : dot m a = true := h m (by simp)
    have hs : ∀ k ∈ ms, dot k a = true := fun k hk => h k (by simp [hk])
    simp only [xorRows, parity, dot_xor, hm, ih hs]
    cases parity ms <;> rfl

theorem odd_xor_conflict (a : BitVec n) (ms : List (BitVec n))
    (hz : xorRows ms = 0) (ho : parity ms = true) :
    ¬ (∀ m ∈ ms, dot m a = true) := by
  intro h
  have h' := all_true_xor a ms h
  rw [hz, ho, dot_zero] at h'
  contradiction

def Sat (clauses : List (List (BitVec n))) (a : BitVec n) : Prop :=
  ∀ c ∈ clauses, ∃ m ∈ c, dot m a = true

-- Every node branches on every allowed scalar alternative of one clause.
-- At a leaf, an odd XOR of equations already selected on the path is zero.
inductive Refutes (clauses : List (List (BitVec n))) : List (BitVec n) → Prop where
  | conflict {path : List (BitVec n)} (rows : List (BitVec n))
      (sub : ∀ m ∈ rows, m ∈ path)
      (zero : xorRows rows = 0) (odd : parity rows = true) : Refutes clauses path
  | split {path : List (BitVec n)} (c : List (BitVec n)) (hc : c ∈ clauses)
      (branches : ∀ m ∈ c, Refutes clauses (m :: path)) : Refutes clauses path

theorem Refutes.sound {clauses : List (List (BitVec n))} {path : List (BitVec n)}
    (cert : Refutes clauses path) (a : BitVec n) (hs : Sat clauses a) :
    ¬ (∀ m ∈ path, dot m a = true) := by
  induction cert with
  | conflict rows sub hz ho =>
    intro hp
    exact odd_xor_conflict a rows hz ho (fun m hm => hp m (sub m hm))
  | split c hc branches ih =>
    intro hp
    obtain ⟨m, hm, ht⟩ := hs c hc
    apply ih m hm
    intro k hk
    simp only [List.mem_cons] at hk
    rcases hk with h | h
    · simpa [h] using ht
    · exact hp k h

theorem refutes_unsat {clauses : List (List (BitVec n))}
    (cert : Refutes clauses []) : ¬ ∃ a : BitVec n, Sat clauses a := by
  rintro ⟨a, ha⟩
  exact cert.sound a ha (by simp)

-- A concrete nontrivial branch certificate, checked by ordinary kernel decide.
-- x=1 or z=1, x+w=1, z+w=1, w=1: either branch is contradictory.
def exampleClauses : List (List (BitVec 4)) := [[1,4],[9],[12],[8]]

theorem example_refuted : ¬ ∃ a : BitVec 4, Sat exampleClauses a := by
  apply refutes_unsat
  apply Refutes.split [9] (by decide)
  intro m hm; simp at hm; subst m
  apply Refutes.split [12] (by decide)
  intro m hm; simp at hm; subst m
  apply Refutes.split [8] (by decide)
  intro m hm; simp at hm; subst m
  apply Refutes.split [1,4] (by decide)
  intro m hm
  simp at hm
  rcases hm with hm | hm
  · subst m
    exact Refutes.conflict [1,9,8] (by decide) (by decide) (by decide)
  · subst m
    exact Refutes.conflict [4,12,8] (by decide) (by decide) (by decide)

#print axioms dotN_xor
#print axioms odd_xor_conflict
#print axioms refutes_unsat
#print axioms example_refuted

end DualLift99
