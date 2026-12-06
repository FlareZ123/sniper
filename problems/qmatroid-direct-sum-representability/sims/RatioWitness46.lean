import Std

/-! Independent quotient-set verification for four ternary height-two blocks.
    Codes are little-endian base-three digits modulo X^11+X^2+2X+1.
    The computational theorems below use kernel reduction, not native_decide.
    The general vector-space criterion and irreducibility argument are in the manuscript. -/
namespace RatioWitness46

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def qsize : Nat := 177147
private def addAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => ((a%3+b%3)%3) + 3*addAux n (a/3) (b/3)
private def negAux : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, a => ((3-a%3)%3) + 3*negAux n (a/3)
def add (a b : Nat) : Nat := addAux 11 a b
def neg (a : Nat) : Nat := negAux 11 a
def smul (c a : Nat) : Nat := if c=0 then 0 else if c=1 then a else neg a
-- X^11 = 2 + X + 2 X^2, code 23.
def shift (a : Nat) : Nat := add ((3*a)%qsize) (smul (a/59049) 23)
private def mulAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => add (smul (b%3) a) (mulAux n (shift a) (b/3))
def mul (a b : Nat) : Nat := mulAux 11 a b
-- 20 is enough for the largest exponent (3^11).
private def powAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, a, e, acc => powAux n (mul a a) (e/2) (if e%2=1 then mul acc a else acc)
def pow (a e : Nat) : Nat := powAux 20 a e 1
def inv (a : Nat) : Nat := pow a (qsize-2)
def rep (a : Nat) : Nat := min a (neg a)
-- Explicit structurally recursive radix partition, no opaque sorting proofs.
def radix : Nat → List Nat → List Nat
  | _, [] => []
  | _, [x] => [x]
  | 0, x::_ => [x]
  | k+1, xs =>
    let p := 3^k
    radix k (xs.filter (fun x => x/p%3 == 0)) ++
    radix k (xs.filter (fun x => x/p%3 == 1)) ++
    radix k (xs.filter (fun x => x/p%3 == 2))
def sortedUnique (xs : List Nat) : List Nat := radix 11 xs

def project (xs : List Nat) : List Nat :=
  sortedUnique ((xs.filter (· != 0)).map rep)
def span (xs : List Nat) : List Nat := xs.foldl
  (fun s a => sortedUnique (s ++ s.map (add a) ++ s.map (add (neg a)))) [0]
def quot (xs ys : List Nat) : List Nat :=
  let is := (project ys).map inv
  sortedUnique ((project xs).flatMap (fun x => is.map (fun y => rep (mul x y))))
private def intersectAux : Nat → List Nat → List Nat → List Nat
  | 0, _, _ => []
  | _, [], _ => []
  | _, _, [] => []
  | n+1, x::xs, y::ys =>
    if x < y then intersectAux n xs (y::ys)
    else if y < x then intersectAux n (x::xs) ys
    else x::intersectAux n xs ys
private def intersect (xs ys : List Nat) : List Nat :=
  intersectAux (xs.length+ys.length) xs ys

def a : Nat := 2065
def b : Nat := 174944
def c : Nat := 30651
def d : Nat := 38818

def plane (r : Nat) : List Nat := span [1,r]
def productSpace (r s : Nat) : List Nat := span [1,r,s,mul r s]
def exceptional : List Nat := quot (plane a) (plane b)
def qc : List Nat := quot (productSpace a c) (productSpace b c)
def qd : List Nat := quot (productSpace a d) (productSpace b d)

def sumSpace (t : Nat) : List Nat := span [1,a,t,mul t b]
def incidence (W : List Nat) (r : Nat) : Bool :=
  (project W).any (fun w => W.contains (mul w r))
-- A nonzero coset modulo W, up to multiplying by either nonzero F3 scalar.
def cosetKey (W : List Nat) (x : Nat) : Nat :=
  (W.map (add x)).foldl min qsize
def lineKey (W : List Nat) (x : Nat) : Nat :=
  min (cosetKey W x) (cosetKey W (neg x))
def slopes (r : Nat) : List Nat := (project (plane r)).map
  (fun v => mul (if v=1 then r else 1) (inv v))
def extensionKeys (W : List Nat) (r : Nat) : List Nat :=
  let s := slopes r
  sortedUnique ((project W).flatMap (fun w => s.map (fun x => lineKey W (mul w x))))

def checkException (t : Nat) : Bool :=
  let W := sumSpace t
  let E := extensionKeys W c
  let F := extensionKeys W d
  W.length == 27 && !incidence W c && !incidence W d &&
    !(E.contains 0) && !(F.contains 0) && (intersect E F).isEmpty

-- Prime degree 11: Rabin's criterion requires X^(3^11)=X mod f and no
-- root over F3 (gcd with X^3-X). Values f(0),f(1),f(2) are 1,2,2.
theorem frobenius11 : pow 3 qsize = 3 := by decide +kernel

theorem noBaseRoots : ((List.range 3).map (fun x => (x^11+x^2+2*x+1)%3)) = [1,2,2] := by decide +kernel

theorem eachPlane : ([a,b,c,d].map (fun r => (plane r).length)) = [9,9,9,9] := by decide +kernel

theorem pairProductDims : ([productSpace a b, productSpace a c, productSpace a d,
    productSpace b c, productSpace b d, productSpace c d].map List.length) =
    [81,81,81,81,81,81] := by decide +kernel

theorem exceptionalList : exceptional = [1,1212,1213,1214,7525,21683,26568,62315,
    65485,84168,88883,102935,103999,111173,114479,116157] := by decide +kernel


#print axioms frobenius11
#print axioms noBaseRoots
#print axioms eachPlane
#print axioms pairProductDims
#print axioms exceptionalList
end RatioWitness46
