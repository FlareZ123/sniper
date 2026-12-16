import Std.Tactic
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Influence57

abbrev Frac := Int × Int
-- Only positive denominators occur.
def plus (x y : Frac) : Frac := (x.1*y.2+y.1*x.2,x.2*y.2)
def minus (x y : Frac) : Frac := (x.1*y.2-y.1*x.2,x.2*y.2)
def le (x y : Frac) : Bool := decide (x.1*y.2 ≤ y.1*x.2)
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n
def choose (n j : Nat) : Nat := fac n / (fac j * fac (n-j))
def recp (n j : Nat) : Frac := (10,10+9*(choose n j : Int))
def F (n : Nat) : Frac := (List.range (n-1)).foldl (fun s i => plus s (recp n (i+1))) (0,1)
def C (a b : Nat) : Frac := plus (minus (plus (F a) (F b)) (F (a+b))) (recp (a+b) a)
def maxF (x y : Frac) : Frac := if le x y then y else x
def endpoint (a b : Nat) : Frac :=
  maxF (minus (recp (a+1) 1) (recp (a+b+1) 1)) (recp (a+2) 2)
def total (a b : Nat) : Frac := plus (plus (C a b) (endpoint a b)) (endpoint b a)

theorem finite_F : (List.range 29).all (fun n => le (plus (F (n+1)) (recp (n+2) 1)) (78,100)) = true := by decide

theorem finite_C : (List.range 29).all (fun a => (List.range 29).all (fun b => le (total (a+1) (b+1)) (99,100))) = true := by decide

theorem large_sum : (78*270+100*50 : Int) < 99*270 := by decide

theorem large_F : (100*50 : Int) < 78*270 := by decide

theorem monotonicity_gate : (9^2*2*3 : Int) > 10^2 := by decide

end Influence57
#print axioms Influence57.finite_F
#print axioms Influence57.finite_C
#print axioms Influence57.large_sum
#print axioms Influence57.large_F
#print axioms Influence57.monotonicity_gate
