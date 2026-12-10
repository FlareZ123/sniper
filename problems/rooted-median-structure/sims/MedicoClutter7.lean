import Std

/-! Finite combinatorial core of the blown-up pentagon nerve obstruction.
The ambient AM path/square exchange and greatest-support interfaces are analytic. -/
namespace MedicoClutter7

abbrev I := Fin 5

def next (i : I) : I := ⟨(i.val + 1) % 5, by omega⟩

def edge (i : I) : Nat := 2^i.val + 2^(next i).val

def sub (a b : Nat) : Bool := (a &&& b) == a

def present (u : Nat) (i : I) : Bool := sub (edge i) u

def parity (i j : I) : Bool := (next i == j) || (next j == i)

def xor (x y : Bool) : Bool := x != y

-- Full-block support of any actual vertex is a proper subset of the five blocks.
-- Each triple of minima it contains is a consecutive triple (up to repetition).
theorem triangle_even : ∀ (u : Fin 32) (i j k : I), u.val != 31 →
    present u.val i = true → present u.val j = true → present u.val k = true →
    xor (xor (parity i j) (parity j k)) (parity k i) = false := by decide

-- Every square has all of its chosen minimum labels contained in its top.
-- The parity around the square vanishes, even for coincident labels.
theorem square_even : ∀ (u : Fin 32) (i j k l : I), u.val != 31 →
    present u.val i = true → present u.val j = true → present u.val k = true → present u.val l = true →
    xor (xor (xor (parity i j) (parity j k)) (parity k l)) (parity l i) = false := by
  intro u i j k l hu hi hj hk hl
  have h1 := triangle_even u i j k hu hi hj hk
  have h2 := triangle_even u i k l hu hi hk hl
  have hs : parity k i = parity i k := by
    unfold parity
    exact Bool.or_comm _ _
  rw [hs] at h1
  have alg : ∀ a b c d e : Bool,
      xor (xor a b) c = false → xor (xor c d) e = false →
      xor (xor (xor a b) d) e = false := by decide
  exact alg _ _ _ _ _ h1 h2

-- Consecutive minima form a clean pair: their block union contains exactly them.
theorem clean_pair : ∀ (i j : I),
    present (edge i ||| edge (next i)) j = true ↔ j = i ∨ j = next i := by decide

-- Any two blocks omit an entire minimum; repeated blocks are permitted.
theorem pair_viability : ∀ (i j : I), ∃ k : I,
    (edge k &&& (2^i.val ||| 2^j.val)) = 0 := by decide

-- The loop through the five successive pairs has odd parity.
theorem pentagon_odd : xor (xor (xor (xor (parity 0 1) (parity 1 2))
    (parity 2 3)) (parity 3 4)) (parity 4 0) = true := by decide

#print axioms triangle_even
#print axioms square_even
#print axioms clean_pair
#print axioms pair_viability
#print axioms pentagon_odd
end MedicoClutter7
