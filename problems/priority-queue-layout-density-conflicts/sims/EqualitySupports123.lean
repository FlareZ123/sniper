import Std

namespace EqualitySupports123

variable {V Q : Type}

-- A cut characterization of connected nonempty vertex sets.
def Connected (E : V → V → Prop) (A : V → Prop) : Prop :=
  (∃ x, A x) ∧ ∀ P : V → Prop,
    (∃ x, A x ∧ P x) → (∃ y, A y ∧ ¬ P y) →
    ∃ x y, A x ∧ A y ∧ P x ∧ ¬ P y ∧ E x y

def Touch (E : V → V → Prop) (A B : V → Prop) : Prop :=
  ∃ x y, A x ∧ B y ∧ (x = y ∨ E x y)

def Interaction (E : V → V → Prop) (S : Q → V → Prop) (i j : Q) : Prop :=
  i ≠ j ∧ Touch E (S i) (S j)

def Lift (S : Q → V → Prop) (A : Q → Prop) (x : V) : Prop :=
  ∃ i, A i ∧ S i x

def Separated (E : V → V → Prop) (A B : V → Prop) : Prop :=
  ∀ x y, A x → B y → x ≠ y ∧ ¬ E x y

def NA {n : Nat} (E : V → V → Prop) (anchor : Fin n → V) : Prop :=
  ∀ A B : V → Prop, Connected E A → Connected E B → Separated E A B →
  ∀ a b c d : Fin n, a < b → b < c → c < d →
    A (anchor a) → B (anchor b) → A (anchor c) → B (anchor d) → False

theorem union_connected {E : V → V → Prop} {S : Q → V → Prop} {A : Q → Prop}
    (hS : ∀ i, Connected E (S i)) (hA : Connected (Interaction E S) A) :
    Connected E (Lift S A) := by
  classical
  constructor
  · obtain ⟨i, hi⟩ := hA.1
    obtain ⟨x, hx⟩ := (hS i).1
    exact ⟨x, i, hi, hx⟩
  · intro P hx hy
    obtain ⟨x, ⟨i, hi, hix⟩, hpx⟩ := hx
    obtain ⟨y, ⟨j, hj, hjy⟩, hny⟩ := hy
    by_cases hm : ∃ k, A k ∧ (∃ a, S k a ∧ P a) ∧ (∃ b, S k b ∧ ¬ P b)
    · obtain ⟨k, hk, hpos, hneg⟩ := hm
      obtain ⟨a, b, ha, hb, hpa, hnb, he⟩ := (hS k).2 P hpos hneg
      exact ⟨a, b, ⟨k, hk, ha⟩, ⟨k, hk, hb⟩, hpa, hnb, he⟩
    · let Side : Q → Prop := fun k => ∃ z, S k z ∧ P z
      have hsidei : Side i := ⟨x, hix, hpx⟩
      have hnsidej : ¬ Side j := by
        intro h
        exact hm ⟨j, hj, h, ⟨y, hjy, hny⟩⟩
      obtain ⟨p, q, hp, hq, hsp, hnsq, htouch⟩ := hA.2 Side ⟨i, hi, hsidei⟩ ⟨j, hj, hnsidej⟩
      obtain ⟨a, b, ha, hb, hrel⟩ := htouch.2
      have hpa : P a := by
        by_cases h : P a
        · exact h
        · exact False.elim (hm ⟨p, hp, hsp, ⟨a, ha, h⟩⟩)
      have hnb : ¬ P b := by
        intro hpb
        exact hnsq ⟨b, hb, hpb⟩
      have he : E a b := by
        rcases hrel with hEq | hE
        · exact False.elim (hnb (hEq ▸ hpa))
        · exact hE
      exact ⟨a, b, ⟨p, hp, ha⟩, ⟨q, hq, hb⟩, hpa, hnb, he⟩

theorem lift_separated {E : V → V → Prop} {S : Q → V → Prop} {A B : Q → Prop}
    (h : Separated (Interaction E S) A B) : Separated E (Lift S A) (Lift S B) := by
  intro x y hx hy
  obtain ⟨i, hi, hsx⟩ := hx
  obtain ⟨j, hj, hsy⟩ := hy
  obtain ⟨hne, hnot⟩ := h i j hi hj
  constructor
  · intro heq
    exact hnot ⟨hne, x, y, hsx, hsy, Or.inl heq⟩
  · intro he
    exact hnot ⟨hne, x, y, hsx, hsy, Or.inr he⟩

