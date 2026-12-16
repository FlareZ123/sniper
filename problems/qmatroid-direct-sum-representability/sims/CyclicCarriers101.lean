import Lean

/-! Exact finite arithmetic checks for the q=7, q=9 and q=11 cyclic quadric carriers.
The geometric descent, etaleness, discriminant smoothness implication and
Riemann-Roch representation transfer are proved separately in prose. -/
namespace CyclicCarriers101
set_option maxRecDepth 100000
set_option maxHeartbeats 0
structure FieldCode where
  p : Nat
  low : List Nat
  deriving Repr

def q7 : FieldCode := ⟨7,[5,0,3,0]⟩
def q9 : FieldCode := ⟨3,[2,1,0,0]⟩
def size (f : FieldCode) : Nat := f.p ^ f.low.length
def digit (p x i : Nat) : Nat := (x / p^i) % p
def add (f : FieldCode) (x y : Nat) : Nat :=
  (List.range f.low.length).foldl (fun s i => s + ((digit f.p x i + digit f.p y i) % f.p) * f.p^i) 0
def neg (f : FieldCode) (x : Nat) : Nat :=
  (List.range f.low.length).foldl (fun s i => s + ((f.p - digit f.p x i) % f.p) * f.p^i) 0
def sub (f : FieldCode) (x y : Nat) : Nat := add f x (neg f y)
-- Intermediate polynomial digits use base p; all digit replacements occur
-- without carry because each new coefficient is reduced modulo p.
def setDigit (p x i a : Nat) : Nat := x - (digit p x i) * p^i + (a % p) * p^i
def mul (f : FieldCode) (x y : Nat) : Nat := Id.run do
  let n := f.low.length
  let p := f.p
  let mut z := 0
  for i in List.range n do
    for j in List.range n do
      z := setDigit p z (i+j) ((digit p z (i+j) + digit p x i * digit p y j) % p)
  for k in (List.range (n-1)).reverse do
    let i := k+n
    let c := digit p z i
    for j in List.range n do
      let a := digit p z (k+j)
      z := setDigit p z (k+j) (a + p - (c * f.low[j]!) % p)
  return z % p^n

def pow (f : FieldCode) (x n : Nat) : Nat := Id.run do
  let mut a := 1
  let mut b := x
  let mut k := n
  -- All exponents in this certificate are below 2^12.
  for _ in List.range 12 do
    if k % 2 == 1 then a := mul f a b
    k := k / 2
    if k == 0 then return a
    b := mul f b b
  return a

def inv (f : FieldCode) (x : Nat) : Nat := pow f x (size f - 2)
def sum (f : FieldCode) (xs : List Nat) : Nat := xs.foldl (add f) 0

def monicRem (p a b d : Nat) : Nat := Id.run do
  let mut z := a
  for k in (List.range (5-d)).reverse do
    let c := digit p z (k+d)
    for i in List.range d do
      z := setDigit p z (k+i) (digit p z (k+i) + p - (c * digit p b i) % p)
    z := setDigit p z (k+d) 0
  return z

def irreducibleQuartic (f : FieldCode) : Bool :=
  let p := f.p
  let m := (f.low.zipIdx).foldl (fun a (c,i) => a+c*p^i) (p^4)
  [1,2].all fun d => (List.range (p^d)).all fun b => monicRem p m b d != 0

def q7Terms : List (Nat × Nat × Nat) :=
  [(0,0,49),(5,0,pow q7 49 7),(5,5,pow q7 49 49),(0,5,pow q7 49 343),
   (3,1,621),(4,3,pow q7 621 7),(2,4,pow q7 621 49),(1,2,pow q7 621 343)]
def q9Coeffs : List Nat := [3,31,53,68,61,39]
def q9Terms : List (Nat × Nat × Nat) := [(0,0,1),(5,5,42)] ++
  ((List.range 6).map fun i => (i,5-i,q9Coeffs[i]!))
def powerAt (f : FieldCode) (x i : Nat) : Nat := if x == size f then (if i == 5 then 1 else 0) else pow f x i
def eval (f : FieldCode) (terms : List (Nat × Nat × Nat)) (x y : Nat) : Nat :=
  sum f (terms.map fun (i,j,c) => mul f c (mul f (powerAt f x i) (powerAt f y j)))
def torus7 : List Nat := (List.range (size q7)).filter fun x => x != 0 && pow q7 x 50 == 1

def q7Check : Bool := torus7.length == 50 && torus7.all fun x => torus7.all fun y => eval q7 q7Terms x y != 0
def q9Check : Bool := (List.range (size q9+1)).all fun x => (List.range (size q9+1)).all fun y => eval q9 q9Terms x y != 0

-- Polynomial operations over literal field codes.
def polyAdd (f : FieldCode) (a b : List Nat) : List Nat :=
  (List.range (max a.length b.length)).map fun i => add f (a[i]?.getD 0) (b[i]?.getD 0)
def polyScale (f : FieldCode) (a : List Nat) (c : Nat) : List Nat := a.map (mul f c)
def polyMul (f : FieldCode) (a b : List Nat) : List Nat :=
  (List.range (a.length+b.length-1)).map fun k => sum f ((List.range a.length).map fun i => if i<=k then mul f a[i]! (b[k-i]?.getD 0) else 0)
