import Lean
import Std

/-! Rational scalar lemmas for the multiple-affine-cut cover. -/

theorem multiUpperGram (x v h k m n : Rat) :
    (h+k+m*x+n*v)^2 - (x*(1-x)+v*(1-v)+2*x*v) =
    (h+k+m*x+n*v)^2-x-v+(x-v)^2 := by grind

theorem multiHessianDet (m n : Rat) :
    (m*m+1)*(n*n+1)-(m*n-1)^2=(m+n)^2 := by grind

theorem stationaryPoint (a b c d e : Rat) (hd : a*c-b*b ≠ 0) :
    let x := (b*e-c*d)/(2*(a*c-b*b))
    let y := (b*d-a*e)/(2*(a*c-b*b))
    2*a*x+2*b*y+d=0 ∧ 2*b*x+2*c*y+e=0 := by
  dsimp
  constructor <;> grind

theorem stationaryTranslation (a b c d e x y u v : Rat)
    (hx : 2*a*x+2*b*y+d=0) (hy : 2*b*x+2*c*y+e=0) :
    (a*(x+u)^2+2*b*(x+u)*(y+v)+c*(y+v)^2+d*(x+u)+e*(y+v))-
    (a*x^2+2*b*x*y+c*y^2+d*x+e*y)=a*u^2+2*b*u*v+c*v^2 := by grind

theorem multiParams :
    let h : Rat := 209/1000
    let H : Rat := 127/400
    let m : Rat := 183/250
    let k : Rat := 627/2500
    let n : Rat := 1/2
    let hbase : Rat := 1/4
    0<h ∧ h≤hbase ∧ h≤k ∧ h<H ∧ H<1/2 ∧
    0<m ∧ 0<n ∧ h+m>H ∧ k+n>H ∧
    1/2≤h+m/2 ∧ 1/2≤k+n/2 ∧ 1/2≤h+H := by
  dsimp
  repeat' first | apply And.intro | grind

#print axioms multiUpperGram
#print axioms multiHessianDet
#print axioms stationaryPoint
#print axioms stationaryTranslation
#print axioms multiParams
