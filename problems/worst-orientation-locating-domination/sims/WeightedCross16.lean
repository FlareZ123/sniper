import Std

namespace WeightedCross16

-- A cross-edge is absent or oriented in exactly one direction.
inductive Arc where
  | absent | toRight | toLeft
  deriving DecidableEq, Repr

def Arc.present : Arc -> Bool
  | .absent => false
  | _ => true

def Arc.rightward : Arc -> Bool
  | .toRight => true
  | _ => false

def Arc.leftward : Arc -> Bool
  | .toLeft => true
  | _ => false

def bit (b : Bool) : Nat := if b then 1 else 0

def rowCost (a b c d : Bool) : Nat := bit (a != b) + bit (c != d)
def colCost (a b c d : Bool) : Nat := bit (a != c) + bit (b != d)

def cost (a b c d : Bool) : Nat := min (rowCost a b c d) (colCost a b c d)

def sep (a b c d : Arc) : Nat :=
  rowCost a.rightward b.rightward c.rightward d.rightward +
  colCost a.leftward b.leftward c.leftward d.leftward

-- Exact local lower bound for every allowed orientation, including absent edges.
theorem cost_lower (a b c d : Arc) :
    cost a.present b.present c.present d.present <= sep a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def orient (toRight p : Bool) : Arc :=
  if p then if toRight then .toRight else .toLeft else .absent

def direction (a b c d : Bool) : Bool := rowCost a b c d <= colCost a b c d

theorem orient_preserves (f p : Bool) : (orient f p).present = p := by
  cases f <;> cases p <;> decide

-- The lower bound is attained by choosing one direction for the whole crossing.
theorem cost_attained (a b c d : Bool) :
    let f := direction a b c d
    sep (orient f a) (orient f b) (orient f c) (orient f d) = cost a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem zero_iff_one_sided (a b c d : Bool) :
    cost a b c d = 0 <-> (a = b /\ c = d) \/ (a = c /\ b = d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem two_iff_diagonal (a b c d : Bool) :
    cost a b c d = 2 <-> a = d /\ b = c /\ a != b := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem one_iff_odd (a b c d : Bool) :
    cost a b c d = 1 <-> (bit a + bit b + bit c + bit d) % 2 = 1 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def patterns : List (Bool × Bool × Bool × Bool) :=
  [false, true].flatMap (fun a =>
    [false, true].flatMap (fun b =>
      [false, true].flatMap (fun c =>
        [false, true].map (fun d => (a,b,c,d)))))

def costs : List Nat := patterns.map (fun (a,b,c,d) => cost a b c d)

theorem cost_distribution : costs.length = 16 /\ costs.count 0 = 6 /\ costs.count 1 = 8 /\ costs.count 2 = 2 := by
  decide

-- The exact rational exponential-moment computation at x=1/5.
theorem moment_at_one_fifth : (6 : Nat)*25 + 8*5 + 2 = 12*16 := by decide

-- (12/25) * 5^(2/9) < 11/16, with powers cleared.
theorem chernoff_ratio_certificate : 25 * (12 : Nat)^9 * 16^9 < 11^9 * 25^9 := by decide

-- The logarithm lower bound at 11/16 yields 10/27 > 4/11.
theorem log_rate_certificate : (4 : Nat)*27 < 10*11 := by decide

-- Truncating exp(6/7) after degree four proves exp(6/7) > 7/3.
theorem exp_upper_log_certificate : (7 : Nat)*(7^4*24) < 3*(7^4*24 + 6*7^3*24 + 6^2*7^2*12 + 6^3*7*4 + 6^4) := by decide

-- Sum of pair-products is at most the squared arithmetic mean:
-- equivalent two-sample algebra, exact for any ordered list of integer-scaled weights.
theorem square_pair_bound (m sum sq pairs : Nat)
    (hm : 0 < m) (hs : sum*sum = sq + 2*pairs)
    (hc : sum*sum <= m*sq) : 2*m*pairs <= (m-1)*sum*sum := by
  have h1 : m*(sum*sum) = m*sq + 2*m*pairs := by
    rw [hs, Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm m 2]
  have h2 : m*(sum*sum) = (m-1)*(sum*sum) + sum*sum := by
    have h : m = m-1+1 := by omega
    calc
      m*(sum*sum) = (m-1+1)*(sum*sum) := congrArg (fun x => x*(sum*sum)) h
      _ = (m-1)*(sum*sum) + sum*sum := by rw [Nat.add_mul, Nat.one_mul]
  have he : (m-1)*sum*sum = (m-1)*(sum*sum) := Nat.mul_assoc ..
  omega

end WeightedCross16

#print axioms WeightedCross16.cost_lower
#print axioms WeightedCross16.orient_preserves
#print axioms WeightedCross16.cost_attained
#print axioms WeightedCross16.zero_iff_one_sided
#print axioms WeightedCross16.two_iff_diagonal
#print axioms WeightedCross16.one_iff_odd
#print axioms WeightedCross16.cost_distribution
#print axioms WeightedCross16.moment_at_one_fifth
#print axioms WeightedCross16.chernoff_ratio_certificate
#print axioms WeightedCross16.log_rate_certificate
#print axioms WeightedCross16.exp_upper_log_certificate
#print axioms WeightedCross16.square_pair_bound
