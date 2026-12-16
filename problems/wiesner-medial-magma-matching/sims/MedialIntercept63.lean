import Std

namespace MedialIntercept63
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def mul (a b : List Int) : List Int :=
  (List.range (a.length+b.length-1)).map fun j =>
    ((List.range a.length).map fun i => if i<=j then a[i]! * b[j-i]?.getD 0 else 0).sum

def poly : List Int :=
  let a : List Int := [203,0,-64,64]
  let b : List Int := mul [139,64] [1,0,-2,0,1]
  let c := mul (mul a a) a
  (List.range 10).map fun j => 5000^3*c[j]! - 2048*15227^3*(b[j]?.getD 0)

def coeff : List Int := [40628079111028224,-462756970769022976,1021084591777943552,1914529941538045952,-693242295888971776,-1086372970769022976,279040000000000000,98304000000000000,-98304000000000000,32768000000000000]

def binom (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i)) 1 / (List.range k).foldl (fun a i => a*(i+1)) 1

def shifted (i n j : Nat) : Int :=
  ((List.range 10).map fun r => if j<=r then
    coeff[r]!*(binom r j:Int)*(i:Int)^(r-j)*(n:Int)^(9-r) else 0).sum

def bernstein (i n k : Nat) : Int :=
  ((List.range (k+1)).map fun j => shifted i n j*(binom k j:Int)*(362880/(binom 9 j:Int))).sum

def intervals : List (Nat × Nat) := [(0,8),(4,32),(20,128),(21,128),(11,64),(3,16),(1,4),(1,2)]

theorem polynomial_expansion : poly=coeff := by decide +kernel
theorem binomial_divisibility : (List.range 10).all (fun j => decide (362880 % binom 9 j=0))=true := by decide +kernel
theorem positive_bernstein : intervals.all (fun (i,n) => (List.range 10).all (fun k => decide (bernstein i n k>0)))=true := by decide +kernel
theorem exact_cover :
  intervals.all (fun (_,n) => decide (0<n ∧ 128%n=0))=true ∧
  (intervals.map fun (i,n) => (i*(128/n),(i+1)*(128/n))) =
  [(0,16),(16,20),(20,21),(21,22),(22,24),(24,32),(32,64),(64,128)] := by decide +kernel
#print axioms polynomial_expansion
#print axioms binomial_divisibility
#print axioms positive_bernstein
#print axioms exact_cover
end MedialIntercept63
