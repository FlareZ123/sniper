import Std.Tactic

namespace W7EmptyWorld89
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def bit (m j : Nat) : Bool := m.testBit j
def masks : List Nat := (List.range 128).filter fun m =>
  ((List.range 7).filter (bit m)).length == 2

def compatible (a b : Nat) : Bool :=
  let u := Nat.lor a b
  a != b && ((List.range 7).any (fun j =>
    bit u j && bit u ((j+1)%7) && bit u ((j+2)%7)) ||
    (List.range 7).any (fun j => bit a j && bit b j && bit u ((j+1)%7)))

-- Ordered clique search. Each recursive step retains only larger compatible vertices.
def hasClique : Nat → List Nat → Bool
  | 0, _ => true
  | k+1, xs => xs.any fun x => hasClique k (xs.filter fun y => x < y && compatible x y)

theorem clique_witness (l xs : List Nat)
    (hm : ∀ x ∈ l, x ∈ xs)
    (hc : l.Pairwise (fun a b => a < b ∧ compatible a b = true)) :
    hasClique l.length xs = true := by
  induction l generalizing xs with
  | nil => rfl
  | cons x l ih =>
    rw [List.pairwise_cons] at hc
    simp only [List.length_cons,hasClique,List.any_eq_true]
    refine ⟨x,hm x (by simp),?_⟩
    apply ih
    · intro y hy
      simp only [List.mem_filter]
      refine ⟨hm y (by simp [hy]),?_⟩
      obtain ⟨hxy,hcomp⟩ := hc.1 y hy
      simp [hxy,hcomp]
    · exact hc.2

theorem no_six_clique_computation : hasClique 6 masks = false := by decide
theorem five_clique_computation : hasClique 5 masks = true := by decide

theorem no_six_clique (l : List Nat) (hlen : l.length = 6)
    (hm : ∀ x ∈ l, x ∈ masks)
    (hc : l.Pairwise (fun a b => a < b ∧ compatible a b = true)) : False := by
  have h := clique_witness l masks hm hc
  rw [hlen,no_six_clique_computation] at h
  contradiction

theorem mask_count : masks.length = 21 := by decide
#print axioms no_six_clique
#print axioms five_clique_computation
end W7EmptyWorld89
