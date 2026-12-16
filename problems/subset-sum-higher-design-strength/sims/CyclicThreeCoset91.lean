import Std

/-! Exact scalar certificates for the cyclic 3-divisible two-deletion pair theorem.
The Fourier expansions, character order arguments, analytic binomial estimates,
and interpretation of finite coefficient vectors are mathematical bridges. -/
namespace CyclicThreeCoset91

-- A monomial in u, where u^3=1 and 1+u+u^2=0, expressed in basis 1,u.
def root : Nat → Int × Int
  | i => match i % 3 with
         | 0 => (1,0)
         | 1 => (0,1)
         | _ => (-1,-1)
def add (x y : Int × Int) : Int × Int := (x.1+y.1,x.2+y.2)
def smul (c : Int) (x : Int × Int) : Int × Int := (c*x.1,c*x.2)
def ch (zone t : Nat) : Nat := 3*zone+t%3
def phase (a : Nat) : Nat := a%3
def vexp (a : Nat) : Int := if a/3=1 then 1 else if a/3=2 then -1 else 0
def sumch (a b : Nat) : Nat := ch ((a/3+b/3)%3) (phase a+phase b)

-- A weighted T(a,b) term with scalar c * u^j * v^h.
structure Term where
  c : Int
  j : Nat
  h : Int
  a : Nat
  b : Nat
  deriving Repr

def mulDiff (c : Int) (j : Nat) (h : Int) (a b : Nat) : List Term :=
  [⟨c,j+1,h,a,b⟩,⟨-c,j+2,h,a,b⟩]

-- 3(u-u^2)L - 3(M'_1-M'_2) - 3v(u N'_2-u^2 N'_1)
-- + v(u-u^2)C'_{01} - (u-u^2)C'_{22}.
-- Primes are unnormalized Fourier sums (3 or 9 summands).
def terms : List Term :=
  mulDiff 3 0 0 (ch 0 1) (ch 0 2) ++
  mulDiff 3 2 0 (ch 0 1) (ch 0 1) ++
  mulDiff 3 1 0 (ch 0 2) (ch 0 2) ++
  ([0,1,2].flatMap fun t =>
    [⟨-3,0,0,ch 0 1,ch 1 t⟩,⟨3,0,0,ch 0 2,ch 1 t⟩,
     ⟨-3,1+2*t,1,ch 0 2,ch 2 t⟩,⟨3,2+2*t,1,ch 0 1,ch 2 t⟩]) ++
  ([0,1,2].flatMap fun t => [0,1,2].flatMap fun s =>
    mulDiff 1 (2*s) 1 (ch 1 t) (ch 2 s) ++
    mulDiff (-1) (t+s) 0 (ch 1 t) (ch 2 s))

-- Index 0..8 is f, 9..17 is g, 18..26 is H0, and v exponent is explicit.
def linearTerm (T : Term) (b : Nat) (h : Int) : Int × Int :=
  let mon (idx j : Nat) (e : Int) :=
    if b=idx && h=e then smul T.c (root j) else (0,0)
  add (add (mon T.a T.j T.h) (mon T.b T.j T.h))
      (add (add (mon (9+T.a) (T.j+phase T.b) (T.h+vexp T.b))
                (mon (9+T.b) (T.j+phase T.a) (T.h+vexp T.a)))
           (mon (18+sumch T.a T.b) T.j T.h))
def linearCoeff (b : Nat) (h : Int) : Int × Int :=
  terms.foldl (fun s t => add s (linearTerm t b h)) (0,0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem threeCosetCoefficientIdentity :
  ∀ (b : Fin 27) (e : Fin 5), linearCoeff b.val ((e.val : Int)-2)=(0,0) := by decide

-- All participating formal Laurent exponents are in [-2,2].
set_option maxRecDepth 10000 in
theorem allExponentsBounded : terms.all (fun t =>
  [-2,-1,0,1,2].contains t.h &&
  [-2,-1,0,1,2].contains (t.h+vexp t.a) &&
  [-2,-1,0,1,2].contains (t.h+vexp t.b)) = true := by decide

-- Floor and binomial-index margins for N odd >=121, even if 3 does not divide N.
theorem upperBinomialIndices (N k : Nat) (hN : 121 ≤ N)
    (hodd : N % 2 = 1) (hk : 2*k ≤ 3*N-3) :
    (k-6)/9 ≤ ((N+2)/3-2)/2 ∧
    (k-1)/9 ≤ ((N+2)/3-1)/2 ∧
    (k-2)/3+5 ≤ 2*N/3-1 ∧
    (k-1)/3+5 ≤ 2*N/3-1 := by omega

theorem pairFloorShort (k : Nat) (h : 12 ≤ k) :
    3 ≤ (k-2)/3-(k-6)/9 := by omega
theorem pairFloorLong (k : Nat) (h : 17 ≤ k) :
    4 ≤ (k-2)/3-(k-6)/9 := by omega
theorem pairFloorCentral (k : Nat) (h : 121 ≤ k) :
    5 ≤ (k-2)/3-(k-6)/9 := by omega
theorem singletonFloorShort (k : Nat) (h : 13 ≤ k) :
    3 ≤ (k-1)/3-(k-1)/9 := by omega
theorem singletonFloorLong (k : Nat) (h : 22 ≤ k) :
    5 ≤ (k-1)/3-(k-1)/9 := by omega

theorem lastFactor (N : Nat) (hN : 121 ≤ N) : 3*N ≤ 5*(2*N/3-5) := by omega

theorem pairGeom (h k u : Nat) (a : u ≤ 3*h) (b : u ≤ k-2*h+1)
    (c : 2*h ≤ k) : 5*u ≤ 3*(k+1) := by omega
theorem singletonGeom (h k u : Nat) (a : u ≤ 3*h) (b : u ≤ k-h+1)
    (c : h ≤ k) : 4*u ≤ 3*(k+1) := by omega

theorem singletonBudget (N k : Nat) (hk : 2*k ≤ 3*N-3) :
    9*N+8*k ≤ 21*N := by omega

theorem lowSingletonParity (N l : Nat) (h : N % 2 = 1) :
    (N : Int)-2-6*(l : Int) ≠ 0 ∧ (N : Int)-2-2*(l : Int) ≠ 0 := by omega

theorem smallSingletonRatio (N l : Nat) (hN : 121 ≤ N) (hl : l ≤ 7) :
    15*l ≤ 2*(N-2-l) := by omega

theorem lowShortMargins (N : Nat) (hN : 121 ≤ N) :
    N-2 > 109 ∧ 4*(N-8)>5*67 := by omega

-- The worst scalar coefficient budgets after the binomial product lower bounds.
theorem baseMargins :
    (121:Nat)^2*9 > 27*17*50 ∧
    (121:Nat)^2*81*10 > 81*15000 ∧
    (121:Nat)^3*243*2 > 135*375000 ∧
    (121:Nat)^2*9*4 > 63*22*250 ∧
    (121:Nat)^2*243*8 > 63*375000 := by decide

#print axioms threeCosetCoefficientIdentity
#print axioms allExponentsBounded
#print axioms upperBinomialIndices
#print axioms pairFloorShort
#print axioms pairFloorLong
#print axioms pairFloorCentral
#print axioms singletonFloorShort
#print axioms singletonFloorLong
#print axioms lastFactor
#print axioms pairGeom
#print axioms singletonGeom
#print axioms singletonBudget
#print axioms lowSingletonParity
#print axioms smallSingletonRatio
#print axioms lowShortMargins
#print axioms baseMargins
end CyclicThreeCoset91
