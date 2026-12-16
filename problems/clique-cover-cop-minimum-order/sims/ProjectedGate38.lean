import Std

/-! Logical bridge for the prefix two-response gate, common rotation
projection, and factorized exact aligned-move encoding. No external axioms. -/
namespace ProjectedGate38

def pairGate (seen : Bool) : List Bool → Bool
  | [] => false
  | x :: xs => (seen && x) || pairGate (seen || x) xs

theorem pairGate_spec (seen : Bool) (xs : List Bool) :
    pairGate seen xs = true ↔ (if seen then 1 else 0) + xs.count true ≥ 2 := by
  induction xs generalizing seen with
  | nil => cases seen <;> decide
  | cons x xs ih =>
    cases seen <;> cases x <;> simp [pairGate, ih] <;> (try rw [← List.count_pos_iff]) <;> omega

theorem prefixTwo (xs : List Bool) :
    pairGate false xs = true ↔ xs.count true ≥ 2 := by
  simpa using pairGate_spec false xs

-- The actual Python gates OR the prefix-and-next terms, exactly pairGate.
-- An ordinary-arrival guard already works for every rotation target.
theorem common_guard_redundant {A B C : Type} (U : B → A → Prop)
    (V : C → A → Prop) (R : B → C → Prop) (x : A)
    (h : ∀ w, U w x → ∀ j, R w j) (ws : List B)
    (hws : ∀ w ∈ ws, U w x) :
    ∀ w ∈ ws, ∀ j, V j x → R w j := by
  intro w hw j _
  exact h w (hws w hw) j

-- For a fixed old robber r and vacancy transfer, p is the old cop in
-- the new vacancy; q is the other old cop. x and y are final cop positions.
-- L p q means old state losing, R x y means an adjacent losing response.
-- The legal move is either ordinary p→x (q→y inside one clique) or swap.
theorem factor_aligned_move {P Q X Y : Type}
    (L : P → Q → Prop) (Epx : P → X → Prop) (Eqx : Q → X → Prop)
    (Epy : P → Y → Prop) (R : X → Y → Prop) :
    (∀ p q x y, L p q → (Epx p x ∨ (Eqx q x ∧ Epy p y)) → R x y) ↔
    (∀ p x, (∃ q, L p q) → Epx p x → ∀ y, R x y) ∧
    (∀ p x y, (∃ q, L p q ∧ Eqx q x) → Epy p y → R x y) := by
  constructor
  · intro h
    constructor
    · intro p x hp hx y
      obtain ⟨q,hq⟩ := hp
      exact h p q x y hq (Or.inl hx)
    · intro p x y hp hy
      obtain ⟨q,hq,hx⟩ := hp
      exact h p q x y hq (Or.inr ⟨hx,hy⟩)
  · intro ⟨ho,hs⟩ p q x y hl hm
    rcases hm with he | ⟨he,hf⟩
    · exact ho p x ⟨q,hl⟩ he y
    · exact hs p x y ⟨q,hl,he⟩ hf

-- Exact size frontier after the prior exclusions. No graph-order bound is
-- built into the abstract move lemma above.
theorem triples27 (a b c : Nat) (ha : 7 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h7 : a = 7 → 9 ≤ b) (hs : a+b+c = 27) :
    (a=7 ∧ b=9 ∧ c=11) ∨ (a=7 ∧ b=10 ∧ c=10) ∨
    (a=8 ∧ b=8 ∧ c=11) ∨ (a=8 ∧ b=9 ∧ c=10) ∨
    (a=9 ∧ b=9 ∧ c=9) := by omega

#print axioms pairGate_spec
#print axioms prefixTwo
#print axioms common_guard_redundant
#print axioms factor_aligned_move
#print axioms triples27
end ProjectedGate38
