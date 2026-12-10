import Std

namespace AUSparseFrobenius87

-- The powers x^(2^j-1) on GF(256)^* (cyclic of order 255).
-- The multiplicative-group argument is in the manuscript.
theorem primitive_exponents :
  Nat.gcd (2^1-1) 255 = 1 ∧ Nat.gcd (2^3-1) 255 = 1 ∧
  Nat.gcd (2^5-1) 255 = 1 ∧ Nat.gcd (2^7-1) 255 = 1 := by decide +kernel

theorem cubic_classes :
  Nat.gcd (2^2-1) 255 = 3 ∧ Nat.gcd (2^6-1) 255 = 3 ∧
  255 / 3 = 85 ∧ Nat.gcd (2^4-1) 255 = 15 := by decide +kernel

-- Polynomial-basis GF(256), modulus x^8+x^4+x^3+x+1.
def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, c => c
  | k+1, a, b, c =>
    let c' := if b % 2 = 1 then c ^^^ a else c
    let a' := if a ≥ 128 then (2*a) ^^^ 283 else 2*a
    mulAux k a' (b/2) c'
def mul (a b : Nat) := mulAux 8 a b 0

def sqN : Nat → Nat → Nat
  | 0, a => a
  | n+1, a => let b := sqN n a; mul b b

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem subfield16 :
  (List.range 256).filter (fun x => sqN 4 x == x) =
  [0,1,12,13,80,81,92,93,176,177,188,189,224,225,236,237] := by decide +kernel

-- A proper binary subspace of a four-space has at most seven nonzero
-- points; a component of size >= 8 therefore spans the four-space.
theorem component_span_bound (d : Nat) (hd : d < 4) : 2^d - 1 < 8 := by
  have he : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by omega
  rcases he with h|h|h|h <;> subst d <;> decide

#print axioms primitive_exponents
#print axioms cubic_classes
#print axioms subfield16
#print axioms component_span_bound
end AUSparseFrobenius87
