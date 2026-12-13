import Std

/-! Exact arithmetic of the Thawinrak Conjecture 6.3 counterexample.
The geometric Ehrhart identity and real Laguerre inequality are proved in prose.
No external libraries, axioms, sorry, or native_decide. -/
namespace PolymatroidCounterexample31
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def rowAux (n k : Nat) (v : Nat) : Nat → List Nat
  | 0 => [v]
  | fuel+1 => v :: rowAux n (k+1) (v*(n-k)/(k+1)) fuel

def binomialRow (n : Nat) : List Nat := rowAux n 0 1 n



def T (s N : Nat) : List Int :=
  0 :: List.zipWith (fun a b => (Int.ofNat a)*(Int.ofNat b))
                    (binomialRow (s+1)).tail (binomialRow (N-s-2))

def add : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def sub (p q : List Int) : List Int := add p (q.map Int.neg)

def J (a b : Nat) : List Int :=
  List.zipWith (fun a b => (Int.ofNat a)*(Int.ofNat b)) (binomialRow a) (binomialRow b)

-- Classes 561,600,3 and one unrestricted slack coordinate. N=1165.
def H : List Int :=
  let j := J 560 603
  let base := sub j (0 :: j)
  let high := (List.range 4).foldl (fun p s => add p (T (600+s) 1165)) base
  (List.range 3).foldl (fun p s => sub p (T s 1165)) high

-- Homogeneous Horner: for degree d, returns (v^d P(u/v),
-- v^(d-1) P'(u/v), v^(d-2) P''(u/v)), and the current denominator power.
def evalStep (u v : Int) (state : Int × Int × Int × Int) (h : Int) : Int × Int × Int × Int :=
  let (a,b,c,p) := state
  let q := p*v
  (a*u+h*q,b*u+a,c*u+2*b,q)

def evaluate (p : List Int) (u v : Int) : Int × Int × Int × Int :=
  (p.reverse.tail).foldl (evalStep u v) (p.getLastD 0,0,0,1)

-- The exact reciprocal polynomial H.reverse is used, not an approximated list.
def test : Int × Int × Int × Int := evaluate H.reverse (-120341) 79524000

theorem literal_degree : H.length = 565 := by decide

theorem literal_constant : H.headD 0 = 1 := by decide

theorem leading_positive : H.getLastD 0 > 0 := by decide

theorem negative_laguerre :
  let (a,b,c,_) := test
  b*b-a*c < 0 := by decide

#print axioms literal_degree
#print axioms literal_constant
#print axioms leading_positive
#print axioms negative_laguerre
end PolymatroidCounterexample31
