import Lean
namespace TraceMany109

def sumN (l : List Nat) : Nat := l.foldl (· + ·) 0
def T (m j : Nat) : Nat :=
  sumN ((List.range (m+1)).filterMap (fun k =>
    if 2 ≤ k ∧ j ≤ k then some ((k-1)*2^(k-1)) else none))
def D (d : Nat) : Nat := d*(d+1)/2-1
def C (m d : Nat) : Nat :=
  D d * (2^(d-1)+T m (d+1)) + T m (d+1) +
  sumN ((List.range (m+1)).filterMap (fun j =>
    if 2 ≤ j ∧ d+1 ≤ j then some (T m j) else none))
def Cmax (m : Nat) : Nat :=
  ((List.range (m+1)).filter (fun d => d=0 ∨ 2 ≤ d)).foldl
    (fun c d => max c (C m d)) 0
def threshold (m : Nat) : Nat := Cmax m / 2 + 2
theorem thresholds :
    (List.range 11).map (fun i => (Cmax (i+2),threshold (i+2))) =
    [(4,4),(36,20),(188,96),(776,390),(2784,1394),
     (9312,4658),(29696,14850),(89152,44578),
     (255360,127682),(704512,352258),(1885184,942594)] := by decide +kernel
theorem sufficient (C n : Nat) (h : C/2+2 ≤ n) : C < 2*n-2 := by omega
#print axioms thresholds
#print axioms sufficient
end TraceMany109
