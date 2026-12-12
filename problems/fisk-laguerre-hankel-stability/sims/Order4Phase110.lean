import Std
namespace Order4Phase110
set_option maxHeartbeats 0
set_option maxRecDepth 200000
abbrev G := Int × Int
abbrev P := List G
def gadd (a b : G) : G := (a.1+b.1,a.2+b.2)
def gmul (a b : G) : G := (a.1*b.1-a.2*b.2,a.1*b.2+a.2*b.1)
def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p,b::q => gadd a b :: add p q
def mul : P → P → P
  | [], _ => []
  | a::p,q => add (q.map (gmul a)) ((0,0)::mul p q)
def power (p : P) : Nat → P
  | 0 => [(1,0)]
  | n+1 => mul p (power p n)
def refPhase : P := mul [(0,-20),(0,0),(8,0),(0,0),(0,20)]
  (mul (power [(1,0),(0,1)] 4) (power [(1,-1),(0,0),(-1,-1)] 6))
def phaseCoeff (sign : Int) (i : Nat) : Int :=
  let c := refPhase[i]?.getD (0,0)
  5*c.1+sign*6*c.2
def fact (n : Nat) : Nat := (List.range n).foldl (fun s i => s*(i+1)) 1
def binom (n k : Nat) : Nat := if k>n then 0 else fact n/(fact k*fact (n-k))
-- Degree 20, reparameterized to p=(a+t)/2 with a=0,1.
-- This is coefficient j of 2^20 C((a+t)/2).
def transformed (sign : Int) (a j : Nat) : Int :=
  (List.range (21-j)).foldl (fun s k =>
    let i := k+j
    s+phaseCoeff sign i * Int.ofNat (binom i j*a^k*2^(20-i))) 0
-- Multiply the Bernstein coefficient by 20!; positive integer iff the original is positive.
def bernstein (sign : Int) (a k : Nat) : Int :=
  (List.range (k+1)).foldl (fun s j =>
    s+transformed sign a j * Int.ofNat (binom k j * fact j * fact (20-j))) 0

theorem sector : (List.range 21).all (fun k =>
  decide (bernstein 1 0 k > 0) && decide (bernstein 1 1 k > 0) &&
  decide (bernstein (-1) 0 k > 0) && decide (bernstein (-1) 1 k > 0)) = true := by decide
#print axioms sector
end Order4Phase110