theorem overlap_support_NA {n : Nat} {E : V → V → Prop} {anchor : Fin n → V}
    {S : Q → V → Prop} {owner : V → Q}
    (hNA : NA E anchor) (hS : ∀ i, Connected E (S i))
    (hOwner : ∀ x, S (owner x) x) :
    NA (Interaction E S) (fun i => owner (anchor i)) := by
  intro A B hA hB hSep a b c d hab hbc hcd ha hb hc hd
  exact hNA (Lift S A) (Lift S B) (union_connected hS hA)
    (union_connected hS hB) (lift_separated hSep) a b c d hab hbc hcd
    ⟨_, ha, hOwner _⟩ ⟨_, hb, hOwner _⟩ ⟨_, hc, hOwner _⟩ ⟨_, hd, hOwner _⟩

theorem common_neighbors_equal (a b x y : Fin 3)
    (hab : a ≠ b) (hxa : x ≠ a) (hxb : x ≠ b)
    (hya : y ≠ a) (hyb : y ≠ b) : x = y := by omega

theorem equality_lift_special (u v c z : Fin 3)
    (huv : u ≠ v) (hcu : c ≠ u) (hcv : c ≠ v)
    (hzu : z ≠ u) (hzc : z ≠ c) : z = v := by omega

-- Six-vertex explicit counterexample to using the naked equality quotient.
def h6 (i : Fin 6) : Nat :=
  match i.val with | 0 => 2 | 1 => 0 | 2 => 1 | 3 => 4 | 4 => 3 | _ => 5

def r6 (i : Fin 6) : Nat :=
  match i.val with | 0 => 4 | 1 => 3 | 2 => 5 | 3 => 5 | 4 => 4 | _ => 5

def fwd6 (i j : Fin 6) : Prop := i < j ∧ j.val ≤ r6 i ∧ h6 i < h6 j
instance (i j : Fin 6) : Decidable (fwd6 i j) := by unfold fwd6; infer_instance

def E6 (i j : Fin 6) : Prop := fwd6 i j ∨ fwd6 j i
instance (i j : Fin 6) : Decidable (E6 i j) := by unfold E6; infer_instance

def col6 (i : Fin 6) : Fin 3 :=
  match i.val with | 0 => 0 | 1 => 2 | 2 => 0 | 3 => 1 | 4 => 1 | _ => 2

theorem naked_geometry_valid : ∀ i : Fin 6, i.val ≤ r6 i ∧ r6 i < 6 := by decide

theorem naked_diamond : E6 2 3 ∧ ∀ i : Fin 6,
    (E6 i 2 ∧ E6 i 3) ↔ (i = 1 ∨ i = 5) := by decide

theorem naked_alternating_edge : E6 0 4 ∧ ¬ E6 0 1 ∧ ¬ E6 0 5 ∧ ¬ E6 4 1 ∧ ¬ E6 4 5 := by decide

theorem naked_colorable : ∀ i j : Fin 6, E6 i j → col6 i ≠ col6 j := by decide

-- Uniformity on an interval is equivalent to uniformity of consecutive pairs.
theorem adjacent_chain (f : Nat → Prop) (l r : Nat)
    (h : ∀ i, l ≤ i → i < r → (f i ↔ f (i+1))) :
    ∀ j, l ≤ j → j ≤ r → (f l ↔ f j) := by
  intro j
  induction j with
  | zero =>
    intro hl _
    have he : l = 0 := by omega
    subst l
    exact Iff.rfl
  | succ j ih =>
    intro hl hr
    by_cases he : l = j+1
    · rw [he]
    · have hlj : l ≤ j := by omega
      exact (ih hlj (by omega)).trans (h j hlj (by omega))

theorem interval_module_adjacent (E : Nat → Nat → Prop) (l r : Nat) :
    (∀ x i j, (x < l ∨ r < x) → l ≤ i → i ≤ r → l ≤ j → j ≤ r →
      (E x i ↔ E x j)) ↔
    (∀ x i, (x < l ∨ r < x) → l ≤ i → i < r → (E x i ↔ E x (i+1))) := by
  constructor
  · intro h x i hx hi hir
    exact h x i (i+1) hx hi (by omega) (by omega) (by omega)
  · intro h x i j hx hli hir hlj hjr
    have H := adjacent_chain (E x) l r (fun k hk hkr => h x k hx hk hkr)
    exact (H i hli hir).symm.trans (H j hlj hjr)

theorem interval_overlap_iff (l r a b : Nat) :
    (l ≤ b ∧ a ≤ r ∧ ¬ (l ≤ a ∧ b ≤ r) ∧ ¬ (a ≤ l ∧ r ≤ b)) ↔
    (l < a ∧ a ≤ r ∧ r < b) ∨ (a < l ∧ l ≤ b ∧ b < r) := by omega

#print axioms adjacent_chain
#print axioms interval_module_adjacent
#print axioms interval_overlap_iff
#print axioms union_connected
#print axioms lift_separated
#print axioms overlap_support_NA
#print axioms common_neighbors_equal
#print axioms equality_lift_special
#print axioms naked_geometry_valid
#print axioms naked_diamond
#print axioms naked_alternating_edge
#print axioms naked_colorable
end EqualitySupports123
