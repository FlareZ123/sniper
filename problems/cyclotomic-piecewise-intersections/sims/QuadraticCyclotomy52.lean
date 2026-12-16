import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuadraticCyclotomy52

structure Ops where
  q : Nat
  add : Nat → Nat → Nat
  mul : Nat → Nat → Nat
  neg : Nat → Nat

def primeOps (p : Nat) : Ops where
  q := p
  add x y := (x+y)%p
  mul x y := (x*y)%p
  neg x := (p-x%p)%p

-- x^2 + b*x + a, encoded as u+v*x = u+p*v.
def quadOps (p a b : Nat) : Ops where
  q := p*p
  add x y := ((x%p+y%p)%p) + p*((x/p+y/p)%p)
  mul x y :=
    let u := x%p
    let v := x/p
    let w := y%p
    let z := y/p
    ((u*w+(p-a%p)*v*z)%p) + p*((u*z+v*w+(p-b%p)*v*z)%p)
  neg x := ((p-x%p)%p) + p*((p-x/p)%p)

def sub (F : Ops) (x y : Nat) := F.add x (F.neg y)
def sq (F : Ops) (x : Nat) := F.mul x x

def squares (F : Ops) : List Nat := (List.range F.q).tail.map (sq F)
def isSquare (F : Ops) (x : Nat) : Bool := (squares F).contains x
def isNonSquare (F : Ops) (x : Nat) : Bool := x != 0 && !(isSquare F x)

-- r=u/x from the proof; these inequalities avoid coincident roots and a=0.
def hasFour (F : Ops) (c : Nat) : Bool :=
  (List.range F.q).any fun r =>
    let cr := F.mul c r
    let cr2 := F.mul cr r
    isNonSquare F r &&
      isNonSquare F (F.mul (sub F 1 r) (sub F 1 cr)) &&
      (F.add (sub F cr2 (F.add r r)) 1 != 0) &&
      (cr2 != 1) &&
      (F.add (sub F cr2 (F.add cr cr)) 1 != 0)

def squareExceptions (F : Ops) : List Nat :=
  (List.range F.q).filter fun c => c != 1 && isSquare F c && !(hasFour F c)

theorem prime5_exceptions : squareExceptions (primeOps 5) = [4] := by decide
theorem prime7_exceptions : squareExceptions (primeOps 7) = [2,4] := by decide
theorem prime11_exceptions : squareExceptions (primeOps 11) = [5,9] := by decide
theorem prime13_exceptions : squareExceptions (primeOps 13) = [4,10,12] := by decide
theorem prime17_exceptions : squareExceptions (primeOps 17) = [2,9,16] := by decide
theorem prime29_exceptions : squareExceptions (primeOps 29) = [] := by decide
theorem field9_exceptions : squareExceptions (quadOps 3 1 0) = [2,3,6] := by decide
theorem field25_exceptions : squareExceptions (quadOps 5 1 1) = [6,20] := by decide

def noRoot (p a b : Nat) : Bool :=
  !(List.range p).any (fun x => (x*x+b*x+a)%p == 0)

theorem field9_irreducible : noRoot 3 1 0 = true := by decide
theorem field25_irreducible : noRoot 5 1 1 = true := by decide

theorem moment_inversion (h0 h1 h2 h3 h4 m0 m1 m2 : Int)
    (H0 : h0+h1+h2+h3+h4 = m0)
    (H1 : h1+2*h2+3*h3+4*h4 = m1)
    (H2 : h2+3*h3+6*h4 = m2) :
    h2 = m2-3*h3-6*h4 ∧
    h1 = m1-2*m2+3*h3+8*h4 ∧
    h0 = m0-m1+m2-h3-3*h4 := by omega

#print axioms prime5_exceptions
#print axioms prime7_exceptions
#print axioms prime11_exceptions
#print axioms prime13_exceptions
#print axioms prime17_exceptions
#print axioms prime29_exceptions
#print axioms field9_exceptions
#print axioms field25_exceptions
#print axioms field9_irreducible
#print axioms field25_irreducible
#print axioms moment_inversion

end QuadraticCyclotomy52
