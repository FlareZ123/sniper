import Std

namespace ExtendedApery40

-- The only unbalanced windows after the improved order bound.
theorem window_cases (t s L : Nat) (ht : 2 ≤ t) (hs : t < s)
    (hm : s+L ≤ t+2) :
    (s=t+1 ∧ L=0) ∨ (s=t+1 ∧ L=1) ∨ (s=t+2 ∧ L=0) := by omega

theorem d_two_bound (m t d : Nat) (ht : 2 ≤ t)
    (hord : d*(t+1) ≤ m) (hm : m ≤ 2*t+3) : d ≤ 2 := by
  by_cases hd : d ≤ 2
  · exact hd
  · have h3 : 3 ≤ d := by omega
    have hb := Nat.mul_le_mul_right (t+1) h3
    omega

theorem d_two_modulus (m t q : Nat) (h : m=2*q) (hqt : t+1≤q)
    (hm : m≤2*t+3) : m=2*t+2 ∧ q=t+1 := by omega

-- For signed beta, the opposite top height is positive; that is enough
-- to exclude both possible wrapped divisor heights under saturation.
theorem wrap_two_s (cs c1 C beta : Int)
    (hC : C=cs+c1) (hop : 1≤C+beta) (hs : 2*c1≤cs)
    (h1 : 1≤c1) : 2*cs+beta > c1-1 := by omega

theorem wrap_two_s_minus_one_zero (cs cprev c1 C beta : Int)
    (hC : C=cs+c1) (hop : 1≤C+beta)
    (hp : 2*c1≤cprev) (h1 : 1≤c1) :
    cs+cprev+beta > c1-1 := by omega

theorem wrap_two_s_minus_one_one (cs c2 c1 C beta : Int)
    (hC : C=cs+c1) (hop : 1≤C+beta)
    (h2 : c2≤cs-c1) : 2*cs+beta > c2-1 := by omega

-- Mixed exceptional decompositions in the one-short-residue window
-- occur together, or neither occurs.
theorem exceptional_pair_equiv (a c u C beta : Int)
    (hC : C=c+a) (hu : 2*u=C+beta) :
    (a=c+u) ↔ (u=2*c+beta) := by omega

theorem short_wrap_impossible (a c u C beta : Int)
    (hC : C=a+c) (ha : a≤c) (hu : 2*u=C+beta)
    (hu1 : 1≤u) : u≠2*c+beta := by omega

theorem long_wrap_forces_all_atoms (a c C beta : Int)
    (hC : C=a+c) (hop : 1≤C+beta) (hw : a=2*c+beta) :
    c<2*a := by omega

theorem low_tail (a b c C : Int) (ha : 1≤a) (hb : b<a)
    (hC : C=2*b) (hc : C=c+a) : c<b ∧ b+a>c ∧ 2*a>C := by omega

theorem low_end_excludes_inner_divisor (a c C u v : Int)
    (hc : c<a) (hC : C=c+a) (hu : a≤u) (hv : a≤v) :
    u+v>C-1 := by omega

#print axioms window_cases
#print axioms d_two_bound
#print axioms d_two_modulus
#print axioms wrap_two_s
#print axioms wrap_two_s_minus_one_zero
#print axioms wrap_two_s_minus_one_one
#print axioms exceptional_pair_equiv
#print axioms short_wrap_impossible
#print axioms long_wrap_forces_all_atoms
#print axioms low_tail
#print axioms low_end_excludes_inner_divisor

end ExtendedApery40
