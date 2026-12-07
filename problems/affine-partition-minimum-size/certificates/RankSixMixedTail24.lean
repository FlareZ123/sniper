import Std
set_option maxHeartbeats 2000000
namespace RankSixMixedTail24

-- All weights in sixteenths. The finite profiles used in the paper.
theorem singleton_eighth (q e t : Nat) (hq : q <= 5) (he : e <= 1)
    (ht : t <= 4) (hw : 4*q+2*e+t=16) :
    (q=4 ∧ e=0 ∧ t=0) ∨ (q=3 ∧ e=1 ∧ t=2) ∨
    (q=3 ∧ e=0 ∧ t=4) := by omega

theorem half_singleton_eighth (h q e t : Nat) (hh : h <= 1)
    (hq : q <= 4) (he : e <= 1) (ht : t <= 4)
    (hw : 8*h+4*q+2*e+t=16) (hs : 4 <= h+q+e+t) :
    (h=0 ∧ q=4 ∧ e=0 ∧ t=0) ∨ (h=0 ∧ q=3 ∧ e=1 ∧ t=2) ∨
    (h=0 ∧ q=3 ∧ e=0 ∧ t=4) ∨
    (h=1 ∧ q=1 ∧ e=1 ∧ t=2) ∨ (h=1 ∧ q=1 ∧ e=0 ∧ t=4) := by omega

theorem three_top (q e t : Nat) (hq : q <= 4) (he : e <= 3)
    (ht : t <= 3) (hw : 4*q+2*e+t=16) :
    (q=4 ∧ e=0 ∧ t=0) ∨ (q=3 ∧ e=2 ∧ t=0) ∨
    (q=3 ∧ e=1 ∧ t=2) ∨ (q=2 ∧ e=3 ∧ t=2) := by omega

theorem half_four_eighth (h q e : Nat) (hh : h <= 1) (hq : q <= 5)
    (he : e <= 4) (hw : 4*h+2*q+e=8) (hs : 4 <= h+q+e) :
    (h=0 ∧ q=4 ∧ e=0) ∨ (h=0 ∧ q=3 ∧ e=2) ∨
    (h=0 ∧ q=2 ∧ e=4) ∨ (h=1 ∧ q=1 ∧ e=2) ∨
    (h=1 ∧ q=0 ∧ e=4) := by omega

theorem half_two_eighth_four_top (h q e t : Nat) (hh : h <= 1)
    (hq : q <= 3) (he : e <= 2) (ht : t <= 4)
    (hw : 8*h+4*q+2*e+t=16) (hs : 4 <= h+q+e+t) :
    (h=0 ∧ q=3 ∧ e=2 ∧ t=0) ∨ (h=0 ∧ q=3 ∧ e=1 ∧ t=2) ∨
    (h=0 ∧ q=3 ∧ e=0 ∧ t=4) ∨ (h=0 ∧ q=2 ∧ e=2 ∧ t=4) ∨
    (h=1 ∧ q=1 ∧ e=2 ∧ t=0) ∨ (h=1 ∧ q=1 ∧ e=1 ∧ t=2) ∨
    (h=1 ∧ q=1 ∧ e=0 ∧ t=4) ∨ (h=1 ∧ q=0 ∧ e=2 ∧ t=4) := by
  have ht' : t=0 ∨ t=2 ∨ t=4 := by omega
  have hh' : h=0 ∨ h=1 := by omega
  rcases ht' with h0 | h2 | h4 <;> rcases hh' with h0' | h1' <;> simp_all <;> omega

-- Three proper affine subflats cannot cover an affine support twice.
theorem no_three_proper_double_cover (s a b c : Nat)
    (hs : 0 < s) (ha : 2*a <= s) (hb : 2*b <= s) (hc : 2*c <= s) :
    a+b+c < 2*s := by omega

-- Rank-five capacity excludes a saturated five-index space plus three new indices.
theorem cap_five_overload (r : Nat) (h : r <= 7) (hnew : 5+3 <= r) : False := by omega

theorem half_pair_cap_four (r : Nat) (h : r <= 5) (hnew : 2+3+1 <= r) : False := by omega

-- A second equal high pair must have equal merger masks when the lower pair cancels.
theorem pair_merger_parity (a b c : Bool) (h : (a ^^ b ^^ c ^^ c)=false) : a=b := by
  cases a <;> cases b <;> cases c <;> simp_all

-- Pointwise uniqueness when all but one mask is supported inside a fixed space.
theorem outside_three_zero (a b c d : Bool) (ha : a=false) (hb : b=false)
    (hc : c=false) (h : (a ^^ b ^^ c ^^ d)=false) : d=false := by simp_all

-- The binary linear-affine difference of two normal labels.
theorem difference_affine (a b c d e f : Bool) :
    ((a ^^ b ^^ c) ^^ (d ^^ e ^^ f)) = ((a ^^ d) ^^ (b ^^ e) ^^ (c ^^ f)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

#print axioms singleton_eighth
#print axioms half_singleton_eighth
#print axioms three_top
#print axioms half_four_eighth
#print axioms half_two_eighth_four_top
#print axioms no_three_proper_double_cover
#print axioms cap_five_overload
#print axioms half_pair_cap_four
#print axioms pair_merger_parity
#print axioms outside_three_zero
#print axioms difference_affine
end RankSixMixedTail24
