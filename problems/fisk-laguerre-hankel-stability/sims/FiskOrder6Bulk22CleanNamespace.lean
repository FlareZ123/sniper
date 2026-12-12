import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def List.sniperGetD {α : Type} : List α → Nat → α → α
  | [], _, d => d
  | a :: _, 0, _ => a
  | _ :: xs, n+1, d => List.sniperGetD xs n d

namespace FiskOrder6Bulk22Clean
local instance (priority := 2000) : BEq Int := ⟨fun a b => @decide (a = b) (Int.decEq a b)⟩
-- Exact nonnegative rational arithmetic; comparison by cross products.
abbrev Q := Nat × Nat
def q (n : Nat) : Q := (n,1)
def frac (a b : Nat) : Q := (a,b)
def qa (a b : Q) : Q := (a.1*b.2+b.1*a.2,a.2*b.2)
def qm (a b : Q) : Q := (a.1*b.1,a.2*b.2)
def qd (a b : Q) : Q := (a.1*b.2,a.2*b.1)
def qp (a : Q) (n : Nat) : Q := (a.1^n,a.2^n)
def qlt (a b : Q) : Bool := decide (a.1*b.2 < b.1*a.2)
def qmax (a b : Q) : Q := if qlt a b then b else a
def qmin (a b : Q) : Q := if qlt a b then a else b
infixl:65 " +. " => qa
infixl:70 " *. " => qm
infixl:70 " /. " => qd
infixr:75 " ^. " => qp

-- Untrusted square-root guesses; exact checked squares below certify bounds.
def sqrtAux (n lo hi : Nat) : Nat → Nat
  | 0 => lo
  | fuel+1 => if hi <= lo+1 then lo else
      let mid := (lo+hi)/2
      if mid*mid <= n then sqrtAux n mid hi fuel else sqrtAux n lo mid fuel
def isqrt (n : Nat) : Nat := sqrtAux n 0 (n+1) 32

-- The interval [j/100,(j+1)/100] covers z. Each bound is rational.
def row (j : Nat) : Bool :=
  let l := frac j 100
  let h := frac (j+1) 100
  let w2l := isqrt (10000+j*j)
  let w2h := isqrt (10000+(j+1)^2)+1
  let wl := isqrt (100*w2l)
  let l2 := qmax (q 1000000) (frac (1812^2*j) 100)
  let ll := isqrt (l2.1 / l2.2)
  let b1 := q 11 *. frac w2h 100
  let b2 := q 11 *. (q 1+.h^.2) *. (q 12+.q 2*.qmin h (q 1)) +. q 1
  let err := frac 72 1812 +. q 2972*.frac w2h 100/.l2 +.
    q 5730*.b2*.(q 1+.b1+.b2)/.(l2*.q ll*.frac wl 100*.(frac w2l 100+.l))
  decide (w2l^2 <= 10000+j*j ∧ w2h^2 > 10000+(j+1)^2 ∧
          wl^2 <= 100*w2l ∧ ll^2*l2.2 <= l2.1 ∧ 0 < wl ∧ 0 < ll) &&
    qlt err (frac 1 5)

theorem bulk_grid : (List.range 700).all row = true := by decide

theorem riccati_constants :
  qlt (frac 13 5*.frac 33 14/.frac 37 50+.frac 1 10) (frac 42 5) = true ∧
  qlt ((frac 42 5)^.2+.frac 25 4+.frac 78 5) (q 93) = true ∧
  qlt ((frac 4 5+.frac 279 1000)^.2+.frac 25 4+.frac 1 3+.frac 2511 1000) (q 11) = true ∧
  qlt ((q 2*.frac 4 5*.q 22+.frac 484 1000+.q 308)/.frac 3 5) (q 573) = true := by decide

theorem elementary_sectors :
  qlt (frac 1 324 *. (q 1+.frac 1 (324^2))) (frac 1 (17^2)) = true ∧
  qlt (frac 36 31+.q 6*.(frac 1 324+.frac 1 17)) (frac 157 100) = true ∧
  qlt (frac 8 14+.frac 7 324) (frac 157 100) = true ∧
  qlt (frac 7 6+.frac 112 (6*324)) (frac 5 4) = true ∧
  qlt (frac 13 12) (frac 5 4) = true ∧
  qlt (frac 1 (12*6^6)) (frac 7 32) = true ∧
  qlt (frac 1 5 +. (frac 21 100)^.3 /. q 6) (frac 21 100) = true ∧
  qlt (q 3*.frac 21 100+.frac 112 250000) (frac 157 200) = true := by decide

