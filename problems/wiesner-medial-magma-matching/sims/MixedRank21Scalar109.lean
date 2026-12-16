import Std
namespace MixedRank21Scalar109
def c2 (n : Nat) := n*(n-1)/2

theorem colE (d e : Nat) (hd : d ≤ 7) (he : e ≤ d) :
  3*(d+e) ≤ c2 (d+1)+c2 (e+1)+6 := by
  have hd' : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 := by omega
  have he' : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 := by omega
  rcases hd' with h|h|h|h|h|h|h|h <;> rcases he' with g|g|g|g|g|g|g|g <;> subst d <;> subst e <;> decide

theorem colD (d e : Nat) (hd : d ≤ 7) (he : e ≤ d) :
  3*(d+e) ≤ c2 (d+1)+c2 (e+1)+e+4 := by
  have hd' : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 := by omega
  have he' : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 := by omega
  rcases hd' with h|h|h|h|h|h|h|h <;> rcases he' with g|g|g|g|g|g|g|g <;> subst d <;> subst e <;> decide

theorem offHeavyBound (E P : Nat) (hP : P ≤ 56) (hc : 3*E ≤ P+48) : E ≤ 34 := by omega
theorem doublesBound (E P D : Nat) (hP : P ≤ 56) (hc : 3*E ≤ P+D+32) : 3*E ≤ D+88 := by omega

theorem tangent9 (h : Nat) (hh : h ≤ 13) : 9*h ≤ c2 h+45 := by
  have hl : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 ∨ h=11 ∨ h=12 ∨ h=13 := by omega
  rcases hl with g|g|g|g|g|g|g|g|g|g|g|g|g|g <;> subst h <;> decide

theorem tangent8 (h : Nat) (hh : h ≤ 13) : 8*h ≤ c2 h+36 := by
  have hl : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 ∨ h=11 ∨ h=12 ∨ h=13 := by omega
  rcases hl with g|g|g|g|g|g|g|g|g|g|g|g|g|g <;> subst h <;> decide

theorem profileSmall (h : Nat) (hh : h ≤ 13) (hex : c2 h+36 ≤ 8*h+1) : h=7 ∨ h=8 ∨ h=9 ∨ h=10 := by
  have hl : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ h=9 ∨ h=10 ∨ h=11 ∨ h=12 ∨ h=13 := by omega
  rcases hl with g|g|g|g|g|g|g|g|g|g|g|g|g|g <;> subst h <;> simp [c2] at * <;> omega

#print axioms colE
#print axioms colD
#print axioms offHeavyBound
#print axioms doublesBound
#print axioms tangent9
#print axioms tangent8
#print axioms profileSmall
end MixedRank21Scalar109
