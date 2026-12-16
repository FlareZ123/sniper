import Std
namespace JacobiFiniteWitness12

-- All arithmetic below is on exact integers. The accompanying proof identifies
-- the three integer jet entries with a positive common multiple of T[p],
-- T[p]', and T[p]'' at the specified real evaluation point.

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def choose (n k : Nat) : Nat :=
  if k ≤ n then factorial n / (factorial k * factorial (n-k)) else 0

def falling (z d : Int) : Nat → Int
  | 0 => 1
  | k+1 => falling z d k * (z-d*(k : Int))

structure Jet where
  v : Int
  d : Int
  dd : Int
  deriving Repr

def add (p q : Jet) : Jet := ⟨p.v+q.v,p.d+q.d,p.dd+q.dd⟩
def scale (a : Int) (p : Jet) : Jet := ⟨a*p.v,a*p.d,a*p.dd⟩
def zero : Jet := ⟨0,0,0⟩

-- Jet of (x-1)^j (x+1)^k at x. Truncated Nat subtraction in
-- derivative exponents is harmless: the corresponding multiplier is zero.
def monoJet (x : Int) (j k : Nat) : Jet :=
  let u := x-1
  let v := x+1
  ⟨u^j*v^k,
   (j : Int)*u^(j-1)*v^k + (k : Int)*u^j*v^(k-1),
   ((j*(j-1) : Nat) : Int)*u^(j-2)*v^k +
   (2*j*k : Nat)*u^(j-1)*v^(k-1) +
   ((k*(k-1) : Nat) : Int)*u^j*v^(k-2)⟩

-- α=A/D, β=B/D. Jet of S_n=(2D)^n n! P_n^(α,β).
def jacobiJet (n : Nat) (A B D x : Int) : Jet :=
  (List.range (n+1)).foldl (fun acc j =>
    let k := n-j
    let c := (choose n j : Int)*falling (D*(n : Int)+A) D k*
             falling (D*(n : Int)+B) D j
    add acc (scale c (monoJet x j k))) zero

-- Input p(t)=(1-(C/H)t)^N. Jet of W=(2DH)^N(N!)^2 T[p].
def outputJet (N : Nat) (A B D C H x : Int) : Jet :=
  (List.range (N+1)).foldl (fun acc n =>
    let c := (choose N n : Int)*(-C)^n*(2*D*H)^(N-n)*
             ((factorial N / factorial n : Nat) : Int)^2
    add acc (scale c (jacobiJet n A B D x))) zero

def laguerre (J : Jet) : Int := J.d^2-J.v*J.dd

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem interior_pair_degree25 :
    laguerre (outputJet 25 (-33) 34 200 57 2000 4) < 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem interior_pair_degree28 :
    laguerre (outputJet 28 (-33) 34 200 29 1120 4) < 0 := by decide

-- Readable exact rational enclosure, with common positive scale M.
def scale28 : Int := (2*200*1120)^28*((factorial 28 : Nat) : Int)^2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem degree28_jet_bounds :
    let J := outputJet 28 (-33) 34 200 29 1120 4
    0 < scale28 ∧ scale28 < 600*J.v ∧ 500*J.v < scale28 ∧
      -scale28 < 2000*J.d ∧ 2000*J.d < scale28 ∧ scale28 < 20*J.dd := by decide

-- Strictly inside the A118 necessary region: -1/6 < alpha,beta, sum>0.
theorem parameter_region :
    (-(33:Rat)/200 > -1/6) ∧ (34:Rat)/200 > -1/6 ∧
      (-(33:Rat)/200 + 34/200 > 0) := by grind

#print axioms interior_pair_degree25
#print axioms interior_pair_degree28
#print axioms degree28_jet_bounds
#print axioms parameter_region
end JacobiFiniteWitness12
