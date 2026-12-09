import Lean
open Lean.Grind

/-! Independent algebraic core of FGaF Problem 5.0.7.
    No Mathlib, finite-field enumeration, or unproved axioms.
    The analytic graph/Moore/leading-coefficient bridge is documented in
    independent-review-agent87.md; `MinorLaw` is precisely its conclusion. -/
namespace BinaryTwoClub87
variable {F : Type} [Field F] [IsCharP F 2]

-- All permutations, by inserting each head at every position of each tail permutation.
def insertEverywhere (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertEverywhere a bs).map (b :: ·)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (permutations as).flatMap (insertEverywhere a)

-- Entry (i,j) of the zero-diagonal Frobenius-Toeplitz block.
def entry (d e : Nat → F) (i j : Nat) : F :=
  if i < j then d (j-i) ^ (2^i)
  else if j < i then e (i-j) ^ (2^j)
  else 0

-- Unsigned Leibniz determinant, valid in characteristic two.
def detOn (d e : Nat → F) (is : List Nat) : F :=
  ((permutations is).map (fun js => (is.zipWith (entry d e) js).prod)).sum

-- h_k of (1+s T^2)/(1+s T^2+c T^3).
def lead (s c : F) : Nat → F
  | 0 => 1
  | 1 => 0
  | 2 => 0
  | k+3 => s * lead s c (k+1) + c * lead s c k

-- The exact binary place-value of a principal index set.
def weight (is : List Nat) : Nat := (is.map (fun i => 2^i)).sum

def MinorLaw (n : Nat) (s c : F) (d e : Nat → F) : Prop :=
  ∀ is : List Nat, is.Nodup → (∀ i ∈ is, i < n) → weight is < 2^n - 1 →
    detOn d e is = lead s c (weight is)

private theorem extract02 (d e : Nat → F) : detOn d e [0,2] = d 2 * e 2 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract012 (d e : Nat → F) :
    detOn d e [0,1,2] = d 1 * d 1 ^ 2 * e 2 + d 2 * e 1 * e 1 ^ 2 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract03 (d e : Nat → F) : detOn d e [0,3] = d 3 * e 3 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract013 (d e : Nat → F) :
    detOn d e [0,1,3] = d 1 * d 2 ^ 2 * e 3 + d 3 * e 1 * e 2 ^ 2 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract023 (d e : Nat → F) :
    detOn d e [0,2,3] = d 2 * d 1 ^ 4 * e 3 + d 3 * e 2 * e 1 ^ 4 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract0123 (d e : Nat → F) (c : F) (hd : d 1 = 1) (he : e 1 = c) :
    detOn d e [0,1,2,3] =
      c^7 * d 3 + c^4 * d 2^2 * e 2 + c^2 * d 2^3 * e 3 +
      c^2 * d 3 * e 3 + c * d 2 * e 2^2 + c^5 +
      d 2^3 * e 2^3 + d 3 * e 2^3 + e 3 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons, hd, he]
  grind

private theorem extract04 (d e : Nat → F) : detOn d e [0,4] = d 4 * e 4 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract014 (d e : Nat → F) :
    detOn d e [0,1,4] = d 1 * d 3 ^ 2 * e 4 + d 4 * e 1 * e 3 ^ 2 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

private theorem extract024 (d e : Nat → F) :
    detOn d e [0,2,4] = d 2 * d 2 ^ 4 * e 4 + d 4 * e 2 * e 2 ^ 4 := by
  simp [detOn, permutations, insertEverywhere, entry, List.prod_cons, List.sum_cons]
  grind

-- Independent Groebner elimination of the literal six polynomial equations.
-- No choice of field size or elements is made.
set_option maxHeartbeats 15000000 in
theorem nonzeroCore (a b c v w : F) (hc : c ≠ 0)
    (h1 : a*b = c)
    (h2 : c^3*a+b = c)
    (h3 : v*w = c^3+c)
    (h4 : a^2*w+c*b^2*v = c^3+c)
    (h5 : a*w+c^4*b*v = c)
    (h6 : c^7*v+c^4*a^2*b+c^2*a^3*w+c^2*v*w+c*a*b^2+c+a^3*b^3+v*b^3+w=0) : False := by
  grind (ringSteps := 2000000)

