import Std

/-! Scalar arithmetic cores for the common/one-run L-diagram theorem.
The lattice reduction, interval union and analytic counting arguments are
proved in the accompanying manuscript, not claimed formalized here. -/
namespace CommonRun66

def B6 (t : Int) : Int := (t+1)*(t+2)*(t+3)
def N (d e p y : Int) : Int := d*e + p*e + d*y
def momentU2 (d e p y : Int) : Int := (d+p-1)*N d e p y - p*y*d
def momentV2 (d e p y : Int) : Int := (e+y-1)*N d e p y - p*y*e
def stableM2 (h d e p y : Int) : Int := (2*h+4-d-p-e-y)*N d e p y + p*y*(d+e)

theorem determinant (d e p y : Int) :
    (d+p)*(e+y)-p*y = N d e p y := by
  simp [N]; grind

theorem flipDet (d e p y : Int) :
    N d e (p-d) (y+e) = N d e p y := by
  simp [N]; grind

theorem flipU (d e p y : Int) :
    momentU2 d e (p-d) (y+e)-momentU2 d e p y = -2*d*e*p := by
  simp [momentU2,N]; grind

theorem flipV (d e p y : Int) :
    momentV2 d e (p-d) (y+e)-momentV2 d e p y = 2*d*e*(e+y) := by
  simp [momentV2,N]; grind

theorem mixedCubic (t w y : Int) :
    B6 (t+w+y)-B6 (t+w)-B6 (t+y)+B6 t = 3*w*y*(2*t+w+y+4) := by
  simp [B6]; grind

theorem pairCubic (x y : Int) :
    x^3-x+y^3-y=(x+y)*(x^2-x*y+y^2-1) := by grind

theorem diffCubic (x y : Int) :
    (x+y)^3-(x+y)-(x^3-x)=y*(3*x^2+3*x*y+y^2-1) := by grind

theorem stableMoment (h d e p y : Int) :
    stableM2 h d e p y = 2*(h+1)*N d e p y - momentU2 d e p y - momentV2 d e p y := by
  simp [stableM2,momentU2,momentV2,N]; grind

theorem stableModD (h d e p y : Int) :
    stableM2 h d e p y - e*p*(2*h+4-p-e) =
      d*(2*h*e+2*h*y-d*e-d*y-e^2-2*e*p-2*e*y+4*e-y^2+4*y) := by
  simp [stableM2,N]; grind

theorem stableModE (h d e p y : Int) :
    stableM2 h d e p y - d*y*(2*h+4-y-d) =
      e*(2*h*d+2*h*p-e*d-e*p-d^2-2*d*y-2*d*p+4*d-p^2+4*p) := by
  simp [stableM2,N]; grind

#print axioms determinant
#print axioms flipDet
#print axioms flipU
#print axioms flipV
#print axioms mixedCubic
#print axioms pairCubic
#print axioms diffCubic
#print axioms stableMoment
#print axioms stableModD
#print axioms stableModE
end CommonRun66
