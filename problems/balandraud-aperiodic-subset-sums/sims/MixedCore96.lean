import Std.Tactic

/- Exact finite algebra used by the analytic C8 × C4 mixed-core theorem.
   Q = C4 × C2 is encoded by x + 4*y.  A group-algebra element over F2
   is its 8-bit coefficient mask.  These statements do not formalize
   the arbitrary ambient-group / distinct-actual-label transfer. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MixedCore96

def addQ (a b : Nat) : Nat :=
  (a % 4 + b % 4) % 4 + 4 * ((a / 4 + b / 4) % 2)

def negQ (a : Nat) : Nat := (4 - a % 4) % 4 + 4 * ((2 - a / 4) % 2)

def subQ (a b : Nat) : Nat := addQ a (negQ b)

def oddQ (a : Fin 4) : Nat := 1 + 2 * (a.val % 2) + 4 * (a.val / 2)

def evenQ (a : Fin 4) : Nat := 2 * (a.val % 2) + 4 * (a.val / 2)

def signQ (a : Nat) (flip : Bool) : Nat := if flip then negQ a else a

def translateMask (d m : Nat) : Nat :=
  (List.range 8).foldl
    (fun z i => if m / 2 ^ i % 2 = 1 then Nat.xor z (2 ^ addQ d i) else z) 0

def factor (d m : Nat) : Nat := Nat.xor m (translateMask d m)

def product (ds : List Nat) : Nat := ds.foldl (fun m d => factor d m) 1

theorem four_odd_product : ∀ a b c d : Fin 4,
    product [oddQ a, oddQ b, oddQ c, oddQ d] =
      (if (a.val / 2 + b.val / 2 + c.val / 2 + d.val / 2) % 2 = 1
       then 255 else 0) := by decide

theorem half_turn_three_odd : ∀ a b c : Fin 4,
    product [2, oddQ a, oddQ b, oddQ c] = 0 := by decide

theorem two_even_two_odd : ∀ u v a b : Fin 4,
    product [evenQ u, evenQ v, oddQ a, oddQ b] = 0 := by decide

theorem independent_even_product : ∀ u v : Fin 4,
    u.val ≠ 0 → v.val ≠ 0 → u ≠ v →
    product [evenQ u, evenQ v] = 85 := by decide

theorem five_bits_have_even_four : ∀ a b c d e : Fin 2,
    (a.val + b.val + c.val + d.val) % 2 = 0 ∨
    (a.val + b.val + c.val + e.val) % 2 = 0 ∨
    (a.val + b.val + d.val + e.val) % 2 = 0 ∨
    (a.val + c.val + d.val + e.val) % 2 = 0 ∨
    (b.val + c.val + d.val + e.val) % 2 = 0 := by decide

theorem different_parity_pair_covers : ∀ u b c : Fin 4,
    u.val / 2 = 1 → b.val / 2 ≠ c.val / 2 →
    ∃ eb ec : Bool,
      addQ (signQ (oddQ b) eb) (signQ (oddQ c) ec) = evenQ u := by decide

theorem internal_pair_span_covers : ∀ u v b c : Fin 4,
    v.val ≠ 0 → v.val ≠ 1 →
    ∃ shifted eb ec : Bool,
      addQ
        (signQ (if shifted then subQ (oddQ b) (evenQ v) else oddQ b) eb)
        (signQ (oddQ c) ec) = evenQ u := by decide

theorem three_even_points_have_half_turn : ∀ u v : Fin 4,
    u.val ≠ 0 → v.val ≠ 0 → u ≠ v →
    evenQ u = 2 ∨ evenQ v = 2 ∨ subQ (evenQ u) (evenQ v) = 2 := by decide

/- The matching-only obstruction: all nine maximal matching products for
   {0,(1,0)}, {0,(0,1),(1,0)}, {0,(1,0),(2,1)} are nonzero. -/
def obstructionChoices (a : Fin 3) : Nat := [4, 1, 5][a.val]!
def obstructionChoices' (a : Fin 3) : Nat := [1, 6, 5][a.val]!

theorem matching_only_obstruction : ∀ a b : Fin 3,
    product [1, obstructionChoices a, obstructionChoices' b] ≠ 0 := by decide

theorem mixed_excess_split (d e c : Nat)
    (h : d = e + c) (he : e ≤ 2) (hc : c ≤ 2) : d ≤ 4 := by omega

end MixedCore96

#print axioms MixedCore96.four_odd_product
#print axioms MixedCore96.half_turn_three_odd
#print axioms MixedCore96.two_even_two_odd
#print axioms MixedCore96.independent_even_product
#print axioms MixedCore96.five_bits_have_even_four
#print axioms MixedCore96.different_parity_pair_covers
#print axioms MixedCore96.internal_pair_span_covers
#print axioms MixedCore96.three_even_points_have_half_turn
#print axioms MixedCore96.matching_only_obstruction
#print axioms MixedCore96.mixed_excess_split
