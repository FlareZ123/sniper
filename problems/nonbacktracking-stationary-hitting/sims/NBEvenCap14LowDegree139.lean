import Std
namespace NBEvenCap14LowDegree139
def lam : Rat := 13/12
def A (k : Rat) : Rat :=
  let a := 15-k
  a*(a-1)/(14*k*15*(1+14*lam)) +
    a/((a+1)*(1+(k-1)*lam)) +
    k*(k-2)/(14*(a+1)*16*(1+15*lam))
def c : Rat := (2/3-1/14+A 12)/16
def M (r : Nat) : Rat :=
  if r=0 then 0 else max (A (2*(r:Rat))-15*c) ((r:Rat)*(A 2-15*c))
def h (b : Nat) : Rat := 1/14+c-M (7-b/2)
def rootMax : Rat := 258787261591/239352388800
def w0 : Rat := 2/13
def A0 : Rat := 35/26
def a : Rat := 1/6
def alpha : Rat := 5/12
def sigma : Rat := 228/637
def gamma : Rat := 9/26
def C (b : Nat) : Rat := (A0-3/2)*(b:Rat)/2+(3-A0)
def beta (b : Nat) : Rat := 1/2-2/(b:Rat)
def s (b : Nat) : Rat := 3*h b-C b
def u : Rat := 38448117/629365100
def eta : Rat := 69622849/1309485450
def K0 : Rat := -1648875614283/1037193684800
def K1 : Rat := -17754893922743/21781067380800
def degrees : List Nat := [4,6,8,10,12]
def roots : List Nat := [1,2,3,4,5,6]
def splitPairs : List (Nat × Nat) := (List.range 7).flatMap (fun i => (List.range (7-i)).map (fun j => (i,j)))
def choose2 (t : Nat) : Rat := (t:Rat)*((t:Rat)-1)/2
theorem candidate : c = 19206689/464761920 ∧ 14*c=19206689/33197280 := by decide +kernel
theorem potential : M 0=0 ∧ M 1<=c ∧ h 2=2/3 ∧ splitPairs.all (fun p => decide (M p.1+M p.2<=M (p.1+p.2)))=true := by decide +kernel
theorem root_budget : h 6-M 3=rootMax ∧ roots.all (fun r => decide (h (2*r)-M r<=rootMax))=true := by decide +kernel
theorem class_constants : A0=3/2-w0 ∧ gamma=A0-1 ∧ alpha=(1-a)/2 ∧ sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)) ∧ 0<sigma ∧ sigma<=alpha+a := by decide +kernel
theorem reserve_constants : s 12=u ∧ eta=(s 4+beta 4-u-beta 12)/4 ∧ 0<eta ∧ eta<=gamma ∧ 0<u ∧ K0=3-A0-3*rootMax ∧ K1=K0+alpha+sigma := by decide +kernel
theorem coupled_reserves : degrees.all (fun b => decide
  (u+eta*(6-(b:Rat)/2)<=s b ∧ u+beta 12+eta*(6-(b:Rat)/2)<=s b+beta b ∧ s 4+2*gamma<=s b+gamma*(b:Rat)/2))=true := by decide +kernel
theorem one_low_reserve : ([4,6,8,10] : List Nat).all (fun b => decide
  (4*eta<=s b-u ∧ 4*eta<=s b+beta b-u-beta 12))=true := by decide +kernel
theorem cycle_endpoint : -13/57 < M 1 := by decide +kernel
theorem small_core : ([2,3,4] : List Nat).all (fun t => decide (0<(t:Rat)*(s 4+2*gamma)-gamma*choose2 t+K0))=true := by decide +kernel
theorem middle_core : ([5,6,7,8,9,10,11,12] : List Nat).all (fun t => decide (0<(t:Rat)*u+2*beta 12+eta*(t:Rat)*(13-(t:Rat))/2+K0))=true := by decide +kernel
theorem near_dense_core : 0<13*u+2*beta 12+gamma+K0 ∧ 0<13*u+2*beta 12+4*eta+K0 ∧ 0<13*u+12*beta 12+K0 := by decide +kernel
theorem large_core : 0<16*u+2*beta 12+K0 := by decide +kernel
theorem split_cores : 0<2*u+sigma-alpha ∧ 0<2*(5*u+2*beta 12-alpha)+K1 ∧ ([2,3,4] : List Nat).all (fun t => decide (0<2*((t:Rat)*(s 4+2*gamma)-gamma*(1+choose2 t)-alpha)+K1))=true := by decide +kernel
#print axioms candidate
#print axioms potential
#print axioms root_budget
#print axioms class_constants
#print axioms reserve_constants
#print axioms coupled_reserves
#print axioms one_low_reserve
#print axioms cycle_endpoint
#print axioms small_core
#print axioms middle_core
#print axioms near_dense_core
#print axioms large_core
#print axioms split_cores
end NBEvenCap14LowDegree139
