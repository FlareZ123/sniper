import Std
namespace PrefixExpansion4

def cum (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | s+1 => cum f s + 2^(s+1) * f (s+1)

def below (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | s+1 => cum f s

def expandCount (f : Nat → Nat) (r : Nat) : Nat :=
  f r + if r = 0 then 0 else f (r-1)

theorem below_add (f : Nat → Nat) (s : Nat) :
    below f s + 2^s * f s = cum f s := by
  cases s <;> simp [below, cum]

theorem cumulative_expansion (f : Nat → Nat) :
    ∀ s, cum (expandCount f) s = cum f s + 2 * below f s := by
  intro s
  induction s with
  | zero => simp [cum, below, expandCount]
  | succ s ih =>
      change cum (expandCount f) s + 2^(s+1) * (f (s+1) + f s) =
        cum f s + 2^(s+1) * f (s+1) + 2 * cum f s
      rw [ih]
      have hp : 2^(s+1) = 2^s * 2 := by rw [Nat.pow_succ]
      have hmass : 2 * below f s + 2^s * 2 * f s = 2 * cum f s := by
        calc
          2 * below f s + 2^s * 2 * f s =
              2 * (below f s + 2^s * f s) := by
                simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]
          _ = 2 * cum f s := by rw [below_add]
      rw [hp]
      calc
        cum f s + 2 * below f s + 2^s * 2 * (f (s+1) + f s) =
            (cum f s + 2^s * 2 * f (s+1)) +
              (2 * below f s + 2^s * 2 * f s) := by
                rw [Nat.mul_add]
                omega
        _ = (cum f s + 2^s * 2 * f (s+1)) + 2 * cum f s := by
              rw [hmass]
        _ = cum f s + 2^(s+1) * f (s+1) + 2 * cum f s := by
              rw [← hp]

def Refines (f g : Nat → Nat) : Prop := ∀ s, cum f s ≥ cum g s

theorem expansion_preserves_refinement (f g : Nat → Nat)
    (h : Refines f g) : Refines (expandCount f) (expandCount g) := by
  intro s
  rw [cumulative_expansion, cumulative_expansion]
  have hb : below f s ≥ below g s := by
    cases s with
    | zero => simp [below]
    | succ t => simpa [below] using h t
  exact Nat.add_le_add (h s) (Nat.mul_le_mul_left 2 hb)

#print axioms expansion_preserves_refinement

end PrefixExpansion4
