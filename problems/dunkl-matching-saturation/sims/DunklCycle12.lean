import Std
namespace DunklCycle12
/-- The extra pair has three possible labels at each of the six cycle vertices:
    0 = no neighbour, 1 or 2 = the unique neighbour in the extra pair. -/
def localRule (a b c d e f : Fin 3) : Bool :=
  ((a != 0 || b != 0) && (a == 0 || b == 0 || a == b)) &&
  (!(a == b && a != 0) || (d != a && e != a)) &&
  (!(a != 0 && b == 0) || ((c == a) != (e == a)))
def valid (a b c d e f : Fin 3) : Bool :=
  localRule a b c d e f && localRule b c d e f a &&
  localRule c d e f a b && localRule d e f a b c &&
  localRule e f a b c d && localRule f a b c d e
theorem noCycleLabels : ∀ a b c d e f : Fin 3, valid a b c d e f = false := by decide
#print axioms noCycleLabels
end DunklCycle12
