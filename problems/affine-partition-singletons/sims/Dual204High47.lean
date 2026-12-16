import Std
import Std.Tactic

namespace Dual204High47

def choose2 (n : Nat) : Nat := n*(n-1)/2
def dot (a b : List Int) : Int := (List.zipWith (·*·) a b).sum
def sumw (a b : List Nat) : Nat := (List.zipWith (·*·) a b).sum
def pairs (x : List Nat) : List Nat :=
  ((List.range x.length).flatMap fun i =>
    ((List.range x.length).filter (· >= i)).map fun j =>
      if i == j then choose2 (x[i]!) else x[i]! * x[j]!)
def col (x : List Nat) : List Int := (1 :: x ++ pairs x).map Int.ofNat
def rhs (x : List Nat) : List Int := (307 :: x.map (18*·) ++ pairs x).map Int.ofNat

def tails : List Nat → List (List Nat)
  | [] => [[]]
  | c::cs => (List.range (min c 18+1)).flatMap fun a => (tails cs).map (a::·)
def patterns (w c : List Nat) : List (List Nat) :=
  ((tails c.tail).filter fun a => a.sum <= 18 && sumw w.tail a % 17 == 12).map
    fun a => (18-a.sum)::a

def cert (w c : List Nat) (y : List Int) : Bool :=
  (dot y (rhs c) < 0) && (patterns w c).all fun a => dot y (col a) >= 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert1 : cert [0,1,2,9,11] [235,24,1,2,45]
    [26,20,20,20,20,20,-2,4,20,0,-13,-3,-20,-20,20,-20,-20,20,20,9,20] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert2 : cert [0,1,7,11] [234,26,1,46]
    [45,20,20,20,20,-3,11,20,-15,-17,-20,20,-20,20,20] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert3 : cert [0,1,8,10,11] [234,26,1,1,45]
    [90,50,50,50,50,50,-6,12,50,-46,-32,-26,-50,37,50,-50,50,50,-50,-35,50] = true := by decide

theorem zero_at_highest (e V X : Nat) (he : e = 18) (hV : e*(e-1)-12 <= V)
    (hX : X = 18*e + 12 - 307) (h : V <= 10*X) : False := by subst e; omega

#print axioms cert1
#print axioms cert2
#print axioms cert3
#print axioms zero_at_highest
end Dual204High47
