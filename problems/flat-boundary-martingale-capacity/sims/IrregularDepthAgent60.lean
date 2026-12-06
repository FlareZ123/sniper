import Std
open Lean

/-! Finite-tree core for the isolated-atom depth obstruction. A Boolean true
leaf denotes a target atom that has no interior chord to any target atom.
The geometry, coding, and expected-time optimization are analytic. -/
namespace IrregularDepthAgent60

inductive Tree where
  | leaf (isolated : Bool)
  | fork (left right : Tree)

def height : Tree → Nat
  | .leaf _ => 0
  | .fork l r => 1 + max (height l) (height r)

def isolatedCount : Tree → Nat
  | .leaf true => 1
  | .leaf false => 0
  | .fork l r => isolatedCount l + isolatedCount r

def cherryOK : Tree → Tree → Prop
  | .leaf a, .leaf b => a = false ∧ b = false
  | _, _ => True

def legal : Tree → Prop
  | .leaf _ => True
  | .fork l r => legal l ∧ legal r ∧ cherryOK l r

theorem leaf_height (t : Tree) (h : height t = 0) : ∃ a, t = .leaf a := by
  cases t with
  | leaf a => exact ⟨a, rfl⟩
  | fork l r => simp [height] at h

theorem shallow_fork_count (l r : Tree) (h : height (.fork l r) ≤ 1)
    (ok : legal (.fork l r)) : isolatedCount (.fork l r) = 0 := by
  have hl : height l = 0 := by simp [height] at h; omega
  have hr : height r = 0 := by simp [height] at h; omega
  obtain ⟨a, rfl⟩ := leaf_height l hl
  obtain ⟨b, rfl⟩ := leaf_height r hr
  simp [legal, cherryOK] at ok
  obtain ⟨rfl, rfl⟩ := ok
  rfl

theorem depth_two_bound (t : Tree) (h : height t ≤ 2) (ok : legal t) :
    isolatedCount t ≤ 1 := by
  cases t with
  | leaf a => cases a <;> decide
  | fork l r =>
    have hl : height l ≤ 1 := by simp [height] at h; omega
    have hr : height r ≤ 1 := by simp [height] at h; omega
    rcases ok with ⟨okl, okr, okc⟩
    cases l with
    | leaf a =>
      cases r with
      | leaf b =>
        simp [cherryOK] at okc
        obtain ⟨rfl, rfl⟩ := okc
        decide
      | fork u v =>
        rw [isolatedCount, shallow_fork_count u v hr okr]
        cases a <;> decide
    | fork u v =>
      have hz := shallow_fork_count u v hl okl
      cases r with
      | leaf b =>
        rw [isolatedCount, hz]
        cases b <;> decide
      | fork s t =>
        rw [isolatedCount, hz, shallow_fork_count s t hr okr]
        decide

-- A tree of depth at most n+2 can have at most 2^n isolated leaves.
theorem isolated_depth_bound (n : Nat) (t : Tree)
    (h : height t ≤ n+2) (ok : legal t) : isolatedCount t ≤ 2^n := by
  induction n generalizing t with
  | zero => simpa using depth_two_bound t h ok
  | succ n ih =>
    cases t with
    | leaf a =>
      cases a <;> simp [isolatedCount]
      exact Nat.one_le_pow _ _ (by decide)
    | fork l r =>
      have hl : height l ≤ n+2 := by simp [height] at h; omega
      have hr : height r ≤ n+2 := by simp [height] at h; omega
      have bl := ih l hl ok.1
      have br := ih r hr ok.2.1
      simp only [isolatedCount, Nat.pow_succ]
      omega

def triple : Tree := .fork (.leaf true) (.fork (.leaf false) (.leaf false))

def balanced : Nat → Tree
  | 0 => triple
  | n+1 => .fork (balanced n) (balanced n)

theorem balanced_nonleaf (n : Nat) : ∃ l r, balanced n = .fork l r := by
  cases n with
  | zero => exact ⟨_, _, rfl⟩
  | succ n => exact ⟨_, _, rfl⟩

theorem balanced_legal (n : Nat) : legal (balanced n) := by
  induction n with
  | zero => simp [balanced, triple, legal, cherryOK]
  | succ n ih =>
    obtain ⟨l, r, h⟩ := balanced_nonleaf n
    simp only [balanced, legal]
    exact ⟨ih, ih, by rw [h]; trivial⟩

theorem balanced_height (n : Nat) : height (balanced n) = n+2 := by
  induction n with
  | zero => decide
  | succ n ih => simp [balanced, height, ih]; omega

theorem balanced_isolated (n : Nat) : isolatedCount (balanced n) = 2^n := by
  induction n with
  | zero => decide
  | succ n ih => simp [balanced, isolatedCount, ih, Nat.pow_succ]; omega

end IrregularDepthAgent60

#print axioms IrregularDepthAgent60.shallow_fork_count
#print axioms IrregularDepthAgent60.depth_two_bound
#print axioms IrregularDepthAgent60.isolated_depth_bound
#print axioms IrregularDepthAgent60.balanced_legal
#print axioms IrregularDepthAgent60.balanced_height
#print axioms IrregularDepthAgent60.balanced_isolated
