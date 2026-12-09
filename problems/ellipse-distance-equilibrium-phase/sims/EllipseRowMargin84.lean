import Std

/- Exact finite checks for the uniform weighted ellipse row margin.
   The analytic coefficient estimates and Bernstein positivity lemma are
   in the accompanying manuscript, not asserted as Lean theorems. -/
namespace EllipseRowMargin84
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sum (n : Nat) (f : Nat → Rat) : Rat :=
  (List.range n).foldl (fun s i => s + f i) 0

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a j => a * (n-j) / (j+1)) 1

def b (k : Nat) : Rat :=
  if k = 0 then 0 else (choose (2*k) k : Rat) /
    ((4 : Rat)^k * (2*(k : Rat)-1))
def R : Rat := 2/3
def rho : Rat := 9/10
def u : Rat := R/rho
def v : Rat := R*rho
def delta : Rat := 7/40
def C : Rat := 337/360

def dist (i j : Nat) : Nat := max i j - min i j
def alpha (i j : Nat) : Rat := (16*(i : Rat)^2-1)/(4*((i+j : Nat) : Rat)^2-1)
def beta (i j : Nat) : Rat := (16*(i : Rat)^2-1)/(4*(dist i j : Rat)^2-1)
def wt (i j : Nat) : Rat := rho^j/rho^i

def tail (i J : Nat) : Rat :=
  b (J+1-i)*v^(J+1-i)/(1-v) +
  (16/3 : Rat)*(i : Rat)^2*b (J+1+i)*u^i*v^(J+1)/(1-v)

-- Polynomial coefficient of the upper bound for |q_k|, retaining m=1,2.
def absUpper (k l : Nat) : Rat := R^l *
  ((if l = k then b k else 0) -
   sum 2 (fun j => if l = k+2*(j+1) then b (j+1)*b (k+j+1) else 0))

-- Coefficient of the lower bound for |q_k|; all omitted positive products bounded.
def absLower (k l : Nat) : Rat := absUpper k l -
  (if l = k+6 then b 3*b (k+3)*R^l/(1-R^2) else 0)

-- Lower bound for weighted row margin, small rows 1..7, J=20.
def coeff (i l : Nat) : Rat :=
  (if l = 0 then 1-tail i 20 else 0) +
  sum 2 (fun j => if l = 2*(j+1) then b (j+1)^2*R^l else 0) +
  (16*(i : Rat)^2-1)*absLower (2*i) l -
  sum 20 (fun j0 => let j := j0+1;
    if i = j then 0 else wt i j *
      (alpha i j * absUpper (dist i j) l + beta i j * absUpper (i+j) l))

-- Degree elevation to a common 31 works for each polynomial.
def bern (i l : Nat) : Rat :=
  sum (l+1) (fun k => coeff i k * (choose l k : Rat)/(choose 31 k : Rat))

def smallCheck (i : Nat) : Bool :=
  (List.range 32).all (fun l => Rat.blt delta (bern i l))

def crude (i : Nat) : Rat := tail i 40 +
  sum 40 (fun j0 => let j := j0+1;
    if i = j then 0 else wt i j *
      (alpha i j * b (dist i j) * R^(dist i j) + beta i j * b (i+j) * R^(i+j)))

def large : Rat :=
  sum 19 (fun k0 => let k := k0+1;
    (16*24^2 : Rat)/(4*((48-k : Nat) : Rat)^2-1)*b k*u^k + b k*v^k) +
  4*b 20*u^20/(1-u) + b 20*v^20/(1-v) +
  (16/3 : Rat)*24^2*u^24*b 25*v/(1-v)

theorem small1 : smallCheck 1 = true := by decide +kernel
theorem small2 : smallCheck 2 = true := by decide +kernel
theorem small3 : smallCheck 3 = true := by decide +kernel
theorem small4 : smallCheck 4 = true := by decide +kernel
theorem small5 : smallCheck 5 = true := by decide +kernel
theorem small6 : smallCheck 6 = true := by decide +kernel
theorem small7 : smallCheck 7 = true := by decide +kernel

theorem middleRows : (List.range 16).all (fun k => Rat.blt (crude (8+k)) C) = true := by decide +kernel
theorem largeRows : large < C := by decide +kernel
theorem decreasingTail : (25/24 : Rat)^2*u < 1 := by decide +kernel
theorem marginBudget : 1+R^2/4-C = delta := by decide +kernel

-- The coefficient of the clipped cubic energy integral, evaluated at L=1,
-- after factoring a0^2 L^3 and substituting b0 L^2=3 a0.
theorem cubicMoment : (2 : Rat)*(1/3-2/5+1/7) = 16/105 := by decide +kernel
theorem twoMinorArcs : (4 : Rat)*(16/105) = 64/105 := by decide +kernel

#print axioms small1
#print axioms small2
#print axioms small3
#print axioms small4
#print axioms small5
#print axioms small6
#print axioms small7
#print axioms middleRows
#print axioms largeRows
#print axioms decreasingTail
#print axioms marginBudget
#print axioms cubicMoment
#print axioms twoMinorArcs
end EllipseRowMargin84
