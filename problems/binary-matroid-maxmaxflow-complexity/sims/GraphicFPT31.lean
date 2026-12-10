import Std

namespace GraphicFPT31

def bit (b : Bool) : Nat := if b then 1 else 0
abbrev Edge := Nat × Nat × Bool

def failed (x : Nat → Bool) (e : Edge) : Bool :=
  xor (xor (x e.1) (x e.2.1)) e.2.2

def diff (z : Nat → Bool) (e : Edge) : Bool := xor (z e.1) (z e.2.1)

def switch (x z : Nat → Bool) : Nat → Bool := fun i => xor (x i) (z i)

theorem switch_failed (x z : Nat → Bool) (e : Edge) :
    failed (switch x z) e = xor (failed x e) (diff z e) := by
  rcases e with ⟨u,v,b⟩
  change xor (xor (xor (x u) (z u)) (xor (x v) (z v))) b =
    xor (xor (xor (x u) (x v)) b) (xor (z u) (z v))
  cases x u <;> cases x v <;> cases z u <;> cases z v <;> cases b <;> decide

def cost (x : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: es => bit (failed x e) + cost x es

def cutCost (z : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: es => bit (diff z e) + cutCost z es

def sameCost (z : Nat → Bool) : List Edge → Nat
  | [] => 0
  | e :: es => bit (!(diff z e)) + sameCost z es

theorem switch_cost (x z : Nat → Bool) (es : List Edge) :
    cost (switch x z) es =
      cutCost z (es.filter fun e => !(failed x e)) +
      sameCost z (es.filter fun e => failed x e) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have h := switch_failed x z e
    cases he : failed x e <;> cases hd : diff z e <;>
      simp [cost, cutCost, sameCost, List.filter, he, hd, h, ih, bit] <;> omega

theorem append_cost (x : Nat → Bool) (es : List Edge) (e : Edge) :
    cost x (es ++ [e]) = cost x es + bit (failed x e) := by
  induction es with
  | nil => simp [cost]
  | cons d es ih => simp [cost, ih, Nat.add_assoc]

theorem compression_size (x : Nat → Bool) (es : List Edge) (e : Edge) (k : Nat)
    (old : cost x es <= k) (new : k < cost x (es ++ [e])) :
    cost x (es ++ [e]) = k+1 := by
  rw [append_cost] at new ⊢
  have h : bit (failed x e) <= 1 := by cases failed x e <;> decide
  omega

-- A chosen pin assignment fixes the switched bad-edge cost.
theorem pins_same (z w : Nat → Bool) (B : List Edge)
    (agree : ∀ e ∈ B, z e.1 = w e.1 ∧ z e.2.1 = w e.2.1) :
    sameCost z B = sameCost w B := by
  induction B with
  | nil => rfl
  | cons e es ih =>
    have h := agree e List.mem_cons_self
    have g : ∀ f ∈ es, z f.1 = w f.1 ∧ z f.2.1 = w f.2.1 :=
      fun f hf => agree f (List.mem_cons_of_mem _ hf)
    simp [sameCost, diff, h.1, h.2, ih g]

-- A separating parity functional is additive in the label changes.
def parity (x : Nat → Bool) : List Nat → Bool
  | [] => false
  | v :: vs => xor (x v) (parity x vs)

theorem parity_switch (x z : Nat → Bool) (vs : List Nat) :
    parity (switch x z) vs = xor (parity x vs) (parity z vs) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp only [parity, switch, ih]
    cases x v <;> cases z v <;> cases parity x vs <;> cases parity z vs <;> decide

-- Pure nonzero-support gadget argument over an abstract additive structure.
-- The only required fact about addition is 0+a=a (and a+0=a).
def nz {F : Type} [DecidableEq F] (zero : F) (x : F) : Nat :=
  if x = zero then 0 else 1

theorem paired_nonzero {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (a x : F) (h : add a zero = a) :
    nz zero a <= nz zero x + nz zero (add a x) := by
  by_cases hx : x = zero
  · subst x
    simp [nz, h]
  · have hb : nz zero a <= 1 := by unfold nz; split <;> omega
    have hc : nz zero x = 1 := by simp [nz, hx]
    omega

theorem gadget_nonzero {F : Type} [DecidableEq F] (zero : F)
    (add sub : F → F → F) (a x y : F) (h : add a zero = a) :
    3 * nz zero a <= nz zero a + nz zero x + nz zero (add a x) +
      nz zero y + nz zero (add a y) + nz zero (sub x y) := by
  have hx := paired_nonzero zero add a x h
  have hy := paired_nonzero zero add a y h
  omega

theorem gadget_zero {F : Type} [DecidableEq F] (zero : F)
    (add sub : F → F → F) (a : F) (h : add a zero = a)
    (hz : sub zero zero = zero) :
    nz zero a + nz zero zero + nz zero (add a zero) +
      nz zero zero + nz zero (add a zero) + nz zero (sub zero zero) = 3 * nz zero a := by
  simp [h, hz, nz]
  split <;> omega

theorem shifted_row_bound (old shifted : Nat) (h : shifted <= old) :
    3*old+2*shifted <= 5*old := by omega

theorem prefix_row_bound (old shifted : Nat) (h : old <= 2) (hs : shifted <= 1) :
    3*old+2*shifted <= 75 := by omega

#print axioms switch_failed
#print axioms switch_cost
#print axioms append_cost
#print axioms compression_size
#print axioms pins_same
#print axioms parity_switch
#print axioms paired_nonzero
#print axioms gadget_nonzero
#print axioms gadget_zero
#print axioms shifted_row_bound
#print axioms prefix_row_bound
end GraphicFPT31
