import Std

namespace TraceNonlinear32

-- Integer constraints from the row incidence and scalar-coset argument.
theorem nearMobius32 : ∀ b : Fin 31, ∀ c : Fin 8,
    b.val * 31 ≤ b.val * c.val + 2 * (255 - c.val) → b.val ≤ 20 := by decide

-- A five-dimensional translation group with >= 11 nonaffine rows
-- has a projective scalar class of dimension at least four.
theorem transFive : ∀ a : Fin 31, ∀ d : Fin 4,
    11 ≤ a.val → ¬ (15 * a.val ≤
      (2^d.val - 1) * a.val + 2 * (31 - (2^d.val - 1))) := by decide

-- Signature budget: total=2*(2^d-1)+triples-low cost.
theorem multiFour (t l s : Nat) (ht : t ≤ 6) (hs : 30 ≤ s)
    (he : s + l = 30 + t) : l ≤ 6 ∧ 7 < 15 - l := by omega

theorem multiFive (t l s : Nat) (ht : t ≤ 8) (hs : 60 ≤ s)
    (he : s + l = 62 + t) : l ≤ 10 ∧ 15 < 31 - l := by omega

-- Check that every one of the fifteen exceptional truth-table triples
-- produced by the exact enumeration really has a nonzero common period.
def derivConst (f d : Nat) : Bool :=
  (List.range 16).all fun x =>
    (f.testBit x != f.testBit (x ^^^ d)) == f.testBit d

def commonPeriod (t : Nat × Nat × Nat) : Bool :=
  (List.range 15).any fun i =>
    derivConst t.1 (i+1) && derivConst t.2.1 (i+1) && derivConst t.2.2 (i+1)

def exceptional : List (Nat × Nat × Nat) := [
  (0x0660,0x0aa0,0x8228), (0x0660,0x1248,0xe8e8),
  (0x0660,0x6060,0x9060), (0x0aa0,0x2288,0xd4e8),
  (0x0aa0,0x50a0,0xa0a0), (0x0cc0,0x30c0,0xc0c0),
  (0x0cc0,0x4488,0xb2e8), (0x1248,0x2288,0x8228),
  (0x1248,0x4848,0x8448), (0x1428,0x2828,0x8228),
  (0x1428,0x4488,0x8448), (0x2288,0x4488,0x8888),
  (0x2828,0x4848,0x8888), (0x30c0,0x50a0,0x8ee8),
  (0x3c00,0x5a00,0x8ee8)]

theorem exceptionPeriods : exceptional.all commonPeriod = true := by decide

#print axioms nearMobius32
#print axioms transFive
#print axioms multiFour
#print axioms multiFive
#print axioms exceptionPeriods
end TraceNonlinear32
