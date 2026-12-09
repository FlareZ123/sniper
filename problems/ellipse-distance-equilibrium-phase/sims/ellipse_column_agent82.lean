import Std

/-! Independent exact rational arithmetic for the a=2 ellipse.
The analytic l^1 column-inverse, Fourier representation, q-series remainder,
and Bernstein representation are proved in the accompanying manuscript.
These declarations check the actual finite arithmetic, not the analytic lemmas.
-/
namespace EllipseColumnA82
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def r : Rat := 1/3
def nr (n : Nat) : Rat := n

def b : Nat → Rat
  | 0 => 0
  | 1 => 1/2
  | n+2 => b (n+1) * (2 * nr (n+1)-1) / (2 * nr (n+1)+2)

def indices (n : Nat) : List Nat := (List.range n).map (· + 1)
def sum (ns : List Nat) (f : Nat → Rat) : Rat := (ns.map f).sum

def q (m k : Nat) : Rat :=
  (if k = 0 then 1 else -(b k * r^k)) +
  sum (indices m) (fun n => b n * b (n+k) * r^(2*n+k))

def qerr (m k : Nat) : Rat := r^(2*(m+1)+k)/(4*(1-r*r))
def diff (i j : Nat) : Nat := if i ≥ j then i-j else j-i

def alpha (i j : Nat) : Rat := (16 * nr i ^ 2 - 1)/(4 * nr (i+j)^2 - 1)
def beta (i j : Nat) : Rat := (16 * nr i ^ 2 - 1)/(4 * nr (diff i j)^2 - 1)
def rhsCoef (i : Nat) : Rat := -(16 * nr i^2 - 1)/(4 * nr i^2 - 1)

def h (hs : List Nat) (j : Nat) : Rat := nr (hs[j-1]?.getD 0)/10000000
def weight (hs : List Nat) (i k : Nat) : Rat :=
  (if k = i then rhsCoef i else 0) -
  sum (indices hs.length) (fun j => h hs j *
    ((if k = diff i j then alpha i j else 0) +
     (if k = i+j then beta i j else 0)))

def rowBound (hs : List Nat) (m i : Nat) : Rat :=
  let ks := List.range (i+hs.length+1)
  (sum ks (fun k => weight hs i k * q m k)).abs +
    sum ks (fun k => (weight hs i k).abs * qerr m k)

def tail0 (hs : List Nat) : Rat := 5/2 +
  2 * sum (indices hs.length) (fun j => (h hs j).abs / r^j)
def tail2 (hs : List Nat) : Rat := 8/3 *
  sum (indices hs.length) (fun j => (h hs j).abs * r^j)
def tailBound (hs : List Nat) (k : Nat) : Rat :=
  tail0 hs * r^k/(1-r) + tail2 hs * r^k *
  (nr k^2/(1-r) + 2 * nr k * r/(1-r)^2 + r*(1+r)/(1-r)^3)
def residualBound (hs : List Nat) (m j : Nat) : Rat :=
  sum (indices j) (rowBound hs m) + tailBound hs (j+1)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat :=
  if k > n then 0 else fact n / (fact k * fact (n-k))
def sign (n : Nat) : Rat := if n%2=0 then 1 else -1

def bernTerm (N j l : Nat) : Rat :=
  sum (List.range (j+1)) (fun k => if k ≤ l then
    sign (j-k) * nr (choose (2*j) (2*k)) * nr (choose (N-j) (l-k)) else 0) /
      nr (choose N l)
def bern (hs : List Nat) (l : Nat) : Rat :=
  1 + 2 * sum (indices hs.length) (fun j => h hs j * bernTerm hs.length j l)

def hs6 : List Nat := [6870916,2870597,1040060,364469,125833,41286]
def hs8 : List Nat := [6870917,2870601,1040080,364566,126278,43437,14825,4818]

def qtail : Rat := r^2/8+r^3/(16*(1-r))
def firstAll : Rat := 14/5*(r/2)+5*qtail
def firstOne : Rat := 9/5*(r/2)+4*qtail
def sumI2 : Rat := r*(1+r)/(1-r)^3
def secondAll : Rat := (1/3)*r^2*sumI2
def secondOne : Rat := (1/3)*r*(sumI2-r)

theorem column_arithmetic :
  b 1 = 1/2 ∧ b 2 = 1/8 ∧ b 3 = 1/16 ∧
  qtail = 5/288 ∧ sumI2 = 3/2 ∧
  1-firstAll-secondAll = 563/1440 ∧
  1-firstAll-secondAll > 3/8 ∧ 1-firstOne-secondOne > 3/8 := by decide +kernel

theorem six_residual : residualBound hs6 5 10 < 7/2500 := by decide +kernel
theorem six_bernstein : ∀ l : Fin 7, bern hs6 l.val > 47/1000 := by decide +kernel
theorem six_margin : (47/1000 : Rat) - 2*(7/2500)/(3/8) > 4/125 := by decide +kernel
theorem eight_residual : residualBound hs8 5 12 < 37/100000 := by decide +kernel
theorem eight_bernstein : ∀ l : Fin 9, bern hs8 l.val > 462/10000 := by decide +kernel
theorem eight_margin : (462/10000 : Rat) - 2*(37/100000)/(3/8) > 11/250 := by decide +kernel

#print axioms column_arithmetic
#print axioms six_residual
#print axioms six_bernstein
#print axioms six_margin
#print axioms eight_residual
#print axioms eight_bernstein
#print axioms eight_margin
end EllipseColumnA82
