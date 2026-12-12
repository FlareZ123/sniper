import Std
namespace ThreePaths99

def bit (n : Fin 8) (i : Fin 3) : Bool := ((n.val / (2 ^ i.val)) % 2) == 1

-- At most two unequal-pair requirements on three vertices always admit two bits.
theorem two_requirements : ∀ a b c d : Fin 3,
    a ≠ b → c ≠ d → ∃ n : Fin 8, bit n a ≠ bit n b ∧ bit n c ≠ bit n d := by decide

def side (c : Fin 4) : Bool := c.val < 2

def odd (a b c d e f : Fin 4) : Bool :=
    (List.finRange 4).any (fun j =>
      ([a,b,c,d,e,f].count j) % 2 == 1)

set_option maxHeartbeats 3000000 in
theorem three_cross_pairs : ∀ a b c d e f : Fin 4,
    side a ≠ side b → side c ≠ side d → side e ≠ side f → odd a b c d e f = true := by decide

#print axioms two_requirements
#print axioms three_cross_pairs
end ThreePaths99
