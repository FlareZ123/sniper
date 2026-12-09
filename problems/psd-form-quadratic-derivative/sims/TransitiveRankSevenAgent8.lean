import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Agent8TransitiveRankSeven

-- Polynomial numerators over denominator 1+x^2.
abbrev Poly := Int × Int × Int
def add (p q : Poly) : Poly :=
  (p.1+q.1,p.2.1+q.2.1,p.2.2+q.2.2)
def scale (a : Int) (p : Poly) : Poly :=
  (a*p.1,a*p.2.1,a*p.2.2)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def sq (p : Poly) : List Int :=
  [p.1^2, 2*p.1*p.2.1, p.2.1^2+2*p.1*p.2.2,
    2*p.2.1*p.2.2, p.2.2^2]
def one : Poly := (1,0,1)
def c : Poly := (1,0,-1)
def s : Poly := (0,2,0)
def zero : Poly := (0,0,0)
def absRows : List (Poly × List Poly) := [
  (zero,[zero,zero,one,c,c,s,s]),
  (s,[s,s,sub one s,add s c,sub c s,scale 2 s,zero]),
  (c,[c,c,sub one c,scale 2 c,zero,add c s,sub c s]),
  (one,[one,one,zero,add one c,sub one c,add one s,sub one s])]
def difference (r v : Poly) (zs : List Poly) : List Int :=
  let initial := sq (sub (add (scale 2 r) (scale 3 v)) one)
  zs.foldl (fun p z => List.zipWith (· - ·) p (sq (sub (add r v) z))) initial
def computed : List (List Int) :=
  absRows.flatMap fun (r,zs) => [one,c].map fun v => difference r v zs
def expected : List (List Int) := [
  [0,8,-8,8,-8],[0,8,-16,-8,8],[0,16,-24,0,-8],[0,16,-32,-16,8],
  [4,0,-8,0,-12],[4,0,-24,0,12],[4,0,8,0,4],[4,0,-8,0,-4]]
theorem angularIdentities : computed = expected := by decide

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n
def binom (n k : Nat) : Nat := fac n / (fac k * fac (n-k))
-- Integer 12^n n! times the Bernstein coefficient on x in [0,5/12].
def scaledBernstein (p : List Int) (k : Nat) : Int :=
  let n := p.length-1
  ((List.range (k+1)).map fun i =>
    p[i]! * Int.ofNat (5^i*12^(n-i)*binom k i*fac i*fac (n-i))).sum
def positive (p : List Int) : Bool :=
  let p := if p.head! == 0 then p.tail else p
  (List.range p.length).all fun k => decide (scaledBernstein p k > 0)

theorem angularBernsteinPositive :
    expected.all positive = true := by decide

theorem intervalBound : (5 : Int)^2 + 2*5*12 > 12^2 := by decide
theorem sqrtTwoBound : (7 : Int)^2 < 2*5^2 := by decide
theorem cosPi8Bound : (2*5+7 : Int)*11^2 > 4*5*10^2 := by decide
theorem dropBound : (84*5-4*7*5+12 : Int) < 12*25 := by decide
theorem radicalGrowth : (8 : Int)^2*5 > 12^2 := by decide

#print axioms angularIdentities
#print axioms angularBernsteinPositive
#print axioms intervalBound
#print axioms sqrtTwoBound
#print axioms cosPi8Bound
#print axioms dropBound
#print axioms radicalGrowth

end Agent8TransitiveRankSeven
