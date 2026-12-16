import Lean
namespace SepticTraceMore109
def dotConv (q : Nat) (a b : List Int) (j : Nat) : Int :=
  (List.range q).foldl (fun s i => s + a[i]! * b[(j+q-i)%q]!) 0
def conv (q : Nat) (a b : List Int) : List Int :=
  (List.range q).map (dotConv q a b)
def sum (a : List Int) : Int := a.foldl (· + ·) 0
def weightedTrace (q : Nat) (a : List Int) : Int :=
  if q = 49 then 49 * a[0]! - 7 * ((List.range 7).foldl (fun s i => s + a[7*i]!) 0)
  else (q : Int) * a[0]! - sum a
def powers (q : Nat) (a : List Int) : List Int :=
  let a2 := conv q a a
  let a3 := conv q a2 a
  let a4 := conv q a3 a
  let a5 := conv q a4 a
  let a6 := conv q a5 a
  [weightedTrace q a, weightedTrace q a2, weightedTrace q a3,
   weightedTrace q a4, weightedTrace q a5, weightedTrace q a6]
def periodVec (q g h : Nat) (c : List Int) : List Int :=
  (List.range q).map fun j =>
    (List.range 7).foldl (fun s i =>
      s+(List.range h).foldl (fun t k =>
        t+(if (g^(i+7*k))%q=j then c[i]! else 0)) 0) 0
def a43 : List Int := [0, -12, -5, -5, 2, 9, -12, -12, 9, 9, 2, 9, -5, 9, -5, 2, 2, 2, -5, 2, 9, -5, -5, 9, 2, -5, 2, 2, 2, -5, 9, -5, 9, 2, 9, 9, -12, -12, 9, 2, -5, -5, -12]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_a43 : powers 43 a43 = [0, 93912, 471366, 338162664, 3093994050, 1326219417978] := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_a43 : periodVec 43 3 6 [-12, -5, 9, 2, 9, 2, -5] = a43 := by decide +kernel
#print axioms trace_a43
#print axioms period_a43
def b43 : List Int := [0, -5, 16, -5, -5, 2, -5, -5, 2, 2, -5, 2, 16, 2, 16, -5, -5, -5, -5, -5, 2, -5, -5, 2, -5, -5, -5, -5, -5, 16, 2, 16, 2, -5, 2, 2, -5, -5, 2, -5, -5, 16, -5]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_b43 : powers 43 b43 = [0, 93912, 471366, 338162664, 3093994050, 1290523770186] := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_b43 : periodVec 43 3 6 [-5, -5, 2, -5, 2, -5, 16] = b43 := by decide +kernel
#print axioms trace_b43
#print axioms period_b43
theorem root43 : ((List.range 42).map fun k => 3^k%43).Nodup := by decide +kernel
#print axioms root43
def a49 : List Int := [0, 0, 2, 0, 0, 0, 1, 0, 0, 3, 1, 2, 2, 2, 0, 3, 1, 2, 0, 0, 2, 0, 0, 0, 3, 3, 0, 0, 0, 2, 0, 0, 2, 1, 3, 0, 2, 2, 2, 1, 3, 0, 0, 1, 0, 0, 0, 2, 0]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_a49 : powers 49 a49 = [0, 2604, -4032, 324156, -1316070, 49697256] := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_a49 : periodVec 49 3 6 [0, 0, 3, 0, 2, 2, 1] = a49 := by decide +kernel
#print axioms trace_a49
#print axioms period_a49
def b49 : List Int := [0, 0, 2, 0, 3, 0, 1, 0, 0, 0, 1, 2, 2, 2, 0, 0, 1, 2, 0, 0, 2, 0, 3, 3, 0, 0, 3, 3, 0, 2, 0, 0, 2, 1, 0, 0, 2, 2, 2, 1, 0, 0, 0, 1, 0, 3, 0, 2, 0]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_b49 : powers 49 b49 = [0, 2604, -4032, 324156, -1316070, 47485200] := by decide +kernel
set_option maxHeartbeats 0 in
theorem period_b49 : periodVec 49 3 6 [0, 0, 0, 3, 2, 2, 1] = b49 := by decide +kernel
#print axioms trace_b49
#print axioms period_b49
theorem root49 : ((List.range 42).map fun k => 3^k%49).Nodup := by decide +kernel
#print axioms root49
end SepticTraceMore109
