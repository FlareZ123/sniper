import Std.Tactic

namespace RankOdd600Review110

structure FQ where
  n : Int
  d : Nat
  deriving DecidableEq, Repr

def fq (n : Int) (d : Nat := 1) : FQ := ⟨n,d⟩
def natQ (n : Nat) : FQ := fq (Int.ofNat n)
def addQ (x y : FQ) : FQ := fq (x.n * Int.ofNat y.d + y.n * Int.ofNat x.d) (x.d*y.d)
def negQ (x : FQ) : FQ := fq (-x.n) x.d
def subQ (x y : FQ) : FQ := addQ x (negQ y)
def mulQ (x y : FQ) : FQ := fq (x.n*y.n) (x.d*y.d)
def divNatQ (x : FQ) (n : Nat) : FQ := fq x.n (x.d*n)
def scaleQ (n : Nat) (x : FQ) : FQ := mulQ (natQ n) x
def leQ (x y : FQ) : Bool := decide (x.n * Int.ofNat y.d <= y.n * Int.ofNat x.d)
def ltQ (x y : FQ) : Bool := decide (x.n * Int.ofNat y.d < y.n * Int.ofNat x.d)
def posDen (x : FQ) : Bool := decide (0 < x.d)
def q (n : Nat) : FQ := natQ n

def alpha : FQ := fq 104 125

def expr (tau theta gamma : FQ) (p r : Nat) : FQ :=
  subQ (subQ (scaleQ (2*p) tau) (scaleQ (2*p*p) theta))
    (negQ (addQ (divNatQ (scaleQ ((p-r)*p*(p-1)) (fq 1)) 600) (scaleQ (p*r) gamma)))

def fval (mu C tau : FQ) (j : Nat) : FQ :=
  addQ (addQ (addQ (fq 1) C) mu)
    (subQ (scaleQ j (subQ (addQ mu tau) alpha)) (scaleQ (j*j) alpha))

def rowPairs (tau theta gamma C : FQ) (H : Nat) : Bool :=
  (List.range (H+1)).all (fun p => (List.range (H+1)).all (fun r =>
    if r <= p && p+r <= H then leQ (expr tau theta gamma p r) C else true))

def rowDenoms (mu tau theta gamma C mu' Fmax : FQ) (H J : Nat) : Bool :=
  [mu,tau,theta,gamma,C,mu',Fmax].all posDen &&
  (List.range (H+1)).all (fun p => (List.range (H+1)).all (fun r => posDen (expr tau theta gamma p r))) &&
  (List.range (J+1)).all (fun j => posDen (fval mu C tau j)) &&
  posDen (fval mu C tau (J+1))

def rowCertificate (mu tau theta gamma C mu' Fmax : FQ) (H J : Nat) : Bool :=
  rowDenoms mu tau theta gamma C mu' Fmax H J &&
  rowPairs tau theta gamma C H &&
  ltQ (addQ tau (divNatQ (q (H*(H+1))) 1200)) (scaleQ (H+1) theta) &&
  leQ (divNatQ (scaleQ 2 mu) H) (subQ alpha (scaleQ 2 theta)) &&
  ltQ (fval mu C tau (J+1)) (fq 0) &&
  leQ (subQ (addQ mu tau) alpha) (scaleQ (2*(J+1)) alpha) &&
  (List.range (J+1)).all (fun j => leQ (fval mu C tau j) Fmax) &&
  leQ (scaleQ H Fmax) (scaleQ 600 (mulQ mu' mu'))

theorem row1 : rowCertificate (fq 1) (fq 2) (fq 273 1000) (fq 9 7) (fq 568 25) (fq 69 125) (fq 3257 125) 7 6 = true := by decide
theorem row2 : rowCertificate (fq 69 125) (fq 811 500) (fq 61 200) (fq 2527 2500) (fq 517 50) (fq 161 500) (fq 6201 500) 5 4 = true := by decide
theorem row3 : rowCertificate (fq 161 500) (fq 2033 1500) (fq 67 200) (fq 2053 3000) (fq 11 2) (fq 107 500) (fq 1709 250) 4 3 = true := by decide
theorem row4 : rowCertificate (fq 107 500) (fq 617 500) (fq 43 125) (fq 817 1500) (fq 329 100) (fq 151 1000) (fq 563 125) 3 2 = true := by decide
theorem row5 : rowCertificate (fq 151 1000) (fq 1161 1000) (fq 73 200) (fq 1289 3000) (fq 13 5) (fq 69 500) (fq 3751 1000) 3 2 = true := by decide
theorem row6 : rowCertificate (fq 69 500) (fq 287 250) (fq 37 100) (fq 51 125) (fq 247 100) (fq 27 200) (fq 451 125) 3 2 = true := by decide
theorem row7 : rowCertificate (fq 27 200) (fq 229 200) (fq 371 1000) (fq 403 1000) (fq 243 100) (fq 67 500) (fq 713 200) 3 2 = true := by decide

end RankOdd600Review110

#print axioms RankOdd600Review110.row1
#print axioms RankOdd600Review110.row2
#print axioms RankOdd600Review110.row3
#print axioms RankOdd600Review110.row4
#print axioms RankOdd600Review110.row5
#print axioms RankOdd600Review110.row6
#print axioms RankOdd600Review110.row7
