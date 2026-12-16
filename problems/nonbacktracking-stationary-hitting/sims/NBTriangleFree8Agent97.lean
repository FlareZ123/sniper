import Std

namespace NBTriangleFree8Agent97

-- Exact scalar subclaims of the graph proof. The electrical, tree-packing,
-- and finite-profile arguments are not represented by these declarations.
def tau : Rat := 15/64
def eps : Rat := 21/320
def a : Rat := 97/960
def k4 : Rat := 97/4096
def r6 : Rat := 4/19
def k6 : Rat := 15/19
def r8 : Rat := 3/10
def k8 : Rat := 13/20
def c : Rat := 1156379/17539800
def m1 : Rat := -4172173/26309700
def rmax : Rat := 21711973/26309700
def h (b : Nat) : Rat := 1/8+c-(4-(b : Rat)/2)*m1
def leaf (b : Nat) : Rat := if b = 4 then 1 else if b = 6 then (693/785)^5 else 0
def g (b : Nat) : Rat := 3*h b-(1+tau+1/4-tau*(b : Rat)/2+a/16+k4*(8-(b : Rat))+(r6+k6*(8-(b : Rat))+leaf b)/12)
def f (n : Nat) : Rat := (8*n : Nat)-2*(n*n/4 : Nat)

theorem edgeFloors : 4/(18-(14 : Rat)^2/210)=tau ∧
    4/(16-(12 : Rat)^2/166)=83/314 ∧ tau+eps=3/10 ∧ a=1/6-eps := by decide +kernel

theorem potentials : h 2=2/3 ∧ h 2-m1=rmax ∧ h 4-2*m1=rmax ∧ h 6-3*m1=rmax := by decide +kernel

theorem positiveSlopes : 0<g 4 ∧ 0<g 6 ∧ 0<g 8 ∧
    g 8≤g 4 ∧ g 8≤g 6 ∧ 483*g 8+1+tau+1/4≥3*rmax := by decide +kernel

theorem chainConstants : (2-17*r6)+2*(1-r6)=0 ∧
    (3-17*r8)+3*(1-r8)=0 ∧
    1-15*r6+(1-r6)≤0 ∧ 1-14*r8+2*(1-r8)≤0 ∧
    -5*(1-r6)-1=-(94/19 : Rat) ∧ -8*(1-r8)-1=-(33/5 : Rat) := by decide +kernel

-- Check the finite node and leaf inequalities using bounded lists.
def node4Check (n : Nat) : Bool := decide (a-eps*(f n-4)/2≤a*(n : Rat)/16 ∧
    a≤a*(n : Rat)/16+k4*(f n-4))
def leaf6Check (n : Nat) : Bool := decide (r6*(16-(n : Rat))≤k6*(f n-6))
def leaf8Check (n : Nat) : Bool := decide (r8*(15-(n : Rat))≤k8*(f n-8))
theorem nodeChecks : (List.range' 1 15).all node4Check = true ∧
    (List.range' 2 14).all leaf6Check = true ∧ (List.range' 2 13).all leaf8Check = true := by decide +kernel

#print axioms edgeFloors
#print axioms potentials
#print axioms positiveSlopes
#print axioms chainConstants
#print axioms nodeChecks
end NBTriangleFree8Agent97
