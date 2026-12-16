import Std

namespace PaletteEvenTight23

def bit (m i : Nat) : Nat := m / 2^i % 2

def wt (n m : Nat) : Nat := (List.range n).foldl (fun s i => s + bit m i) 0

def reachable3 (m i j : Nat) : Bool :=
  (List.range 8).any (fun x => wt 3 x == i && wt 3 (x ^^^ m) == j)

def parityCompatible3 (m i j : Nat) : Bool :=
  (i+j)%2 == wt 3 m % 2

theorem mixed_three_nonextreme : ∀ m : Fin 8, ∀ i j : Fin 4,
    (0 < m.val ∧ m.val < 7) →
    parityCompatible3 m.val i.val j.val = true →
    (i.val = 1 ∨ i.val = 2 ∨ j.val = 1 ∨ j.val = 2) →
    reachable3 m.val i.val j.val = true := by
  decide

def pairCount3 (m p : Nat) : Nat :=
  ((List.range 4).flatMap (fun i => (List.range 4).filter (fun j =>
    i%2 == p && reachable3 m i j))).length

theorem mixed_three_cardinality : ∀ m : Fin 8, ∀ p : Fin 2,
    (0 < m.val ∧ m.val < 7) → pairCount3 m.val p.val = 3 := by
  decide

def everyOddToggleBalanced (m o : Nat) : Bool :=
  (List.range 4).all (fun i => bit o i == 0 || wt 4 (m ^^^ (2^i)) == 2)

theorem four_sign_reduction : ∀ m o : Fin 16,
    wt 4 m.val % 2 = 1 → wt 4 o.val % 2 = 0 → o.val ≠ 0 →
    everyOddToggleBalanced m.val o.val = true →
    wt 4 o.val = 2 ∧
    ((wt 4 m.val = 1 ∧ wt 4 (m.val &&& o.val) = 0) ∨
     (wt 4 m.val = 3 ∧ wt 4 (m.val &&& o.val) = 2)) ∧
    (wt 4 (m.val ^^^ o.val) = 1 ∨ wt 4 (m.val ^^^ o.val) = 3) := by
  decide

theorem four_pair_root : ∀ m : Fin 16, ∀ t : Fin 2,
    wt 4 m.val % 2 = 1 →
    (2 * wt 4 (if t.val = 0 then 0 else 15) + 4) % 8 = 4 ∧
    (2 * wt 4 ((if t.val = 0 then 0 else 15) ^^^ m.val)) % 4 = 2 := by
  decide

#print axioms mixed_three_nonextreme
#print axioms mixed_three_cardinality
#print axioms four_sign_reduction
#print axioms four_pair_root
end PaletteEvenTight23
