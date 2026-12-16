import Std

/- Exact integer coefficient certificate for a nonempty-even-partition
   counterexample to Bonneux--Kuijlaars Conjecture 6.7. -/
namespace LaguerreMixed77
abbrev P := List Int

def coeff (p : P) (k : Nat) : Int := p[k]?.getD 0

def sumI (xs : List Int) : Int := xs.foldl (· + ·) 0

def add (p q : P) : P :=
  (List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i)
def neg (p : P) : P := p.map (fun x => -x)
def sub (p q : P) : P := add p (neg q)
def scale (c : Int) (p : P) : P := p.map (fun x => c*x)
def mul (p q : P) : P :=
  (List.range (p.length+q.length-1)).map fun i =>
    sumI ((List.range (i+1)).map (fun j => coeff p j * coeff q (i-j)))
def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)
def trim (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def lin (k : Int) : P := [k,1]
def factors (ks : List Int) : P := ks.foldl (fun p k => mul p (lin k)) [1]

-- A polynomial in x whose coefficients are polynomials in a.
abbrev B := List P

def bcoeff (p : B) (k : Nat) : P := p[k]?.getD []
def badd (p q : B) : B :=
  (List.range (max p.length q.length)).map (fun i => add (bcoeff p i) (bcoeff q i))
def bscale (c : Int) (p : B) : B := p.map (scale c)
def bmul (p q : B) : B :=
  (List.range (p.length+q.length-1)).map fun i =>
    ((List.range (i+1)).map (fun j => mul (bcoeff p j) (bcoeff q (i-j)))).foldl add []
def bderiv (p : B) : B :=
  (List.range (p.length-1)).map (fun i => scale (Int.ofNat (i+1)) (bcoeff p (i+1)))
def btrim (p : B) : B := ((p.map trim).reverse.dropWhile (· == [])).reverse

def fact (n : Nat) : Nat := (List.range n).foldl (fun acc j => acc*(j+1)) 1
def binom (n k : Nat) : Nat := fact n / (fact k * fact (n-k))

-- n! L_n^(a)(s*x), s = ±1. The factor at coefficient k is binom(n,k).
def lag (n : Nat) (s : Int) : B :=
  (List.range (n+1)).map fun k =>
    scale ((-s)^k * Int.ofNat (binom n k)) (factors ((List.range (n-k)).map (fun j => Int.ofNat (k+j+1))))

def next (p : B) (twisted : Bool) : B := if twisted then badd (bderiv p) p else bderiv p

def col (n : Nat) (twisted : Bool) : List B :=
  let p := lag n (if twisted then -1 else 1)
  let q := next p twisted
  let r := next q twisted
  [p,q,r,next r twisted]

-- Signed sum over all four distinct column choices, using inversion count.
def inversions (i j k l : Nat) : Nat :=
  (([decide (i > j), decide (i > k), decide (i > l), decide (j > k), decide (j > l), decide (k > l)].map fun b => if b then 1 else 0).foldl (·+·) 0)
def det4 (cs : List (List B)) : B :=
  let ns := List.range 4
  let e (i j : Nat) : B := (cs[i]?.getD [])[j]?.getD []
  let ts := ns.flatMap fun i => ns.flatMap fun j => ns.flatMap fun k => ns.filterMap fun l =>
    if i == j || i == k || i == l || j == k || j == l || k == l then none
    else some (bscale ((-1 : Int)^(inversions i j k l)) (bmul (bmul (e i 0) (e j 1)) (bmul (e k 2) (e l 3))))
  btrim (ts.foldl badd [])

def F : B := [factors [1,3,4,4,6,7], scale 2 (factors [1,3,4,6,7]),
  scale (-1) (factors [1,4,6,7]), scale (-4) (factors [1,4,7]), [32,1,-1], scale 2 (lin 7), [1]]

def H : P := [-53769,-40895,-5504,2640,832,64]
def N : P := scale (-6) (mul (lin 1) [13,4])
def D : P := [-37,16,8]

-- Exact homogeneous substitution x = N(a)/D(a).
def hom (p : B) : P :=
  trim (((List.range p.length).map fun i => mul (mul (bcoeff p i) (pow N i)) (pow D (p.length-1-i))).foldl add [])

-- The three quotient polynomials are given in ascending coefficient order.
def Q0 : P := mul (lin 1) [-174061536,193658032,-267278374,-649574207,-127262175,191627232,82805664,-8638080,-9879168,-1099776,280576,69632,4096]
def Q1 : P := scale 2 (mul (lin 1) [1056216,2682854,6256681,2518169,-1251056,-880168,-62144,48320,10240,512])
def Q2 : P := scale (-2) (mul (lin 1) [55240,142218,63921,-16336,-13104,-1536,64])
def Q3 : P := scale (-24) [-1640,-463,-199,16,8]
def R3 : P := scale (-192) [-9491360,-7855673,-1970715,-87176,15976]

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem literal_mixed_wronskian : det4 [col 2 false,col 1 false,col 4 true,col 1 true] = bscale (-3) F := by decide
set_option maxHeartbeats 0 in
theorem collision0 : hom F = mul H Q0 := by decide
set_option maxHeartbeats 0 in
theorem collision1 : hom (bderiv F) = mul H Q1 := by decide
set_option maxHeartbeats 0 in
theorem collision2 : hom (bderiv (bderiv F)) = mul H Q2 := by decide
set_option maxHeartbeats 0 in
theorem exact_order3 : hom (bderiv (bderiv (bderiv F))) = add (mul H Q3) R3 := by decide

def eval (p : P) (a : Int) : Int := sumI ((List.range p.length).map fun i => coeff p i*a^i)
theorem interval_signs : eval H 3 = -71766 ∧ eval H 4 = 142075 := by decide

#print axioms literal_mixed_wronskian
#print axioms collision0
#print axioms collision1
#print axioms collision2
#print axioms exact_order3
#print axioms interval_signs
end LaguerreMixed77
