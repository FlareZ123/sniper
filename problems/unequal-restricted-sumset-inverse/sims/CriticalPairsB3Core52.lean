import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

namespace CriticalPairsB352

-- Dense coefficient polynomials, ascending powers of a, then of u.
abbrev Uni := List Int
abbrev Poly := List Uni

def trim (p : Uni) : Uni := (p.reverse.dropWhile (· == 0)).reverse

def ua : Uni → Uni → Uni
  | [], q => q
  | p, [] => p
  | x::xs, y::ys => (x+y)::ua xs ys

def us (c : Int) (p : Uni) : Uni := p.map (c*·)

def um : Uni → Uni → Uni
  | [], _ => []
  | x::xs, q => ua (us x q) (0::um xs q)

def uz (p : Uni) : Bool := p.all (· == 0)

def pa : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | x::xs, y::ys => ua x y :: pa xs ys

def ps (c : Uni) (p : Poly) : Poly := p.map (um c)

def pm : Poly → Poly → Poly
  | [], _ => []
  | x::xs, q => pa (ps x q) ([]::pm xs q)

def pz (p : Poly) : Bool := p.all uz

def uneg (p : Uni) : Uni := us (-1) p

def peq (p q : Poly) : Bool := pz (pa p (ps [-1] q))

def upow (p : Uni) : Nat → Uni
  | 0 => [1]
  | n+1 => um p (upow p n)

def lin (k : Int) : Uni := [k,1]

def dBase : Uni := ([(-4 : Int),-3,-2,-1,0,1,2].map lin).foldl um [210]

def eBase : Uni := [20,-8,1]

structure Scaled where
  num : Poly
  d : Nat
  e : Nat
  deriving Repr

def con (p : Uni) : Scaled := ⟨[p],0,0⟩
def zero : Scaled := ⟨[],0,0⟩
def one : Scaled := con [1]

def den (p : Scaled) : Uni := um (upow dBase p.d) (upow eBase p.e)

def shift (p : Scaled) (d e : Nat) : Poly :=
  ps (um (upow dBase (d-p.d)) (upow eBase (e-p.e))) p.num

def add (p q : Scaled) : Scaled :=
  if pz p.num then q else if pz q.num then p else
  let d := max p.d q.d
  let e := max p.e q.e
  ⟨pa (shift p d e) (shift q d e),d,e⟩

def neg (p : Scaled) : Scaled := ⟨ps [-1] p.num,p.d,p.e⟩
def sub (p q : Scaled) : Scaled := add p (neg q)

def mul (p q : Scaled) : Scaled :=
  if pz p.num || pz q.num then zero else ⟨pm p.num q.num,p.d+q.d,p.e+q.e⟩

def eq (p q : Scaled) : Bool := pz (sub p q).num

-- Modulo a^2-8a+20, reduce by Horner on the ascending coefficient list.
def remStep (c : Int) (z : Int × Int) : Int × Int := (c-20*z.2,z.1+8*z.2)
def remE (p : Uni) : Int × Int := p.foldr remStep (0,0)
def eqE (p q : Scaled) : Bool :=
  p.e == 0 && q.e == 0 && (sub p q).num.all (fun c => remE c == (0,0))

-- Given l>0 and side 0 (X) or 1 (Y), the normalized row weight is
-- rising(N,l)*(i-y+/-l)/rising(i+1,l) or /rising(y+1,l).
def rising (p : Uni) (l : Nat) : Uni :=
  (List.range l).foldl (fun r k => um r (ua p [Int.ofNat k])) [1]

def wNumerator (j s l side : Nat) : Uni :=
  let diff : Int := Int.ofNat j-4-2*Int.ofNat s
  um (rising (lin (2-Int.ofNat j)) l) (lin (diff + if side == 0 then Int.ofNat l else -(Int.ofNat l)))

def wDenominator (j s l side : Nat) : Uni :=
  if side == 0 then rising (lin (-(Int.ofNat s))) l
  else rising [4-Int.ofNat j+Int.ofNat s] l

def wValid (t : (Nat × Nat × Nat × Nat) × Scaled) : Bool :=
  let (j,s,l,side) := t.1
  let w := t.2
  peq (ps (wDenominator j s l side) w.num) [um (wNumerator j s l side) (den w)]

abbrev Coeffs := List (List Scaled)

def coeff (C : Coeffs) (side j : Nat) : Scaled := (C[side]?.getD [])[j]?.getD zero

def weightLookup (W : List ((Nat × Nat × Nat × Nat) × Scaled)) (j s l side : Nat) : Scaled :=
  ((W.find? (fun t => t.1 == (j,s,l,side))).map Prod.snd).getD zero

-- Monomial reduction: adding l to the final exponent, with deficit h
-- below the leading degree, the first substitution is possible iff l>=h.
def redFuel (C : Coeffs) (side h : Nat) : Nat → Nat → Scaled
  | _, 0 => one
  | 0, _+1 => zero
  | fuel+1, l+1 => if l+1 < h then zero else
      (List.range (l+1)).foldl (fun r k => add r (mul (coeff C side (k+1)) (redFuel C side h fuel (l-k)))) zero

def red (C : Coeffs) (side h l : Nat) : Scaled := redFuel C side h l l

-- Direct recurrence for the coefficient of X^(a-1-s)Y^(3-j+s).
def equation (W : List ((Nat × Nat × Nat × Nat) × Scaled)) (C : Coeffs) (j s : Nat) : Scaled :=
  let base := mul (con (lin (Int.ofNat j-4-2*Int.ofNat s))) (coeff C 2 j)
  (List.range j).foldl (fun r k =>
    let l := k+1
    let f := coeff C 2 (j-l)
    let x := if s+1 ≤ l then mul (weightLookup W j s l 0) (red C 0 (s+1) l) else zero
    let y := if j-s ≤ l then mul (weightLookup W j s l 1) (red C 1 (j-s) l) else zero
    add r (mul f (add x y))) base

def rows (j : Nat) : List Nat := (List.range j).filter (fun s => j-3 ≤ s)

def rowsEq (W : List ((Nat × Nat × Nat × Nat) × Scaled)) (C : Coeffs)
    (j : Nat) (r : Scaled) (test : Scaled → Scaled → Bool) : Bool :=
  (rows j).all (fun s => test (equation W C j s) (if s+1 == j then r else zero))

end CriticalPairsB352
