import Std

namespace HarmonicTriples54

-- Integer weights in units of 1/10000.  The only support above 20 is negative.
def weight : Nat → Int
  | 4 => 3181
  | 5 => -1595
  | 6 => 1594
  | 7 => -1119
  | 8 => 1118
  | 9 => -406
  | 10 => 405
  | 11 => -224
  | 12 => 223
  | 13 => -96
  | 14 => 95
  | 16 => -456
  | 17 => 528
  | 18 => -529
  | 19 => 587
  | 20 => -588
  | 72 => -436
  | _ => 0

def sign (n : Nat) : Int := if n % 2 = 0 then 1 else -1

def numerator (c a b : Nat) : Int :=
  sign c * ((a : Int) * (b : Int)) +
  sign a * ((c : Int) * (b : Int)) +
  sign b * ((c : Int) * (a : Int))

abbrev validInequality (c a b : Nat) : Prop :=
  (weight c + weight a + weight b) * ((c : Int) * (a : Int) * (b : Int))
    ≤ 10000 * numerator c a b

def edgeCheck (c d : Nat) : Bool :=
  if 4 ≤ c ∧ 1 ≤ d ∧ d < c ∧ c*c % d = 0 then
    decide (validInequality c (c+d) (c+c*c/d))
  else true

-- All possible edges with minimum denominator 4..20.
theorem finite_certificate : ∀ c : Fin 21, ∀ d : Fin 20,
    edgeCheck c.val d.val = true := by decide

theorem weight_sum : (List.range 73).foldl (fun s n => s + weight n) 0 = 2282 := by decide

theorem nonpositive_tail (n : Nat) (h : 20 < n) : weight n ≤ 0 := by
  unfold weight
  split <;> omega

theorem zero_tail (n : Nat) (h : 72 < n) : weight n = 0 := by
  unfold weight
  split <;> omega

-- Three distinct denominators in a reciprocal addition cannot include two odd ones.
theorem parity (c a b : Nat) (h : a*b = c*(a+b)) :
    (c%2=0 ∧ a%2=0) ∨ (c%2=0 ∧ b%2=0) ∨ (a%2=0 ∧ b%2=0) := by
  have hm : (a%2 * (b%2))%2 = (c%2 * ((a%2+b%2)%2))%2 := by
    calc
      (a%2 * (b%2))%2 = (a*b)%2 := (Nat.mul_mod a b 2).symm
      _ = (c*(a+b))%2 := congrArg (fun x => x%2) h
      _ = (c%2 * ((a%2+b%2)%2))%2 := by rw [Nat.mul_mod c (a+b) 2, Nat.add_mod a b 2]
  rcases Nat.mod_two_eq_zero_or_one c with hc|hc <;>
    rcases Nat.mod_two_eq_zero_or_one a with ha|ha <;>
    rcases Nat.mod_two_eq_zero_or_one b with hb|hb <;>
    simp [hc,ha,hb] at hm ⊢

-- Cleared numerator nonnegative for every edge, including all-even edges.
theorem nonnegative_numerator (c a b : Nat) (h : a*b = c*(a+b)) :
    0 ≤ numerator c a b := by
  have hi : ((a : Int) * (b : Int)) = (c : Int) * (a : Int) + (c : Int) * (b : Int) := by
    have h' := congrArg (fun x : Nat => (x : Int)) h
    simpa [Int.natCast_mul, Int.natCast_add, Int.mul_add] using h'
  have hap : 0 ≤ (c : Int) * (a : Int) := Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _)
  have hbp : 0 ≤ (c : Int) * (b : Int) := Int.mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _)
  have hp := parity c a b h
  rcases Nat.mod_two_eq_zero_or_one c with hc|hc <;>
    rcases Nat.mod_two_eq_zero_or_one a with ha|ha <;>
    rcases Nat.mod_two_eq_zero_or_one b with hb|hb <;>
    simp [hc,ha,hb] at hp <;>
    simp [numerator,sign,hc,ha,hb] <;> omega

-- Adjacent-pair and balanced-multiple identities used in the paper.
theorem adjacent_identity (m : Nat) :
    (m+1)*(m*(m+1)) = m*((m+1)+m*(m+1)) := by
  simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem triple_3split (m : Nat) : (4*m)*(12*m) = (3*m)*((4*m)+(12*m)) := by
  calc
    (4*m)*(12*m) = (4*12)*(m*m) := by ac_rfl
    _ = (3*(4+12))*(m*m) := by rfl
    _ = (3*m)*((4+12)*m) := by ac_rfl
    _ = (3*m)*((4*m)+(12*m)) := by rw [Nat.add_mul]

#print axioms finite_certificate
#print axioms weight_sum
#print axioms nonpositive_tail
#print axioms zero_tail
#print axioms parity
#print axioms nonnegative_numerator
#print axioms adjacent_identity
#print axioms triple_3split
end HarmonicTriples54
