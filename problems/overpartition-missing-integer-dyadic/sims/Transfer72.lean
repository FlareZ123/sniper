import Std
namespace Transfer72

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (x y : Mat) : Mat :=
  ⟨x.a*y.a+x.b*y.c, x.a*y.b+x.b*y.d,
    x.c*y.a+x.d*y.c, x.c*y.b+x.d*y.d⟩

def L (n : Int) : Mat := ⟨1,n,0,1⟩
def R (n : Int) : Mat := ⟨1,0,n,1⟩
def A : Mat := ⟨2,0,0,1⟩
def B : Mat := ⟨1,0,0,2⟩
def C : Mat := ⟨1,1,0,2⟩
def D : Mat := ⟨2,0,1,1⟩

theorem transfer_table :
  mul A (L 1) = mul (L 2) A ∧ mul A (R 1) = D ∧
  mul B (L 1) = C ∧ mul B (R 1) = mul (R 2) B ∧
  mul C (L 1) = mul (L 1) B ∧ mul C (R 1) = mul (mul (R 1) (L 1)) A ∧
  mul D (L 1) = mul (mul (L 1) (R 1)) B ∧ mul D (R 1) = mul (R 1) A := by decide

def H (m : Int) : Mat := ⟨m,0,0,1⟩
def base (b : Int) : Mat := mul (mul (L 1) (R b)) (L 1)
def square (m : Mat) : Mat := mul m m

def liftedFour (t : Int) : Mat :=
  mul (mul (mul (mul (mul (mul (mul (mul (L (16*t+3)) (R 1)) (L (2*t-1))) (R 2))
    (L (8*t+1))) (R 2)) (L (2*t-1))) (R 1)) (L (16*t+3))

theorem exact_lift_four (t : Int) :
    mul (H (16*t)) (square (square (base (4*t)))) = mul (liftedFour t) (H (16*t)) := by
  simp [mul,H,square,base,L,R,liftedFour]
  congr 1 <;> grind

theorem small_lift (m q : Int) :
    mul (H m) (base (m*q)) = mul (mul (mul (L m) (R q)) (L m)) (H m) := by
  simp [mul,H,base,L,R]
  congr 1 <;> grind

def rev (m : Mat) : Mat := ⟨m.d,m.b,m.c,m.a⟩

theorem palindrome_split (a b c d : Int) (h : a = 2*d+c) :
    mul A ⟨a,b,c,a⟩ = mul ⟨2*a,b-a,c,d⟩ C ∧
    mul C ⟨a,b,c,a⟩ = mul (mul (L 1) (rev ⟨2*a,b-a,c,d⟩)) A := by
  simp [mul,A,C,rev,L]
  constructor <;> congr 1 <;> omega

-- A run is encoded by (isL, odd length). The row parity is the
-- first row of the accumulated positive word, and the third field counts
-- runs whose invariant coordinate is even.
def runStep (st : Bool × Bool × Nat) (r : Bool × Bool) : Bool × Bool × Nat :=
  let (a,b,e) := st
  if r.1 then (a, xor b (a && r.2), e + if a then 0 else 1)
  else (xor a (b && r.2), b, e + if b then 0 else 1)

def start : Bool × Bool × Nat := (true,false,0)

theorem small_lift_even_runs (odd : Bool) :
    [(true,false),(false,odd),(true,false)].foldl runStep start = (true,false,1) := by
  cases odd <;> decide

theorem four_lift_even_runs :
    [(true,true),(false,true),(true,true),(false,false),(true,true),
     (false,false),(true,true),(false,true),(true,true)].foldl runStep start =
      (true,false,3) := by decide

#print axioms transfer_table
#print axioms exact_lift_four
#print axioms small_lift
#print axioms palindrome_split
#print axioms small_lift_even_runs
#print axioms four_lift_even_runs
end Transfer72
