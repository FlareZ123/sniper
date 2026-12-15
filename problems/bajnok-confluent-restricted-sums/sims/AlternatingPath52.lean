import Std

set_option warningAsError true

namespace AlternatingPath52

def independent : List Bool → Prop
  | [] => True
  | [_] => True
  | a::b::xs => (a = false ∨ b = false) ∧ independent (b::xs)

def occupied : List Bool → Nat
  | [] => 0
  | a::xs => (if a then 1 else 0) + occupied xs

theorem bound : ∀ xs : List Bool, independent xs → 2 * occupied xs ≤ xs.length + 1
  | [], _ => by simp [occupied]
  | [a], _ => by cases a <;> decide
  | a::b::xs, h => by
    have hb : independent (b::xs) := h.2
    have hx : independent xs := by
      cases xs with
      | nil => trivial
      | cons c cs => exact hb.2
    have H := bound xs hx
    have hh := h.1
    cases a <;> cases b <;> simp [occupied] at hh ⊢ <;> omega

def alternating : Nat → List Bool
  | 0 => [true]
  | k+1 => true :: false :: alternating k

-- The unique extremizer of the independent-set bound on an odd path.
theorem uniqueOdd : ∀ xs : List Bool, independent xs →
    ∀ k : Nat, xs.length = 2*k+1 → occupied xs = k+1 → xs = alternating k
  | [], _, k, hl, _ => by simp at hl
  | [a], _, k, hl, hc => by
    have hk : k = 0 := by simp at hl; omega
    subst k
    cases a <;> simp [occupied, alternating] at hc ⊢
  | a::b::xs, h, k, hl, hc => by
    have hb : independent (b::xs) := h.2
    have hx : independent xs := by
      cases xs with
      | nil => trivial
      | cons c cs => exact hb.2
    have ht := bound (b::xs) hb
    have hk : 1 ≤ k := by simp at hl; omega
    obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le hk
    have atrue : a = true := by
      cases a with
      | false => simp [occupied] at hc ht; simp at hl; omega
      | true => rfl
    subst a
    have bfalse : b = false := by simpa [independent] using h.1
    subst b
    have hs : xs.length = 2*l+1 := by simp at hl; omega
    have oc : occupied xs = l+1 := by simp [occupied] at hc; omega
    have IH := uniqueOdd xs hx l hs oc
    simp [IH, alternating, Nat.add_comm]

#print axioms bound
#print axioms uniqueOdd
end AlternatingPath52
