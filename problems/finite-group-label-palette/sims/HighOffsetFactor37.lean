import Std
/- Finite scalar exceptions only, not a formalization of Lovasz's theorem. -/
namespace HighOffsetFactor37
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def correction (h m c p F : Nat) : Int :=
  3*(F : Int) - p - 2*min p (min m (h-m)) - (if 2*m <= h then 1 else 3)*c

def bound2 (h m c p F b j : Nat) : Int :=
  let C := correction h m c p F
  let z := c+p+F
  let E : Int := if c = 0 then (z*z/4 : Nat) else
    (b+j : Nat)*(p-b+F-j) + (2*b : Nat) - (p : Int)
  2*C + h*z - 2*E

def bad (h : Nat) : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  (List.range (h+1)).flatMap fun m =>
  (List.range 2).flatMap fun c =>
  (List.range (h+1)).flatMap fun p =>
  (List.range (h+1)).flatMap fun F =>
    if correction h m c p F >= -3 || c+p+F = 0 then [] else
    (List.range (if c=0 then 1 else p+1)).flatMap fun b =>
    ((List.range (if c=0 then 1 else F+1)).filter fun j =>
      bound2 h m c p F b j <= -8).map fun j => (m,c,p,F,b,j)

theorem h4 : bad 4 = [(2,0,4,0,0,0),(2,1,4,0,3,0),(3,1,4,0,3,0)] := by decide
theorem h5 : bad 5 = [(3,1,5,0,3,0),(3,1,5,0,4,0)] := by decide
theorem h6 : bad 6 = [] := by decide
theorem h7 : bad 7 = [] := by decide
#print axioms h4
#print axioms h5
#print axioms h6
#print axioms h7
end HighOffsetFactor37
