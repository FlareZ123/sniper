import Std

/- Denominator-cleared finite limiting-pattern constraints. The analytic
   reduction in q1-cone-min-three-asym-agent48.md establishes these premises. -/
theorem coneThreeSinglesLimit (e : Nat) (h : 4*e = 5) : False := by omega

theorem coneMixedLimit :
    ∀ x y z : Fin 2, ∀ u v : Fin 3,
      let b : Int := (u.val : Int) + v.val
      b ≤ 2 →
      (12+b)*((x.val : Int)-y.val)+(10-b)*((u.val : Int)-v.val)=0 →
      (1+b)*((x.val : Int)+y.val+z.val)+(12+b)*x.val =
        ((v.val : Int)+1)*(10-b) → False := by decide

theorem coneThreePairsLimit :
    ∀ b : Fin 3, ∀ e : Fin 4,
      (4+2*b.val)*e.val = (b.val+1)*(10-b.val) →
      (b.val = 1 ∨ b.val = 2) ∧ e.val = 3 := by decide

theorem coneThreePairsNonintegral (d : Int) (h : 3*d = 8) : False := by omega

theorem coneTwoPairsLimit :
    ∀ b : Fin 7, ∀ h : Fin 3,
      2*(18+b.val)*h.val = b.val*(30-b.val) →
      b.val = 0 ∧ h.val = 0 := by decide

theorem coneTwoPairsLast (e : Nat) (h : 6*e = 5) : False := by omega

#print axioms coneThreeSinglesLimit
#print axioms coneMixedLimit
#print axioms coneThreePairsLimit
#print axioms coneThreePairsNonintegral
#print axioms coneTwoPairsLimit
#print axioms coneTwoPairsLast
