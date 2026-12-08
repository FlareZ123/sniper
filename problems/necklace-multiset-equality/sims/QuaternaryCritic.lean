import Std

/- Finite arithmetic certificate for the quaternary necklace argument.
   The character-count, binomial, and split-pair bridges are proved in prose. -/
namespace QuaternaryCritic

def prod (xs : List Nat) : Nat := xs.foldl (· * ·) 1

def choose (n k : Nat) : Nat :=
  if k > n then 0 else prod ((List.range k).map (fun i => n - i)) /
    prod ((List.range k).map (· + 1))

def B (m l : Nat) : Int :=
  ((List.range (l / 4 + 1)).map fun j =>
    (-1 : Int)^j * (choose m j : Int) *
      (choose (m + (l - 4*j) - 1) (l - 4*j) : Int)).sum

def D2 (m l : Nat) : Nat :=
  2 * (((List.range (l / 2 + 1)).filter (fun j => j % 2 == 1)).map fun j =>
    choose m j * choose m (l - 2*j)).sum

def D4 (m l : Nat) : Int := B m l - (-1 : Int)^l * (choose (3*m) l : Int)

def divisors (n : Nat) : List Nat :=
  ((List.range n).map (· + 1)).filter (fun d => n % d == 0)

def phi (n : Nat) : Nat :=
  (((List.range n).map (· + 1)).filter (fun d => n.gcd d == 1)).length

def tail (m l : Nat) : Nat :=
  let ds := divisors (m.gcd l)
  ((ds.filter (fun e => e > 1 && e % 2 == 1)).map fun e =>
    phi (2*e) * D2 (2*m/e) (2*l/e)).sum +
  (ds.map fun f => phi (4*f) * (D4 (m/f) (l/f)).natAbs).sum

def check (m l : Nat) : Bool := D2 (2*m) (2*l) > tail m l

def row (m : Nat) : Bool := ((List.range (m-1)).map (· + 2)).all (check m)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_tail_bound : ((List.range 20).map (· + 2)).all row = true := by decide

theorem exceptional_rough_bound : D2 6 6 = 220 ∧ tail 3 3 = 212 := by decide

theorem large_cutoff (m : Nat) (hm : 22 ≤ m) : 6*27 < 8*(m-1) := by omega

theorem split_pair_scalar (m : Int) (hm : 5 ≤ m) :
    (3*m-2)*(3*m-3) ≤ 6*(m-2)*(2*m-1) := by
  have h : 0 ≤ m*(m-5) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem binomial_ratio_scalar (m l : Int) (hl : 2 ≤ l) (hu : l ≤ m) :
    4*m ≤ l*(3*m-l) := by
  have h : 0 ≤ (l-2)*(3*m-l) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem parity_separation (e f : Nat) (he : e % 2 = 1) : e ≠ 2*f := by omega

#print axioms finite_tail_bound
#print axioms exceptional_rough_bound
#print axioms large_cutoff
#print axioms split_pair_scalar
#print axioms binomial_ratio_scalar
#print axioms parity_separation
end QuaternaryCritic
