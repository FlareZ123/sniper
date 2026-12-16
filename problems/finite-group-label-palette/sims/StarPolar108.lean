import Lean

/-! Small kernel-checked identities for the four-row star response theorem.
    All arithmetic is in Z/4 and the Boolean field. No graph-size bound. -/
namespace StarPolar108

abbrev R := Fin 4
def lo (x : R) : Bool := x.val % 2 == 1
def hi (x : R) : Bool := x.val / 2 == 1
def bit (x : Bool) : R := if x then 1 else 0
def parity (a b c : Bool) := a ^^ b ^^ c
def quad (a b c : Bool) := (a && b) ^^ (a && c) ^^ (b && c)
def cross (a b c d e f : Bool) :=
  (a && e) ^^ (a && f) ^^ (b && d) ^^ (b && f) ^^ (c && d) ^^ (c && e)

theorem carry : ∀ a b : R, lo (a+b) = (lo a ^^ lo b) ∧
  hi (a+b) = (hi a ^^ hi b ^^ (lo a && lo b)) := by decide

theorem highPolar : ∀ t g h : R,
  (hi t ^^ hi (t+g) ^^ hi (t+h) ^^ hi (t+g+h)) = (lo g && lo h) := by decide

theorem forcedNeighbor : ∀ t : R, ∀ p : Bool,
  lo (t + bit (p ^^ lo t)) = p ∧
  hi (t + bit (p ^^ lo t)) = (hi t ^^ (!p && lo t)) := by decide

theorem tripleBits : ∀ a b c : Bool,
  lo (bit a+bit b+bit c) = parity a b c ∧
  hi (bit a+bit b+bit c) = quad a b c := by decide

theorem forcedCenter : ∀ t : R, ∀ a b c p : Bool,
  (lo t ^^ parity a b c) = p →
  hi (t+bit a+bit b+bit c) = (hi t ^^ quad a b c ^^ (!p && lo t)) := by decide

theorem quadPolar : ∀ x y z a b c d e f : Bool,
  (quad x y z ^^ quad (x^^a) (y^^b) (z^^c) ^^
    quad (x^^d) (y^^e) (z^^f) ^^ quad (x^^a^^d) (y^^b^^e) (z^^c^^f))
  = cross a b c d e f := by decide

theorem centerNeighborPolar : ∀ a b c d e f : Bool,
  ((parity a b c && parity d e f) ^^ (a && d) ^^ cross a b c d e f)
  = ((b && e) ^^ (c && f)) := by decide

theorem allFourPolar : ∀ a b c d e f : Bool,
  ((parity a b c && parity d e f) ^^ (a && d) ^^ (b && e) ^^
    (c && f) ^^ cross a b c d e f) = false := by decide

def signedTotalDelta (a b : Bool) (atCenterA atCenterB : Bool) : Bool :=
  !(a ^^ b) ^^ atCenterA ^^ atCenterB

-- Toggle two distinct stubs: equal old bits change half the total by one.
-- An extra change comes from the center low bit exactly when one stub is central.
theorem signedDelta : ∀ a b i j : Bool,
  signedTotalDelta a b i j = ((a ^^ i) == (b ^^ j)) := by decide

theorem fourContrast : ∀ a b c d : Bool,
  (a ^^ b ^^ c ^^ d) = true → (a = true ∨ b = true ∨ c = true ∨ d = true) ∧
  (a = false ∨ b = false ∨ c = false ∨ d = false) := by decide

#print axioms carry
#print axioms highPolar
#print axioms forcedNeighbor
#print axioms tripleBits
#print axioms forcedCenter
#print axioms quadPolar
#print axioms centerNeighborPolar
#print axioms allFourPolar
#print axioms signedDelta
#print axioms fourContrast
end StarPolar108
