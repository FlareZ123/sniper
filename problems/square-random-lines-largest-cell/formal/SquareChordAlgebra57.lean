import Std

/-! Rational, exact finite-dimensional scalar certificate for the local area
inequality in Agent 4's square chord model and Agent 57's localization gap.
This does not formalize line laws, integrals, or stochastic geometry. -/
namespace SquareChord

def areaNum (mA mB mC mD jA jB jC jD iA iB iC iD : Rat) : Rat :=
  iA+iB+iC+iD + mA*jB+mB*jA+mC*jD+mD*jC +
  (mA+mB)*(mC+mD)-(jA-jB)*(jC-jD)

def collapsed (mA mC jA jC iA iC : Rat) : Rat :=
  iA+iC+jA+jC+(mA+1)*(mC+1)-jA*jC

-- Exactly the moment vector of the limiting generating measures.
theorem cornerArea : areaNum 1 1 1 1 (1/2) 0 (1/2) 0 (1/6) 0 (1/6) 0 = 61/12 := by grind [areaNum]

theorem atomCollapse (mA mB mC mD jA jB jC jD iA iB iC iD : Rat)
    (hmA : 1 ≤ mA) (hmB : 1 ≤ mB) (hmC : 1 ≤ mC) (hmD : 1 ≤ mD)
    (hjA : 0 ≤ jA) (hjB : 0 ≤ jB) (hjB' : jB ≤ 1)
    (hjC : 0 ≤ jC) (hjD : 0 ≤ jD) (hiB : 0 ≤ iB) (hiD : 0 ≤ iD) :
    collapsed mA mC jA jC iA iC + jB ≤ areaNum mA mB mC mD jA jB jC jD iA iB iC iD := by
  have p1 : 0 ≤ (mA-1)*jB := Rat.mul_nonneg (by grind) hjB
  have p2 : 0 ≤ (mB-1)*jA := Rat.mul_nonneg (by grind) hjA
  have p3 : 0 ≤ (mC-jB)*jD := Rat.mul_nonneg (by grind) hjD
  have p4 : 0 ≤ (mD-1)*jC := Rat.mul_nonneg (by grind) hjC
  have p5 : 0 ≤ (mA+1)*(mD-1) := Rat.mul_nonneg (by grind) (by grind)
  have p6 : 0 ≤ (mC+1)*(mB-1) := Rat.mul_nonneg (by grind) (by grind)
  have p7 : 0 ≤ (mB-1)*(mD-1) := Rat.mul_nonneg (by grind) (by grind)
  have p8 : 0 ≤ jA*jD := Rat.mul_nonneg hjA hjD
  have p9 : 0 ≤ jB*jC := Rat.mul_nonneg hjB hjC
  unfold collapsed areaNum
  grind

theorem collapsedBound (mA mC jA jC iA iC dA dC : Rat)
    (hmA : 1 ≤ mA) (hmC : 1 ≤ mC)
    (hjA : 1/2-dA ≤ jA) (hjA' : jA ≤ 1) (hjC : 1/2 ≤ jC)
    (hiA : 1/6-dA/2 ≤ iA) (hiC : 1/6-dC/2 ≤ iC) :
    61/12-dA-dC/2+2*(mC-1) ≤ collapsed mA mC jA jC iA iC := by
  have p1 : 0 ≤ (jC-1/2)*(1-jA) := Rat.mul_nonneg (by grind) (by grind)
  have p2 : 0 ≤ (mA-1)*(mC+1) := Rat.mul_nonneg (by grind) (by grind)
  unfold collapsed
  grind

-- L represents y log(1/y), T represents (1-x/y)^2.
-- The hypotheses here are the analytic bounds established in the manuscript.
theorem localizationGap (mA mB mC mD jA jB jC jD iA iB iC iD dA dC L T y : Rat)
    (hmA : 1 ≤ mA) (hmB : 1 ≤ mB) (hmC : 1 ≤ mC) (hmD : 1 ≤ mD)
    (hjA : 0 ≤ jA) (hjA' : jA ≤ 1) (hjAlo : 1/2-dA ≤ jA)
    (hjB : 0 ≤ jB) (hjB' : jB ≤ 1) (hjBlo : L ≤ jB)
    (hjC : 1/2 ≤ jC) (hjD : 0 ≤ jD) (hiB : 0 ≤ iB) (hiD : 0 ≤ iD)
    (hiA : 1/6-dA/2 ≤ iA) (hiC : 1/6-dC/2 ≤ iC)
    (hdA : dA ≤ 3*L/4) (hdC : dC ≤ y*T)
    (heC : (1-y)*T ≤ 2*(mC-1)) (hy : y ≤ 1/2) (hT : 0 ≤ T) :
    61/12+(L+T)/4 ≤ areaNum mA mB mC mD jA jB jC jD iA iB iC iD := by
  have h1 := atomCollapse mA mB mC mD jA jB jC jD iA iB iC iD hmA hmB hmC hmD hjA hjB hjB' (by grind) hjD hiB hiD
  have h2 := collapsedBound mA mC jA jC iA iC dA dC hmA hmC hjAlo hjA' hjC hiA hiC
  have h3 : 0 ≤ (1/2-y)*T := Rat.mul_nonneg (by grind) hT
  grind

#print axioms cornerArea
#print axioms atomCollapse
#print axioms collapsedBound
#print axioms localizationGap
end SquareChord
