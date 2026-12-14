import Std

namespace SingleMark147

-- The graph-theoretic hypotheses supplying these integers are in the manuscript.
theorem exact_increment (b f r : Int) :
    3 * (2*b + f - 1 + r) - 4 * (b + f) =
      (r + b - 1) + (b + 2*r - 2) - f := by omega

theorem equality_components (m l s c : Int)
    (h1 : l <= 2*m) (h2 : c <= s)
    (heq : l + c = 2*m + s) : l = 2*m /\ c = s := by omega

theorem degree_three_equality (d db assigned : Nat)
    (hd : 3 <= d) (hb : assigned <= db)
    (heq : d + db = assigned + 3) : d = 3 /\ assigned = db := by omega

theorem strict_far_budget (b f r : Int)
    (hf : f <= 2*b - 2 + 2*r)
    (hne : Not (f = 2*b - 2 + 2*r)) :
    f <= 2*b - 3 + 2*r := by omega

theorem quantitative_margin (b f r : Int)
    (hf : f <= 2*b - 3 + 2*r) :
    r <= 2*b + 3*r - f - 3 := by omega

theorem clean_pair_other_end_not_five (m : Nat) :
    Not (3*m + 1 = 5) := by omega

theorem via_mark_not_five (m n d : Nat) (hd : d = 1 \/ d = 2) :
    Not (3*m + 3*n + d + 2 = 5) := by omega

theorem triple_center_not_four (m : Nat) :
    Not (3*m + 2 = 4) := by omega

theorem delete_preserves_negative (old increment r : Int)
    (hneg : old < 0) (hr : 0 <= r) (hnonneg : r <= increment) :
    old - increment < 0 := by omega

end SingleMark147

#print axioms SingleMark147.exact_increment
#print axioms SingleMark147.equality_components
#print axioms SingleMark147.degree_three_equality
#print axioms SingleMark147.strict_far_budget
#print axioms SingleMark147.quantitative_margin
#print axioms SingleMark147.clean_pair_other_end_not_five
#print axioms SingleMark147.via_mark_not_five
#print axioms SingleMark147.triple_center_not_four
#print axioms SingleMark147.delete_preserves_negative
