import Std

namespace MarkovLocal57

/-- The factor 2/d for a balanced binary split. -/
theorem binary_factor (d k s : Rat) (hd : d ≠ 0)
    (h : 2*k = (4/d)*s) : k = (2/d)*s := by grind

/-- Taking disjoint subsets on one side of the bipartite reference proves additivity. -/
theorem additivity_from_rows (a b ab f g fg d : Rat) (hd : d ≠ 0)
    (ha : f = (2/d)*a) (hb : g = (2/d)*b)
    (hab : fg = (2/d)*ab) (hs : ab=a+b) : fg=f+g := by grind

/-- Comparing nested subsets isolates the individual target row. -/
theorem isolate (s sp b W Wp w d c : Rat)
    (hs : s=d*c*W) (hsp : sp=d*c*Wp)
    (hb : sp=s+b) (hw : Wp=W+w) : b=d*c*w := by grind

/-- Splitting a weight between two parity sheets gives the row pullback formula. -/
theorem parity_pullback (d w t c c' alpha : Rat) (hd : d ≠ 0)
    (h : 2*alpha = (4/d)*(d*c*w*t+d*c'*w*(1-t))) :
    alpha=2*w*(t*c+(1-t)*c') := by grind

/-- Holding the total side mass fixed while perturbing a single coarse row forces equality of the two side constants. -/
theorem side_equality (w t t' c c' alpha : Rat)
    (hw : w ≠ 0) (ht : t ≠ t')
    (h1 : alpha=2*w*(t*c+(1-t)*c'))
    (h2 : alpha=2*w*(t'*c+(1-t')*c')) : c=c' := by grind

/-- Any side constant is the same when the same coarse metric is pulled back. -/
theorem global_equality (w c c' alpha : Rat) (hw : w ≠ 0)
    (h1 : alpha=2*w*c) (h2 : alpha=2*w*c') : c=c' := by grind

/-- The final classical rational uniformization. -/
theorem uniformization (d p u v w c : Rat) (hd : d ≠ 0) (hp : p ≠ 0) :
    (d*c*w)*(d*p)*(u/(d*p))*(v/(d*p)) = c*w*u*v/p := by grind

#print axioms binary_factor
#print axioms additivity_from_rows
#print axioms isolate
#print axioms parity_pullback
#print axioms side_equality
#print axioms global_equality
#print axioms uniformization

end MarkovLocal57
