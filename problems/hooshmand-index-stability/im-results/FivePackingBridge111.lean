
import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace FiveStable111
abbrev Mul := Nat → Nat → Nat
def occupied (mul : Mul) (A B : List Nat) : List Nat :=
  A.flatMap (fun a => B.map (mul a))

-- Literal right subfactor definition on a finite labelled group.
-- Products a*b are distinct, and every new center has a translate
-- meeting an existing translate. The operation must be a group table
-- on 0,...,n-1; the finite census separately constructs those groups.
def RightSubfactor (n : Nat) (mul : Mul) (A B : List Nat) : Prop :=
  A.length = 5 ∧ A.Nodup ∧ B.Nodup ∧
  (∀ a ∈ A, a < n) ∧ (∀ b ∈ B, b < n) ∧
  (occupied mul A B).Nodup ∧
  (∀ v, v < n → ∃ a ∈ A, mul a v ∈ occupied mul A B)

def packCheck (n : Nat) (mul : Mul) (A B : List Nat) : Bool :=
  A.length == 5 && decide A.Nodup && decide B.Nodup &&
  A.all (· < n) && B.all (· < n) &&
  decide (occupied mul A B).Nodup &&
  (List.range n).all (fun v => A.any (fun a =>
    (occupied mul A B).contains (mul a v)))

theorem packCheck_iff (n : Nat) (mul : Mul) (A B : List Nat) :
    packCheck n mul A B = true ↔ RightSubfactor n mul A B := by
  simp [packCheck, RightSubfactor, Bool.and_eq_true, List.all_eq_true,
    List.any_eq_true, List.mem_range, and_assoc]

def unstableCheck (n : Nat) (mul : Mul) (A B C : List Nat) : Bool :=
  packCheck n mul A B && packCheck n mul A C && B.length != C.length

theorem unstableCheck_sound (n : Nat) (mul : Mul) (A B C : List Nat)
    (h : unstableCheck n mul A B C = true) :
    RightSubfactor n mul A B ∧ RightSubfactor n mul A C ∧
      B.length ≠ C.length := by
  simp only [unstableCheck, Bool.and_eq_true, bne_iff_ne] at h
  exact ⟨(packCheck_iff ..).mp h.1.1, (packCheck_iff ..).mp h.1.2, h.2⟩

def tableMul (T : List (List Nat)) : Mul :=
  fun a b => T[a]![b]!

-- Central C2 extension of a given table; row bit m is cocycle f(a,m).
def extMul (mul : Mul) (rows : List Nat) : Mul :=
  fun a b => 2 * mul (a/2) (b/2) +
    ((a+b+(if rows[a/2]!.testBit (b/2) then 1 else 0)) % 2)

def cyclic (n : Nat) : Mul := fun a b => (a+b)%n
def direct (m : Nat) (l r : Mul) : Mul :=
  fun a b => l (a/m) (b/m) * m + r (a%m) (b%m)

end FiveStable111
