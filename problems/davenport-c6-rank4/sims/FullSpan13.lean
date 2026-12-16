import Std

/-! Exact scalar obstruction used by the radius-two full-span bridge.
    The geometric hypotheses are proved in the accompanying manuscript. -/
namespace Davenport13

theorem covarianceDualIdentity (A B C D E F : Int) :
    2 * (A+B+C+D+E+F+7) + (3*A+B+C+D+6) +
      (A-B+C+D+2) =
    4 * (A+B+C+D+4) + 2 * (A-B+E+F+2) + 2 := by
  omega

theorem rigidProjectionImpossible
    (A B C D E F : Nat)
    (hx : (A+B+C+D+4) % 5 = 0)
    (hy : (A+4*B+E+F+2) % 5 = 0)
    (hp : (3*A+B+C+D+6) % 5 = 0)
    (hm : (A+4*B+C+D+2) % 5 = 0)
    (hn : (A+B+C+D+E+F+7) % 5 = 0) : False := by
  omega

#print axioms covarianceDualIdentity
#print axioms rigidProjectionImpossible

end Davenport13
