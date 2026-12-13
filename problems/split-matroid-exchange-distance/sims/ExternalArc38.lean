import Std

namespace ExternalArc38

-- Pure arithmetic supporting the unrestricted external-demand arc theorem.
-- The manuscript and the exact local proof-tree replay supply the geometry.
def pairCount (n : Nat) : Nat := n * (n - 1) / 2

def excess : List Nat -> Nat
  | [] => 0
  | n :: ns => n - 1 + excess ns

def zeros : List Nat -> Nat
  | [] => 0
  | n :: ns => (if n = 0 then 1 else 0) + zeros ns

def cofreePairs : List Nat -> Nat
  | [] => 0
  | n :: ns => pairCount n + cofreePairs ns

theorem pairCount_small (n : Nat) (h : n <= 3) :
    2 * pairCount n <= 3 * (n - 1) := by
  have hn : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases hn with rfl | rfl | rfl | rfl <;> decide

theorem free_mass (ns : List Nat) :
    ns.sum + zeros ns = ns.length + excess ns := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    simp only [List.sum_cons, List.length_cons, zeros, excess]
    by_cases h : n = 0
    · simp [h] at *; omega
    · simp [h]; omega

theorem cofree_bound (ns : List Nat) (h : ∀ n ∈ ns, n <= 3) :
    2 * cofreePairs ns <= 3 * excess ns := by
  induction ns with
  | nil => decide
  | cons n ns ih =>
    have hn : n <= 3 := h n (by simp)
    have ht : ∀ m ∈ ns, m <= 3 := by
      intro m hm
      exact h m (by simp [hm])
    have p := pairCount_small n hn
    have q := ih ht
    simp only [cofreePairs, excess]
    omega

theorem cofree_internal (ns : List Nat) (E : Nat)
    (hcap : ∀ n ∈ ns, n <= 3) (hmass : ns.sum = ns.length)
    (hzero : zeros ns <= E) :
    2 * cofreePairs ns <= 3 * E := by
  have p := free_mass ns
  have q := cofree_bound ns hcap
  omega

-- G = clean vertices, D = dirty vertices, F = self-free vertices,
-- M = missing external outgoing slots at clean vertices,
-- I = internal arcs entering dirty vertices,
-- B = unordered cofree target pairs, good = good external arcs.
theorem arc_count (k G D F E M I B good : Nat)
    (hpartition : G + D = k)
    (hout : G + F <= good + M)
    (hin : good + I <= 2 * D + B)
    (hM : M <= E) (hB : 2 * B <= 3 * E) :
    2 * (k + F) + 2 * I <= 6 * D + 5 * E := by omega

-- Without any internal demand, the sharper predecessor is recovered.
theorem no_internal (k G D F good : Nat)
    (hpartition : G + D = k)
    (hout : G + F <= good)
    (hin : good <= 2 * D) : k + F <= 3 * D := by omega

#print axioms pairCount_small
#print axioms free_mass
#print axioms cofree_internal
#print axioms arc_count
#print axioms no_internal
end ExternalArc38
