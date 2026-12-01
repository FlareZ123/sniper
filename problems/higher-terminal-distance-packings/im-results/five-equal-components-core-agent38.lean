import Std

set_option maxHeartbeats 5000000

/-- Relative to a tripod center, two difference-form distances can satisfy
    the triangle inequality only if both outer labels precede the new label.
    They would then be incompatible middles on one chosen geodesic. -/
theorem two_difference_forms (a b t u v : Int)
    (ha : 0 < a) (hb : 0 < b) (ht : 0 < t)
    (hu : 0 < u) (hv : 0 < v)
    (du : u = t-a ∨ u = a-t) (dv : v = t-b ∨ v = b-t)
    (tri : a+b ≤ u+v) :
    a < t ∧ b < t ∧ u = t-a ∧ v = t-b := by
  rcases du with h1 | h1 <;> rcases dv with h2 | h2 <;> omega

/-- A sum-form label and a strict center triple force a further strict triple. -/
theorem sum_with_strict (a b t u v : Int)
    (ha : 0 < a) (hb : 0 < b) (ht : 0 < t)
    (du : u=t+a) (lo1 : t-b < v) (lo2 : b-t < v) (hi : v<t+b) :
    a+b < u+v ∧ u < a+b+v ∧ v < a+b+u := by omega

/-- The only possible degenerate triple between a difference-form label
    and a strict center triple would put the new label and the center
    on the same pair interval, incompatibly. -/
theorem difference_with_strict (a b t u v : Int)
    (ha : 0 < a) (hb : 0 < b) (ht : 0 < t) (hu : 0 < u)
    (du : u=t-a ∨ u=a-t)
    (lo1 : t-b < v) (lo2 : b-t < v) (hi : v<t+b)
    (deg : u+v=a+b ∨ u+a+b=v ∨ v+a+b=u) :
    a<t ∧ u=t-a ∧ u+v=a+b ∧ t≠a-u ∧ t≠u-a := by
  rcases du with h1 | h1 <;> rcases deg with h2 | h2 | h2 <;> omega

/-- A one-sum outsider and a tripod-center outsider have swapped distances
    to the sum pair, and their distances to the third label differ by a+b.
    Any degeneracy with either sum-pair label forces D=a+b. -/
theorem one_sum_and_center (a b D : Int)
    (ha : 0 < a) (hb : 0 < b) (lo : a+b ≤ D)
    (deg : D=a+b ∨ D=a-b ∨ D=b-a) : D=a+b := by
  rcases deg with h | h | h <;> omega

/-- Strict tail type: a strict triangle with a two-edge continuation. -/
theorem tail_type_bound (a b c u v s : Int)
    (hc : 1 ≤ c) (hv : 1 ≤ v)
    (hs : u+v+(a+b+c)/2 ≤ s) :
    c+3*(a+b)+6*u+4*v ≤ 6*s-1 := by omega

/-- Shortcut type: a five-point line with only its extremal distance shortened. -/
theorem shortcut_type_bound (a b c u v s : Int)
    (hc : u+v+1 ≤ c)
    (hs : (a+b+c+u+v)/2 ≤ s) :
    3*(a+b)+5*(u+v)+c ≤ 6*s+1 := by omega

/-- Marked tripod with a two-label arm. -/
theorem marked_tripod_bound (a b c u s : Int)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hu : 1 ≤ u)
    (hs : a+b+c+u ≤ s) :
    4*(a+b+u)+6*c ≤ 6*s-6 := by omega

/-- Strict triangles at both ends of a shortcut force its length to exceed
    the distance between the first and last tail labels. -/
theorem shortcut_length (a b c w : Int)
    (h1 : a-b-w<c) (h2 : b+w-a<c)
    (h3 : a+w-b<c) (h4 : b-a-w<c) : w+1≤c := by omega

#print axioms two_difference_forms
#print axioms sum_with_strict
#print axioms difference_with_strict
#print axioms one_sum_and_center
#print axioms tail_type_bound
#print axioms shortcut_type_bound
#print axioms marked_tripod_bound
#print axioms shortcut_length
