import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PalisRecurrentBand92

-- Unreduced rational arithmetic, positive denominators throughout the checks.
structure Q where
  num : Int
  den : Int

def f (x y : Int) : Q := ⟨x,y⟩
def add (x y : Q) : Q := ⟨x.num*y.den+y.num*x.den,x.den*y.den⟩
def sub (x y : Q) : Q := ⟨x.num*y.den-y.num*x.den,x.den*y.den⟩
def mul (x y : Q) : Q := ⟨x.num*y.num,x.den*y.den⟩
def div (x y : Q) : Q := ⟨x.num*y.den,x.den*y.num⟩
def pow (x : Q) (n : Nat) : Q := ⟨x.num^n,x.den^n⟩
def lt (x y : Q) : Bool := x.den > 0 && y.den > 0 && x.num*y.den < y.num*x.den
instance : Add Q := ⟨add⟩
instance : Sub Q := ⟨sub⟩
instance : Mul Q := ⟨mul⟩
instance : Div Q := ⟨div⟩
instance : HPow Q Nat Q := ⟨pow⟩
instance (n : Nat) : OfNat Q n := ⟨⟨Int.ofNat n,1⟩⟩
infix:50 " <q " => lt

def g : Q := f 10321 10000
def p : Q := g ^ (40 : Nat)
def q : Q := g ^ (31 : Nat)
def r : Q := 1 / p
def s : Q := 1 / q
def e : Q := (1 - 1/q) / q^(39 : Nat)
def z1 : Q := (1/p) / (1 - 2/q + 2*e)
def z2 : Q := (1-2/p) / (1/q - 2*e)
def alpha (x : Q) : Q := x / (1-x)
def delta : Q := f 1 100000000

theorem base_arithmetic : (f 1 4 <q r-delta) && (r+delta <q f 1 3) &&
    (f 1 3 <q s-delta) && (s+delta <q f 1 2) &&
    (alpha (r+delta) + alpha (s+delta) <q 1) = true := by decide

theorem rectangle_arithmetic : (z2/g <q f 9 8) && (f 7 6 <q g*z1) &&
    (f 1 8 + e*(f 7 6) <q f 9 8) &&
    (0 <q 1-e*(f 7 6)) &&
    ((1-1/q)*(1+1/q^(39 : Nat))*(f 7 6) <q 1) &&
    (1-1/p + f 1 8 <q (1-e)*(f 9 8)) = true := by decide

theorem scale_alignment_bounds : (g*(f 563 500) <q f 233 200) &&
    (f 563 500 <q g^(50 : Nat)/3) && (4/g^(50 : Nat) <q f 563 500) = true := by decide

def E : Q := ((1+4*delta)/(1-4*delta))^(150 : Nat)

theorem scale_perturbation : (f 9 8 <q (f 563 500)/E) &&
    ((f 233 200)*E <q f 7 6) = true := by decide

theorem bezout : (40 : Int)*7 - 31*9 = 1 := by decide

end PalisRecurrentBand92

#print axioms PalisRecurrentBand92.base_arithmetic
#print axioms PalisRecurrentBand92.rectangle_arithmetic
#print axioms PalisRecurrentBand92.scale_alignment_bounds
#print axioms PalisRecurrentBand92.scale_perturbation
#print axioms PalisRecurrentBand92.bezout
