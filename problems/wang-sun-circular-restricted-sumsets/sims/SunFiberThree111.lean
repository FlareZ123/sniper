import Std
import Lean

namespace SunFiberThree111

-- The exact length-three weighted support arithmetic, d=l-2.
theorem large_quotient (s t w d r : Int)
    (hs : 2 ≤ s) (ht : t ≤ s) (hw : w ≤ s) (hd : 4 ≤ d)
    (hr : w-1 ≤ r) :
    3*(s+t+d+r)-8 ≤ s*(2*d-1)+4*r+t-3*w+2+(d-1) := by
  have hn : 0 ≤ (2*d-8)*(s-1) := Int.mul_nonneg (by omega) (by omega)
  have he : s*(2*d-1)+4*r+t-3*w+2+(d-1)-(3*(s+t+d+r)-8) =
    (2*d-8)*(s-1)+2*(s-t)+2*(s-w)+(r-w+1) := by grind
  omega

theorem support_extension (s M L U : Int)
    (hs : 1 ≤ s) (hm : L ≤ M) (hu : U ≤ M+max 0 (U-M)) :
    s*L+(U-L) ≤ s*M+max 0 (U-M) := by
  have hn : 0 ≤ (s-1)*(M-L) := Int.mul_nonneg (by omega) (by omega)
  have he : s*M-s*L-(M-L) = (s-1)*(M-L) := by grind
  omega

theorem four_labels (a b c d : Int) :
    (a+b+c-2)+(a+b+d-2)+(a+c+d-2)+(b+c+d-2) = 3*(a+b+c+d)-8 := by omega

-- Explicit model: the ten unordered triples of five distinct labels.
def triples : List (List Nat) :=
  [[0,1,2],[0,1,3],[0,1,4],[0,2,3],[0,2,4],[0,3,4],
   [1,2,3],[1,2,4],[1,3,4],[2,3,4]]

def selected (m : Fin 1024) : List (List Nat) :=
  (triples.zipIdx).filterMap fun (t,i) => if m.val.testBit i then some t else none

def occurrences (i : Fin 5) (m : Fin 1024) : Nat :=
  ((selected m).filter fun t => t.contains i.val).length

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem seven_triples_incidence : ∀ (m : Fin 1024),
    7 ≤ (selected m).length → ∀ i : Fin 5, 3 ≤ occurrences i m := by decide

#print axioms large_quotient
#print axioms support_extension
#print axioms four_labels
#print axioms seven_triples_incidence
end SunFiberThree111
