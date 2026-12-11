import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PFRankStaircase53

def eta : Rat := 5/32
def v : Rat := 5/288
def al : Rat := 27/25
def b : Rat := 4/27

theorem endpoint_budgets :
    (1-(2/7 : Rat)^2)*(2/7)^2*(1-(2/7)^6)/(1-2/7)^4 > 1/4 ∧
    (1/4 : Rat)*(4+1/16)/((187/64)^2*(3/4)^2)<1/4 ∧
    (251/64 : Rat)>2 ∧
    (187/64 : Rat)^2*3>2*(251/64+1) := by decide +kernel

theorem geometry_budgets :
    (5/12 : Rat)*(1/3)^2/((1-1/3)*((1+1/3)/2)^2)=eta ∧
    eta/9=v ∧ (5/12 : Rat)*(1/3)^2/((1-1/3)*((1+1/3)/2))=5/48 ∧
    -2+4*eta=-(11/8 : Rat) ∧
    (2 : Rat)-4/27=50/27 ∧ (1/4 : Rat)/(1-1/4)^2/(5/8)<1 := by decide +kernel

theorem derivative_budgets :
    (2 : Rat)/al=50/27 ∧
    (8/5 : Rat)*(1+v)+2*v<2 ∧
    (8/5 : Rat)*(2/5+v*(2/3))+2*v*(2/3+1/2)<1 ∧
    (5/48 : Rat)*(al+(2/3)*(8/5)*al*(1+v)/(1-v))/(11/8)<7/40 ∧
    (5/48 : Rat)*((7/4)+(2/3)*2*(7/4+1/2))/(11/8)<3/8 := by decide +kernel

def W0 : Rat := 1/(1-eta)
def K1 : Rat := eta/(1-eta)^2
def K2 : Rat := 2*eta^2/(1-eta)^3

theorem weight_budgets :
    eta*(1/9 : Rat)/(1-1/9)=5/256 ∧
    eta*((2/3)*(1/9)/(1-1/9)^2+(7/4)*(1/9)/(1-1/9))=25/512 ∧
    al*(K1+(5/256)*W0)<27/100 ∧
    K2/3+(7/4)*K1+(2/5)*(K1+W0)+(25/512)*W0<21/20 ∧
    (18/5)*W0+(16/5)*K1<5 ∧
    1/(1-eta/3)^2<9/8 := by decide +kernel

theorem ratio_budgets :
    (3/2 : Rat)*(27/100+5*(7/40))<2 ∧
    (3/2 : Rat)*(21/20+5*(3/8)+(1/9)*(9/8))<5 ∧
    1-5*b>0 ∧ 1-2*b>0 := by decide +kernel

theorem staircase_budgets :
    (1+2/7 : Rat)*(2/7)^2=36/343 ∧
    (36/343 : Rat)/(5/2)<1/20 ∧
    (400/361 : Rat)*(1+(2/7)^2)/(1-2/7)^4<14/3 ∧
    (14/3 : Rat)*(32/63)^3<1 ∧
    (4/9 : Rat)*(1+1/2)<1 := by decide +kernel

#print axioms endpoint_budgets
#print axioms geometry_budgets
#print axioms derivative_budgets
#print axioms weight_budgets
#print axioms ratio_budgets
#print axioms staircase_budgets
end PFRankStaircase53
