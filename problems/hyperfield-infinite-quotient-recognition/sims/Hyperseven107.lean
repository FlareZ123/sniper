import Std
namespace Hyperseven107
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Multiplicative labels 0,...,5, field zero 6.
def xs := List.range 7
def mask (es : List Nat) : Nat := es.foldl (fun s i => s ||| (1 <<< i)) 0
def m (a b : Nat) : Nat := if a==6 || b==6 then 6 else (a+b)%6
def neg (e a : Nat) : Nat := m e a
def add (r : List Nat) (a b : Nat) : Nat :=
  if a==6 then 1 <<< b else if b==6 then 1 <<< a else
  mask (xs.filter (fun c => (r[(b+6-a)%6]!).testBit c) |>.map (m a))
def addSet (r : List Nat) (s b : Nat) : Nat :=
  xs.foldl (fun t a => if s.testBit a then t ||| add r a b else t) 0
def check (e : Nat) (r : List Nat) : Bool :=
  xs.all (fun a => xs.all (fun b =>
    let s := add r a b
    s != 0 && s == add r b a && s.testBit 6 == (b == neg e a) &&
    xs.all (fun c =>
      s.testBit c == (add r c (neg e b)).testBit a &&
      addSet r s c == addSet r (add r b c) a &&
      add r (m c a) (m c b) == mask (xs.filter (fun d => s.testBit d) |>.map (m c)))))
def h1 : List Nat := [127,47,39,27,57,55]
def h2 : List Nat := [1,3,7,127,49,33]
def h3 : List Nat := [5,55,21,127,21,59]
def h4 : List Nat := [35,39,61,127,31,51]
def h5 : List Nat := [35,39,63,127,63,51]
theorem five_hyperfield_tables : [check 0 h1, check 3 h2, check 3 h3, check 3 h4, check 3 h5] = [true,true,true,true,true] := by decide

def sameRule (a b c : Nat) : Bool := a != b || c == a || c == (a+1)%3
-- For the ordered-field character lemma, assuming chi(2)=1, use
-- 1+3=4, 1+8=9, 1+6=7, 3+4=7, 7+8=15, 2+5=7, 4+5=9.
def integerTest (b c d : Nat) : Bool :=
  sameRule 0 b 2 && sameRule 0 0 ((2*b)%3) &&
  sameRule 0 ((1+b)%3) d && sameRule b 2 d &&
  sameRule d 0 ((b+c)%3) && sameRule 1 c d &&
  sameRule 2 c ((2*b)%3)
theorem two_forced : (List.range 3).all (fun b => (List.range 3).all (fun c => (List.range 3).all (fun d => !integerTest b c d))) = true := by decide

-- Assume chi(x)=chi(2)=0 and chi(1+x)=1.
-- u=chi(1+x^2), v=chi(x+2), w=chi(1+2x), y=chi(1+x+x^2), z=chi(1+x^4).
-- Directly apply the same-color rule to polynomial decompositions described in the manuscript.
def polyTest (u v w y z : Nat) : Bool :=
  sameRule 0 0 u && sameRule u 0 2 &&
  sameRule 0 0 v && sameRule v 0 2 &&
  sameRule 0 0 w && sameRule w 0 2 &&
  sameRule 0 y 2 && sameRule v w ((1+y)%3) &&
  sameRule 0 0 z && sameRule z 0 ((2*u)%3) &&
  sameRule y z ((2+u)%3)
theorem polynomial_contradiction : (List.range 3).all (fun u => (List.range 3).all (fun v => (List.range 3).all (fun w => (List.range 3).all (fun y => (List.range 3).all (fun z => !polyTest u v w y z))))) = true := by decide
#print axioms five_hyperfield_tables
#print axioms two_forced
#print axioms polynomial_contradiction
end Hyperseven107
