import Std
import Lean.Elab.Tactic.Omega

/-!
# Counted paths with an erasure-invariant editing potential

This file formalizes the numerical/path-theoretic core of the Gallai distance
argument.  The graph-theoretic erasure-invariance lemma is an explicit hypothesis
of `Model`; no cograph theorem, Gallai partition theorem, or graph-counting fact
is asserted here without proof.  All conclusions quantify over every model
satisfying the displayed local laws.  There are no added axioms or sorry proofs.
-/

namespace GallaiPotential

universe u

inductive Kind where
  | erase
  | restore
  | flip
  deriving DecidableEq, Repr

/-- `q` counts nontarget edges and `d` is a nonnegative editing obstruction.
`erase` assigns the target, `restore` deletes it, and `flip` changes one
nontarget colour to the other.  Only the downward unit bound on a flip is needed.
-/
structure Model (State : Type u) where
  q : State → Nat
  d : State → Nat
  step : State → Kind → State → Prop
  erase_q : ∀ {s t}, step s .erase t → q s = q t + 1
  restore_q : ∀ {s t}, step s .restore t → q t = q s + 1
  flip_q : ∀ {s t}, step s .flip t → q s = q t
  erase_d : ∀ {s t}, step s .erase t → d s = d t
  restore_d : ∀ {s t}, step s .restore t → d s = d t
  flip_d : ∀ {s t}, step s .flip t → d s ≤ d t + 1

/-- A relational trace, indexed by its length and its three move counts. -/
inductive Trace {State : Type u} (M : Model State) :
    State → State → Nat → Nat → Nat → Nat → Prop where
  | nil (s) : Trace M s s 0 0 0 0
  | erase {s t z n e r f} :
      M.step s .erase t → Trace M t z n e r f →
      Trace M s z (n + 1) (e + 1) r f
  | restore {s t z n e r f} :
      M.step s .restore t → Trace M t z n e r f →
      Trace M s z (n + 1) e (r + 1) f
  | flip {s t z n e r f} :
      M.step s .flip t → Trace M t z n e r f →
      Trace M s z (n + 1) e r (f + 1)

variable {State : Type u} {M : Model State}
variable {s t z : State} {n e r f : Nat}

theorem count_partition (p : Trace M s t n e r f) : n = e + r + f := by
  induction p with
  | nil => simp
  | erase h p ih => omega
  | restore h p ih => omega
  | flip h p ih => omega

theorem q_balance (p : Trace M s t n e r f) : M.q s + r = M.q t + e := by
  induction p with
  | nil => simp
  | erase h p ih =>
      have hq := M.erase_q h
      omega
  | restore h p ih =>
      have hq := M.restore_q h
      omega
  | flip h p ih =>
      have hq := M.flip_q h
      omega

theorem editing_drop_bound (p : Trace M s t n e r f) : M.d s ≤ M.d t + f := by
  induction p with
  | nil => simp
  | erase h p ih =>
      have hd := M.erase_d h
      omega
  | restore h p ih =>
      have hd := M.restore_d h
      omega
  | flip h p ih =>
      have hd := M.flip_d h
      omega

/-- No truncated subtraction is needed, so this also holds for arbitrary ends. -/
theorem length_balance (p : Trace M s t n e r f) :
    n + M.q t = M.q s + 2 * r + f := by
  have hc := count_partition p
  have hq := q_balance p
  omega

theorem potential_lower_bound (p : Trace M s t n e r f) :
    M.q s + M.d s ≤ n + M.q t + M.d t := by
  have hn := length_balance p
  have hd := editing_drop_bound p
  omega

/-- Equality in the potential bound excludes every restoration and forces
the exact numbers of binary flips and target assignments. -/
theorem equality_rigidity (p : Trace M s t n e r f)
    (optimal : n + M.q t + M.d t = M.q s + M.d s) :
    r = 0 ∧ e + M.q t = M.q s ∧ f + M.d t = M.d s := by
  have hn := length_balance p
  have hd := editing_drop_bound p
  have hq := q_balance p
  omega

theorem target_length_identity (p : Trace M s t n e r f) (target : M.q t = 0) :
    n = M.q s + 2 * r + f := by
  have hn := length_balance p
  omega

theorem target_lower_bound (p : Trace M s t n e r f)
    (target_q : M.q t = 0) (target_d : M.d t = 0) :
    M.q s + M.d s ≤ n := by
  have h := potential_lower_bound p
  omega

theorem target_geodesic_counts (p : Trace M s t n e r f)
    (target_q : M.q t = 0) (target_d : M.d t = 0)
    (optimal : n = M.q s + M.d s) :
    r = 0 ∧ e = M.q s ∧ f = M.d s := by
  have h := equality_rigidity p (by omega)
  omega

/-- The structural part of the eight-vertex example supplies `restore_min`.
This theorem checks the complete remaining obstruction arithmetic. -/
theorem strengthened_lower_bound (p : Trace M s t n e r f)
    (target_q : M.q t = 0) (target_d : M.d t = 0)
    {r₀ : Nat} (restore_min : r₀ ≤ r) :
    M.q s + M.d s + 2 * r₀ ≤ n := by
  have hn := length_balance p
  have hd := editing_drop_bound p
  omega

theorem eight_vertex_lower_bound (p : Trace M s t n e r f)
    (start_q : M.q s = 24) (start_d : M.d s = 4)
    (target_q : M.q t = 0) (target_d : M.d t = 0)
    (restore_min : 2 ≤ r) : 32 ≤ n := by
  have h := strengthened_lower_bound p target_q target_d restore_min
  omega

theorem step_potential_bound {k : Kind} (h : M.step s k t) :
    M.q s + M.d s ≤ M.q t + M.d t + 1 := by
  cases k with
  | erase =>
      have hq := M.erase_q h
      have hd := M.erase_d h
      omega
  | restore =>
      have hq := M.restore_q h
      have hd := M.restore_d h
      omega
  | flip =>
      have hq := M.flip_q h
      have hd := M.flip_d h
      omega

/-- A potential-optimal whole trace forces its first edge and its tail both
to be tight.  Iterating this theorem gives the per-move rigidity statement. -/
theorem optimal_first_step {k : Kind} (h : M.step s k t)
    (tail : Trace M t z n e r f)
    (optimal : n + 1 + M.q z + M.d z = M.q s + M.d s) :
    M.q s + M.d s = M.q t + M.d t + 1 ∧
    n + M.q z + M.d z = M.q t + M.d t := by
  have hs := step_potential_bound h
  have ht := potential_lower_bound tail
  omega

theorem tight_flip_drops_editing (h : M.step s .flip t)
    (tight : M.q s + M.d s = M.q t + M.d t + 1) :
    M.d s = M.d t + 1 := by
  have hq := M.flip_q h
  omega

theorem restoration_not_tight (h : M.step s .restore t) :
    M.q s + M.d s ≠ M.q t + M.d t + 1 := by
  have hq := M.restore_q h
  have hd := M.restore_d h
  omega

#print axioms count_partition
#print axioms q_balance
#print axioms editing_drop_bound
#print axioms length_balance
#print axioms potential_lower_bound
#print axioms equality_rigidity
#print axioms target_length_identity
#print axioms target_lower_bound
#print axioms target_geodesic_counts
#print axioms strengthened_lower_bound
#print axioms eight_vertex_lower_bound
#print axioms step_potential_bound
#print axioms optimal_first_step
#print axioms tight_flip_drops_editing
#print axioms restoration_not_tight

end GallaiPotential
