import Std

namespace RankSixUniformTail24

-- All weights are measured in units of one sixteenth of a fibre.
theorem five_top_profile (q t : Nat) (hq : q <= 5) (ht : t <= 5)
    (hw : 4*q+t=16) : (q=4 ∧ t=0) ∨ (q=3 ∧ t=4) := by omega

theorem four_top_profile (q t : Nat) (hq : q <= 6) (ht : t <= 4)
    (hw : 4*q+t=16) : (q=4 ∧ t=0) ∨ (q=3 ∧ t=4) := by omega

theorem one_half_four_top_profile (h q t : Nat) (hh : h <= 1)
    (hq : q <= 5) (ht : t <= 4) (hw : 8*h+4*q+t=16)
    (hs : 4 <= h+q+t) :
    (h=0 ∧ q=4 ∧ t=0) ∨ (h=0 ∧ q=3 ∧ t=4) ∨
    (h=1 ∧ q=1 ∧ t=4) := by omega

-- Overlap counting used in the five-quarter case.
theorem triple_overlap (a b ab : Nat) (ha : a=3) (hb : b=3)
    (hu : a+b-ab <= 5) (hi : ab <= a+b) : 1 <= ab := by omega

theorem four_meets_three (a b ab : Nat) (ha : a=4) (hb : b=3)
    (hu : a+b-ab <= 5) (hi : ab <= a+b) : 2 <= ab := by omega

theorem six_split_four (a b : Nat) (ha : a <= 3) (hb : b <= 3)
    (hw : a+b=4) : (2 <= a ∧ 1 <= b) ∨ (1 <= a ∧ 2 <= b) := by omega

-- Pointwise Fourier parity: two different omitted copies have equal masks.
theorem omitted_equal (a b c d e : Bool)
    (h1 : (b ^^ c ^^ d ^^ e) = false)
    (h2 : (a ^^ c ^^ d ^^ e) = false) : a=b := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all

theorem omitted_three_repeated (a b c : Bool)
    (h : (a ^^ a ^^ b ^^ c) = false) : b=c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem omitted_four_repeated (a b : Bool)
    (h : (a ^^ a ^^ a ^^ b) = false) : a=b := by
  cases a <;> cases b <;> simp_all

theorem four_pair_balance (a b c : Bool)
    (h : (a ^^ a ^^ b ^^ c)=false) : b=c := by
  cases a <;> cases b <;> cases c <;> simp_all

-- Once two independent restriction coordinates are fixed, a binary
-- two-dimensional affine label is fixed; this is the scalar part of the
-- analytic variable-projection merger.
theorem two_coordinate_uniqueness (a b c d : Bool)
    (h1 : a=c) (h2 : b=d) : (a,b)=(c,d) := by rw [h1,h2]

theorem six_top_profile (h q t : Nat) (hh : h <= 1)
    (hq : q <= 3) (ht : t <= 6) (hw : 8*h+4*q+t=16)
    (hs : 4 <= h+q+t) :
    (h=0 ∧ q=3 ∧ t=4) ∨ (h=1 ∧ q=1 ∧ t=4) := by omega

theorem pair_involution (a b c : Bool) (h : (a ^^ b) = c) :
    (b ^^ c) = a := by cases a <;> cases b <;> cases c <;> simp_all

theorem two_odd_classes (a b c d : Bool)
    (h1 : (a ^^ b)=d) (h2 : (a ^^ c)=d) : b=c := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

#print axioms six_top_profile
#print axioms pair_involution
#print axioms two_odd_classes
#print axioms five_top_profile
#print axioms four_top_profile
#print axioms one_half_four_top_profile
#print axioms triple_overlap
#print axioms four_meets_three
#print axioms six_split_four
#print axioms omitted_equal
#print axioms omitted_three_repeated
#print axioms omitted_four_repeated
#print axioms four_pair_balance
#print axioms two_coordinate_uniqueness

end RankSixUniformTail24
