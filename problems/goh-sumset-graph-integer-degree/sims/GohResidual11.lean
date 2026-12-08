import Std

namespace GohResidual11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem square_nonnegative (a : Int) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have h2 : a ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2

theorem residual_square (b s : Int) :
    144*(36*s*s-225*b*s+352*b*b) = (72*s-225*b)*(72*s-225*b)+63*b*b := by
  grind

theorem residual_positive (b s : Int) (hb : 0 < b) :
    0 < 36*s*s-225*b*s+352*b*b := by
  have h := residual_square b s
  have h1 := square_nonnegative (72*s-225*b)
  have h2 := Int.mul_pos hb hb
  grind

-- Quotient-level t may include a vertex's own coset.
theorem large_b_ratio (b c s t q : Int)
    (hb : 6 ≤ b) (hs : 0 < s) (ht : 0 ≤ t)
    (hk : 2*b+c-1 ≤ s) (hc : t ≤ c) (hq : s+t ≤ q) :
    32*b*t < 3*q*s := by
  have hp := residual_positive b s (by omega)
  have hbase := Int.mul_pos hs hs
  by_cases hsmall : 32*b ≤ 3*s
  · have h1 := Int.mul_le_mul_of_nonneg_right hsmall ht
    have h2 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hs)
    grind
  · have ha : 0 ≤ 32*b-3*s := by omega
    have h6 : 6*t ≤ 6*s-11*b := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left h6 ha
    have h2 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hs)
    grind

theorem large_q_small_b (b s t q : Int)
    (hb : 0 ≤ b) (hs : 0 < s) (_ht : 0 ≤ t) (hts : t ≤ s)
    (hq : 32*b < 3*q) : 32*b*t < 3*q*s := by
  have h1 := Int.mul_le_mul_of_nonneg_left hts (show 0 ≤ 32*b by omega)
  have h2 := Int.mul_lt_mul_of_pos_right hq hs
  grind

-- Kneser-derived lower bound for |C+C| and |C-C|: this is the minimum
-- over every divisor j of q of (2 ceil(c/j)-1) j.
def divisors (q : Nat) : List Nat :=
  (List.range' 1 q).filter (fun j => q % j == 0)

def lowerCC (q c : Nat) : Nat :=
  (divisors q).foldl (fun lo j => min lo ((2*((c+j-1)/j)-1)*j)) q

def powerTwo (q : Nat) : Bool := q &&& (q-1) == 0

-- Two conservative extra tests: q=10 has 2-torsion of size 2 < 4;
-- q=14 has 4-torsion of size 2 < 6.
def cliqueImpossible (q c u : Nat) : Bool :=
  c ≥ 2 && (((lowerCC q c - 1) * (2*(c-1)-u) > c*(c-1)) ||
    (q == 10 && c == 4 && u == 3) ||
    (q == 14 && c == 6 && u == 5))

def tUpper (q c u : Nat) : Nat :=
  min (min c u) (if lowerCC q c > u then c-1 else c)

def dUpper (h q c u : Nat) : Nat :=
  let d := min (h * tUpper q c u) (h*c-1)
  if cliqueImpossible q c u then min d (h*(c-1)-1) else d

-- For the universal 3/32 bound, enumerate every small b, q <= 53.
-- All q powers of two use the already established exponent-two bound.
abbrev Profile := Nat × Nat × Nat × Nat

def smallProfiles : List Profile :=
  (List.range' 1 5).flatMap fun b =>
    (List.range' 3 51).flatMap fun q =>
      if q%3 == 0 || powerTwo q || 32*b < 3*q then [] else
      (List.range' 1 q).filterMap fun c =>
        let s := 2*b+c-1
        if s < q && 32*b*(min c (q-s)) ≥ 3*q*s &&
          32*b*(tUpper q c (q-s)) ≥ 3*q*s then
          some (q,b,c,s)
        else none

-- Exactly three potentially larger profiles, including two order-five cases.
theorem small_profile_table : smallProfiles = [(5,1,1,2),(7,1,2,3),(5,2,1,4)] := by decide

-- All targets below 3N/32, multiplied by 6 so every value is integral.
-- The large-N analytic reduction leaves only these finite cases.
def target6 (N : Nat) : Nat :=
  max (if N%4 == 0 then N/2 else 0)
    (max (if N%5 == 0 then 3*(N/5)-3 else 0)
      (max (if N%7 == 0 then 4*(N/7)-2 else 0)
        (if N==5 then 2 else if N==7 then 3 else if N==10 then 4 else 0)))

def finiteNs : List Nat :=
  (List.range' 5 219).filter (fun N =>
    N%3 != 0 && (N%5 == 0 || N%7 == 0) && 32*target6 N < 18*N)

theorem finite_N_table : finiteNs =
  [5,7,10,14,20,25,28,35,40,49,50,55,56,65,70,77,91,98,112,119,133,154,161,182,196,203,217] := by decide

-- For a fixed quotient, s0 is the minimum allowed support size. All
-- upper bounds are monotone in the actual support size and valid at s0.
def quotientBound (N q : Nat) : Bool :=
  let h := N/q
  (List.range' 1 (q/2)).all fun b =>
    (List.range' 1 (q+1-2*b)).all fun c =>
      let s := 2*b+c-1
      let goal := target6 N*s
      let simple := 6*b*min (h*c-1) (h*(q-s))
      let equalityAllowed := N < 20 || (q == 5 && c == 1 && (b == 1 || b == 2)) ||
        (q == 7 && b == 1 && c == 2)
      simple < goal || (simple == goal && equalityAllowed) ||
        (let refined := 6*b*dUpper h q c (q-s)
         refined < goal || (refined == goal && equalityAllowed))

def orderBound (N : Nat) : Bool :=
  ((divisors N).filter (fun q => q ≥ 3 && !powerTwo q)).all (quotientBound N)

-- Shard the literal checks to keep kernel reduction bounded.
theorem small_N_1 : [5,7,10,14,20,25,28,35,40,49,50,55,56,65,70].all orderBound = true := by decide
theorem small_N_2 : [77,91,98,112,119,133,154].all orderBound = true := by decide
theorem small_N_3 : [161,182,196,203,217].all orderBound = true := by decide

#print axioms residual_square
#print axioms residual_positive
#print axioms large_b_ratio
#print axioms large_q_small_b
#print axioms small_profile_table
#print axioms finite_N_table
#print axioms small_N_1
#print axioms small_N_2
#print axioms small_N_3
end GohResidual11
