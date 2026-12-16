import Std

namespace Agent115Quartic
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

-- Ascending ordinary polynomial coefficients and factorial-normalized weights.
def egf : List Nat := [320000000000,648000000000,336080000000,8160400000,80801000,402001,1002,1]
def weights : List Nat := [320000000000,648000000000,672160000000,48962400000,1939224000,48240120,721440,5040]
def input : List Int := [34,-69,71,-69,32]
def output : List Int := [10880000000000,-44712000000000,47723360000000,-3378405600000,62055168000]

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def toWeights (a : List Nat) (i : Nat := 0) : List Nat :=
  match a with
  | [] => []
  | c::cs => (c*factorial i)::toWeights cs (i+1)

def diagonal (g : List Nat) (a : List Int) : List Int :=
  List.zipWith (fun w c => Int.ofNat w * c) g a

theorem exact_weights : toWeights egf = weights := by decide

theorem exact_diagonal : diagonal weights input = output := by decide

theorem exact_degrees : egf.length = 8 ∧ egf.getLast? = some 1 ∧
    weights.length = 8 ∧ weights.all (· > 0) = true ∧
    input.length = 5 ∧ input.getLast? = some 32 ∧
    output.length = 5 ∧ output.getLast? = some 62055168000 := by decide

section Ring
variable {F : Type} [CommRing F]
def evalNat (cs : List Nat) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => (a:F) + x * evalNat as x

def evalInt (cs : List Int) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => (a:F) + x * evalInt as x

theorem egf_factor (x : F) : evalNat egf x = (1+x)^2*(200+x)^5 := by
  simp [egf, evalNat]
  grind

theorem input_formula (x : F) : evalInt input x = 34-69*x+71*x^2-69*x^3+32*x^4 := by
  simp [input, evalInt]
  grind

theorem output_sos (x : F) : 32 * evalInt output x =
    (18630000-38400000*x+1407669*x^2)^2 + 1083100000000 +
    137773060000*x^2 + 4233362439*x^4 := by
  simp [output, evalInt]
  grind

theorem input_signs : evalInt input (0:F) = 34 ∧ evalInt input (1:F) = -1 ∧
    evalInt input (2:F) = 140 := by
  simp [input_formula]
  grind

-- Cleared numerator of the reciprocal 3-by-3 Hankel determinant. No division
-- is hidden in this identity: the premises say exactly m_i*g_i=1.
def numerator (e1 e2 e3 e4 : F) : F :=
  3*e1^2*e2^2*e3^2-6*e2^3*e3^2+24*e1*e2^2*e3*e4-
  4*e1^2*e2^3*e4-18*e1^2*e3^2*e4

def det (m1 m2 m3 m4 : F) : F :=
  m2*m4+2*m1*m2*m3-m3^2-m1^2*m4-m2^3

theorem det_square (m1 m2 m3 m4 : F) : det m1 m2 m3 m4 =
    (m2-m1^2)*(m4-m2^2)-(m3-m1*m2)^2 := by
  unfold det
  grind

theorem cleared_numerator (e1 e2 e3 e4 : F) :
    e1^2*(2*e2)^2*(6*e3)^2 - (2*e2)^3*(6*e3)^2 +
    2*e1*(2*e2)^2*(6*e3)*(24*e4) -
    e1^2*(2*e2)^3*(24*e4) - e1^2*(6*e3)^2*(24*e4) =
    48 * numerator e1 e2 e3 e4 := by
  unfold numerator
  grind

-- An explicit Schur-complement decomposition for the quadratic moment form.
def momentForm (m1 m2 m3 m4 a b c : F) : F :=
  a^2 + 2*m1*a*b + m2*(b^2+2*a*c) + 2*m3*b*c + m4*c^2

theorem moment_sos (m1 m2 m3 m4 a b c : F) :
    (m2-m1^2)*momentForm m1 m2 m3 m4 a b c =
    (m2-m1^2)*(a+m1*b+m2*c)^2 +
    ((m2-m1^2)*b+(m3-m1*m2)*c)^2 + det m1 m2 m3 m4*c^2 := by
  unfold momentForm det
  grind
end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

theorem output_pos (x : F) : 0 < evalInt output x := by
  have h := output_sos x
  have hs : 0 ≤ (18630000-38400000*x+1407669*x^2)^2 := OrderedRing.sq_nonneg
  have h2 : 0 ≤ x^2 := OrderedRing.sq_nonneg
  have h4 : 0 ≤ (x^2)^2 := OrderedRing.sq_nonneg
  have h44 : x^4 = (x^2)^2 := by grind
  have ht2 : 0 ≤ 137773060000*x^2 := OrderedRing.mul_nonneg (by grind) h2
  have ht4 : 0 ≤ 4233362439*x^4 := by
    rw [h44]
    exact OrderedRing.mul_nonneg (by grind) h4
  grind

theorem moment_nonneg (m1 m2 m3 m4 a b c : F)
    (hA : 0 < m2-m1^2) (hD : 0 ≤ det m1 m2 m3 m4) :
    0 ≤ momentForm m1 m2 m3 m4 a b c := by
  have h := moment_sos m1 m2 m3 m4 a b c
  have h1 : 0 ≤ (m2-m1^2)*(a+m1*b+m2*c)^2 :=
    OrderedRing.mul_nonneg (by grind) OrderedRing.sq_nonneg
  have h2 : 0 ≤ ((m2-m1^2)*b+(m3-m1*m2)*c)^2 := OrderedRing.sq_nonneg
  have h3 : 0 ≤ det m1 m2 m3 m4*c^2 :=
    OrderedRing.mul_nonneg hD OrderedRing.sq_nonneg
  by_cases hm : momentForm m1 m2 m3 m4 a b c < 0
  · have hp := OrderedRing.mul_lt_mul_of_pos_left hm hA
    grind
  · grind

-- Single balancing transfer used in the normalized Muirhead comparison.
-- Each exponent gap in the proof is 2 or 3 (or a chain of those).
theorem balance_gap2 (x y : F) : 0 ≤ x^2+y^2-2*x*y := by
  have h : 0 ≤ (x-y)^2 := OrderedRing.sq_nonneg
  grind

theorem balance_gap3 (x y : F) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ x^3+y^3-x^2*y-x*y^2 := by
  have h : 0 ≤ (x-y)^2*(x+y) := OrderedRing.mul_nonneg OrderedRing.sq_nonneg (by grind)
  grind
end Ordered

#print axioms exact_weights
#print axioms exact_diagonal
#print axioms exact_degrees
#print axioms egf_factor
#print axioms input_formula
#print axioms output_sos
#print axioms input_signs
#print axioms det_square
#print axioms cleared_numerator
#print axioms moment_sos
#print axioms output_pos
#print axioms moment_nonneg
#print axioms balance_gap2
#print axioms balance_gap3
end Agent115Quartic