-- Exact integer polynomial coefficient lists, in ascending degree.
abbrev P := List Int
def trim (p : P) : P := (p.reverse.dropWhile (fun x => x == 0)).reverse
def pa (p q : P) : P := trim ((List.range (max p.length q.length)).map
  (fun i => p.sniperGetD i 0 + q.sniperGetD i 0))
def ps (c : Int) (p : P) : P := trim (p.map (c * ·))
def pm (p q : P) : P := trim ((List.range (p.length+q.length)).map
  (fun i => ((List.range (i+1)).map (fun j => p.sniperGetD j 0 * q.sniperGetD (i-j) 0)).sum))
def pp (p : P) : Nat → P | 0 => [1] | n+1 => pm p (pp p n)
def pd (p : P) : P := trim ((List.range p.length).map (fun i => Int.ofNat (i+1)*p.sniperGetD (i+1) 0))
def p2 (p : P) : P := trim (p.flatMap (fun x => [x,0]))

-- B_r(s)=2^r r! P_r(s). This recurrence is exactly the Euler-derivative
-- recurrence for the second Riccati correction, with denominators cleared.
def br : Nat → P
  | 0 => [99,2,-5]
  | n+1 => pa (pm [-(2*Int.ofNat n+1),-1] (br n))
                (pm [0,2,-2] (pd (br n)))
def fact : Nat → Nat | 0 => 1 | n+1 => (n+1)*fact n
def d (n : Nat) : Nat := 2^n * fact n

def T : P := [1,0,-1]
def Z0 : P := [-2,0,-2]
def R10 : P := [-1,2,-1]
def Ru : Nat → List P
  | 0 => [[1]]
  | 1 => [R10,[4]]
  | _ => [pa (pm Z0 R10) (ps (-1) (pm T T)), ps 4 (pa Z0 R10), [16]]

def coeff (i j k : Nat) : P := ((List.range (k+1)).map
  (fun l => pm ((Ru i).sniperGetD l []) ((Ru j).sniperGetD (k-l) []))).foldl pa []

def V (i j : Nat) : P := ((List.range (i+j+1)).map (fun k =>
  ps ((if k%2=0 then 1 else -1) * Int.ofNat (d 5 / d (k+1)))
    (pm (coeff i j k) (p2 (br (k+1)))))).foldl pa []

-- Each q8 is 8 times the claimed degree-eight numerator of the normalized
-- second-correction entry (the common factor is 1/(C^2 p^2)).
def q8 : Nat → Nat → P
  | 0,0 => [-99,198,-196,194,-118,42,4,-50,25]
  | 0,1 => [-198,198,0,-194,236,-126,-16,250,-150]
  | 0,2 => [-198,198,0,194,-264,266,104,-850,550]
  | 1,1 => [-495,198,-196,194,-534,266,-76,-850,725]
  | 1,2 => [-594,198,0,-194,652,-462,144,2250,-2250]
  | _,_ => [-891,198,-196,194,-950,714,-348,-5010,5905]

def checkPoly (i j : Nat) : Bool :=
  pm (ps (Int.ofNat (d 5)) (q8 i j)) (pm [1,2,1] (pp T (i+j-2))) ==
  ps 2 (pm (V i j) (pp T (2-(i+j))))

theorem second_correction_coefficients :
  checkPoly 0 0 = true ∧ checkPoly 0 1 = true ∧ checkPoly 0 2 = true ∧
  checkPoly 1 1 = true ∧ checkPoly 1 2 = true ∧ checkPoly 2 2 = true := by decide

def norm8 (i j : Nat) : Nat := ((q8 i j).map Int.natAbs).sum

theorem second_correction_row_norm :
  norm8 0 0+norm8 0 1+norm8 0 2 < 8*2972 ∧
  norm8 0 1+norm8 1 1+norm8 1 2 < 8*2972 ∧
  norm8 0 2+norm8 1 2+norm8 2 2 < 8*2972 := by decide

#print axioms bulk_grid
#print axioms riccati_constants
#print axioms elementary_sectors
#print axioms second_correction_coefficients
#print axioms second_correction_row_norm
end FiskOrder6Bulk22Clean
