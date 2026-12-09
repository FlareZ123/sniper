import Std
open Lean.Grind

namespace HalfFieldAgent30

-- Extend the selected-point projection bound of A72 to 2m < q.
theorem projection_forbidden_bound (q m N b : Int)
    (hq : 3 ≤ q) (hm : 1 ≤ m) (hh : 2*m < q) (hN : N=m*q)
    (hb : (q-1)*b ≤ (q-1)*N+N*N) : 2*b ≤ q*q*q := by
  have hq0 : 0 ≤ q := by omega
  have hm0 : 0 ≤ m := by omega
  have hN0 : 0 ≤ N := by rw [hN]; exact Int.mul_nonneg hm0 hq0
  have hm2 : 2*m ≤ q-1 := by omega
  have hN1a := Int.mul_le_mul_of_nonneg_right hm2 hq0
  have hN1 : 2*N ≤ q*(q-1) := by grind
  have hN1b := Int.mul_le_mul_of_nonneg_left (show q-1 ≤ q by omega) hq0
  have hN1c : 2*N ≤ q*q := Int.le_trans hN1 hN1b
  have hN2a := Int.mul_le_mul_of_nonneg_right (show q+2 ≤ 2*q by omega) hN0
  have hN2b := Int.mul_le_mul_of_nonneg_left hN1c hq0
  have hN2 : (q+2)*N ≤ q*q*q := by grind
  have h1a := Int.mul_le_mul_of_nonneg_right hN1 hN0
  have h1 : 2*N*N ≤ q*(q-1)*N := by grind
  have h2 : (q-1)*(2*b) ≤ (q-1)*((q+2)*N) := by grind
  have h3 := Int.mul_le_mul_of_nonneg_left hN2 (show 0 ≤ q-1 by omega)
  exact Int.le_of_mul_le_mul_left (Int.le_trans h2 h3) (by omega)

-- The weighted second-moment inequality and collision budget force e<m.
theorem excess_bound (q m J e : Int)
    (hq : 3 ≤ q) (hm : 1 ≤ m) (hh : 2*m < q)
    (hJ : q*J ≤ 3*m*m)
    (he : (q-m)*e ≤ m*(m-1)+J) : e ≤ m-1 := by
  by_cases hn : e ≤ m-1
  · exact hn
  · have hme : m ≤ e := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hme (show 0 ≤ q-m by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show m+1 ≤ q-m by omega) (show 0 ≤ m by omega)
    have h3 : 2*m ≤ J := by grind
    have h4 := Int.mul_le_mul_of_nonneg_left h3 (show 0 ≤ q by omega)
    have h5 := Int.mul_lt_mul_of_pos_right (show 3*m < 2*q by omega) (show 0 < m by omega)
    grind

-- Enough zero directions to avoid all support points from any fixed z.
theorem zero_direction_budget (q m e T N : Int)
    (hq : 3 ≤ q) (hm : 1 ≤ m) (hh : 2*m < q)
    (he : e ≤ m-1) (hT : T=m+(q+1)*e) (hN : N=m*q) :
    T+N < q*q+q+1 := by
  have h1 := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ q+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 2*m-1 ≤ q-2 by omega) (show 0 ≤ q+1 by omega)
  grind

-- A separator uses <=m-1 rich plane factors and <=floor(q/2) line factors.
theorem separator_degree (q m r s : Nat)
    (hq : 3 ≤ q) (hh : 2*m < q) (hm : 1 ≤ m)
    (hr : r ≤ m-1) (hs : 2*s ≤ q) : r+s ≤ q-2 := by omega

-- Given n<=q-1 other points and maximal radial multiplicity <=m-1,
-- both terms in the optimum pair-cover bound are <=floor(q/2).
theorem pair_cover_budget (q m n a : Nat)
    (hh : 2*m < q) (hn : n+1 ≤ q) (ha : a+1 ≤ m) :
    2*((n+1)/2) ≤ q ∧ 2*a ≤ q := by omega

-- A selected unit weight on a v-line (t_v=0) forces its rich-plane pencil
-- multiplicity to be exactly 1; after the other rich planes are removed,
-- remaining occupied v-lines have weight 1.
theorem pencil_unit (mass t k : Nat) (hm : mass=1) (ht : t=0)
    (hk : k=mass+t) : k=1 := by omega

theorem survivor_unit (mass t k : Nat) (ht : t=0) (hk : k=1)
    (hp : k=mass+t) : mass=1 := by omega

-- Integer rounding of the lower bound.
theorem singleton_lower (q m : Nat) (h : ¬ 2*m < q) : (q+1)/2 ≤ m := by omega

-- If the quotient hole set contains one full line, its deletion lowers the
-- multiplicity by one. Failure of the strict half theorem implies ell>ceil(q/2).
theorem nondecomposable_with_line (q ell : Nat) (hell : 1 ≤ ell)
    (h : ¬ 2*(ell-1) < q) : (q+1)/2+1 ≤ ell := by omega

-- In dimension four, either the plane deficit is already >=q, or the
-- quotient hole set contains a line and cannot decompose into full lines.
theorem dim4_singleton_budget (q ell t : Nat) (hq : 3 ≤ q)
    (ht : (q+1)/2 ≤ t)
    (he : q ≤ ell ∨ (q+1)/2+1 ≤ ell) :
    2*((q+1)/2)+1 ≤ ell+t := by omega

theorem dim4_singleton_odd_gap (q ell t : Nat) (hq : 3 ≤ q)
    (hodd : q%2=1) (ht : (q+1)/2 ≤ t)
    (he : q ≤ ell ∨ (q+1)/2+1 ≤ ell) : q+2 ≤ ell+t := by omega

theorem dim4_singleton_even_gap (q ell t : Nat) (hq : 3 ≤ q)
    (heven : q%2=0) (ht : (q+1)/2 ≤ t)
    (he : q ≤ ell ∨ (q+1)/2+1 ≤ ell) : q+1 ≤ ell+t := by omega

-- Multiplying the integer budget by q-1 gives the stated block-count gaps.
theorem dim4_count_bound (q ell t r b : Nat)
    (hr : r = q*q+(q-1)*(ell+t)) (hb : b ≤ ell+t) :
    q*q+(q-1)*b ≤ r := by
  rw [hr]
  exact Nat.add_le_add_left (Nat.mul_le_mul_left (q-1) hb) (q*q)

#print axioms projection_forbidden_bound
#print axioms excess_bound
#print axioms zero_direction_budget
#print axioms separator_degree
#print axioms pair_cover_budget
#print axioms pencil_unit
#print axioms survivor_unit
#print axioms singleton_lower
#print axioms nondecomposable_with_line
#print axioms dim4_singleton_budget
#print axioms dim4_singleton_odd_gap
#print axioms dim4_singleton_even_gap
#print axioms dim4_count_bound
end HalfFieldAgent30
