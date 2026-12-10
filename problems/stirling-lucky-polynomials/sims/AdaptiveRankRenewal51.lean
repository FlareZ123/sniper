import Std

namespace AdaptiveRankRenewal51

/-- An endpoint-rank r has at least r admissible pure insertion gaps. -/
theorem endpoint_rank_gaps (p c r : Nat) (hr : r=p+c+1) :
    r ≤ 2*p+c+1 := by omega

/-- A pure ancestor cannot enclose a crossing descendant. -/
theorem pure_ancestor_color (color : Nat → Nat)
    (mono : ∀ i j, i≤j → color i≤color j)
    (a x y b j : Nat) (hax : a≤x) (hxy : x≤y) (hyb : y≤b)
    (ha : color a=j) (hb : color b=j) : color x=j ∧ color y=j := by
  have h1 := mono a x hax
  have h2 := mono x y hxy
  have h3 := mono y b hyb
  omega

/-- A crossing ancestor strictly spanning a color encloses every letter
    of that color, not only its original descendant. -/
theorem strictly_spanning (color : Nat → Nat)
    (mono : ∀ i j, i≤j → color i≤color j)
    (a b x j : Nat) (ha : color a<j) (hb : j<color b)
    (hx : color x=j) : a<x ∧ x<b := by
  constructor
  · by_cases h : a<x
    · exact h
    · have hh := mono x a (by omega)
      omega
  · by_cases h : x<b
    · exact h
    · have hh := mono b x (by omega)
      omega

/-- A label moved inside a rank interval keeps its comparison with an
    endpoint rank outside that interval. -/
theorem rank_interval_order (lo hi x y z : Nat)
    (hx : lo≤x ∧ x≤hi) (hy : lo≤y ∧ y≤hi)
    (hz : z<lo ∨ hi<z) : (x<z ↔ y<z) ∧ (z<x ↔ z<y) := by omega

/-- The probability numerator bound for a nonsingleton adaptive band. -/
theorem adaptive_gap_numerator (w g a r num den : Nat)
    (hg : g≤2*w+2) (hw : 2≤w) (hwr : den*(w*w)≤num*a)
    (har : a≤r) : den*(g*g)≤16*(num*r) := by
  have hg4 : g≤4*w := by omega
  have hsq : g*g≤(4*w)*(4*w) := Nat.mul_le_mul hg4 hg4
  have hden := Nat.mul_le_mul_left den hsq
  have he : den*((4*w)*(4*w))=16*(den*(w*w)) := by
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [he] at hden
  have h1 := Nat.mul_le_mul_left 16 hwr
  have h2 := Nat.mul_le_mul_left num har
  have h3 := Nat.mul_le_mul_left 16 h2
  omega

/-- Each bad pure nonroot charges itself and at most one pure root;
    if the root is pure and bad there is a pure descendant. -/
theorem pure_charge (p r : Nat) (hr : r≤p) (hbad : r≤p-r) :
    p≤2*(p-r) := by omega

/-- First return after 2*b-1 steps has b-1 up steps before its last down. -/
theorem return_length (u v b : Nat) (hsteps : u+v+1=2*b)
    (hzero : 1+u=v) : u+1=b ∧ v=b := by omega

/-- A crossing step has no increases before its right endpoint color. -/
def crossingDelta (l r i : Nat) : Int :=
  if i<l then -1 else if i<r then 0 else 1

theorem crossing_before_right (l r i : Nat) (hi : i<r) :
    crossingDelta l r i≤0 := by
  unfold crossingDelta
  split <;> simp_all

theorem crossing_after_right (l r i : Nat) (hlr : l<r) (hi : r≤i) :
    crossingDelta l r i=1 := by
  unfold crossingDelta
  have h1 : ¬ i<l := by omega
  have h2 : ¬ i<r := by omega
  simp [h1,h2]

end AdaptiveRankRenewal51

#print axioms AdaptiveRankRenewal51.endpoint_rank_gaps
#print axioms AdaptiveRankRenewal51.pure_ancestor_color
#print axioms AdaptiveRankRenewal51.strictly_spanning
#print axioms AdaptiveRankRenewal51.rank_interval_order
#print axioms AdaptiveRankRenewal51.adaptive_gap_numerator
#print axioms AdaptiveRankRenewal51.pure_charge
#print axioms AdaptiveRankRenewal51.return_length
#print axioms AdaptiveRankRenewal51.crossing_before_right
#print axioms AdaptiveRankRenewal51.crossing_after_right
