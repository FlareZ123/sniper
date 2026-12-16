import Std
namespace ListBoundary69

/-- The arithmetic of two adjacent players in a fixed outside fiber:
    overlapping allowed sets have equal membership if their legal-choice
    multiplicities are constant. -/
theorem membership_constant {T : Type} (A B : T → Prop)
    [DecidablePred A] [DecidablePred B] (a b k l : Nat)
    (hu : ∀ x, B x → a - (if A x then 1 else 0) = k)
    (hv : ∀ x, A x → b - (if B x then 1 else 0) = l)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (x : T) (hx : A x ∧ B x) :
    ∀ y, A y ↔ B y := by
  have h1 := hu x hx.2
  have h2 := hv x hx.1
  simp [hx.1] at h1
  simp [hx.2] at h2
  intro y
  constructor
  · intro hy
    have e := hv y hy
    by_cases hn : B y
    · exact hn
    · simp [hn] at e
      omega
  · intro hy
    have e := hu y hy
    by_cases hn : A y
    · exact hn
    · simp [hn] at e
      omega

abbrev L := Fin 3
abbrev M := Fin 6

def leftColor (a : L) : Nat := a.val
def centerColor (b : M) : Nat := b.val+2
def rightColor (c : L) : Nat := c.val+7
def legal (a : L) (b : M) (c : L) : Bool :=
  decide (leftColor a ≠ centerColor b ∧ centerColor b ≠ rightColor c)
def leftGuess (b : M) : L := Fin.ofNat 3 (b.val/2)
def rightGuess (b : M) : L := Fin.ofNat 3 (b.val/2)
def canGuess (a c : L) (b : M) : Bool :=
  legal a b c && decide (leftGuess b ≠ a ∧ rightGuess b ≠ c)
def centerGuess (a c : L) : M := ((List.finRange 6).find? (canGuess a c)).getD 0

def lose (a : L) (b : M) (c : L) : Bool :=
  legal a b c && decide (leftGuess b ≠ a ∧ centerGuess a c ≠ b ∧ rightGuess b ≠ c)
def count (p : L → M → L → Bool) : Nat :=
  ((List.finRange 3).map fun a => ((List.finRange 6).map fun b =>
    ((List.finRange 3).filter (p a b)).length).sum).sum

theorem total_worlds : count legal = 48 := by decide
theorem leaf_legal : (∀ b : M, leftColor (leftGuess b) ≠ centerColor b) ∧
    (∀ b : M, rightColor (rightGuess b) ≠ centerColor b) := by decide
theorem center_legal : ∀ a c : L, canGuess a c (centerGuess a c) = true := by decide
theorem exact_losses : count lose = 11 := by decide
theorem critical_polynomial : 4 - 2 - 1 - 2 + 1 = (0 : Int) := by decide
#print axioms membership_constant
#print axioms total_worlds
#print axioms leaf_legal
#print axioms center_legal
#print axioms exact_losses
#print axioms critical_polynomial
end ListBoundary69
