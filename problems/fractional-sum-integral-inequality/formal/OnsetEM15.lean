import Std

/-! Independent finite certificate for the exact onset index in MO 230175.
The real Euler--Maclaurin, power-series and integral correspondence is proved
in the accompanying written review; this file recomputes the finite arithmetic
with a smaller, different parameter choice than the Python implementation.
No native_decide, custom axioms, sorry, or stored power/constant enclosures.
-/
namespace OnsetEM15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def S : Int := 2^128
structure Ivl where
  lo : Int
  hi : Int
  deriving Repr, DecidableEq

def cd (n d : Int) : Int := -((-n) / d)
def rN (n : Nat) : Rat := Rat.ofInt (Int.ofNat n)
def frac (n d : Int) : Rat := Rat.divInt n d
def iv (q : Rat) : Ivl :=
  ⟨q.num * S / Int.ofNat q.den, cd (q.num*S) (Int.ofNat q.den)⟩
def zero : Ivl := ⟨0,0⟩
def one : Ivl := ⟨S,S⟩
def add (x y : Ivl) : Ivl := ⟨x.lo+y.lo,x.hi+y.hi⟩
def sub (x y : Ivl) : Ivl := ⟨x.lo-y.hi,x.hi-y.lo⟩
def smul (x : Ivl) (q : Rat) : Ivl :=
  let u := x.lo*q.num
  let v := x.hi*q.num
  ⟨min u v / Int.ofNat q.den, cd (max u v) (Int.ofNat q.den)⟩
def mul (x y : Ivl) : Ivl :=
  let a := x.lo*y.lo
  let b := x.lo*y.hi
  let c := x.hi*y.lo
  let d := x.hi*y.hi
  ⟨min (min a b) (min c d) / S, cd (max (max a b) (max c d)) S⟩
def recip (x : Ivl) : Ivl := ⟨S*S/x.hi,cd (S*S) x.lo⟩
def grow (x : Ivl) (e : Int) : Ivl := ⟨x.lo-e,x.hi+e⟩
def growUp (x : Ivl) (e : Int) : Ivl := ⟨x.lo,x.hi+e⟩
def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1
def binom (n k : Nat) : Nat :=
  if k > n then 0 else ((List.range k).foldl (fun x i => x*(n-i)) 1) / fact k

def logTerms : Nat := 32
def expTerms : Nat := 24

def atanhLog (u v : Nat) : Ivl :=
  let y := iv (frac (Int.ofNat u) (Int.ofNat v))
  let yy := mul y y
  let (_, total) := (List.range logTerms).foldl (fun (t,acc) j =>
    (mul t yy, add acc (smul t (2 / rN (2*j+1))))) (y,zero)
  growUp total (iv (9 / (4*rN (2*logTerms+1)*rN (3^(2*logTerms+1))))).hi

def ln2 : Ivl := atanhLog 1 3

def rangeReduce (u v fuel : Nat) : Nat × Nat :=
  match fuel with
  | 0 => (v,0)
  | fuel+1 => if u < 2*v then (v,0) else
      let (w,k) := rangeReduce u (2*v) fuel
      (w,k+1)

def logPos (u v : Nat) : Ivl :=
  let (w,k) := rangeReduce u v 64
  add (smul ln2 (rN k)) (atanhLog (u-w) (u+w))

def expSmall (t : Ivl) : Ivl :=
  let (_,total) := (List.range expTerms).foldl (fun (p,acc) i =>
    let next := smul (mul p t) (1/rN (i+1))
    (next,add acc next)) (one,one)
  growUp total (iv (2 / (rN (2^(expTerms+1))*rN (fact (expTerms+1))))).hi

def powPos (u v : Nat) (e : Rat) : Ivl :=
  let t := smul (logPos u v) (e/64)
  let y := expSmall t
  (List.range 6).foldl (fun z _ => mul z z) y

def a : Rat := 500001/1000000
def b : Rat := 1-a
def m : Nat := 12
def p : Nat := 8
def jmax : Nat := 36
def targetN : Nat := 10816562870

def bernoulli (n : Nat) : List Rat :=
  (List.range n).foldl (fun xs i =>
    let k := i+1
    let sum := (List.range k).foldl (fun acc j => acc+rN (binom (k+1) j)*xs.getD j 0) 0
    xs ++ [-(sum/rN (k+1))]) [1]

def bern : List Rat := bernoulli (2*p)
def bernNorm : Rat :=
  (List.range (2*p+1)).foldl (fun acc k => acc+(rN (binom (2*p) k)*bern.getD k 0).abs) 0

def rising (s : Rat) (k : Nat) : Rat :=
  (List.range k).foldl (fun x i => x*(s+rN i)) 1

