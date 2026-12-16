import Std

-- Scalar checks only.
def xs (n : Nat) := List.range (n+1)
def all2 (n m : Nat) (p : Nat -> Nat -> Bool) := (xs n).all (fun i => (xs m).all (p i))

theorem cappedChartSmallSlices : 2*136>204 ∧ 3*102>204 ∧ 4*85>204 ∧ 5*51>204 ∧ 6*51>204 := by decide
theorem signedOneSmallSlices : 2*119>187 ∧ 3*102>187 ∧ 4*68>187 ∧ 5*51>187 := by decide
theorem signedTwoSmallSlices : 2*119>170 ∧ 3*85>170 ∧ 4*68>170 ∧ 5*51>170 := by decide
theorem signedLightB : 27-6>19 := by decide
theorem lightCleanCost : (xs 13).all (fun c => decide (136+17*c<=200 → (136+17*c)%4=0 → c=0)) = true := by decide
theorem saturation : 12*12-12*11/2-10=68 := by decide
theorem saturationDouble : (xs 12).all (fun b => decide (b>0 → 2*(b-1)≤b*(b-1)/2+1 ∧ (2*(b-1)=b*(b-1)/2+1 ↔ b=2 ∨ b=3))) = true := by decide
theorem saturationMissing : (xs 17).all (fun l => decide (min l 12 < 2 ∨ min l 12 > 3 ∨ l-5 < 2)) = true := by decide
theorem highCostOne : (xs 2).all (fun c => (xs 18).all (fun a => (xs 18).all (fun b => (xs 18).all (fun h => decide (a+b+h≤18 → a+b≥11 → 15*a+21*b+8*h≤136+17*c → 15*a+21*b+8*h≠136+17*c))))) = true := by decide
theorem signedOneHighBudget : 12*171>11*136+17*(10+11) := by decide
theorem missingTwoDistinct : (xs 2).all (fun b => (xs 1).all (fun k => (xs 2).all (fun n => decide (n≤2*k → (8*(18-n-b-k)+36*b+21*k-136)%17≠0)))) = true := by decide
theorem missingTwoCoincident : (xs 2).all (fun b => (List.range 10).all (fun j => (xs 18).all (fun n => (List.range 4).all (fun i => let k := j+9; let c := i+3; decide (n+b+k≤18 → n≤2*k-17 → 8*(18-n-b-k)+36*b+21*k≠136+17*c))))) = true := by decide
theorem centralMass12 : (xs 2).all (fun a => (xs 2).all (fun b => (xs 2).all (fun c => decide (8*(a+b)+c≠12)))) = true := by decide
theorem tangentBudget : 48+204<307 := by decide
theorem conicRecovery : 32-10>19 ∧ 34-10>19 := by decide
theorem noZeroMatrix : 7+8>10 := by decide

#print axioms cappedChartSmallSlices
#print axioms signedOneSmallSlices
#print axioms signedTwoSmallSlices
#print axioms signedLightB
#print axioms lightCleanCost
#print axioms saturation
#print axioms saturationDouble
#print axioms saturationMissing
#print axioms highCostOne
#print axioms signedOneHighBudget
#print axioms missingTwoDistinct
#print axioms missingTwoCoincident
#print axioms centralMass12
#print axioms tangentBudget
#print axioms conicRecovery
#print axioms noZeroMatrix
