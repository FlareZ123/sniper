import Std

/- Abstract language-transfer core. A transition list contains one entry per
   eligible edge (including repetitions for parallel edges). This proof does
   not formalize the physical parking/carry or Stirling stack bridge. -/
namespace DisplacementTransferCritic

abbrev Graph := Nat → Nat → List Nat

def step (g : Graph) (s : List Nat) (a : Nat) : List Nat :=
  s.flatMap (fun x => g x a)

def paths (g : Graph) (s : List Nat) : List Nat → List Nat
  | [] => s
  | a :: w => paths g (step g s a) w

def subsets (g : Graph) (s : List Nat) : List Nat → List Nat
  | [] => s.eraseDups
  | a :: w => subsets g ((step g s a).eraseDups) w

def Same (s t : List Nat) : Prop := ∀ x, x ∈ s ↔ x ∈ t

theorem same_step (g : Graph) (a : Nat) (s t : List Nat)
    (h : Same s t) : Same (step g s a) (step g t a) := by
  intro x
  simp only [step, List.mem_flatMap]
  constructor <;> intro H
  · obtain ⟨y, hy, hx⟩ := H
    exact ⟨y, (h y).mp hy, hx⟩
  · obtain ⟨y, hy, hx⟩ := H
    exact ⟨y, (h y).mpr hy, hx⟩

theorem same_dedup (s t : List Nat) (h : Same s t) :
    Same s.eraseDups t := by
  intro x
  simpa only [List.mem_eraseDups] using h x

theorem same_paths (g : Graph) (w s t : List Nat) (h : Same s t) :
    Same (paths g s w) (paths g t w) := by
  induction w generalizing s t with
  | nil => exact h
  | cons a w ih => exact ih _ _ (same_step g a s t h)

theorem determinization (g : Graph) (w s t : List Nat) (h : Same s t) :
    Same (subsets g s w) (paths g t w) := by
  induction w generalizing s t with
  | nil => exact same_dedup s t h
  | cons a w ih => exact ih _ _ (same_dedup _ _ (same_step g a s t h))

theorem recognize (g : Graph) (w : List Nat) (start finish : Nat) :
    finish ∈ subsets g [start] w ↔ finish ∈ paths g [start] w :=
  determinization g w [start] [start] (fun _ => Iff.rfl) finish

theorem suffix_equivalence (g : Graph) (s t w : List Nat) (finish : Nat)
    (h : Same s t) :
    finish ∈ subsets g s w ↔ finish ∈ subsets g t w := by
  exact (determinization g w s t h finish).trans
    (determinization g w t t (fun _ => Iff.rfl) finish).symm

theorem paths_append (g : Graph) (s u v : List Nat) :
    paths g s (u ++ v) = paths g (paths g s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons a u ih => exact ih (step g s a)

#print axioms same_step
#print axioms determinization
#print axioms recognize
#print axioms suffix_equivalence
#print axioms paths_append
end DisplacementTransferCritic
