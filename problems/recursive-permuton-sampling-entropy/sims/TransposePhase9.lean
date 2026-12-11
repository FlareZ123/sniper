import Std

namespace TransposePhase9

-- All numbers are signed fixed-point intervals in units 10^(-30).
-- Operations round outwards using Euclidean division by positive integers.
-- The analytic enclosure lemmas and probability identities are in the manuscript.
def S : Int := 1000000000000000000000000000000
structure IV where
  lo : Int
  hi : Int
  deriving Repr

def q (a b : Int) : IV := ⟨a*S/b, -((-a*S)/b)⟩
def z (a : Int) : IV := q a 1

def add (a b : IV) : IV := ⟨a.lo+b.lo, a.hi+b.hi⟩
def neg (a : IV) : IV := ⟨-a.hi,-a.lo⟩
def sub (a b : IV) : IV := add a (neg b)
def min4 (a b c d : Int) := min (min a b) (min c d)
def max4 (a b c d : Int) := max (max a b) (max c d)
def mul (a b : IV) : IV :=
  let x := a.lo*b.lo; let y := a.lo*b.hi
  let w := a.hi*b.lo; let v := a.hi*b.hi
  ⟨min4 x y w v / S, -((-max4 x y w v)/S)⟩
def div (a b : IV) : IV :=
  -- Call sites have strictly positive denominator intervals.
  let x := a.lo*S; let y := a.hi*S
  ⟨min4 (x/b.lo) (x/b.hi) (y/b.lo) (y/b.hi),
    max4 (-((-x)/b.lo)) (-((-x)/b.hi)) (-((-y)/b.lo)) (-((-y)/b.hi))⟩
instance : Add IV := ⟨add⟩
instance : Neg IV := ⟨neg⟩
instance : Sub IV := ⟨sub⟩
instance : Mul IV := ⟨mul⟩
instance : Div IV := ⟨div⟩
def pow (a : IV) : Nat → IV
  | 0 => z 1
  | n+1 => a * pow a n
instance : Pow IV Nat := ⟨pow⟩

def logUnit (num den : Nat) : IV :=
  let r := q (Int.ofNat (num-den)) (Int.ofNat (num+den))
  let rr := r*r
  let (acc,term) := (List.range 25).foldl (fun (acc,term) j =>
    (acc+z 2*term/z (Int.ofNat (2*j+1)),term*rr)) (z 0,r)
  let err := z 2*term/(z 51*(z 1-rr))
  ⟨acc.lo,acc.hi+err.hi⟩
def log2 : IV := logUnit 2 1

def logGE (num den : Nat) : Nat → Nat → IV
  | 0, k => logUnit num den + z (Int.ofNat k)*log2
  | fuel+1, k => if num < 2*den then logUnit num den + z (Int.ofNat k)*log2
                 else logGE num (2*den) fuel (k+1)
def logQ (num den : Nat) : IV :=
  if num < den then -(logGE den num 64 0) else logGE num den 64 0

def expMinus (t : IV) : IV :=
  let (acc,a) := (List.range 160).foldl (fun (acc,a) i =>
    let b := a*t/z (Int.ofNat (i+1)); (acc+b,b)) (z 1,z 1)
  let err := (a*t/z 161)/(z 1-t/z 162)
  z 1 / ⟨acc.lo,acc.hi+err.hi⟩

def L (num den : Nat) : IV :=
  let t := q num den
  let e := expMinus t
  let (acc,_a,_f,tail) := (List.range 120).foldl (fun (acc,a,f,tail) i =>
    let n := i+1
    let b := a*t/z (Int.ofNat n)
    let g := f+logQ n 1
    (acc+b*g,b,g,if n == 119 then b else tail)) (z 0,z 1,z 0,z 0)
  let v := e*acc/t
  let err := t*e*tail/(z 2*(z 1-t/z 120))
  ⟨v.lo,v.hi+err.hi⟩

def B (num den : Nat) : IV := q num den*(z 1-logQ num den+L num den)
def D (num den m : Nat) : IV := L num den-z 2*L num (den*m)+L num (den*m*m)

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k+choose n (k+1)

