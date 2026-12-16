import Std

namespace EndpointCount62

/-- Three distinct partners out of at most five other endpoints leave
at most two excluded partners. -/
theorem endpoint_deficit (r partners excluded : Nat)
    (hr : r <= 6) (hp : partners >= 3)
    (hs : partners + excluded + 1 = r) : excluded <= 2 := by omega

/-- The shared pivots of an independent endpoint set of order at most
five cannot all be three in number: each is a pair or a triple and
at most one pair pivot is permitted. No repeated endpoint pairs. -/
theorem three_shared_impossible (r pairs triples : Nat)
    (hr : r <= 5) (hp : pairs <= 1)
    (ht : pairs + triples = 3)
    (hc : 1 + pairs + 2*triples <= r) : False := by omega

/-- An endpoint in a matching cannot have two disjoint outside pivot
sets of size at least two among at most three unmatched endpoints. -/
theorem matched_small_impossible (r unmatched p q : Nat)
    (hr : r <= 5) (hm : unmatched + 2 <= r)
    (hp : p >= 2) (hq : q >= 2) (hd : p+q <= unmatched) : False := by omega

/-- If at most three attachment values carry all endpoints and every
fiber has size at most two, at least six endpoints forces equality. -/
theorem endpoint_fibers (r s : Nat)
    (hr : r >= 6) (hs : s <= 3) (hc : r <= 2*s) : r = 6 ∧ s = 3 := by omega

/-- A tight separator of order five, if complete at max degree five,
can send at most five edges out, not twelve to four roots. -/
theorem five_separator (cross : Nat) (hc : cross + 20 <= 25)
    (hs : cross >= 12) : False := by omega

/-- Upper internal degrees are three, four, or five; five means no
lower attachment. The new lower bound on six unladen vertices gives
a two-unit additive improvement at the 13/6 density. -/
theorem two_layer (a b n twiceE u c : Nat)
    (hu : u >= 6) (ha : a+2*u+c = 2*b)
    (hn : n = a+b) (he : twiceE = 4*a+5*b) :
    3*twiceE >= 13*n+12 := by omega

/-- If any higher class exists, every upper vertex needs a further
neighbor. Its internal degree budget plus lower attachments gives a<=b. -/
theorem higher_class_budget (a b internal cross : Nat)
    (hdeg : 5*b = internal+a+cross)
    (hint : internal >= 3*b) (hcross : cross >= b) : a <= b := by omega

/-- This pays a linear gap above 13/6 for three or more layers. -/
theorem higher_class_density (a b z n twiceE : Nat)
    (ha : a <= b) (hn : n = a+b+z)
    (he : twiceE >= 4*a+5*b+6*z) : 2*twiceE >= 9*n+3*z := by omega

/-- The small-class branches pay at least the 9/4 threshold. -/
theorem small_classes (n twiceE : Nat) (hn : n >= 174)
    (h : twiceE+72 >= 5*n) : 2*twiceE >= 9*n := by omega

theorem small_next (n a twiceE q : Nat) (hn : n >= 174)
    (hq : q=5 ∨ q=6 ∨ q=7 ∨ q=8)
    (ha : (q=5 → a<=65) ∧ (q=6 → a<=90) ∧ (q=7 → a<=119) ∧ (q=8 → a<=152))
    (h : twiceE >= 4*a+q*(n-a)) (han : a<=n) : 2*twiceE >= 9*n := by
  rcases hq with rfl | rfl | rfl | rfl <;> omega

/-- With high next-degree q>=9, the crude attachment capacity suffices. -/
theorem high_next (n twiceE h q : Nat) (hq : q >= 9)
    (hn : n <= (q+1)*h) (hs : twiceE >= 4*n+(q-4)*h) :
    2*twiceE >= 9*n := by
  have hm : q+1 <= 2*(q-4) := by omega
  have hh := Nat.mul_le_mul_right h hm
  rw [Nat.mul_assoc] at hh
  omega

/-- With internal degree >=3 in the next class, q>=6 suffices. -/
theorem dense_next (n twiceE h q : Nat) (hq : q >= 6)
    (hn : n <= (q-2)*h) (hs : twiceE >= 4*n+(q-4)*h) :
    2*twiceE >= 9*n := by
  have hm : q-2 <= 2*(q-4) := by omega
  have hh := Nat.mul_le_mul_right h hm
  rw [Nat.mul_assoc] at hh
  omega

/-- The 9/4 threshold implies the additive global gap for n>=174. -/
theorem density_threshold (n twiceE : Nat) (hn : n >= 174)
    (he : 2*twiceE >= 9*n) : 3*twiceE >= 13*n+12 := by omega

#print axioms endpoint_deficit
#print axioms three_shared_impossible
#print axioms matched_small_impossible
#print axioms endpoint_fibers
#print axioms five_separator
#print axioms two_layer
#print axioms higher_class_budget
#print axioms higher_class_density
#print axioms small_classes
#print axioms small_next
#print axioms high_next
#print axioms dense_next
#print axioms density_threshold
end EndpointCount62
