import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

namespace OptimizedWeightedFiber23

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def aBound (n i : Nat) : Nat :=
  min i (min ((n-1)/2) (min ((2*n-1-2*i)/3) ((3*n-1)/4-i)))

def tBound (n i : Nat) : Nat := min (aBound n i) ((4*n-2)/6-i)

def balanced (i L : Nat) : Nat :=
  fact i / (fact (i/L) ^ (L-i%L) * fact (i/L+1) ^ (i%L))

-- N/D = (12/5)^12 * (12/7) * 6^2 = B^6.
def N : Nat := 12^13 * 36
def D : Nat := 7 * 5^12

theorem pair27_28 : (fact 27 * fact 28)^6 * D^55 * 12^12 ≥ N^55 * 5^12 := by decide

theorem single28 : (fact 28)^6 * D^28 * 12^6 ≥ N^28 * 5^6 := by decide

theorem base_lt29 : 29^6 * D ≥ N := by decide
theorem growth6 : 208 * 25 ≥ 144 * 6 * 6 := by decide

def cell (n L den pc po i : Nat) : Bool :=
  let a := aBound n i
  let t := tBound n i
  let k := n-L
  decide (den^(k+a)*balanced i L ≤
    fact ((n+1)/2)*pc^(k-i)*po^i*(den-max pc po)^(a-t)*(den-pc-po)^t)

def check (n L den pc po : Nat) : Bool :=
  (List.range (min (n/2) (n-L)+1)).all (cell n L den pc po)

theorem five275 : (List.range 4).all (fun n => check (275+n) 5 120 50 47) = true := by decide

theorem six330 : (List.range 10).all (fun n => check (330+n) 6 12 5 5) = true := by decide
theorem six340 : (List.range 10).all (fun n => check (340+n) 6 12 5 5) = true := by decide
theorem six350 : (List.range 10).all (fun n => check (350+n) 6 12 5 5) = true := by decide
theorem six360 : (List.range 10).all (fun n => check (360+n) 6 12 5 5) = true := by decide
theorem six370 : (List.range 10).all (fun n => check (370+n) 6 12 5 5) = true := by decide
theorem six380 : (List.range 10).all (fun n => check (380+n) 6 12 5 5) = true := by decide
theorem six390 : (List.range 10).all (fun n => check (390+n) 6 12 5 5) = true := by decide
theorem six400 : (List.range 10).all (fun n => check (400+n) 6 12 5 5) = true := by decide
theorem six410 : (List.range 6).all (fun n => check (410+n) 6 12 5 5) = true := by decide

#print axioms pair27_28
#print axioms single28
#print axioms base_lt29
#print axioms growth6
#print axioms five275
#print axioms six330
#print axioms six340
#print axioms six350
#print axioms six360
#print axioms six370
#print axioms six380
#print axioms six390
#print axioms six400
#print axioms six410

end OptimizedWeightedFiber23
