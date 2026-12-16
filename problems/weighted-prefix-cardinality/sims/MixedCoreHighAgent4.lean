import Std

/-- Scalar large-threshold budget for a retained two-a word. -/
theorem highCapacity (u t d l r z : Nat)
    (hu : t ≤ u) (hs : l + r = t + d)
    (hdis : (t-l) + (t-r) ≤ t)
    (hz : z ≤ u-t) (hz' : z ≤ (l-t)+(r-t)) :
    t - ((t-l)+(t-r)) + z ≤ min u d := by
  omega

/-- Truncated local criterion at any threshold. -/
theorem truncatedCapacity (u t d l r z : Nat)
    (hs : l + r = t + d)
    (hdis : (min u t-l)+(min u t-r) ≤ min u t)
    (hz : z ≤ u-min u t) (hz' : z ≤ (l-t)+(r-t))
    (hsmall : u < t → min u l + min u r ≤ u + min u d) :
    min u t - ((min u t-l)+(min u t-r)) + z ≤ min u d := by
  omega

theorem disjointStrips (s y l r : Nat) (h : ¬ (r ≤ y ∧ l ≤ s))
    (hr : r ≤ y) : s < l := by omega

#print axioms highCapacity
#print axioms truncatedCapacity
#print axioms disjointStrips

/-- Self-overlap prevents a positive deficit at the last short gap. -/
theorem nearHighLocal (p q i j u t : Nat)
    (ht : t = p+q) (hu : u < t) (hnear : t ≤ u+1)
    (hself : ¬ (q+i < t ∧ p+j < t)) :
    min u (q+i) + min u (p+j) ≤ u + min u (i+j) := by
  omega

/-- Deficit bound when both strips are short, using the self-overlap condition. -/
theorem smallDeficit (s u t d l r : Nat)
    (hs : s < t) (hu : u < t) (h : l+r=t+d)
    (_hd : d < u) (hself : ¬ (l ≤ s ∧ r ≤ s)) :
    (min u l + min u r - (u+d)) ≤ min (t-u) (t-s-1) := by
  omega

#print axioms nearHighLocal
#print axioms smallDeficit
