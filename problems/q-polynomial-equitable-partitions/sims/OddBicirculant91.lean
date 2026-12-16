import Std

namespace OddBicirculant91

def smallPrimes : List Nat := [3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
def possiblePrimes : List Nat := [3, 5, 7, 13, 19]

def trialPrime (p : Nat) : Bool :=
  2 ≤ p && (List.range p).all (fun k => k < 2 || p % k != 0)

theorem smallPrimeList : (List.range 37).filter (fun p => 3 ≤ p && trialPrime p) = smallPrimes := by decide

def logTable : Nat → List Nat
  | 3 => [0, 0, 1]
  | 5 => [0, 0, 1, 3, 2]
  | 7 => [0, 0, 2, 1, 4, 5, 3]
  | 11 => [0, 0, 1, 8, 2, 4, 9, 7, 3, 6, 5]
  | 13 => [0, 0, 1, 4, 2, 9, 5, 11, 3, 8, 10, 7, 6]
  | 17 => [0, 0, 14, 1, 12, 5, 15, 11, 10, 2, 3, 7, 13, 4, 9, 6, 8]
  | 19 => [0, 0, 1, 13, 2, 16, 14, 6, 3, 8, 17, 12, 15, 5, 7, 11, 4, 10, 9]
  | 23 => [0, 0, 2, 16, 4, 1, 18, 19, 6, 10, 3, 9, 20, 14, 21, 17, 8, 7, 12, 15, 5, 13, 11]
  | 29 => [0, 0, 1, 5, 2, 22, 6, 12, 3, 10, 23, 25, 7, 18, 13, 27, 4, 21, 11, 9, 24, 17, 26, 20, 8, 16, 19, 15, 14]
  | 31 => [0, 0, 24, 1, 18, 20, 25, 28, 12, 2, 14, 23, 19, 11, 22, 21, 6, 7, 26, 4, 8, 29, 17, 27, 13, 10, 5, 3, 16, 9, 15]
  | _ => []

def root : Nat → Nat
  | 3 => 2
  | 5 => 2
  | 7 => 3
  | 11 => 2
  | 13 => 2
  | 17 => 3
  | 19 => 2
  | 23 => 5
  | 29 => 2
  | 31 => 3
  | _ => 0

def lg (p x : Nat) : Nat := ((logTable p)[x]?).getD 0

-- The explicitly supplied discrete logarithms are exact.  Since every
-- nonzero residue occurs, the listed root generates the multiplicative group.
def logTableOK (p : Nat) : Bool :=
  (logTable p).length == p &&
  ((List.range (p-1)).map (·+1)).all (fun x =>
    lg p x < p-1 && (root p)^(lg p x) % p == x)

theorem allLogTables : smallPrimes.all logTableOK = true := by decide

def square (p x : Nat) : Bool := lg p x % 2 == 0
def localBad (p x : Nat) : Bool :=
  0 < x && x+1 < p && square p x && square p (x+1) != square p 2

def nontrivCube (L k : Nat) : Bool := k % L != 0 && (3*k) % L == 0

def localPossible (p a : Nat) : Bool :=
  (List.range p).all (fun x => !localBad p x || nontrivCube (p-1) (a * lg p x))

theorem localPrimeReduction :
    smallPrimes.filter (fun p => (List.range (p-1)).any (localPossible p)) = possiblePrimes := by decide

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | p :: ps => let ss := subsets ps; ss ++ ss.map (p :: ·)

def parity (ps : List Nat) (f : Nat → Nat) : Nat := (ps.map f).sum % 2

def feasibleActive (ps : List Nat) : Bool :=
  !ps.isEmpty && parity ps (fun p => (p-1)/2) == 0 &&
  parity ps (fun p => lg p 2) == 0

def activeSets : List (List Nat) := (subsets possiblePrimes).filter feasibleActive

-- Every remaining nonempty real quadratic conductor with psi(2)=1.
theorem activeList : activeSets.length = 7 := by decide

def candidates : List Nat → List (List Nat)
  | [] => [[]]
  | p :: ps => (List.range (p-1)).flatMap (fun a => (candidates ps).map (a :: ·))

def charExp (L : Nat) : List Nat → List Nat → List Nat → Nat
  | p :: ps, a :: as, x :: xs => (L/(p-1))*a*lg p x + charExp L ps as xs
  | _, _, _ => 0

def legSum : List Nat → List Nat → Nat
  | p :: ps, x :: xs => lg p x + legSum ps xs
  | _, _ => 0

def allLegal : List Nat → List Nat → Bool
  | [], [] => true
  | p :: ps, x :: xs => 0 < x && x+1 < p && allLegal ps xs
  | _, _ => false

def allowed (ps xs : List Nat) : Bool :=
  allLegal ps xs && legSum ps xs % 2 == 0 &&
  legSum ps (xs.map (·+1)) % 2 == 1

def productExp (L : Nat) (ps as xs : List Nat) : Nat :=
  (charExp L ps as xs + charExp L ps as (xs.map (·+1))) % L

def goodOn (L : Nat) (ps : List Nat) (ws : List (List Nat)) (as : List Nat) : Bool :=
  match ws with
  | [] => false
  | w :: _ => ws.all (fun x => nontrivCube L (charExp L ps as x) &&
                                  productExp L ps as x == productExp L ps as w)

structure Witness where
  primes : List Nat
  order : Nat
  points : List (List Nat)
deriving Repr, DecidableEq

def witnesses : List Witness := [
  ⟨[3, 19], 18, [[1, 4], [1, 6]]⟩,
  ⟨[5, 13], 12, [[2, 8]]⟩,
  ⟨[3, 5, 7], 12, [[1, 2, 5], [1, 1, 2]]⟩,
  ⟨[3, 7, 13], 12, [[1, 3, 2], [1, 1, 3]]⟩,
  ⟨[5, 7, 19], 36, [[2, 1, 3], [1, 1, 6]]⟩,
  ⟨[7, 13, 19], 36, [[1, 2, 2], [1, 3, 7]]⟩,
  ⟨[3, 5, 13, 19], 36, [[1, 2, 8, 1]]⟩
]

-- Exact coverage, legality and denominator checks for the seven witnesses.
theorem witnessCoverage : activeSets.all (fun ps =>
    witnesses.any (fun w => w.primes == ps)) = true := by decide

theorem witnessLegal : witnesses.all (fun w =>
    w.points.all (allowed w.primes) &&
    w.primes.all (fun p => w.order % (p-1) == 0)) = true := by decide

-- Exhaust all characters on the remaining active prime factors.  The
-- second test is equality of the phase of chi(u(1+u)) at every witness;
-- this permits an arbitrary compensating phase on all inactive factors.
-- No use of native_decide or an external solver.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteCharacterObstruction : witnesses.all (fun w =>
    !(candidates w.primes).any (goodOn w.order w.primes w.points)) = true := by decide

-- For r>=37 the signed-cell count and character-sum bound conflict.
-- This is the exact polynomial gate (r-9)^2>16r, with no approximations.
theorem jacobiThreshold (r : Int) (hr : 37 ≤ r) :
    16*r < (r-9)*(r-9) := by
  have h : 0 ≤ (r-34)*r := Int.mul_nonneg (by omega) (by omega)
  have he : (r-9)*(r-9)-16*r = (r-34)*r+81 := by
    simp only [Int.sub_mul, Int.mul_sub]
    omega
  omega

-- Generic increment-comparison core.  Each index has at most one
-- forbidden comparison, so a third index connects a forbidden pair.
theorem oneMissingEdge {α β : Type} (f : α → β) (bad : α → α → Prop)
    (sym : ∀ i j, bad i j → bad j i)
    (uniq : ∀ i j k, bad i j → bad i k → j = k)
    (third : ∀ i j : α, i ≠ j → ∃ k : α, k ≠ i ∧ k ≠ j)
    (edge : ∀ i j, ¬bad i j → f i = f j) :
    ∀ i j, f i = f j := by
  classical
  intro i j
  by_cases h : i = j
  · rw [h]
  by_cases hb : bad i j
  · obtain ⟨k, hki, hkj⟩ := third i j h
    have hik : ¬bad i k := fun he => hkj (uniq i k j he hb)
    have hjk : ¬bad j k := fun he => hki (uniq j k i he (sym i j hb))
    exact (edge i k hik).trans (edge j k hjk).symm
  · exact edge i j hb

#print axioms smallPrimeList
#print axioms allLogTables
#print axioms localPrimeReduction
#print axioms activeList
#print axioms witnessCoverage
#print axioms witnessLegal
#print axioms finiteCharacterObstruction
#print axioms jacobiThreshold
#print axioms oneMissingEdge
end OddBicirculant91
