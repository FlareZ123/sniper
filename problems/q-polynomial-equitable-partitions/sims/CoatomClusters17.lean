import Std

namespace CoatomClusters17

-- Types 0,1 are the separated and collapsed coatom types; 2 is universal.
def eligible (a b : Fin 3) : Bool :=
  if a = 2 then b == 2 else b == a || b == 2

def ty (a b c d e : Fin 3) (i : Fin 5) : Fin 3 :=
  if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then c else if i.val = 3 then d else e

theorem five_cluster :
    ∀ a b c d e : Fin 3,
      ∃ i j l : Fin 5,
        i ≠ j ∧ i ≠ l ∧ j ≠ l ∧
        (2 ≤ j.val ∨ 2 ≤ l.val) ∧
        eligible (ty a b c d e i) (ty a b c d e j) = true ∧
        eligible (ty a b c d e i) (ty a b c d e l) = true := by
  decide

theorem alien_pair_gt_sixteen (p q : Nat)
    (hp : 3 ≤ p) (hq : 3 ≤ q) (h : 7 ≤ p ∨ 7 ≤ q) :
    16 < p * q := by
  rcases h with hp7 | hq7
  · have hh := Nat.mul_le_mul hp7 hq
    omega
  · have hh := Nat.mul_le_mul hp hq7
    omega

theorem alien_triple_gt_sixteen (p q r : Nat)
    (hp : 3 ≤ p) (hq : 5 ≤ q) (hr : 7 ≤ r) :
    16 < p*q*r := by
  have hh := Nat.mul_le_mul (Nat.mul_le_mul hp hq) hr
  omega

theorem fifteen_digit (z : Int) (h : 15 ∣ z) (hl : -16 ≤ z) (hu : z ≤ 16) :
    z = -15 ∨ z = 0 ∨ z = 15 := by
  obtain ⟨a, ha⟩ := h
  omega

theorem scalar_middle (a b c x y : Int)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hx : x = a ∨ x = b ∨ x = c)
    (hy : y = a ∨ y = b ∨ y = c)
    (ht : x + y = 2*b) :
    (x = b ∧ y = b) ∨ (x = a ∧ y = c) ∨ (x = c ∧ y = a) := by
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> omega

#print axioms five_cluster
#print axioms alien_pair_gt_sixteen
#print axioms alien_triple_gt_sixteen
#print axioms fifteen_digit
#print axioms scalar_middle

end CoatomClusters17
