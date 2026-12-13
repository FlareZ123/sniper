import Std

namespace Markov57

/-- One positive split coordinate preserves its allocated Fisher term. -/
theorem split_term (a p u v : Rat) (ha : a ≠ 0) :
    (a*u)*(a*v)/(a*p)=a*(u*v/p) := by grind

/-- Finite sum of scalar multiples; no finite-cardinality restriction. -/
theorem sum_scaled (xs : List Rat) (c : Rat) :
    (xs.map (fun x => x*c)).sum = xs.sum*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.sum_cons, ih]; grind

/-- An arbitrary finite split with normalized weights preserves a row Fisher term. -/
theorem split_fisher (ws : List Rat) (p u v : Rat)
    (hnz : forall a, a ∈ ws → a ≠ 0) (hs : ws.sum = 1) :
    (ws.map (fun a => (a*u)*(a*v)/(a*p))).sum = u*v/p := by
  have hm : ws.map (fun a => (a*u)*(a*v)/(a*p)) = ws.map (fun a => a*(u*v/p)) := by
    apply List.map_congr_left
    intro a ha
    exact split_term a p u v (hnz a ha)
  rw [hm, sum_scaled, hs]
  grind

/-- Uniform split into d equal coordinates, with d represented algebraically. -/
theorem uniform_split (d p u v : Rat) (hd : d ≠ 0) (hp : p ≠ 0) :
    (d*p)*(u/(d*p))*(v/(d*p)) = u*v/(d*p) := by grind

/-- The uniform square-reference calculation for k source copies and k destination copies. -/
theorem square_reference (k u v : Rat) (hk : k ≠ 0) :
    k*k*(u/k)*(v/k)=u*v := by grind

/-- Strictness numerator for a mixed output coordinate, tangent e_i-e_j. -/
theorem overlap_numerator (a b p q r : Rat) (hp : p ≠ 0) (hq : q ≠ 0) :
    (a/p+b/q)*(a*p+b*q+r)-(a-b)*(a-b) =
      a*b*(p+q)*(p+q)/(p*q)+r*(a/p+b/q) := by grind

/-- Two nested subset weight constraints isolate the singleton coefficient. -/
theorem isolate_row (S Sy alpha d C W Wy nu : Rat)
    (hs : S = C*d*W) (hsy : Sy = C*d*Wy)
    (ha : Sy = S+alpha) (hw : Wy = W+nu) :
    alpha = C*d*nu := by grind

/-- Literal non-lumpable split example: source row (3/4,1/4). -/
theorem nonlumpable_example :
    ((3/4 : Rat)/2+(3/4 : Rat)/2) ≠ ((1/4 : Rat)/2+(1/4 : Rat)/2) := by grind

/-- Non-proportionality of the stationary-weight companion on the two-state example. -/
theorem stationary_counterexample :
    ((1/2 : Rat)+(3/4 : Rat))/(1/2 : Rat) ≠
    ((1/2 : Rat)+(1/4 : Rat))/(1/2 : Rat) := by grind

#print axioms split_term
#print axioms sum_scaled
#print axioms split_fisher
#print axioms uniform_split
#print axioms square_reference
#print axioms overlap_numerator
#print axioms isolate_row
#print axioms nonlumpable_example
#print axioms stationary_counterexample

end Markov57
