import Std

namespace BoundarySignature89

-- The two triples involving a far-interior consecutive-rank exchange
-- with the left or right endpoint, indexed by the two descent bits.
def lb (l : Fin 6 -> Int) (i o : Bool) : Int :=
  (if i then l 3 - l 1 else l 4 - l 2) +
  (if o then l 5 - l 3 else l 2 - l 0)

def rb (r : Fin 6 -> Int) (i o : Bool) : Int :=
  (if i then r 4 - r 5 else r 0 - r 1) +
  (if o then r 2 - r 4 else r 1 - r 3)

def bit (b : Bool) : Int := if b then 1 else 0

theorem leftSignature (l : Fin 6 -> Int) (i o : Bool) :
    lb l i o - bit i =
      (l 4 - l 2 + l 2 - l 0) +
      bit i * (-1 + l 3 - l 1 - l 4 + l 2) +
      bit o * (l 5 - l 3 - l 2 + l 0) := by
  cases i <;> cases o <;> simp [lb, bit] <;> omega

theorem rightSignature (r : Fin 6 -> Int) (i o : Bool) :
    rb r i o - bit o =
      (r 0 - r 1 + r 1 - r 3) +
      bit i * (r 4 - r 5 - r 0 + r 1) +
      bit o * (-1 + r 2 - r 4 - r 1 + r 3) := by
  cases i <;> cases o <;> simp [rb, bit] <;> omega

-- Counting the multiplicity of the prefix non-endpoint signature gives
-- a unique split, even without requiring a bijection.
theorem splitUnique (L K a b : Nat) (hL : 0 < L) (hK : 0 < K)
    (h1 : L - 1 + a = b) (h2 : K - 1 + a = b) : L = K := by omega

-- The overlap graph is two complete three-by-three bipartite blocks:
-- empty left mask, one nonempty end-comparison class, or both classes.
theorem selectorCount : 64 + 2 * 7 * 8 + 7 * 7 = 225 := by decide

#print axioms leftSignature
#print axioms rightSignature
#print axioms splitUnique
#print axioms selectorCount

end BoundarySignature89
