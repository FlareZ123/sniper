import Std

namespace CosetExtract57

def w (n : Nat) : Nat := n*n/4

def hneed (d : Nat) : Nat :=
  ((List.range (2*d+2)).find? (fun n => decide (d ≤ w n))).getD (2*d+2)

def ceilDiv (n k : Nat) : Nat := (n+k-1)/k

def costBound (d k : Nat) : Nat :=
  let h := hneed d
  if h ≤ k then h
  else if k < 2 then 2*d
  else max h (2*d-(2*w k-k))

def semiprimeRow (q r : Nat) : Bool :=
  let n := q*r/3+1
  let h := hneed (r-1)
  let k := ceilDiv n q
  let big := h + costBound (q-1) (ceilDiv (n-h) r)
  let b := costBound (r-1) k
  let small := if h ≤ k then 0 else b + costBound (q-1) (ceilDiv (n-b) (h-1))
  decide (q+r-2 ≤ n ∧ q-1 ≤ n-2*(r-1)-r ∧
          big ≤ q*r/5 ∧ small ≤ q*r/5)

-- Remaining small semiprimes; the (11,11) small-bin case is sharper below.
def primes : List Nat := [11,13,17,19,23,29]
def rows : List (Nat × Nat) := primes.flatMap fun q =>
  (primes.filter fun r => decide (q ≤ r ∧ (q,r) ≠ (11,11))).map fun r => (q,r)

theorem semiprime_checks : rows.length = 20 ∧
    rows.all (fun qr => semiprimeRow qr.1 qr.2) = true := by decide

theorem eleven_big : hneed 10 + costBound 10 (ceilDiv (41-hneed 10) 11) ≤ 24 := by decide

theorem eleven_small : w 4+w 4+w 3 ≥ 10 ∧ w 5+w 4 ≥ 10 ∧ w 6+w 2 ≥ 10 ∧
    11 + costBound 10 (ceilDiv (41-11) 6) ≤ 24 := by decide

theorem eleven_force : 41 > 7*4+4*3 ∧ 41 > 5+10*3 ∧ 41 > 6+10 := by decide

-- The semiprime estimates for r>=37 follow from (r-36)*r+27>=0.
-- Here the integer lower bound on ceil(r/3) implies w >= r-1.
theorem thirty_one : hneed 30 ≤ 31/3+1 := by decide

-- Exact scalar gates for the maximal-coset lift argument.
theorem lift_coefficients : 3*197*197 > 330*330 ∧
  352*19*19 > 165*(19*19+2*19+4) ∧
  902*19*19 > 165*(19*19+2*19+4) := by decide

-- A second check of the coefficient at m=N/3, and the large-m slope.
theorem same_lift_coefficients :
  4*(115-99)-55=9 ∧ 2*55-4*21=26 ∧ 92-66=26 := by decide

#print axioms semiprime_checks
#print axioms eleven_big
#print axioms eleven_small
#print axioms eleven_force
#print axioms thirty_one
#print axioms lift_coefficients
#print axioms same_lift_coefficients
end CosetExtract57
