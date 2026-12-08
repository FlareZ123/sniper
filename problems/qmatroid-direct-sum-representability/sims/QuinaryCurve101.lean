import Std
namespace QuinaryCurve101
set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- Elements a+5*b encode a+b*w in F5[w]/(w^2+w+1).
def add (x y : Nat) : Nat := (x%5+y%5)%5+5*((x/5+y/5)%5)
def neg (x : Nat) : Nat := ((5-x%5)%5)+5*((5-x/5)%5)
def sub (x y : Nat) : Nat := add x (neg y)
def mul (x y : Nat) : Nat :=
  let a:=x%5; let b:=x/5; let c:=y%5; let d:=y/5
  ((25+a*c-b*d)%5)+5*((25+a*d+b*c-b*d)%5)
def pow (x n : Nat) : Nat := (List.range n).foldl (fun z _ => mul z x) 1
abbrev Poly := List Nat
def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def pa (p q : Poly) : Poly := trim ((List.range (max p.length q.length)).map (fun i => add (p[i]?.getD 0) (q[i]?.getD 0)))
def scale (p : Poly) (k : Nat) : Poly := trim (p.map (mul k))
def pm (p q : Poly) : Poly := trim ((List.range (p.length+q.length)).map (fun i => ((List.range (i+1)).foldl (fun z j => add z (mul (p[j]?.getD 0) (q[i-j]?.getD 0))) 0)))
def pd (p : Poly) : Poly := trim ((List.range (p.length-1)).map (fun i => mul ((i+1)%5) (p[i+1]?.getD 0)))
def disc (p : Poly) : Nat := sub (mul (p[1]?.getD 0) (p[1]?.getD 0)) (mul 4 (mul (p[0]?.getD 0) (p[2]?.getD 0)))
def H : List Poly := [[3,7,5],[21,4,15],[24,12,1]]
def A : Poly := [5,15,1]
def B : Poly := [7,4,12]
def C : Poly := [3,21,24]
def D : Poly := pa (pm B B) (scale (pm A C) 1) -- -4=1 in F5
-- No root in F5, so w^2+w+1 is irreducible.
theorem baseField : (List.range 5).all (fun x => (x*x+x+1)%5 != 0) = true := by decide
#print axioms baseField
theorem hermitian : (List.range 3).all (fun i => (List.range 3).all (fun j => pow ((H[i]?.getD [])[j]?.getD 0) 5 == ((H[j]?.getD [])[i]?.getD 0))) = true := by decide
#print axioms hermitian
theorem discriminant : D = [8,22,22,0,19] := by decide
#print axioms discriminant
theorem bezout : pa (pm D [19,8,11]) (pm (pd D) [8,8,8,11]) = [1] := by decide
#print axioms bezout
theorem axes : [disc (H[0]?.getD []),disc (H[2]?.getD []),disc C,disc A] = [8,19,22,11] := by decide
#print axioms axes
theorem corners : [H[0]![0]!,H[0]![2]!,H[2]![0]!,H[2]![2]!] = [3,5,24,1] := by decide
#print axioms corners
def S : List Nat := [0,1,2,3,4,5,6,10,12,15,18,20,24,25]
def ev (p : Poly) (x : Nat) : Nat := if x==25 then p[2]?.getD 0 else p.foldr (fun c z => add c (mul x z)) 0
def value (x y : Nat) : Nat := ev (H.map (fun p => ev p y)) x
theorem squareCoverage : (List.range 25).all (fun x => S.contains (mul x x)) = true := by decide
#print axioms squareCoverage
theorem noPoints : S.all (fun x => S.all (fun y => value x y != 0)) = true := by decide
#print axioms noPoints
end QuinaryCurve101
