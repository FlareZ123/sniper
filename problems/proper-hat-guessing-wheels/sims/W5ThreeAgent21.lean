import Std

namespace W5ThreeAgent21
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev C := Fin 8
abbrev I := Fin 5

def add (a b : C) : C := ⟨(a.val ^^^ b.val) % 8, Nat.mod_lt _ (by decide)⟩

-- Polynomial-basis multiplication in F_2[X]/(X^3+X+1).
def mulRows : Array (Array Nat) := #[
  #[0,0,0,0,0,0,0,0],
  #[0,1,2,3,4,5,6,7],
  #[0,2,4,6,3,1,7,5],
  #[0,3,6,5,7,4,1,2],
  #[0,4,3,7,6,2,5,1],
  #[0,5,1,4,2,7,3,6],
  #[0,6,7,1,5,3,2,4],
  #[0,7,5,2,1,6,4,3]]

def mul (a b : C) : C := ⟨((mulRows[a.val]!).getD b.val 0) % 8, Nat.mod_lt _ (by decide)⟩
def invRows : Array Nat := #[0,1,5,6,7,2,3,4]
def inv (a : C) : C := ⟨(invRows.getD a.val 0) % 8, Nat.mod_lt _ (by decide)⟩

def phiRows : Array (Array Nat) := #[
  #[0,1,3,4,2,6,7,5],
  #[0,1,5,4,6,7,3,2],
  #[0,1,5,2,7,3,4,6],
  #[0,1,4,2,7,6,3,5],
  #[0,1,3,5,7,6,4,2]]
def lambdaRows : Array Nat := #[2,4,2,7,7]
def phi (i : I) (t : C) : C := ⟨((phiRows[i.val]!).getD t.val 0) % 8, Nat.mod_lt _ (by decide)⟩
def lam (i : I) : C := ⟨(lambdaRows.getD i.val 0) % 8, Nat.mod_lt _ (by decide)⟩

-- Inverse rule: the hub color for which own color c is guessed.
def hubFor (i : I) (a c b : C) : C :=
  if a = b then add a (mul (lam i) (add c a))
  else add a (mul (add b a) (phi i (mul (add c a) (inv (add b a)))))

abbrev legalOwn (a b h c : C) : Prop := c ≠ a ∧ c ≠ b ∧ c ≠ h

def guess (i : I) (h a b : C) : C :=
  ((List.finRange 8).find? fun c => decide (legalOwn a b h c) && decide (hubFor i a c b = h)).getD 0

def shape (r : I) (a b c : C) (i : I) : C :=
  match (i.val + 5 - r.val) % 5 with
  | 0 => a | 1 => b | 2 => a | 3 => b | _ => c

def prev (i : I) : I := ⟨(i.val + 4) % 5, Nat.mod_lt _ (by decide)⟩
def next (i : I) : I := ⟨(i.val + 1) % 5, Nat.mod_lt _ (by decide)⟩

def hit (w : I → C) (h : C) : Bool :=
  (List.finRange 5).any fun i => decide (hubFor i (w (prev i)) (w i) (w (next i)) = h)

def absent (a b c h : C) : Bool := decide (h ≠ a ∧ h ≠ b ∧ h ≠ c)

theorem normalized_three : ∀ (r : I) (c h k : C),
    c ≠ 0 → c ≠ 1 → absent 0 1 c h = true → absent 0 1 c k = true → h ≠ k →
    (hit (shape r 0 1 c) h || hit (shape r 0 1 c) k) = true := by decide

theorem inverse_legal : ∀ (i : I) (h a b : C), h ≠ a → h ≠ b →
    legalOwn a b h (guess i h a b) ∧ hubFor i a (guess i h a b) b = h := by decide

theorem inverse_unique : ∀ (i : I) (a b h c : C), h ≠ a → h ≠ b →
    legalOwn a b h c → hubFor i a c b = h → guess i h a b = c := by decide

#print axioms normalized_three
#print axioms inverse_legal
#print axioms inverse_unique
end W5ThreeAgent21