def zetaEM (s : Rat) (powers : List Ivl) : Ivl :=
  let mp := powers.getD (m-1) zero
  let total := (powers.take (m-1)).foldl add zero
  let first := add total (smul mp (rN m/(s-1)+1/2))
  let sum := (List.range p).foldl (fun acc i =>
    let k := i+1
    let q := bern.getD (2*k) 0 * rising s (2*k-1) /
      (rN (fact (2*k))*rN (m^(2*k-1)))
    add acc (smul mp q)) first
  let err := smul mp (bernNorm*(rising s (2*p)).abs /
    (rN (fact (2*p))*rN (m^(2*p-1))*(s+rN (2*p)-1)))
  grow sum err.hi

def powersA : List Ivl := (List.range m).map (fun i => recip (powPos (i+1) 1 a))
def powersB : List Ivl := (List.range m).map (fun i => powPos (i+1) 1 b)

def betaMoment (k : Nat) : Rat :=
  (List.range (k+1)).foldl (fun acc j =>
    let q := rN (binom k j * 2^j) / (rN (j+1)-a)
    if (k-j)%2=0 then acc+q else acc-q) 0

def betaPoly : Rat :=
  ((List.range jmax).foldl (fun (c,acc) k =>
    (c*(a+rN k)/rN (k+1),acc+c*betaMoment k/rN (3^k))) (1,0)).2

def betaError : Rat := (3/2)/(rN (3^jmax)*(1-a))
def betaI (pref : Ivl) : Ivl :=
  mul pref ⟨(iv (betaPoly-betaError)).lo,(iv (betaPoly+betaError)).hi⟩

def coeffs (za zm beta : Ivl) : Ivl × Ivl × Ivl :=
  (smul beta ((2*a-1)/a),
   smul (sub (smul za 2) one) (a/(a+1)),
   sub (smul zm (-2*a*(a*a+a+1)/((a+2)*(1-a)))) (iv (a*(a+1)/(2*(a+2)))))

def H (c aa b2 : Ivl) (n : Nat) (nb na : Ivl) : Ivl :=
  let corrected := add (add (mul c nb) aa) (smul b2 (1/rN n))
  let err := smul (recip na) (12/rN n)
  grow corrected err.hi

def hpair : Ivl × Ivl :=
  let (c,aa,b2) := coeffs (zetaEM a powersA) (zetaEM (a-1) powersB) (betaI (powPos 8 3 a))
  (H c aa b2 (targetN-1) (powPos (targetN-1) 1 b) (powPos (targetN-1) 1 a),
   H c aa b2 targetN (powPos targetN 1 b) (powPos targetN 1 a))

#eval bern
#eval bernNorm
#eval hpair

-- Check the finite argument ranges used by the analytic enclosure lemmas.
def powerArgs : List (Nat × Nat × Rat) :=
  ((List.range m).map (fun i => (i+1,1,a))) ++
  ((List.range m).map (fun i => (i+1,1,b))) ++
  [(8,3,a),(targetN-1,1,a),(targetN-1,1,b),
   (targetN,1,a),(targetN,1,b)]

def validArg (arg : Nat × Nat × Rat) : Bool :=
  let (u,v,e) := arg
  let (w,k) := rangeReduce u v 64
  let t := smul (logPos u v) (e/64)
  let result := powPos u v e
  decide (0 < v ∧ v ≤ u ∧ w = v*2^k ∧ w ≤ u ∧ u < 2*w ∧ k ≤ 64 ∧
          3*(u-w) ≤ u+w ∧ 0 < e ∧ e < 1 ∧
          0 ≤ t.lo ∧ t.lo ≤ t.hi ∧ 2*t.hi ≤ S ∧
          0 < result.lo ∧ result.lo ≤ result.hi)

theorem all_power_domains : powerArgs.length = 29 ∧ powerArgs.all validArg = true := by decide +kernel

theorem finite_series_domains :
  m = 12 ∧ p = 8 ∧ jmax = 36 ∧ logTerms = 32 ∧ expTerms = 24 ∧
  0 < (1-a) ∧ 0 < (a+rN (2*p)-1) ∧ 0 < (a-1+rN (2*p)-1) ∧
  bernNorm = (327039/170 : Rat) ∧ 0 < betaError := by decide +kernel

-- These are literal adjacent original indices and the required rational margins.
theorem parameter_rectangle : (1/2:Rat) ≤ a ∧ a ≤ (51/100:Rat) ∧ 20 ≤ targetN-1 := by decide +kernel

theorem adjacent_indices : targetN-1 = 10816562869 ∧ targetN = 10816562870 := by decide +kernel

theorem exact_margin :
  -41*S < hpair.1.lo*10^12 ∧ hpair.1.hi*10^12 < -40*S ∧
  19*S < hpair.2.lo*10^12 ∧ hpair.2.hi*10^12 < 20*S := by decide +kernel

#print axioms all_power_domains
#print axioms finite_series_domains
#print axioms parameter_rectangle
#print axioms adjacent_indices
#print axioms exact_margin

end OnsetEM15
