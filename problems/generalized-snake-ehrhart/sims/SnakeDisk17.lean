import Std

/- Exact arithmetic for the regular-snake root-disk review.
   Source: Lee--Vindas-Melendez--Wang arXiv:2411.18695v2, Theorem 4.8.
   r = number of L/R letters + 1; d = 2*r+2. The residual y is 2*t+r+3.
   Complex analysis (Rouche) and the Ehrhart binomial formula are explained
   in the accompanying manuscript, not asserted as Lean axioms. -/
namespace SnakeDisk17

-- Polynomials represented in ascending order, with padded addition.
def padd : List Int → List Int → List Int
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::padd as bs

def mulLinear (a : List Int) (c : Int) : List Int :=
  padd (a.map (· * c)) (0::a)

-- Pascal recursion with the conventional value zero outside 0 <= k <= n.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def delannoy (a b : Nat) : Nat :=
  (List.range (min a b + 1)).foldl
    (fun s k => s + choose a k * choose b k * 2^k) 0

def hj (r j : Nat) : Int := Int.ofNat (delannoy (r-j) j)

def summand (r j : Nat) : List Int :=
  let a := (List.range j).foldl
    (fun p i => mulLinear p (-(Int.ofNat (r+3+2*i)))) [hj r j]
  (List.range (r-j)).foldl
    (fun p i => mulLinear p (Int.ofNat (r+3+2*i))) a

def residual (r : Nat) : List Int :=
  (List.range (r+1)).foldl (fun p j => padd p (summand r j)) []

def parityOK (r : Nat) : Bool :=
  (List.range (r+1)).all fun i => i%2 == r%2 || (residual r)[i]! == 0

-- z=(y/(r+1))^2. Remove the factor y^(r%2), retaining the actual
-- integer scale (we do not assume a primitive polynomial).
def normalizedSquare (r : Nat) : List Int :=
  let q := residual r
  (List.range (r/2+1)).map fun i => q[2*i+r%2]! * (Int.ofNat (r+1))^(2*i)

-- Gaussian integers. If c=(a+bi)/D and the radius is e/D,
-- the integer polynomial D^n p((a+bi+w)/D) is used, |w|=e.
abbrev G := Int × Int

def ga (x y : G) : G := (x.1+y.1, x.2+y.2)
def gm (x y : G) : G := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)
def gp (x : G) : Nat → G
  | 0 => (1,0)
  | n+1 => gm x (gp x n)

def l1 (x : G) : Nat := x.1.natAbs+x.2.natAbs

def linf (x : G) : Nat := max x.1.natAbs x.2.natAbs

def squareNorm (x : G) : Nat := x.1.natAbs^2+x.2.natAbs^2

-- Coefficient of w^k in D^n p((c+w)/D) by the binomial theorem.
def translated (p : List Int) (c : G) (D : Nat) (k : Nat) : G :=
  (List.range p.length).foldl (fun s i =>
    if i < k then s else
      ga s (gm (p[i]! * Int.ofNat (choose i k * D^(p.length-1-i)),0)
               (gp c (i-k)))) (0,0)

-- Integer inequalities implying the Rouche certificate:
-- |c| > D+e; |A_0|+sum_{k>=2}|A_k|e^k < |A_1|e.
def outsideCertificate (r : Nat) (c : G) (D e : Nat) : Prop :=
  let p := normalizedSquare r
  let lhs := l1 (translated p c D 0) +
    (List.range (p.length-2)).foldl
       (fun s i => s + l1 (translated p c D (i+2)) * e^(i+2)) 0
  0 < D ∧ 0 < e ∧ (D+e)^2 < squareNorm c ∧
  lhs < linf (translated p c D 1)*e

instance (r : Nat) (c : G) (D e : Nat) : Decidable (outsideCertificate r c D e) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

-- Certificates for all seven finite remainder cases, independent of Schur.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem parity_10_16 : (List.range 7).all (fun i => parityOK (10+i)) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk10 : outsideCertificate 10 (-135, 150) 200 1 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk11 : outsideCertificate 11 (-15, 16) 20 1 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk12 : outsideCertificate 12 (-16, 17) 20 2 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk13 : outsideCertificate 13 (-17, 18) 20 2 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk14 : outsideCertificate 14 (-35, 37) 40 4 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk15 : outsideCertificate 15 (-18, 19) 20 1 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem disk16 : outsideCertificate 16 (-19, 20) 20 1 := by decide

-- Explicit Zeng witness polynomial, from the actual formula not an arbitrary
-- independently chosen polynomial.  r=11 is the word epsilon LRLRLRLRLR.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem zengPolynomial : normalizedSquare 11 =
  [881937874944,93960943239168,514535924367360,1587875965304832,
   1596786905972736,858174668144640] := by decide

#print axioms parity_10_16
#print axioms disk10
#print axioms disk11
#print axioms disk12
#print axioms disk13
#print axioms disk14
#print axioms disk15
#print axioms disk16
#print axioms zengPolynomial
end SnakeDisk17