def polyProd (f : FieldCode) (fs : List (List Nat)) : List Nat := fs.foldl (polyMul f) [1]
def derivative (f : FieldCode) (a : List Nat) : List Nat := (a.drop 1).zipIdx |>.map (fun (c,i) => mul f ((i+1)%f.p) c)
def trim (a : List Nat) : List Nat := (a.reverse.dropWhile (· == 0)).reverse

def disc7 : List Nat :=
  let A := [0,0,0,0,0,pow q7 49 49]
  let B := [0,0,0,pow q7 621 7,pow q7 621 49,pow q7 49 343]
  let C := [pow q7 49 7,621,pow q7 621 343]
  let D := [49]
  trim ([(1,[B,B,C,C]),(3,[A,C,C,C]),(3,[B,B,B,D]),(1,[A,A,D,D]),(4,[A,B,C,D])].foldl
    (fun s (k,fs) => polyAdd q7 s (polyScale q7 (polyProd q7 fs) k)) [])
def disc9 : List Nat := trim (polyAdd q9 (polyMul q9 q9Coeffs q9Coeffs) [0,0,0,0,0,neg q9 42])

-- Explicit Bezout certificates are filled below; ordinary decide checks
-- each polynomial identity without a trusted Euclidean-algorithm implementation.
def disc7Reduced : List Nat := [151,1676,1803,1479,627,6,2321,1171,753,1368,151]
def disc9Expected : List Nat := [9,20,62,47,68,43,53,26,32,59,33]

set_option maxHeartbeats 0 in
 theorem moduli_irreducible : irreducibleQuartic q7 = true ∧ irreducibleQuartic q9 = true := by decide

set_option maxHeartbeats 0 in
 theorem q7_descent : pow q7 7 49 = neg q7 7 ∧ pow q7 (pow q7 7 7) 7 = neg q7 7 := by decide
set_option maxHeartbeats 0 in
 theorem q9_descent : pow q9 42 9 = 42 ∧ ((List.range 6).all fun i => pow q9 q9Coeffs[i]! 9 == q9Coeffs[5-i]!) = true := by decide

set_option maxHeartbeats 0 in
 theorem q7_pointfree : q7Check = true := by native_decide
set_option maxHeartbeats 0 in
 theorem q9_pointfree : q9Check = true := by native_decide

set_option maxHeartbeats 0 in
 theorem discriminant7 : disc7 = [0,0,0,0,0] ++ disc7Reduced := by decide
set_option maxHeartbeats 0 in
 theorem discriminant9 : disc9 = disc9Expected := by decide

def bezoutCheck (f : FieldCode) (d u v : List Nat) : Bool :=
  trim (polyAdd f (polyMul f d u) (polyMul f (derivative f d) v)) == [1]

theorem squarefree7 : bezoutCheck q7 disc7Reduced [1906,742,791,887,317,952,1690,923,2235] [1137,534,2052,1930,1619,2297,1447,461,2196,2020] = true := by decide
theorem squarefree9 : bezoutCheck q9 disc9Expected [72,60,74,29,26,76,9,0,76] [1,37,48,60,60,29,35,16,50,44] = true := by decide

#print axioms squarefree7
#print axioms squarefree9
#print axioms moduli_irreducible
#print axioms q7_descent
#print axioms q9_descent
#print axioms q7_pointfree
#print axioms q9_pointfree
#print axioms discriminant7
#print axioms discriminant9
def q11 : FieldCode := ⟨11,[1,0]⟩
def q11Coeffs : List Nat := [11,0,3,0,110]
def q11Terms : List (Nat × Nat × Nat) := [(0,0,1),(4,4,10)] ++
  ((List.range 5).map fun i => (i,4-i,q11Coeffs[i]!))
def powerAt11 (x i : Nat) : Nat := if x == size q11 then (if i == 4 then 1 else 0) else pow q11 x i
def eval11 (x y : Nat) : Nat := sum q11 (q11Terms.map fun (i,j,c) => mul q11 c (mul q11 (powerAt11 x i) (powerAt11 y j)))
def q11Check : Bool := (List.range (size q11+1)).all fun x => (List.range (size q11+1)).all fun y => eval11 x y != 0
def disc11 : List Nat := trim (polyAdd q11 (polyMul q11 q11Coeffs q11Coeffs) [0,0,0,0,neg q11 (mul q11 4 10)])
def disc11Expected : List Nat := [10,0,66,0,4,0,55,0,10]
theorem modulus11 : ((List.range 11).all fun x => x*x%11 != 10) = true := by decide
theorem q11_descent : pow q11 10 11 = 10 ∧ ((List.range 5).all fun i => pow q11 q11Coeffs[i]! 11 == q11Coeffs[4-i]!) = true := by decide
theorem q11_pointfree : q11Check = true := by native_decide
theorem discriminant11 : disc11 = disc11Expected := by decide
theorem squarefree11 : bezoutCheck q11 disc11Expected [10,0,66,0,1] [0,1,0,88,0,4] = true := by decide
#print axioms modulus11
#print axioms q11_descent
#print axioms q11_pointfree
#print axioms discriminant11
#print axioms squarefree11
end CyclicCarriers101
