import Std

namespace Glue19

theorem sum_ge_length (ts : List Int) (h : ∀ t ∈ ts, 1 ≤ t) :
    (ts.length : Int) ≤ ts.sum := by
  induction ts with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ t ∈ as, 1 ≤ t := fun t ht => h t (by simp [ht])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons, Int.natCast_succ]
    omega

theorem sum_eq_length (ts : List Int) (h : ∀ t ∈ ts, 1 ≤ t)
    (hs : ts.sum = (ts.length : Int)) : ∀ t ∈ ts, t = 1 := by
  induction ts with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ t ∈ as, 1 ≤ t := fun t ht => h t (by simp [ht])
    have hi := sum_ge_length as ht
    simp only [List.length_cons, List.sum_cons, Int.natCast_succ] at hs
    have hae : a = 1 := by omega
    have hse : as.sum = (as.length : Int) := by omega
    intro t hmem
    simp only [List.mem_cons] at hmem
    rcases hmem with rfl | hm
    · exact hae
    · exact ih ht hse t hm

theorem unique_carries (own : Int) (other : List Int)
    (ho : 0 ≤ own) (hc : ∀ t ∈ other, 1 ≤ t)
    (hs : own + other.sum = (other.length : Int)) :
    own = 0 ∧ ∀ t ∈ other, t = 1 := by
  have hge := sum_ge_length other hc
  have he : own = 0 := by omega
  exact ⟨he, sum_eq_length other hc (by omega)⟩

-- If the row hits the distinguished block, w=0 and g=Fi;
-- otherwise w=2 and g=Fi+di. In either case the same kernel
-- combination of block columns and the global generator vector vanishes.
theorem block_kernel_entry (di Fi F : Int) (hit : Bool) :
    di * F * (if hit then 0 else 2) - 2 * F * (if hit then Fi else Fi+di) + 2 * Fi * F = 0 := by
  cases hit <;> simp <;> grind

-- A chosen three-residue seed with b>2; no coefficient-count carry.
theorem seed_count_old (b k : Int) (hb : 3 ≤ b) (hk : 0 ≤ k)
    (hmod : k % 3 = 0) (hbound : k * (4*b-3) ≤ 12*b-12) : k = 0 := by
  by_cases he : k = 0
  · exact he
  · exfalso
    have h3 : 3 ≤ k := by omega
    have hnon : 0 ≤ 4*b-3 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right h3 hnon
    grind

theorem seed_count_new (b k : Int) (hb : 3 ≤ b) (hk : 0 ≤ k)
    (hmod : k % 3 = 1) (hbound : k * (4*b-3) ≤ 13*b-6) : k = 1 := by
  by_cases he : k = 1
  · exact he
  · exfalso
    have h4 : 4 ≤ k := by omega
    have hnon : 0 ≤ 4*b-3 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right h4 hnon
    grind

theorem seed_count_cross (b k : Int) (hb : 3 ≤ b) (hk : 0 ≤ k)
    (hmod : k % 3 = 2) (hbound : k * (4*b-3) ≤ 17*b-15) : k = 2 := by
  by_cases he : k = 2
  · exact he
  · exfalso
    have h5 : 5 ≤ k := by omega
    have hnon : 0 ≤ 4*b-3 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right h5 hnon
    grind

-- Three, not four, tail atoms suffice. The gluing element can use
-- any sum of two tail indices, from 0 to 4.
theorem seed_count_cross_five (b k j : Int) (hb : 5 ≤ b) (hk : 0 ≤ k)
    (hj : 0 ≤ j ∧ j ≤ 4) (hmod : k % 3 = 2)
    (hbound : k * (4*b-3) ≤ 17*b-18+3*j) : k = 2 := by
  by_cases he : k = 2
  · exact he
  · exfalso
    have h5 : 5 ≤ k := by omega
    have hnon : 0 ≤ 4*b-3 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right h5 hnon
    grind

-- The three translates 0,1,2 of <4,b> cover every L>=b-1.
theorem three_translates (b L : Int) (hb : 5 ≤ b) (hodd : b % 2 = 1)
    (hL : b-1 ≤ L) :
    ∃ x y j : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ j ∧ j ≤ 2 ∧
      L = 4*x + b*y + j := by
  by_cases h : L % 4 ≤ 2
  · refine ⟨L/4, 0, L%4, ?_, ?_, ?_, h, ?_⟩ <;> omega
  · by_cases hb3 : b%4 = 3
    · refine ⟨(L-b)/4, 1, 0, ?_, ?_, ?_, ?_, ?_⟩ <;> omega
    · refine ⟨(L-b-2)/4, 1, 2, ?_, ?_, ?_, ?_, ?_⟩ <;> omega

-- Two tails of indices 0..2 cover all four residues modulo 4.
theorem two_tail_translates (L : Int) (hL : 0 ≤ L) :
    ∃ x i j : Int, 0 ≤ x ∧ 0 ≤ i ∧ i ≤ 2 ∧ 0 ≤ j ∧ j ≤ 2 ∧
      L = 4*x + i+j := by
  by_cases h : L%4 ≤ 2
  · refine ⟨L/4,L%4,0,?_,?_,h,?_,?_,?_⟩ <;> omega
  · refine ⟨L/4,1,2,?_,?_,?_,?_,?_,?_⟩ <;> omega

-- The tail row at index 0 may always point to index 1.
theorem zero_tail_row (b : Int) (hb : 5 ≤ b) (hodd : b%2=1) :
    ∃ x y : Int, 0 ≤ x ∧ 0 ≤ y ∧ 3*b-5=4*x+b*y := by
  by_cases h : b%4=3
  · refine ⟨(3*b-5)/4,0,?_,?_,?_⟩ <;> omega
  · refine ⟨(b-5)/4,2,?_,?_,?_⟩ <;> omega

end Glue19

#print axioms Glue19.sum_ge_length
#print axioms Glue19.sum_eq_length
#print axioms Glue19.unique_carries
#print axioms Glue19.block_kernel_entry
#print axioms Glue19.seed_count_old
#print axioms Glue19.seed_count_new
#print axioms Glue19.seed_count_cross

#print axioms Glue19.seed_count_cross_five
#print axioms Glue19.three_translates
#print axioms Glue19.two_tail_translates
#print axioms Glue19.zero_tail_row
