import Std

/-! Exact finite coefficient certificate for Agent25's degree-48 residue branch.
This verifies the three displayed coefficient congruences at one integral
triple of four quadratic polynomials each. It does NOT prove an infinite
3-adic lift, a global polynomial solution, or the original MO conjecture. -/
namespace Degree48FiniteCertificate

abbrev Triple := Vector Nat 3
abbrev Quad := Vector Triple 4

def A : Quad := #v[
  #v[174736621345,148088770008,12969090857],
  #v[94548911251,211318348090,1367850054],
  #v[21835680595,103819405891,44233963440],
  #v[90163497616,154337253772,57402309073]]
def B : Quad := #v[
  #v[226660572376,236732654812,162557563870],
  #v[124188442512,162600960513,76924799593],
  #v[170345045217,163408288332,145586218949],
  #v[197298043736,253026885940,225348578237]]
def C : Quad := #v[
  #v[3055138557,181174081165,269108500888],
  #v[46189921278,31669116393,65895398364],
  #v[6691216425,54319913779,181990404860],
  #v[190614911266,8090282586,48024027828]]

def sum3 (f : Fin 3 -> Nat) : Nat := f 0 + f 1 + f 2
def sum4 (f : Fin 4 -> Nat) : Nat := f 0 + f 1 + f 2 + f 3

-- Literal coefficient of the product of three degree-at-most-two polynomials.
-- The sum runs over all 27 ordered triples of exponents, without truncation.
def coeff3 (a b c : Triple) (d : Nat) : Nat :=
  sum3 (fun i => sum3 (fun j => sum3 (fun k =>
    if i.val + j.val + k.val = d then a[i] * b[j] * c[k] else 0)))

def products (a b c : Quad) (d : Nat) : Nat :=
  sum4 (fun i => coeff3 a[i] b[i] c[i] d)

def sh (s : Nat) (f : Nat -> Nat) (d : Nat) : Nat :=
  if s <= d then f (d - s) else 0

-- The three left sides, before subtracting the constant right sides.
def lhs0 (a b c : Quad) (d : Nat) : Nat :=
  products a a a d + 3 * sh 2 (products b b b) d +
  9 * sh 1 (products c c c) d + 18 * sh 1 (products a b c) d
def lhs1 (a b c : Quad) (d : Nat) : Nat :=
  products a a c d + sh 1 (products a b b) d + 3 * sh 1 (products b c c) d
def lhs2 (a b c : Quad) (d : Nat) : Nat :=
  products a a b d + 3 * products a c c d + 3 * sh 1 (products b b c) d

def rhs0 (d : Nat) : Nat := if d = 0 then 4 else 0
def rhs1 (d : Nat) : Nat := if d = 0 then 1 else 0

theorem coeff3_support (a b c : Triple) (d : Nat) (h : 7 <= d) :
    coeff3 a b c d = 0 := by
  have h0 : Not (0 = d) := by omega
  have h1 : Not (1 = d) := by omega
  have h2 : Not (2 = d) := by omega
  have h3 : Not (3 = d) := by omega
  have h4 : Not (4 = d) := by omega
  have h5 : Not (5 = d) := by omega
  have h6 : Not (6 = d) := by omega
  simp [coeff3, sum3, h0, h1, h2, h3, h4, h5, h6]

theorem products_support (a b c : Quad) (d : Nat) (h : 7 <= d) :
    products a b c d = 0 := by
  simp [products, sum4, coeff3_support _ _ _ _ h]

theorem lhs0_support (a b c : Quad) (d : Nat) (h : 9 <= d) : lhs0 a b c d = 0 := by
  have hd : 7 <= d := by omega
  have h1 : 7 <= d - 1 := by omega
  have h2 : 7 <= d - 2 := by omega
  have hs1 : 1 <= d := by omega
  have hs2 : 2 <= d := by omega
  simp [lhs0, sh, hs1, hs2, products_support _ _ _ _ hd,
    products_support _ _ _ _ h1, products_support _ _ _ _ h2]

theorem lhs1_support (a b c : Quad) (d : Nat) (h : 8 <= d) : lhs1 a b c d = 0 := by
  have hd : 7 <= d := by omega
  have h1 : 7 <= d - 1 := by omega
  have hs1 : 1 <= d := by omega
  simp [lhs1, sh, hs1, products_support _ _ _ _ hd, products_support _ _ _ _ h1]

theorem lhs2_support (a b c : Quad) (d : Nat) (h : 8 <= d) : lhs2 a b c d = 0 := by
  have hd : 7 <= d := by omega
  have h1 : 7 <= d - 1 := by omega
  have hs1 : 1 <= d := by omega
  simp [lhs2, sh, hs1, products_support _ _ _ _ hd, products_support _ _ _ _ h1]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite0 : forall d : Fin 9, lhs0 A B C d.val % (3^25) = rhs0 d.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite1 : forall d : Fin 8, lhs1 A B C d.val % (3^24) = rhs1 d.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite2 : forall d : Fin 8, lhs2 A B C d.val % (3^24) = 0 := by decide

-- All natural coefficient indices, not just the indices tested by Python.
theorem all_coefficients (d : Nat) :
    And (lhs0 A B C d % (3^25) = rhs0 d)
      (And (lhs1 A B C d % (3^24) = rhs1 d) (lhs2 A B C d % (3^24) = 0)) := by
  constructor
  · by_cases h : d < 9
    · exact finite0 (Fin.mk d h)
    · have h' : 9 <= d := by omega
      have hd : Not (d = 0) := by omega
      simp [lhs0_support A B C d h', rhs0, hd]
  · constructor
    · by_cases h : d < 8
      · exact finite1 (Fin.mk d h)
      · have h' : 8 <= d := by omega
        have hd : Not (d = 0) := by omega
        simp [lhs1_support A B C d h', rhs1, hd]
    · by_cases h : d < 8
      · exact finite2 (Fin.mk d h)
      · have h' : 8 <= d := by omega
        simp [lhs2_support A B C d h']

#print axioms finite0
#print axioms finite1
#print axioms finite2
#print axioms all_coefficients
end Degree48FiniteCertificate