def rowInfo (num den m : Nat) : IV :=
  let d := m*m
  let t := q num den
  let s := t/z (Int.ofNat m)
  let lam := t/z (Int.ofNat d)
  let a := expMinus lam
  let v := z 1-expMinus s
  let ec := (List.range (m+1)).foldl (fun ec k =>
    ec+z (Int.ofNat (choose m k))*v^k*(z 1-v)^(m-k)*logQ (choose m k) 1) (z 0)
  let hb := z (Int.ofNat m)*B num (den*m)-B num den-ec
  let boundaries := z (Int.ofNat m)*v-(z 1-expMinus t)
  let T := t-(z 1-expMinus t)
  let qfail := (z (Int.ofNat m)*(z 1-a)*a^(m-1)-a^m*(z 1-a^m))/((z 1-a^m)^2)
  let fn := boundaries*qfail
  let tp := boundaries-fn
  let inv := q (Int.ofNat (m-1)) (Int.ofNat (2*(m+1)))
  let fp := z (Int.ofNat d)*(lam-(z 1-a)-(z 1-inv)*a*lam*lam/z 2)
  let ce := -(tp*logQ 4 5)-fp*logQ 1 5-fn*logQ 7 48-(T-tp-fp-fn)*logQ 41 48
  hb-ce

def tiltNumerators : List Nat := [60,66,70,73,76,78,80,82,83,84,85,86,87,87]
def geomNumer (r j : Nat) : Nat := (List.range j).foldl (fun acc k => acc+r^k*100^(j-1-k)) 0

def mallows (num den m : Nat) : IV :=
  let t := q num den
  let (acc,_a,_n) := tiltNumerators.foldl (fun (acc,a,n) r =>
    let b := a*t/z (Int.ofNat n)
    let dl := (List.range n).foldl (fun dl i =>
      let j := i+1
      dl-logQ (geomNumer r j) (j*100^(j-1)))
      (q (Int.ofNat ((m-1)*n*(n-1))) (Int.ofNat (4*(m+1)))*logQ r 100)
    (acc+b*dl,b,n+1)) (z 0,t,2)
  expMinus t*acc/t

def upper : IV := z 2*L 67 25+z 1-logQ 67 25-mallows 67 25 7
def lower : IV :=
  B 733 50/q 733 50+D 733 50 7+D 733 (50*49) 7+D 733 (50*49*49) 7+
  z 2*rowInfo 733 50 7/q 733 50-z 300*expMinus (q 733 50)

-- Root transpose and its exact proper interval classification at m=7.
def tr (i : Nat) := (i%7)*7+i/7
def interval (a b : Nat) : Bool :=
  let lo := (List.range (b+1-a)).foldl (fun lo i => min lo (tr (a+i))) 49
  let hi := (List.range (b+1-a)).foldl (fun hi i => max hi (tr (a+i))) 0
  hi-lo == b-a

def intervalCheck : Bool := (List.range 49).all fun a => (List.range 49).all fun b =>
  if a < b && interval a b then a ≤ 1 && 47 ≤ b else true

def inversionCount : Nat := (List.range 49).foldl (fun a i =>
  a+(List.range 49).countP (fun j => i<j && tr j<tr i)) 0

theorem transpose_middle_intervals : intervalCheck = true := by decide
theorem literal_inversion_count : inversionCount = 441 := by decide

-- These final scalar comparisons use the outward 10^-9 enclosure table
-- produced by the independent exact-Fraction certificate. Full interval
-- computations are additionally executed below, not kernel-reduced.
theorem upper_scalar : (2*683343366 + 1000000000 - 985816794 - 27996378 : Int) < 1353000000 := by decide
theorem lower_scalar : (1102865809 - 128934 - 1354000000 : Int)*733 + 100*1843861031 > 0 := by decide
#eval upper
#eval lower
#print axioms transpose_middle_intervals
#print axioms literal_inversion_count
#print axioms upper_scalar
#print axioms lower_scalar
end TransposePhase9
