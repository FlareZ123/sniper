import Std

namespace UniversalTransfer
structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def mul (A B : M2) : M2 :=
  ⟨A.a*B.a+A.b*B.c, A.a*B.b+A.b*B.d,
    A.c*B.a+A.d*B.c, A.c*B.b+A.d*B.d⟩
instance : Mul M2 := ⟨mul⟩
def sub (A B : M2) : M2 := ⟨A.a-B.a,A.b-B.b,A.c-B.c,A.d-B.d⟩
instance : Sub M2 := ⟨sub⟩
def det (A : M2) := A.a*A.d-A.b*A.c
def tr (A : M2) := A.a+A.d
def comm (A B : M2) := A*B-B*A
def T (t : Int) : M2 := ⟨t,-1,1,0⟩
def rev (A : M2) : M2 := ⟨A.a,-A.c,-A.b,A.d⟩

theorem mixed_four (N : M2) :
  let S : M2 := ⟨N.a-N.b-N.c+N.d,N.b-N.a,N.c-N.a,N.a⟩
  let C : M2 := ⟨1,-1,-1,2⟩
  (N*S*N*C*N).a = (N*C*N*S*N).a := by
  cases N
  change (mul (mul (mul (mul _ _) _) _) _).a = (mul (mul (mul (mul _ _) _) _) _).a
  simp only [mul]
  grind

infixl:70 " ** " => mul

theorem mixed_four_word (t : Int) (M : M2) :
  let A := T t
  let B := T (t-1)
  (A ** M ** A ** A ** rev M ** B ** B ** M ** A ** B ** M ** B).a =
  (A ** M ** A ** B ** M ** A ** A ** rev M ** B ** B ** M ** B).a := by
  cases M
  simp only [T, rev, mul]
  grind

def smul (x : Int) (A : M2) : M2 :=
  ⟨x*A.a,x*A.b,x*A.c,x*A.d⟩
def add (A B : M2) : M2 := ⟨A.a+B.a,A.b+B.b,A.c+B.c,A.d+B.d⟩

theorem peel (A B : M2) (x y : Int) :
  let E := add (smul x A) (smul y B)
  let K := sub (mul A B) (mul B A)
  mul (mul E K) E = smul (det E) K := by
  cases A; cases B
  simp only [add,smul,sub,mul,det]
  congr 1 <;> grind

#print axioms mixed_four
#print axioms mixed_four_word
#print axioms peel
end UniversalTransfer
