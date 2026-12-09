import Std

namespace WindmillAgent11

def g6 (s : Fin 2) (z : Fin 6) : Nat :=
  if s.val = 0 then ([0,3,3,4,1,3] : List Nat)[z.val]! else
  ([0,2,4,1,1,2] : List Nat)[z.val]!

def g7 (z : Fin 7) : Nat := ([0,3,3,5,5,2,2] : List Nat)[z.val]!

def guess6 (s : Fin 2) (x a : Fin 6) : Fin 6 :=
  Fin.ofNat 6 (x.val + g6 s (Fin.ofNat 6 (a.val + 6 - x.val)))

def guess7 (s : Fin 3) (x a : Fin 7) : Fin 7 :=
  let d := s.val + 1
  let inv := ([1,4,5] : List Nat)[s.val]!
  Fin.ofNat 7 (x.val + d * g7 (Fin.ofNat 7 ((a.val + 7 - x.val) * inv)))

def safe {q m : Nat} (g : Fin m → Fin q → Fin q → Fin q)
    (s : Fin m) (x a b : Fin q) : Prop :=
  x ≠ a ∧ x ≠ b ∧ a ≠ b ∧ g s x b ≠ a ∧ g s x a ≠ b

instance {q m : Nat} (g : Fin m → Fin q → Fin q → Fin q)
    (s : Fin m) (x a b : Fin q) : Decidable (safe g s x a b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem valid6 : ∀ (s : Fin 2) (x a : Fin 6), x ≠ a → guess6 s x a ≠ x ∧ guess6 s x a ≠ a := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem valid7 : ∀ (s : Fin 3) (x a : Fin 7), x ≠ a → guess7 s x a ≠ x ∧ guess7 s x a ≠ a := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem separate6 : ∀ (x y : Fin 6), x ≠ y → ∃ s : Fin 2,
    ∀ a b : Fin 6, ¬ (safe guess6 s x a b ∧ safe guess6 s y a b) := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem separate7 : ∀ (x y : Fin 7), x ≠ y → ∃ s : Fin 3,
    ∀ a b : Fin 7, ¬ (safe guess7 s x a b ∧ safe guess7 s y a b) := by decide

theorem uniqueCenter {q m : Nat} {g : Fin m → Fin q → Fin q → Fin q}
    (h : ∀ (x y : Fin q), x ≠ y → ∃ s : Fin m,
      ∀ a b : Fin q, ¬ (safe g s x a b ∧ safe g s y a b))
    (a b : Fin m → Fin q) (x y : Fin q)
    (hx : ∀ s, safe g s x (a s) (b s))
    (hy : ∀ s, safe g s y (a s) (b s)) : x = y := by
  by_cases he : x = y
  · exact he
  · obtain ⟨s, hs⟩ := h x y he
    exact False.elim (hs (a s) (b s) ⟨hx s, hy s⟩)

theorem upper7_count : 7 * (6 * 5 - 2 * 6)^2 > (7 * 6)^2 := by decide

theorem upper8_pair : 6 * 5 > 4 * 6 := by decide

#print axioms valid6
#print axioms valid7
#print axioms separate6
#print axioms separate7
#print axioms uniqueCenter
#print axioms upper7_count
#print axioms upper8_pair
end WindmillAgent11
