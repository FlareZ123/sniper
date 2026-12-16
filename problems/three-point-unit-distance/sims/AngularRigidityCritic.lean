import Std

-- Algebraic elimination of a pair of angular signs.
theorem labelEliminate (a b k : Rat) :
    (a+b-2*a*b-k)^2 - 4*a*b*(1-a)*(1-b) =
      (a-b)^2 - 2*k*(a+b) + 4*k*a*b + k^2 := by grind

-- Midpoint coordinates: squared distances are s +/- 2h.v.
theorem labelSurface (s p k : Rat) :
    ((s+2*p)-(s-2*p))^2 - 2*k*((s+2*p)+(s-2*p)) +
      4*k*(s+2*p)*(s-2*p) + k^2 =
      4*k*(s-1/2)^2 + 16*(1-k)*p^2 - k*(1-k) := by grind

theorem endpointZero (s p : Rat) :
    4*0*(s-1/2)^2 + 16*(1-0)*p^2 - 0*(1-0) = 16*p^2 := by grind

theorem endpointOne (s p : Rat) :
    4*1*(s-1/2)^2 + 16*(1-1)*p^2 - 1*(1-1) = 4*(s-1/2)^2 := by grind

-- Exact scalar denominator condition in the exceptional projective reflection.
theorem reflectionDegeneration (r k : Rat) :
    let B := 4*r-1
    let C := 4*k-1
    C*((B+2)*k+(B-C-2)*r)-B^2*k = -2*(r-k)*(2*k+2*r-1) := by
  dsimp
  grind

-- Four-point incidence balance with M=n^mu, t=n^b.
theorem fourPointBalance (mu : Rat) :
    let b := (8+5*mu)/47
    (12:Rat)/5 + 2*b/5 = 116/47 + 2*mu/47 ∧
    4+mu-9*b = 116/47 + 2*mu/47 := by
  dsimp
  grind

theorem circleFloor :
    (12:Rat)/5 + (2/5)*(3/17) = 42/17 ∧
    (3:Rat)-3*(3/17) = 42/17 ∧
    (8:Rat)/47 + (5/47)*(1/17) = 3/17 := by grind

theorem trimAndContained (b : Rat) (hb : b ≤ 1/4) :
    let a := (8:Rat)/15-2*b/15
    4-3*a = 12/5+2*b/5 ∧
    2+a/2+b ≤ 12/5+2*b/5 := by
  dsimp
  grind

theorem improvementCutoff :
    (116:Rat)/47 + (2/47)*(23/62) = 77/31 ∧
    (8:Rat)/47 + (5/47)*(23/62) = 13/62 ∧
    (42:Rat)/17 < 77/31 ∧ (116:Rat)/47 < 77/31 := by grind

theorem structuralMass :
    (77:Rat)/31-2 = 15/31 ∧
    (77:Rat)/31-3/2 = 61/62 ∧
    (15:Rat)/31+23/62 = 53/62 := by grind

-- Dual rich-sphere dyadic split m=n^(2/7).
theorem exceptionalSphereExponents :
    (2:Rat)+4/3*(2/7) = 50/21 ∧
    (4:Rat)+(4/3-7)*(2/7) = 50/21 ∧
    (2:Rat)+2/7 = 16/7 ∧
    (2:Rat)+2*(2/7) = 18/7 ∧
    (50:Rat)/21 < 116/47 ∧ (12:Rat)/5 < 116/47 := by grind

#print axioms labelEliminate
#print axioms labelSurface
#print axioms endpointZero
#print axioms endpointOne
#print axioms reflectionDegeneration
#print axioms fourPointBalance
#print axioms circleFloor
#print axioms trimAndContained
#print axioms improvementCutoff
#print axioms structuralMass
#print axioms exceptionalSphereExponents
