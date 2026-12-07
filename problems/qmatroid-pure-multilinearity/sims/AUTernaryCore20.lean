import Std

namespace AUTernaryCore20
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

-- [5 choose 2]_q, by the ten pivot choices in the RREF of a two-space.
def normalizedCount (q : Nat) : Nat :=
  q^6 + q^5 + q^4 + q^3 + q^4 + q^3 + q^2 + q^2 + q + 1

theorem normalizedOrbitIdentity (q : Nat) :
    normalizedCount q = 1 + (q^4 + q^2 + q) * (q^2 + q + 1) := by
  simp only [normalizedCount, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.pow_succ,
    Nat.pow_zero, Nat.one_mul, Nat.mul_assoc]
  ac_rfl

theorem ternaryNormalized : normalizedCount 3 = 1210 := by decide
theorem ternaryOrbits : (1210-1)/13 + 1 = 94 := by decide
theorem ternaryGaussian : 28 * normalizedCount 3 = 33880 := by decide
-- Counting row-support subspaces of dimensions 3 in widths 3, 4 and 5.
theorem impossible3 : 3^3-1 < 3^9-1 := by decide
theorem impossible4 : 3^4-1 < 40*(3^6-1) := by decide
theorem impossible5 : 3^5-1 < 1210*(3^3-1) := by decide

-- Coefficientwise arithmetic on nonnegative base-three polynomial encodings.
-- Only polynomial degrees <=12 are used. Polynomial long division by each
-- monic trial factor has at most 13 subtraction steps.
def negAdd : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a,b => (a%3+3-b%3)%3 + 3*negAdd n (a/3) (b/3)
def twice : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, a => (2*(a%3))%3 + 3*twice n (a/3)
def remAux (b d : Nat) : Nat → Nat → Nat
  | 0, a => a
  | k+1, a =>
    let t := a / 3^(d+k) % 3
    let v := if t==0 then 0 else if t==1 then b else twice 13 b
    remAux b d k (if t==0 then a else negAdd 13 a (v*3^k))
def trial (m p d : Nat) : Bool :=
  (List.range (3^d)).all fun a => remAux (3^d+a) d (m-d+1) p != 0
-- These are literal exhaustive monic-divisor tests, including the factor t.
theorem mod6 : trial 6 734 1 && trial 6 734 2 && trial 6 734 3 = true := by decide
theorem mod7 : trial 7 2198 1 && trial 7 2198 2 && trial 7 2198 3 = true := by decide
theorem mod8 : trial 8 6613 1 && trial 8 6613 2 && trial 8 6613 3 && trial 8 6613 4 = true := by decide
theorem mod9 : trial 9 19759 1 && trial 9 19759 2 && trial 9 19759 3 && trial 9 19759 4 = true := by decide
theorem mod10 : trial 10 59068 1 && trial 10 59068 2 && trial 10 59068 3 && trial 10 59068 4 && trial 10 59068 5 = true := by decide
theorem mod11 : trial 11 177158 1 && trial 11 177158 2 && trial 11 177158 3 && trial 11 177158 4 && trial 11 177158 5 = true := by decide
theorem mod12 : trial 12 531452 1 && trial 12 531452 2 && trial 12 531452 3 && trial 12 531452 4 && trial 12 531452 5 && trial 12 531452 6 = true := by decide

#print axioms normalizedOrbitIdentity
#print axioms ternaryNormalized
#print axioms ternaryOrbits
#print axioms ternaryGaussian
#print axioms impossible3
#print axioms impossible4
#print axioms impossible5
#print axioms mod6
#print axioms mod7
#print axioms mod8
#print axioms mod9
#print axioms mod10
#print axioms mod11
#print axioms mod12
end AUTernaryCore20
