import Std
namespace FiniteOdd6

def F (m : Nat) : Nat := 1 + (m+1)*(m+1)/4
def T (s : Nat) : Nat := s*(s+1)/2
def Q (c b : Nat) : Nat :=
  let t := c/b
  let r := c%b
  1+(b-r)*(F t-1)+r*(F (t+1)-1)
def rootAux (n lo hi : Nat) : Nat → Nat
  | 0 => lo
  | f+1 =>
    let mid := (lo+hi+1)/2
    if mid*mid≤n then rootAux n mid hi f else rootAux n lo (mid-1) f

def root (n : Nat) : Nat := rootAux n 0 67 7

def rootOk (lo hi : Nat) := (List.range' lo (hi+1-lo)).all fun n =>
  let r := root n
  r*r≤n && n<(r+1)*(r+1)


set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem root_exact_0_1499 : rootOk 0 1499 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem root_exact_1500_2999 : rootOk 1500 2999 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem root_exact_3000_4500 : rootOk 3000 4500 = true := by decide

def prime (n : Nat) : Bool := n≥2 && (List.range' 2 (root n-1)).all (fun d => n%d != 0)
def divs (n : Nat) : List Nat :=
  (1::n::((List.range' 2 (root n-1)).filter (fun d => n%d==0)).flatMap (fun d => [d,n/d])).eraseDups

def pf (n : Nat) := (divs n).filter prime
def proper (n : Nat) := (divs n).filter (fun d => d>1 && d<n)
def smallOrders (lo hi : Nat) := (List.range' lo (hi+1-lo)).filter fun M =>
  57≤M && M%2==1 && !prime M && (M%3 != 0 || (pf M).all (·==3))
def ms (M : Nat) := (List.range' 1 (root (4*M-5))).filter fun m => 2*F m>M+1

def cap (M h m : Nat) : Nat := root (4*min (h-1) ((F m-1)/(M/h))-1)-1
def pay (M h m a z : Nat) : Bool := z≥M/h || (M/h)*F a+(h-F a)*z≥F m

def Lcap (h a : Nat) : Nat :=
  if h==5 && a==2 then 2 else
  (pf h).foldl (fun b p => min b (if p==3 then h/3+1 else (h/p)*root (4*p-5))) h

def sc (signed : Bool) (b : Nat) := if signed then (b+1)/2 else b

def credit (h m c a threshold : Nat) (signed : Bool) : Nat :=
  (pf h).foldl (fun z p =>
    if p != 3 && m<threshold*(p-1) then z else
    let e := min c (if p==3 && h==3 && a>0 then 0 else p-2)
    let b := h/p
    let v := max z (Q (c-e) (sc signed b)+e)
    if signed then v else max v (Q c (b+e)))
    (Q c (sc signed (Lcap h a)))

def primeCapOk (M m h a l : Nat) : Bool :=
  let aj := if h==l then a else 0
  let b0 := root (4*l-5)+1
  (List.range' b0 (min l (m-aj)+1-b0)).all fun L =>
    match (List.range' 1 (L/2)).find? (fun t => t*(L-t)+F aj≥l) with
    | none => false
    | some t => pay M h m a (Q (m-a-2*t) (min ((h/l)*L) (if h%3==0 then h/3+1 else h)))

def structuralAt (M m h a : Nat) : Bool :=
  (h%3 != 0 ||
    ((a==0 || m-a<2 || pay M h m a (max 1 (Q (m-a) h-2))) &&
     ((h==3 && a>0) || m-a<3 || pay M h m a (Q (m-a-2) h)) &&
     ((h==3 && a>0) || m-a<4 || pay M h m a (Q (m-a-4) (2*h/3))))) &&
  ((pf h).filter (·≥5)).all (primeCapOk M m h a) &&
  (h%5 != 0 || a<2 || (h==5 && a != 2) || (M/5)*F 2≥F m ||
    pay M h m a (Q (m-a-2) (min (3*h/5) (if h%3==0 then h/3+1 else h)))) &&
  pay M h m a (credit h m (m-a-m/5) a 10000 false) &&
  pay M h m a (credit h m (m-a-m/4) a 10 false)

def structuralOrder (M : Nat) := (ms M).all fun m =>
  (proper M).all fun h => (List.range (cap M h m+1)).all (structuralAt M m h)

def structuralBatch (lo hi : Nat) := (smallOrders lo hi).all structuralOrder

-- Structural recheck for M=57..199; full M<=1125 domain in the exact Python checker.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem structural_57_199 : structuralBatch 57 199 = true := by decide

def cost (M s y lo : Nat) : Nat :=
  let b := min y (M-y)
  let alpha := y-lo
  let (rem,v) := (List.range' 1 (M/(2*s)+2)).foldl (fun (rem,v) j =>
    let n := min rem (if j==1 then 2*s else 2*s+2)
    (rem-n,v+n*min (j*alpha) b)) (M-1,0)
  if rem==0 then v else M*M

def weakOrder (M : Nat) : Bool :=
  let k := root M
  ([0,1] : List Nat).all fun off =>
    let s := k+off
    let lo := T (s-1)+1-off
    let hi := min (T s-1-off) (M-1)
    (List.range' lo (hi+1-lo)).all fun y =>
      (M==65 && s==9 && y==43) || (M==81 && s==10 && y==53) || cost M s y lo<y*(M-y)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_57_399 : (smallOrders 57 399).all weakOrder = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_400_799 : (smallOrders 400 799).all weakOrder = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_800_1125 : (smallOrders 800 1125).all weakOrder = true := by decide

theorem weak_81_unused : (ms 81).all (·≤17) = true := by decide
-- At M=65 two extra points in 2A move two points from distance ≥3 to ≤2.
theorem weak_65_forces_small_doubling : cost 65 9 43 36 = 958 ∧ 958-2*(3*7-2*7)<43*(65-43) := by decide

def insertInterval (x : Nat × Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => [x]
  | y::ys => if x.1≤y.1 then x::y::ys else y::insertInterval x ys

def sortIntervals : List (Nat × Nat) → List (Nat × Nat)
  | [] => []
  | x::xs => insertInterval x (sortIntervals xs)

def intervalCount (I : List (Nat × Nat)) : Nat :=
  ((sortIntervals I).foldl (fun (e,v) (a,b) =>
    (max e (b+1),v+(b+1-max e a))) (0,0)).2

def runI (M a : Nat) : Bool :=
  let s := root M-1
  let b := a+s-1
  intervalCount [(0,s-1),(M-s+1,M-1),(a,b),(M-b,M-a),(2*a,2*b),(M-2*b,M-2*a)] > 4*s+3

def endpointI (M : Nat) :=
  let s := root M-1
  (List.range' 2 ((M-1)/2-s-1)).all (runI M)
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem endpoint_I_65_145_325 : ([65,145,325] : List Nat).all endpointI = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem endpoint_I_485_785 : ([485,785] : List Nat).all endpointI = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem endpoint_I_901_1025 : ([901,1025] : List Nat).all endpointI = true := by decide

-- Exact lists of all remaining punctured orders in the nonmixed range.
def eps (i : Nat) := (List.range' 7 27).filter fun k =>
  let M := if i==1 then k*k+1 else if i==2 then k*k+k+1 else k*(k+2)
  let m := if i==1 then 2*k-1 else if i==2 then 2*k else 2*k+1
  (smallOrders M M).contains M && M≤1125 && (ms M).contains m

theorem endpoint_list : eps 1 = [8,12,18,22,28,30,32] ∧
  eps 2 = [9,11,18,23,26,29,30,32] ∧ eps 3 = [11,17,23,29] := by decide

#print axioms root_exact_0_1499
#print axioms root_exact_1500_2999
#print axioms root_exact_3000_4500
#print axioms structural_57_199
#print axioms weak_57_399
#print axioms weak_400_799
#print axioms weak_800_1125
#print axioms weak_81_unused
#print axioms weak_65_forces_small_doubling
#print axioms endpoint_I_65_145_325
#print axioms endpoint_I_485_785
#print axioms endpoint_I_901_1025
#print axioms endpoint_list
end FiniteOdd6
