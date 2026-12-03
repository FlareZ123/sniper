import Lean

/-! Finite integer bookkeeping for dyadic matching rounding.
The analytic Hobby--Rice theorem, Euler trails and repair construction are
proved in the accompanying manuscript, not asserted as Lean axioms. -/
namespace DyadicMatching

def pos (x : Int) : Int := max x 0

theorem internal_pair_no_surplus (a b : Int)
    (ha : a <= 1) (hb : b <= 1)
    (h : a + b = 0 ∨ a = -1 ∨ b = -1) : a + b <= 0 := by
  omega

theorem complementary_seam (a b : Int)
    (ha : -1 <= a ∧ a <= 1) (hb : -1 <= b ∧ b <= 1) :
    pos (a+b) + pos (-a-b) <= 2 := by
  unfold pos
  omega

theorem marked_edge_pair_sum (p : Int)
    (_hp : -1 <= p ∧ p <= 1) : (1+p)+(1-p)=2 := by
  omega

theorem pair_repair_budget (D r a0 a1 R0 R1 t0 t1 l0 l1 : Int)
    (hR0 : R0 <= a0) (hR1 : R1 <= a1)
    (ha : a0+a1 <= r) (ht : t0+t1 = -D) (hl : l0+l1 <= 2*D) :
    (l0+4*R0-2*t0)+(l1+4*R1-2*t1) <= 4*(D+r) := by
  omega

theorem one_output (D r a0 a1 R0 R1 t0 t1 l0 l1 : Int)
    (hR0 : R0 <= a0) (hR1 : R1 <= a1)
    (ha : a0+a1 <= r) (ht : t0+t1 = -D) (hl : l0+l1 <= 2*D) :
    l0+4*R0-2*t0 <= 2*(D+r) ∨ l1+4*R1-2*t1 <= 2*(D+r) := by
  have h := pair_repair_budget D r a0 a1 R0 R1 t0 t1 l0 l1 hR0 hR1 ha ht hl
  omega


/-- Selected-copy version: size deficit may be negative before repair. -/
theorem selected_copy_repair_sum (D r R0 R1 d0 d1 : Int)
    (hr : R0+R1 <= r) (hd : d0+d1 = D) :
    (d0+2*R0)+(d1+2*R1) <= D+2*r := by
  omega

theorem selected_copy_one_output (D r R0 R1 d0 d1 l0 l1 : Int)
    (hr : R0+R1 <= r) (hd : d0+d1 = D) (hl : l0+l1 <= D) :
    l0+d0+2*R0 <= D+r ∨ l1+d1+2*R1 <= D+r := by
  omega

end DyadicMatching
#print axioms DyadicMatching.internal_pair_no_surplus
#print axioms DyadicMatching.complementary_seam
#print axioms DyadicMatching.marked_edge_pair_sum
#print axioms DyadicMatching.pair_repair_budget
#print axioms DyadicMatching.one_output

#print axioms DyadicMatching.selected_copy_repair_sum
#print axioms DyadicMatching.selected_copy_one_output