-- Zero-case elementary two-factor cancellation over an arbitrary field.
theorem zeroPair (c x y d e : F) (hc : c ≠ 0) (hxy : x*y ≠ 0)
    (hde : d*e = 0) (h : x^2*e + c*y^2*d = 0) : d = 0 ∧ e = 0 := by
  have hx : x ≠ 0 := by intro hx; simp [hx, Semiring.zero_mul] at hxy
  have hy : y ≠ 0 := by intro hy; simp [hy, Semiring.mul_zero] at hxy
  rcases Field.of_mul_eq_zero hde with hd | he
  · have hh : x^2*e = 0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh
    · exact False.elim (hx (Field.of_pow_eq_zero x 2 hh))
    · exact ⟨hd,hh⟩
  · have hh : c*(y^2*d) = 0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh
    · exact False.elim (hc hh)
    · rcases Field.of_mul_eq_zero hh with hh | hh
      · exact False.elim (hy (Field.of_pow_eq_zero y 2 hh))
      · exact ⟨hh,he⟩

-- Finite leading coefficients, extracted from the recurrence rather than assumed.
theorem nonzeroLeads (c : F) :
    lead 1 c 5 = c ∧ lead 1 c 7 = c ∧ lead 1 c 9 = c^3+c ∧
    lead 1 c 11 = c^3+c ∧ lead 1 c 13 = c ∧ lead 1 c 15 = c^5+c := by
  simp [lead]
  grind

theorem zeroLeads (c : F) :
    lead 0 c 5 = 0 ∧ lead 0 c 7 = 0 ∧ lead 0 c 9 = c^3 ∧
    lead 0 c 17 = 0 ∧ lead 0 c 19 = 0 ∧ lead 0 c 21 = c^7 := by
  simp [lead]
  grind

-- Concrete subset instantiation of the exact all-principal-minor law.
omit [IsCharP F 2] in
private theorem atMinor {n m : Nat} {s c : F} {d e : Nat → F}
    (hn : m ≤ n) (H : MinorLaw n s c d e) (is : List Nat)
    (hd : is.Nodup) (hi : ∀ i ∈ is, i < m) (hw : weight is < 2^m - 1) :
    detOn d e is = lead s c (weight is) := by
  apply H is hd
  · intro i hmem; exact Nat.lt_of_lt_of_le (hi i hmem) hn
  · have hp : 2^m ≤ 2^n := Nat.pow_le_pow_right (by decide) hn
    omega

-- Each selected index set is a genuine principal index set and its binary
-- weight is below 2^n-1 for n>=5; h15 is therefore a positive-degree coefficient.
theorem nonzeroWindow {n : Nat} (hn : 5 ≤ n) (c : F) (d e : Nat → F)
    (hc : c ≠ 0) (hd : d 1 = 1) (he : e 1 = c)
    (H : MinorLaw n 1 c d e) : False := by
  obtain ⟨l5,l7,l9,l11,l13,l15⟩ := nonzeroLeads c
  have h02 := atMinor hn H [0,2] (by decide) (by decide) (by decide)
  have h012 := atMinor hn H [0,1,2] (by decide) (by decide) (by decide)
  have h03 := atMinor hn H [0,3] (by decide) (by decide) (by decide)
  have h013 := atMinor hn H [0,1,3] (by decide) (by decide) (by decide)
  have h023 := atMinor hn H [0,2,3] (by decide) (by decide) (by decide)
  have h0123 := atMinor hn H [0,1,2,3] (by decide) (by decide) (by decide)
  rw [extract02] at h02
  rw [extract012] at h012
  rw [extract03] at h03
  rw [extract013] at h013
  rw [extract023] at h023
  rw [extract0123 d e c hd he] at h0123
  change d 2 * e 2 = lead 1 c 5 at h02
  change d 1 * d 1^2 * e 2 + d 2 * e 1 * e 1^2 = lead 1 c 7 at h012
  change d 3 * e 3 = lead 1 c 9 at h03
  change d 1 * d 2^2 * e 3 + d 3 * e 1 * e 2^2 = lead 1 c 11 at h013
  change d 2 * d 1^4 * e 3 + d 3 * e 2 * e 1^4 = lead 1 c 13 at h023
  change _ = lead 1 c 15 at h0123
  rw [l5] at h02
  rw [l7,hd,he] at h012
  rw [l9] at h03
  rw [l11,hd,he] at h013
  rw [l13,hd,he] at h023
  rw [l15] at h0123
  apply nonzeroCore (d 2) (e 2) c (d 3) (e 3) hc h02
  · clear H l5 l7 l9 l11 l13 l15 h02 h03 h013 h023 h0123
    grind
  · exact h03
  · clear H l5 l7 l9 l11 l13 l15 h02 h012 h03 h023 h0123
    grind
  · clear H l5 l7 l9 l11 l13 l15 h02 h012 h03 h013 h0123
    grind
  · clear H l5 l7 l9 l11 l13 l15 h02 h012 h03 h013 h023
    grind

