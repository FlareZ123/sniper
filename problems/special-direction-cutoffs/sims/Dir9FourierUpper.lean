import Lean
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace Dir9FourierUpper

def fac (n : Nat) : Nat := (List.range n).foldl (fun a j => a*(j+1)) 1

def denT (p : Nat) : Nat := (100000*p)^24 * fac 24

-- Numerator of truncated cos series with denominator (100000*p)^24 * 24!.
-- At pi upper bound use m=11 (lower cosine), at pi lower bound use m=12.
def cosNum (p k r piNumer m : Nat) : Int :=
  let q := (k*r)%p
  let q := min q (p-q)
  let num := 2*piNumer*q
  let den := 100000*p
  (List.range (m+1)).foldl (fun a j =>
    let b : Nat := num^(2*j) * den^(24-2*j) * (fac 24 / fac (2*j))
    if j%2 == 0 then a+(b:Int) else a-(b:Int)) 0

def gapNum (p r : Nat) : Int :=
  let den : Int := denT p
  let p2 : Int := p*p
  1000000*(r*r:Int)*den - 61250*p2*den + p2*(
    63000*cosNum p 1 r 314160 11 - 1920*cosNum p 3 r 314159 12 +
    255*cosNum p 5 r 314160 11)

def check (p : Nat) : Bool :=
  (List.range ((p+1)/2)).all (fun r => decide (gapNum p r > 10*(p*p:Int)*(denT p:Int)))

theorem bound137 : check 137 = true := by decide
theorem bound139 : check 139 = true := by decide
-- sqrt(137)>117/10 and A-(B+C+D)*20/39=1447/52000>1/36.
theorem sqrt_bound : 117^2 < 137*100 := by decide
theorem rational_bound : 1447*36 > (52000 : Nat) := by decide
#print axioms bound137
#print axioms bound139
#print axioms sqrt_bound
#print axioms rational_bound
end Dir9FourierUpper
