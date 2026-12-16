import Lean
namespace NecklaceBinary13

theorem transfer_three (a b c : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hc : -1 ≤ c ∧ c ≤ 1) (hs : a+b+c=0) :
    (a=0 ∧ b=0 ∧ c=0) ∨
    (a=1 ∧ b= -1 ∧ c=0) ∨ (a= -1 ∧ b=1 ∧ c=0) ∨
    (a=1 ∧ b=0 ∧ c= -1) ∨ (a= -1 ∧ b=0 ∧ c=1) ∨
    (a=0 ∧ b=1 ∧ c= -1) ∨ (a=0 ∧ b= -1 ∧ c=1) := by omega

def transCol (a b : Int) : Prop :=
  -1 ≤ a ∧ a ≤ 1 ∧ -1 ≤ b ∧ b ≤ 1 ∧ -1 ≤ a+b ∧ a+b ≤ 1

theorem det_unit (a b c d : Int) (h1 : transCol a b) (h2 : transCol c d) :
    a*d-b*c=0 ∨ a*d-b*c=1 ∨ a*d-b*c= -1 := by
  unfold transCol at *
  have ha : a= -1 ∨ a=0 ∨ a=1 := by omega
  have hb : b= -1 ∨ b=0 ∨ b=1 := by omega
  have hc : c= -1 ∨ c=0 ∨ c=1 := by omega
  have hd : d= -1 ∨ d=0 ∨ d=1 := by omega
  rcases ha with h|h|h <;> rcases hb with i|i|i <;> rcases hc with j|j|j <;> rcases hd with k|k|k <;> subst a <;> subst b <;> subst c <;> subst d <;> omega

theorem swap_improves (a b d : Rat) (hd : 0 < d) (hgap : d < a-b) :
    (a-d)*(a-d)+(b+d)*(b+d) < a*a+b*b := by
  have h0 : 0 < a-b-d := by grind
  have hprod := Rat.mul_pos hd h0
  grind

#print axioms transfer_three
#print axioms det_unit
#print axioms swap_improves
end NecklaceBinary13
