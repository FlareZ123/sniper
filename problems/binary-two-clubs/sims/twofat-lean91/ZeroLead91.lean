import SymDet91
open Lean.Grind
namespace TwoFat91
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem zLead0 (l d : F) : leads l 0 d 0 = 1 := by
  rfl
theorem zLead1 (l d : F) : leads l 0 d 1 = 0 := by
  rfl
theorem zLead2 (l d : F) : leads l 0 d 2 = 0 := by
  rfl
theorem zLead3 (l d : F) : leads l 0 d 3 = 1 := by
  rfl
theorem zLead4 (l d : F) : leads l 0 d 4 = 0 := by
  rfl
theorem zLead5 (l d : F) : leads l 0 d 5 = 0 := by
  rw [leads,zLead3,zLead2,zLead1,zLead0]
  grind
theorem zLead6 (l d : F) : leads l 0 d 6 = 1 := by
  rw [leads,zLead4,zLead3,zLead2,zLead1]
  grind
theorem zLead7 (l d : F) : leads l 0 d 7 = d := by
  rw [leads,zLead5,zLead4,zLead3,zLead2]
  grind
theorem zLead8 (l d : F) : leads l 0 d 8 = 0 := by
  rw [leads,zLead6,zLead5,zLead4,zLead3]
  grind
theorem zLead9 (l d : F) : leads l 0 d 9 = l*d+1 := by
  rw [leads,zLead7,zLead6,zLead5,zLead4]
  grind
theorem zLead10 (l d : F) : leads l 0 d 10 = 0 := by
  rw [leads,zLead8,zLead7,zLead6,zLead5]
  grind
theorem zLead11 (l d : F) : leads l 0 d 11 = l^2*d+d^2 := by
  rw [leads,zLead9,zLead8,zLead7,zLead6]
  grind
theorem zLead12 (l d : F) : leads l 0 d 12 = 1 := by
  rw [leads,zLead10,zLead9,zLead8,zLead7]
  grind
theorem zLead13 (l d : F) : leads l 0 d 13 = l^3*d+d := by
  rw [leads,zLead11,zLead10,zLead9,zLead8]
  grind
theorem zLead14 (l d : F) : leads l 0 d 14 = d^2 := by
  rw [leads,zLead12,zLead11,zLead10,zLead9]
  grind
theorem zLead15 (l d : F) : leads l 0 d 15 = l^4*d+l^2*d^2+l*d+d^3+1 := by
  rw [leads,zLead13,zLead12,zLead11,zLead10]
  grind
theorem zLead16 (l d : F) : leads l 0 d 16 = 0 := by
  rw [leads,zLead14,zLead13,zLead12,zLead11]
  grind
theorem zLead17 (l d : F) : leads l 0 d 17 = l^5*d+l^2*d+l*d^3 := by
  rw [leads,zLead15,zLead14,zLead13,zLead12]
  grind
theorem zLead18 (l d : F) : leads l 0 d 18 = l^2*d^2+1 := by
  rw [leads,zLead16,zLead15,zLead14,zLead13]
  grind
theorem zLead19 (l d : F) : leads l 0 d 19 = l^6*d+l^4*d^2+l^3*d+d^4+d := by
  rw [leads,zLead17,zLead16,zLead15,zLead14]
  grind
theorem zLead20 (l d : F) : leads l 0 d 20 = 0 := by
  rw [leads,zLead18,zLead17,zLead16,zLead15]
  grind
theorem zLead21 (l d : F) : leads l 0 d 21 = l^7*d+l^4*d+l*d+1 := by
  rw [leads,zLead19,zLead18,zLead17,zLead16]
  grind
theorem zLead22 (l d : F) : leads l 0 d 22 = l^4*d^2+d^4 := by
  rw [leads,zLead20,zLead19,zLead18,zLead17]
  grind
theorem zLead23 (l d : F) : leads l 0 d 23 = l^8*d+l^6*d^2+l^5*d+l^4*d^3+l^2*d+d^5+d^2 := by
  rw [leads,zLead21,zLead20,zLead19,zLead18]
  grind
theorem zLead24 (l d : F) : leads l 0 d 24 = 1 := by
  rw [leads,zLead22,zLead21,zLead20,zLead19]
  grind
theorem zLead25 (l d : F) : leads l 0 d 25 = l^9*d+l^6*d+l^5*d^3+l^3*d+l*d^5+d^4+d := by
  rw [leads,zLead23,zLead22,zLead21,zLead20]
  grind
end TwoFat91
