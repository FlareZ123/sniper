import Std

namespace ArchdeaconMinorityTilt10

theorem squareIdentity (a b c : Int) :
    (10*a+9*b+10*c)^2 =
      100*a^2+81*b^2+100*c^2+180*a*b+200*a*c+180*b*c := by
  grind

theorem diagonalBudget : (81:Nat)+3*100 <= 16*25 := by decide

def rows : List (Int × Int × Int) :=
  [(6,-265,-600),(7,-1093,-1750),(8,-3132,-4500),(9,-7388,-9450),
   (10,-15187,-18000),(11,-28311,-32500),(12,-49131,-53600),
   (13,-80396,-85000),(14,-125571,-130500),(15,-188849,-192500),
   (16,-275021,-276000),(17,-389694,-389693)]

theorem strictCuts : (rows.zip rows.tail).all (fun (prev, curr) =>
    decide ((curr.1-5)*curr.2.1 < prev.2.2+(curr.1-1)*(prev.2.1+1))) = true := by decide +kernel

theorem coefficientExact :
    ((121:Nat)*154700-4*389693)*2*3055325 =
      2859988*154700*237 := by decide

theorem coefficientImproves : (2859988:Nat)*27489 > 25684*3055325 := by decide

#print axioms squareIdentity
#print axioms diagonalBudget
#print axioms strictCuts
#print axioms coefficientExact
#print axioms coefficientImproves

end ArchdeaconMinorityTilt10