-- All six zero-slope minors (including the literal zero 0,2,4 block).
theorem zeroWindow {n : Nat} (hn : 6 ≤ n) (c : F) (d e : Nat → F)
    (hc : c ≠ 0) (hd : d 1 = 1) (he : e 1 = c)
    (H : MinorLaw n 0 c d e) : False := by
  obtain ⟨l5,l7,l9,l17,l19,l21⟩ := zeroLeads c
  have h02 := atMinor hn H [0,2] (by decide) (by decide) (by decide)
  have h012 := atMinor hn H [0,1,2] (by decide) (by decide) (by decide)
  have h03 := atMinor hn H [0,3] (by decide) (by decide) (by decide)
  have h04 := atMinor hn H [0,4] (by decide) (by decide) (by decide)
  have h014 := atMinor hn H [0,1,4] (by decide) (by decide) (by decide)
  have h024 := atMinor hn H [0,2,4] (by decide) (by decide) (by decide)
  rw [extract02] at h02
  rw [extract012] at h012
  rw [extract03] at h03
  rw [extract04] at h04
  rw [extract014] at h014
  rw [extract024] at h024
  change d 2 * e 2 = lead 0 c 5 at h02
  change d 1 * d 1^2 * e 2 + d 2 * e 1 * e 1^2 = lead 0 c 7 at h012
  change d 3 * e 3 = lead 0 c 9 at h03
  change d 4 * e 4 = lead 0 c 17 at h04
  change d 1 * d 3^2 * e 4 + d 4 * e 1 * e 3^2 = lead 0 c 19 at h014
  change _ = lead 0 c 21 at h024
  rw [l5] at h02
  rw [l7] at h012
  rw [l9] at h03
  rw [l17] at h04
  rw [l19] at h014
  rw [l21] at h024
  have h1ne : d 1 * e 1 ≠ 0 := by grind
  have h3ne : d 3 * e 3 ≠ 0 := by
    rw [h03]
    intro hz; exact hc (Field.of_pow_eq_zero c 3 hz)
  have h2' : (d 1)^2 * e 2 + c * (e 1)^2 * d 2 = 0 := by grind
  have h4' : (d 3)^2 * e 4 + c * (e 3)^2 * d 4 = 0 := by grind
  obtain ⟨d2,e2⟩ := zeroPair c (d 1) (e 1) (d 2) (e 2) hc h1ne h02 h2'
  obtain ⟨d4,e4⟩ := zeroPair c (d 3) (e 3) (d 4) (e 4) hc h3ne h04 h4'
  have hz : c^7 = 0 := by grind
  exact hc (Field.of_pow_eq_zero c 7 hz)

-- The normalized source-faithful window. If s=0, splitting of Y^3+c
-- over F_(2^n) forces even n, hence n>=6; the geometric proof supplies
-- this bound and the reduction s in {0,1} by scaling.
theorem noNormalizedDickson {n : Nat} (hn : 5 ≤ n) (s c : F) (d e : Nat → F)
    (hc : c ≠ 0) (hd : d 1 = 1) (he : e 1 = c)
    (hs : s=0 ∨ s=1) (hsize : s=0 → 6≤n) (H : MinorLaw n s c d e) : False := by
  rcases hs with hs | hs
  · exact zeroWindow (hsize hs) c d e hc hd he (hs ▸ H)
  · exact nonzeroWindow hn c d e hc hd he (hs ▸ H)

#print axioms nonzeroCore
#print axioms zeroPair
#print axioms nonzeroLeads
#print axioms zeroLeads
#print axioms nonzeroWindow
#print axioms zeroWindow
#print axioms noNormalizedDickson
end BinaryTwoClub87
