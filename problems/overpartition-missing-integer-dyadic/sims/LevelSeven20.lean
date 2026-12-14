import Std

namespace LevelSeven20

structure M7 where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def mul (x y : M7) : M7 :=
  ⟨(x.a*y.a+x.b*y.c)%7, (x.a*y.b+x.b*y.d)%7,
   (x.c*y.a+x.d*y.c)%7, (x.c*y.b+x.d*y.d)%7⟩

def pow (x : M7) : Nat → M7
  | 0 => ⟨1,0,0,1⟩
  | n+1 => mul (pow x n) x

def scalar (x : M7) : Bool := x.b == 0 && x.c == 0 && x.a == x.d

def det (x : M7) : Nat := (x.a*x.d+7-(x.b*x.c)%7)%7

def good (x : M7) : Bool := [1,2,4].contains (det x)

def lineFix (x : M7) (i : Nat) : Bool :=
  if i == 7 then x.c == 0 else (x.a*i+x.b)%7 == ((x.c*i+x.d)*i)%7

def nfix (x : M7) : Nat := ((List.range 8).filter (lineFix x)).length

def repeatEig (x : M7) : Bool := ((x.a+x.d)^2)%7 == (4*det x)%7

def allM : List M7 := (List.range 7).flatMap fun a =>
  (List.range 7).flatMap fun b => (List.range 7).flatMap fun c =>
  (List.range 7).map fun d => ⟨a,b,c,d⟩

def check (x : M7) : Bool :=
  if good x then
    ([0,1,2,8].contains (nfix x)) &&
    ((nfix x == 1) == (repeatEig x && !(scalar x))) &&
    ((nfix x == 8) == scalar x) &&
    ([1,2,3,4,7].any fun n => scalar (pow x n)) &&
    ((nfix x == 1) == (scalar (pow x 7) && !(scalar x)))
  else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem matrixEnumeration : allM.all check = true := by decide

-- A universal scalar expansion used in the high-dyadic Lucas induction.
theorem squareLift (x m k : Int) (h : x = 1+m+2*m*k) :
    ∃ l : Int, x*x = 1+2*m+4*m*l + m*m*(1+2*k)*(1+2*k) := by
  refine ⟨k, ?_⟩
  rw [h]
  grind

-- When m is divisible by four, squaring 1+m mod 2m gives 1+2m mod 4m.
theorem squareLiftDvd (x m k z : Int) (hx : x=1+m+2*m*k) (hm : m=4*z) :
    ∃ l : Int, x*x=1+2*m+4*m*l := by
  obtain ⟨l,hl⟩ := squareLift x m k hx
  refine ⟨l+z*(1+2*k)*(1+2*k), ?_⟩
  rw [hl]
  grind

-- Exactly the cancellation that removes the identity-fiber term after
-- restricted divisor-Mobius inversion: 48 has two extra powers of two
-- beyond the maximal possible projective-order 2-part (four).
theorem identityTerm (j a : Int) (h : j= a) : 48*j = 16*(3*a) := by
  rw [h]
  omega

theorem identityTermScaled (j a p : Int) (h : j=p*a) :
    48*j=16*p*(3*a) := by
  rw [h]
  grind

#print axioms matrixEnumeration
#print axioms squareLift
#print axioms squareLiftDvd
#print axioms identityTermScaled

end LevelSeven20
