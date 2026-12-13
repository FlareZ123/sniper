import Std

/-!
The countable (2,3)-biregular tree embeds as an induced subtree in the
countable (3,4)-biregular tree. Nodes are finite words. At depth n, the
number of children is capC n or capD n. The degree is the child count,
plus one parent away from the root:
C: 3, then 2 on even positive depths and 1 on odd depths;
D: 3, then 2 on even positive depths and 3 on odd depths.
The identity on words is an induced embedding because capC <= capD.
The child-count and parent-child descriptions give the asserted biregular
tree degrees; the formal lemmas below verify validity inclusion and the
induced-adjacency relation.
-/

def capC (n : Nat) : Nat :=
  if n = 0 then 3 else if n % 2 = 1 then 1 else 2

def capD (n : Nat) : Nat :=
  if n = 0 then 3 else if n % 2 = 1 then 3 else 2

theorem capC_le_capD (n : Nat) : capC n <= capD n := by
  by_cases h0 : n = 0
  · simp [capC, capD, h0]
  · by_cases h1 : n % 2 = 1
    · simp [capC, capD, h0, h1]
    · simp [capC, capD, h0, h1]

def ValidAt (cap : Nat -> Nat) : Nat -> List Nat -> Prop
  | _, [] => True
  | depth, x :: xs => x < cap depth /\ ValidAt cap (depth + 1) xs

theorem validD_of_validC {depth : Nat} {xs : List Nat}
    (h : ValidAt capC depth xs) : ValidAt capD depth xs := by
  induction xs generalizing depth with
  | nil => trivial
  | cons x xs ih =>
      simp [ValidAt] at h ⊢
      exact ⟨Nat.lt_of_lt_of_le h.1 (capC_le_capD depth), ih h.2⟩

abbrev CNode := { xs : List Nat // ValidAt capC 0 xs }
abbrev DNode := { xs : List Nat // ValidAt capD 0 xs }

def parentChild (a b : List Nat) : Prop :=
  (exists x, b = a ++ [x]) \/ (exists x, a = b ++ [x])

def CAdj (a b : CNode) : Prop := parentChild a.1 b.1
def DAdj (a b : DNode) : Prop := parentChild a.1 b.1

def embedCD (a : CNode) : DNode :=
  ⟨a.1, validD_of_validC a.2⟩

theorem embedCD_injective : Function.Injective embedCD := by
  intro a b h
  have hv := congrArg Subtype.val h
  change a.1 = b.1 at hv
  exact Subtype.ext hv

theorem embedCD_induced (a b : CNode) :
    CAdj a b <-> DAdj (embedCD a) (embedCD b) := by
  rfl

#print axioms capC_le_capD
#print axioms validD_of_validC
#print axioms embedCD_injective
#print axioms embedCD_induced
