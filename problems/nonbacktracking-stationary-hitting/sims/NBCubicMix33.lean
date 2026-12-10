import NBCubicMargin33
open NBCubicMargin33
namespace NBCubicMix33
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def bilinear {n : Nat} (adj : Fin n → Fin n → Bool) (phi psi : Potential n)
    (r z : Fin n) : Rat :=
  (List.ofFn (fun v : Fin n => (List.ofFn (fun w : Fin n =>
    if adj v w then (phi v r w*psi v z w+phi v z w*psi v r w)/2 else 0)).sum)).sum

def matrix {n : Nat} (a : List (List Rat)) (r z : Fin n) : Rat :=
  ((a[r.val]?.getD [])[z.val]?.getD 0)

def QD : Fin 4 → Fin 4 → Rat := matrix [
  [113/84,43/84,23/28,23/28],
  [43/84,113/84,23/28,23/28],
  [23/28,23/28,39/28,27/28],
  [23/28,23/28,27/28,39/28]]

def QC : Fin 5 → Fin 5 → Rat := matrix [
  [395/252,221/252,221/252,85/84,85/84],
  [221/252,407/252,299/252,97/84,97/84],
  [221/252,299/252,407/252,97/84,97/84],
  [85/84,97/84,97/84,677/420,151/140],
  [85/84,97/84,97/84,151/140,677/420]]

theorem diamond_Q : ∀ r z, QD r z=bilinear diamondAdj diamondBase diamondModified r z := by decide +kernel
theorem cap_Q : ∀ r z, QC r z=bilinear capAdj capBase capModified r z := by decide +kernel

def dAlpha (t a b : Rat) (r : Fin 4) : Rat :=
  if r.val=0 then t+a else if r.val=1 then t+b else t

def cAlpha (t : Rat) (r : Fin 5) : Rat := if r.val=0 then 1-4*t else t

def quad {n : Nat} (Q : Fin n → Fin n → Rat) (a : Fin n → Rat) : Rat :=
  (List.ofFn (fun r : Fin n => (List.ofFn (fun z : Fin n => a r*Q r z*a z)).sum)).sum

theorem cap_polynomial (t : Rat) : quad QC (cAlpha t)=395/252-314/63*t+950/63*t*t := by
  change ((1-4*t)*(395/252:Rat)*(1-4*t) + ((1-4*t)*(221/252:Rat)*(t) + ((1-4*t)*(221/252:Rat)*(t) + ((1-4*t)*(85/84:Rat)*(t) + ((1-4*t)*(85/84:Rat)*(t) + (0)))))) + (((t)*(221/252:Rat)*(1-4*t) + ((t)*(407/252:Rat)*(t) + ((t)*(299/252:Rat)*(t) + ((t)*(97/84:Rat)*(t) + ((t)*(97/84:Rat)*(t) + (0)))))) + (((t)*(221/252:Rat)*(1-4*t) + ((t)*(299/252:Rat)*(t) + ((t)*(407/252:Rat)*(t) + ((t)*(97/84:Rat)*(t) + ((t)*(97/84:Rat)*(t) + (0)))))) + (((t)*(85/84:Rat)*(1-4*t) + ((t)*(97/84:Rat)*(t) + ((t)*(97/84:Rat)*(t) + ((t)*(677/420:Rat)*(t) + ((t)*(151/140:Rat)*(t) + (0)))))) + (((t)*(85/84:Rat)*(1-4*t) + ((t)*(97/84:Rat)*(t) + ((t)*(97/84:Rat)*(t) + ((t)*(151/140:Rat)*(t) + ((t)*(677/420:Rat)*(t) + (0)))))) + (0))))) = _
  grind

theorem diamond_polynomial (t a b : Rat) (h : a+b=1-4*t) :
    quad QD (dAlpha t a b)=113/84-79/21*t+179/21*t*t-5/3*a*b := by
  -- Expand by the literal 4-by-4 symmetric matrix. The two ports are 0,1.
  change ((t+a)*(113/84:Rat)*(t+a) + ((t+a)*(43/84:Rat)*(t+b) + ((t+a)*(23/28:Rat)*(t) + ((t+a)*(23/28:Rat)*(t) + (0))))) + (((t+b)*(43/84:Rat)*(t+a) + ((t+b)*(113/84:Rat)*(t+b) + ((t+b)*(23/28:Rat)*(t) + ((t+b)*(23/28:Rat)*(t) + (0))))) + (((t)*(23/28:Rat)*(t+a) + ((t)*(23/28:Rat)*(t+b) + ((t)*(39/28:Rat)*(t) + ((t)*(27/28:Rat)*(t) + (0))))) + (((t)*(23/28:Rat)*(t+a) + ((t)*(23/28:Rat)*(t+b) + ((t)*(27/28:Rat)*(t) + ((t)*(39/28:Rat)*(t) + (0))))) + (0)))) = _
  grind
def edgeW (n a : Rat) : Rat := a*(n-a)
def splitW (n a : Rat) : Rat := 6*edgeW n a+5*a*(n-4-a)

theorem relocation (n a b : Rat) (h1 : 2*a≤n) (h2 : b+6≤a) :
    (n-a-b)*(8-11/3*(a-b))<0 := by
  have hp : 0<n-a-b := by grind
  have hn : 0< -(8-11/3*(a-b)) := by grind
  have hh := Rat.mul_pos hp hn
  grind

theorem split_cost (n : Rat) : splitW n 9-splitW n 5=44*n-696 := by
  unfold splitW edgeW
  grind

theorem split_cases (n : Rat) (h : 24≤n) :
    6*32<44*n-696 ∧ 6*(4*n-72)<44*n-696 ∧
    6*(4*n-120)<44*n-696 := by grind

theorem split_large (n : Rat) (h : 36≤n) : 6*(2*n+16)<44*n-696 := by grind
#print axioms relocation
#print axioms split_cost
#print axioms split_cases
#print axioms split_large
#print axioms diamond_Q
#print axioms cap_Q
#print axioms cap_polynomial
#print axioms diamond_polynomial
end NBCubicMix33
