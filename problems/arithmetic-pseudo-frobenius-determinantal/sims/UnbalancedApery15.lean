import Std
namespace UnbalancedApery15

-- A long side ending below its first height cannot use two ordinary partners.
theorem lowPartner (a q x y C : Int) (hq : q < a) (hx : a ≤ x) (hy : a ≤ y)
    (hC : C = a + q) : C < x + y := by omega

theorem lowFlat (a q x C : Int) (hC : C = a+q) (hx : x+q=C) : x=a := by omega

-- At the one-short-side boundary, the only two possible nonatom events coincide.
theorem crossWrap (a q d B C : Int) (hC : C=a+q) (hd : 2*d=C+B) :
    a=q+d ↔ d=B+2*q := by omega
theorem monotoneNoWrap (a q d B C : Int) (hC : C=a+q)
    (hd : 2*d=C+B) (haq : a≤q) (hdp : 0<d) : d≠B+2*q := by omega

-- At s=t+2, a high index cannot have a low penultimate partner.
theorem noPenultimate (a p C x : Int) (hp : p<a) (hh : 2*p≥C)
    (hx : a<x) : p+x>C := by omega
theorem lowDouble (a p q C : Int) (hC : C=a+q) (hp : p<a)
    (h2 : 2*p≥C) (h : p+a=C ∨ 2*p=C) : 2*p=C ∧ q<p := by omega

-- For the possible wrap w_1=2w_s in the monotone one-sided case,
-- the opposite-direction gap condition implies q<2a.
theorem wrapGap (a q B C : Int) (hC : C=a+q) (hw : a=2*q+B)
    (hgap : B+C≥1) : q<2*a := by omega

theorem noOrdinaryDecomposition (a q x y z : Int) (h : q<2*a)
    (hx : a≤x) (hy : a≤y) (hz : z≤q) : x+y>z := by omega

-- At the first jump across the top arc, a wrap uses the two high end positions.
theorem noWrapAtBudget (a q p u v C : Int) (hC : C=a+q)
    (ha : a≤p) (hu : p≤u) (hv : q≤v) : C≤u+v := by omega

theorem twoSidesCount (t A P D : Nat) (hP : P≤A) (hD : D≤P+1) :
    1 + A + (t-D) + 1 ≥ t+1 := by omega

theorem oneSideCount (t A P D : Nat) (hP : P≤A) (hD : D≤P) :
    1+A+(t-D)≥t+1 := by omega

theorem exactSideSaturation (t A P D : Nat) (hP : P≤A) (hD : D≤P)
    (hDt : D≤t) (hEq : A+(t-D)=t) : P=A ∧ D=P := by omega

theorem twoSideSaturation (t A P D : Nat) (hP : P≤A) (hD : D≤P+1)
    (hDt : D≤t) (hEq : A+(t-D)+1=t) : P=A ∧ D=P+1 := by omega

-- Threshold equality on an arithmetic lattice can be recovered from positive parts.
theorem thresholdRecover (u v : Int) (h : ∀ l : Int, 0≤l → (l<u ↔ l<v)) :
    max 0 u = max 0 v := by
  by_cases hu : 0 ≤ u <;> by_cases hv : 0 ≤ v
  · have h1 := h u hu
    have h2 := h v hv
    omega
  · have h1 := h 0 (by omega)
    omega
  · have h1 := h 0 (by omega)
    omega
  · omega

#print axioms lowPartner
#print axioms lowFlat
#print axioms crossWrap
#print axioms monotoneNoWrap
#print axioms noPenultimate
#print axioms lowDouble
#print axioms wrapGap
#print axioms noOrdinaryDecomposition
#print axioms noWrapAtBudget
#print axioms twoSidesCount
#print axioms oneSideCount
#print axioms exactSideSaturation
#print axioms twoSideSaturation
#print axioms thresholdRecover
end UnbalancedApery15
