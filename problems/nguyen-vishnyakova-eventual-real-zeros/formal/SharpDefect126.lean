import Std
namespace SharpDefect126
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The exact fourth-difference alternating-sum acceleration is an algebraic
-- consequence of S(Delta g)=g(0)-2*S(g), iterated four times.
theorem fourthDifference (s0 s1 s2 s3 s4 g0 g1 g2 g3 : Rat)
    (h0 : s1=g0-2*s0) (h1 : s2=g1-2*s1)
    (h2 : s3=g2-2*s2) (h3 : s4=g3-2*s3) :
    s0=g0/2-g1/4+g2/8-g3/16+s4/16 := by grind
#print axioms fourthDifference

-- The endpoint values of x(x-1)/2 in the accelerated kernel.
theorem kernelConstant : (5:Rat)/16*1-(1:Rat)/16*3=1/8 := by decide +kernel
#print axioms kernelConstant

def tri : Nat -> Nat
| 0 => 0
| n+1 => tri n+n

theorem twice_tri (n : Nat) : 2*tri n=n*(n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m => simp [tri] at *; grind
#print axioms twice_tri

-- Exact arbitrary-length triangular response of local coefficient exponents
-- to log-quotient increments. levels are prefix sums with a base offset.
def levels (s : Rat) : List Rat -> List Rat
| [] => []
| x::xs => (s+x)::levels (s+x) xs

theorem levels_length (s : Rat) (xs : List Rat) : (levels s xs).length=xs.length := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [levels,ih]

def weighted : List Rat -> Rat
| [] => 0
| x::xs => (xs.length+1 : Nat)*x + weighted xs

def triangularWeighted : List Rat -> Rat
| [] => 0
| x::xs => (tri (xs.length+2):Nat)*x + triangularWeighted xs

theorem shift_weighted (xs : List Rat) (a b : Rat) :
  weighted (levels a xs)=weighted (levels b xs)+(tri (xs.length+1):Nat)*(a-b) := by
  induction xs generalizing a b with
  | nil => simp [weighted,levels,tri,Rat.zero_add]
  | cons x xs ih =>
    simp only [levels,weighted,levels_length,List.length_cons]
    rw [ih (a+x) (b+x)]
    simp only [tri]
    grind
#print axioms shift_weighted

theorem exact_response (xs : List Rat) : weighted (levels 0 xs)=triangularWeighted xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [levels,weighted,triangularWeighted,levels_length,Rat.zero_add]
    rw [shift_weighted xs x 0,ih]
    simp only [tri]
    grind
#print axioms exact_response

-- A finite cut in the step perturbation has coefficient tri(j-d).
theorem weight_sum (n : Nat) : (List.range n).foldl (· + ·) 0 = tri n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [List.range_succ, List.foldl_append, ih, tri]
#print axioms weight_sum

-- Bucket width r^4 is much smaller than the radius-r^(-1) window.
theorem bucketLinearization (r : Rat) (_h0 : 0 < r) :
    r^4*(11/r)^2/2=121*r^2/2 := by grind
#print axioms bucketLinearization

-- The finite fourth-difference formula at the three endpoint samples.
theorem endpointFormula (g2 g3 : Rat) :
    g2/8-(g3-3*g2)/16=(5*g2-g3)/16 := by grind
#print axioms endpointFormula

end SharpDefect126
