import Std

namespace SuranyiCounter28

structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (x y : M2) : M2 :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d,
   x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩
def add (x y : M2) : M2 := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩
def zero : M2 := ⟨0,0,0,0⟩
def one : M2 := ⟨1,0,0,1⟩
def pow (x : M2) : Nat → M2
  | 0 => one
  | n+1 => mul (pow x n) x
def tr (x : M2) : Int := x.a+x.d
def det (x : M2) : Int := x.a*x.d-x.b*x.c
def sum (xs : List M2) := xs.foldl add zero
def prod (xs : List M2) := xs.foldl mul one

def D : M2 := ⟨43,0,0,38⟩
def P : M2 := ⟨25,20,20,16⟩
def Q : M2 := ⟨25,-20,-20,16⟩
def As : List M2 := [D,D,D,D,D,P,Q]

def powerSum := (As.map fun x => tr (pow x 7)).sum
def traceProd := tr (prod As)
def rhs := tr (mul (sum As) (sum (As.map fun x => pow x 6)))
def lhs := 6*powerSum+7*traceProd

theorem exact_value : powerSum = 2320679516257 ∧ traceProd = 21667035483 ∧
  lhs = 14075746345923 ∧ rhs = 14076082541319 := by decide

theorem counterexample : lhs-rhs = -336195396 ∧ lhs < rhs := by decide

theorem psd_principal_minors :
  0 ≤ D.a ∧ 0 ≤ D.d ∧ 0 ≤ det D ∧
  0 ≤ P.a ∧ 0 ≤ P.d ∧ 0 ≤ det P ∧
  0 ≤ Q.a ∧ 0 ≤ Q.d ∧ 0 ≤ det Q := by decide

theorem negative_second_coefficient (m : Int) (hm : 7 ≤ m) :
    8*(m-1) < m*m := by
  have h : 0 ≤ (m-7)*(m-7) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms exact_value
#print axioms counterexample
#print axioms psd_principal_minors
#print axioms negative_second_coefficient
end SuranyiCounter28
