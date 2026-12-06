import Std

namespace DefectWidth6

def cut (x : Int) : Int := if x = 1 then 1 else 0

theorem red_wrap_correction (x : Int) (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    -x + cut x ≤ 0 := by
  unfold cut
  split <;> omega

theorem blue_wrap_correction (x : Int) (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    x + cut x ≤ 2 := by
  unfold cut
  split <;> omega

theorem agreement_majority_width (d p m r b k : Int)
    (hp : 2*p ≤ d) (hm : 0 ≤ m) (hr0 : 0 ≤ r) (hr2 : r ≤ 2)
    (hb0 : 0 ≤ b) (hb2 : b ≤ 2) (_hk0 : 0 ≤ k) (_hk1 : k ≤ 1) :
    4*(p-m) - r + b + cut r + cut b + 2*k ≤ 2*d+2+2*k := by
  have hR := red_wrap_correction r hr0 hr2
  have hB := blue_wrap_correction b hb0 hb2
  omega

theorem disagreement_majority_width (d p m r b k : Int)
    (hp : 2*p ≤ d+1) (hm : 0 ≤ m) (hr0 : 0 ≤ r) (hr2 : r ≤ 2)
    (hb0 : 0 ≤ b) (hb2 : b ≤ 2) (_hk0 : 0 ≤ k) (_hk1 : k ≤ 1) :
    4*(p-m) - r - b + cut r + cut b + 2*k ≤ 2*d+2+2*k := by
  have hR := red_wrap_correction r hr0 hr2
  have hB := red_wrap_correction b hb0 hb2
  omega

theorem spoke_parity (n cycleEdges spokes : Nat)
    (hn : n % 2 = 1) (h : n = 2*cycleEdges+spokes) :
    spokes % 2 = 1 ∧ 0 < spokes := by omega

theorem minority_after_delete (p q a b : Nat)
    (ha : a ≤ p) (hb : b ≤ q) :
    min (p-a) (q-b) ≤ min p q ∧ min (q-b) (p-a) ≤ min p q := by omega

#print axioms red_wrap_correction
#print axioms blue_wrap_correction
#print axioms agreement_majority_width
#print axioms disagreement_majority_width
#print axioms spoke_parity
#print axioms minority_after_delete
end DefectWidth6
