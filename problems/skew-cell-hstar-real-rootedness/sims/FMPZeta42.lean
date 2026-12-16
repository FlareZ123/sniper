import Std

namespace FMPZeta42

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 100000

-- Each ideal is a pair of prefix lengths with b <= a+c.
def BottomReady (s c a j : Nat) : Prop :=
  ∀ i : Nat, 1 ≤ i → i ≤ s → i + c ≤ j → i ≤ a

theorem bottom_ready_iff (s c a j : Nat) (hj : j ≤ s+c) :
    BottomReady s c a j ↔ j ≤ a+c := by
  constructor
  · intro h
    by_cases hn : j ≤ a+c
    · exact hn
    · have h1 := h (a+1) (by omega) (by omega) (by omega)
      omega
  · intro h i _ _ hij
    omega

-- Base B packs the coefficients of a row of the ideal lattice.
-- Horizontal prefix sums are convolution by 1+B+...+B^b.
-- Vertical prefix sums add rows before masking invalid final ideals.
def geom (B b : Nat) : Nat := (List.range (b+1)).foldl (fun x _ => B*x+1) 0

def zeta (B b c : Nat) (old : List Nat) : List Nat :=
  let q := geom B b
  let modulus := B^(b+1)
  ((old.foldl (fun (acc : Nat × Nat × List Nat) row =>
    let p := acc.1 + (row*q)%modulus
    (p, acc.2.1+1, (p % B^(min b (acc.2.1+c)+1))::acc.2.2)) (0,0,[])).2.2).reverse

def seed (s : Nat) : List Nat := 1 :: List.replicate s 0

def total (B : Nat) (rows : List Nat) : Nat := rows.sum % (B-1)

def ehrhartValues (B s b c m : Nat) : List Nat :=
  ((List.range m).foldl (fun (acc : List Nat × List Nat) _ =>
    let next := zeta B b c acc.1
    (next,total B next :: acc.2)) (seed s,[1])).2.reverse

def chooseStep (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => chooseStep n k * (n-k)/(k+1)
def choose (n k : Nat) : Nat := if k<=n then chooseStep n k else 0

def numerator (N : Nat) (e : List Nat) : List Int :=
  (List.range e.length).map (fun k =>
    (List.range (k+1)).foldl (fun h j => h+(-1:Int)^j*(choose (N+1) j : Int)*(e.getD (k-j) 0 : Int)) 0)

-- All intermediate digit sums and the total are at most 2070^44 < B-1.
def base : Nat := 2^544

theorem radix_safe : 2070^44 < base-1 := by decide

def eValues := ehrhartValues base 45 44 6 44

def hValues := numerator 89 eValues

-- Independent agreement with the frozen manuscript's coefficient formula.
def formula : List Int := (List.range 45).map (fun k =>
  (choose 45 k : Int)*choose 44 k - (if k=0 then 0 else (choose 50 (k-1) : Int)*choose 39 (k+1)))

theorem zeta_coefficients : hValues = formula := by decide +kernel

theorem endpoints : hValues.head! = 1 ∧ hValues.getD 44 0 = 45 := by decide +kernel

structure Jet where
  v : Int
  u : Int
  w : Int
  deriving DecidableEq, Repr

def reversedJet (a : List Int) (d x : Nat) : Jet :=
  ⟨ (List.range (d+1)).foldl (fun v k => v+a.getD k 0*(-1:Int)^(d-k)*(x:Int)^k) 0,
    (List.range d).foldl (fun u k => u+((d-k:Nat):Int)*a.getD k 0*(-1:Int)^(d-1-k)*(x:Int)^k) 0,
    (List.range (d-1)).foldl (fun w k => w+((d-k:Nat):Int)*((d-1-k:Nat):Int)*a.getD k 0*(-1:Int)^(d-2-k)*(x:Int)^k) 0 ⟩

def defect (j : Jet) : Int := j.u*j.u-j.v*j.w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
#eval (eValues.getD 0 0, eValues.getD 1 0, eValues.getD 2 0, hValues.getD 0 0, hValues.getD 44 0, reversedJet hValues 44 36)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_zeta_jet : reversedJet hValues 44 36 =
  ⟨-6834552339493441306813169771159283676611658471155612342977337887771,
    268380440155532380338512593579809202456734991413949957592642134556008,
    -52098984675685608737652586390498533470544392988778080478138245813022756⟩ := by decide +kernel

theorem negative_defect : defect (reversedJet hValues 44 36) < 0 := by
  rw [exact_zeta_jet]
  decide

#print axioms bottom_ready_iff
#print axioms radix_safe
#print axioms zeta_coefficients
#print axioms endpoints
#print axioms exact_zeta_jet
#print axioms negative_defect

end FMPZeta42
