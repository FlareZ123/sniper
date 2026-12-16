import Std

-- All numerical steps in the resource elimination proof are over integers.
theorem guard_band (a b Q t : Int) :
    (b <= t ∧ t <= Q-a) ↔
    (min a b <= t ∧ t <= Q-min a b ∧
     min a b <= t+a-b ∧ t+a-b <= Q-min a b) := by
  by_cases hab : a <= b
  · rw [Int.min_eq_left hab]
    omega
  · rw [Int.min_eq_right (by omega : b <= a)]
    omega

theorem resource_overlap (ax bx ay byv az bz K C : Int)
    (hz : az = bz)
    (ha : 0 <= ay-az ∧ ay-az <= K-ax)
    (hb : 0 <= byv-bz ∧ byv-bz <= C-bx) :
    -C+bx <= ay-byv ∧ ay-byv <= K-ax := by omega

theorem disjoint_overlap (ax bx ay byv K C : Int)
    (ha : 0 <= ay ∧ ay <= K-ax)
    (hb : 0 <= byv ∧ byv <= C-bx) :
    -C+bx <= ay-byv ∧ ay-byv <= K-ax := by omega

theorem effective_guard (L H v s : Int)
    (hL : L <= 0) (hH : 0 <= H) (hv : L <= v ∧ v <= H) :
    (L-max v 0 <= s ∧ s <= H+max (-v) 0) ↔
    ((L <= s ∧ s <= H) ∨ (L <= s+v ∧ s+v <= H)) := by
  by_cases h : 0 <= v
  · rw [Int.max_eq_left h, Int.max_eq_right (by omega : -v <= 0)]
    omega
  · rw [Int.max_eq_right (by omega : v <= 0), Int.max_eq_left (by omega : 0 <= -v)]
    omega

theorem update_incident (a b K C v : Int) :
    (- (C + max v 0) + (b + max v 0) = -C+b) ∧
    ((K+max (-v) 0) - (a+max (-v) 0) = K-a) ∧
    (a+max (-v) 0-(b+max v 0)=a-b-v) ∧
    ((K+max (-v) 0)-(C+max v 0)=K-C-v) := by
  by_cases h : 0 <= v
  · rw [Int.max_eq_left h, Int.max_eq_right (by omega : -v <= 0)]
    omega
  · rw [Int.max_eq_right (by omega : v <= 0), Int.max_eq_left (by omega : 0 <= -v)]
    omega

theorem band_nesting (l m Q t : Int) (h : l <= m)
    (ht : m <= t ∧ t <= Q-m) : l <= t ∧ t <= Q-l := by omega

#print axioms guard_band
#print axioms resource_overlap
#print axioms disjoint_overlap
#print axioms effective_guard
#print axioms update_incident
#print axioms band_nesting
