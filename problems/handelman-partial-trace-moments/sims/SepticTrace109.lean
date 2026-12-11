import Lean
namespace SepticTrace109
def dotConv (q : Nat) (a b : List Int) (j : Nat) : Int :=
  (List.range q).foldl (fun s i => s + a[i]! * b[(j+q-i)%q]!) 0
def conv (q : Nat) (a b : List Int) : List Int :=
  (List.range q).map (dotConv q a b)
def sum (a : List Int) : Int := a.foldl (· + ·) 0
def weightedTrace (q : Nat) (a : List Int) : Int :=
  (q : Int) * a[0]! - sum a
def powers (q : Nat) (a : List Int) : List Int :=
  let a2 := conv q a a
  let a3 := conv q a2 a
  let a4 := conv q a3 a
  let a5 := conv q a4 a
  let a6 := conv q a5 a
  [weightedTrace q a, weightedTrace q a2, weightedTrace q a3,
   weightedTrace q a4, weightedTrace q a5, weightedTrace q a6]
def a29 : List Int := [0, -5, 0, -3, 3, 0, 0, -3, 2, 2, 3, 3, -5, 3, 0, 0, 3, -5, 3, 3, 2, 2, -3, 0, 0, 3, -3, 0, -5]
def b29 : List Int := [0, -5, 0, 5, 1, 0, 0, 5, -2, -2, 1, 1, -5, 1, 0, 0, 1, -5, 1, 1, -2, -2, 5, 0, 0, 1, 5, 0, -5]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_a29 : powers 29 a29 = [0, 6496, 39324, 2462448, 28005300, 1037279308] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_b29 : powers 29 b29 = [0, 6496, 39324, 2462448, 28005300, 1118257516] := by decide +kernel
#print axioms trace_a29
#print axioms trace_b29
def a71 : List Int := [0, -4, 0, -2, -2, -4, 4, -1, 4, -1, 0, -1, -1, 4, -4, -2, -1, -4, 4, 4, -2, 0, 4, -1, 4, -4, -1, -1, 0, -2, 4, 4, 4, -1, 0, -1, -1, 0, -1, 4, 4, 4, -2, 0, -1, -1, -4, 4, -1, 4, 0, -2, 4, 4, -4, -1, -2, -4, 4, -1, -1, 0, -1, 4, -1, 4, -4, -2, -2, 0, -4]
def b71 : List Int := [0, -6, -2, 1, 1, -6, 2, 2, 2, 1, -2, 1, 1, 2, -6, 1, 1, -6, 2, 2, 1, -2, 2, 2, 2, -6, 1, 2, -2, 1, 2, 2, 2, 2, -2, 2, 2, -2, 2, 2, 2, 2, 1, -2, 2, 1, -6, 2, 2, 2, -2, 1, 2, 2, -6, 1, 1, -6, 2, 1, 1, -2, 1, 2, 2, 2, -6, 1, 1, -2, -6]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_a71 : powers 71 a71 = [0, 38340, 511200, 46103140, 1196758250, 70268674440] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_b71 : powers 71 b71 = [0, 38340, 511200, 46103140, 1196758250, 70518523440] := by decide +kernel
#print axioms trace_a71
#print axioms trace_b71

def periodVec (q g h : Nat) (c : List Int) : List Int :=
  (List.range q).map fun j =>
    (List.range 7).foldl (fun s i =>
      s+(List.range h).foldl (fun t k =>
        t+(if (g^(i+7*k))%q=j then c[i]! else 0)) 0) 0
set_option maxHeartbeats 0 in
theorem period_a29 : periodVec 29 2 4 [-5,0,3,2,3,-3,0]=a29 := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_b29 : periodVec 29 2 4 [-5,0,1,-2,1,5,0]=b29 := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_a71 : periodVec 71 7 10 [-4,-1,4,-1,4,-2,0]=a71 := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_b71 : periodVec 71 7 10 [-6,2,2,1,2,1,-2]=b71 := by decide +kernel
theorem root29 : ((List.range 28).map fun k => 2^k%29).Nodup := by decide +kernel
theorem root71 : ((List.range 70).map fun k => 7^k%71).Nodup := by decide +kernel
#print axioms period_a29
#print axioms period_b29
#print axioms period_a71
#print axioms period_b71
#print axioms root29
#print axioms root71
end SepticTrace109
