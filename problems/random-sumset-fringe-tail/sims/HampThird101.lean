import Std

namespace HampThird101
abbrev Pt := Int × Int
def plus (p q : Pt) : Pt := (p.1 + q.1, p.2 + q.2)
def minus (p q : Pt) : Pt := (p.1 - q.1, p.2 - q.2)
def old (a : Int) : Pt := (a, 0)
def up (a : Int) : Pt := (a, 1)
def dn (a : Int) : Pt := (a, -1)

theorem pair_diff_match (a b u v : Int) :
    minus (up a) (old u) = minus (old v) (dn b) ↔ u + v = a + b := by
  simp [minus, up, old, dn]
  omega

theorem pair_diff_left_injective (a u v : Int) :
    minus (up a) (old u) = minus (up a) (old v) ↔ u = v := by
  simp [minus, up, old]

theorem pair_diff_right_injective (b u v : Int) :
    minus (old u) (dn b) = minus (old v) (dn b) ↔ u = v := by
  simp [minus, dn, old]

theorem pair_diff_not_old (a u v w : Int) :
    minus (up a) (old u) ≠ minus (old v) (old w) := by
  simp [minus, up, old]

theorem pair_diff_not_opposites (a b u : Int) :
    minus (up a) (old u) ≠ minus (up a) (dn b) := by
  simp [minus, up, old, dn]

theorem pair_sum_match (a b u v : Int) :
    plus (up a) (dn b) = plus (old u) (old v) ↔ a+b=u+v := by
  simp [plus, up, dn, old]

theorem pair_sum_injective (a u v : Int) :
    plus (up a) (old u) = plus (up a) (old v) ↔ u=v := by
  simp [plus, up, old]

theorem pair_sum_not_old (a u v w : Int) :
    plus (up a) (old u) ≠ plus (old v) (old w) := by
  simp [plus, up, old]

theorem pair_sum_distinct_tags (a b u v : Int) :
    plus (up a) (old u) ≠ plus (dn b) (old v) := by
  simp [plus, up, old, dn]

theorem modtwo_distinct_sum (x v : Int) (h : x%2 ≠ v%2) : (x+v)%2=1 := by
  omega

theorem half_step_odd (S u v w : Int) (h : S%2=1) :
    S - 2*u ≠ 2*v-2*w ∧ S-2*u ≠ -(2*v-2*w) := by omega

theorem half_step_incident (S u v : Int) :
    S-2*u = -(S-2*v) ↔ u+v=S := by omega

theorem half_step_no_old_pair (S x v y : Int) (h : S%2=1) :
    S+2*y ≠ 2*x+2*v := by omega

theorem half_step_new_label (S x u v : Int) (h : S%2=1) :
    2*x+S ≠ 2*u+2*v := by omega

theorem half_step_diagonal (S x v : Int) :
    2*S = 2*x+2*v ↔ S=x+v := by omega

-- Elementary bounds used in the deletion induction.  Int is used only
-- to avoid truncated subtraction, with nonnegative ranks as hypotheses.
theorem rank_drop_two (q : Int) (h : 4 ≤ q) :
    (q-2)*(q-1)+2*q < q*q-q+3 := by
  have e : (q-2)*(q-1)+2*q = q*q-q+2 := by grind
  omega

theorem third_recurrence (q : Int) :
    (q-1)*(q-1)-(q-1)+3+(2*q-2) = q*q-q+3 := by grind

theorem centered_extension_small (q : Int) (h : 1 ≤ q) :
    (q-1)*(q-1)+3 ≤ q*q-q+3 := by
  have e : (q-1)*(q-1)+3 = q*q-2*q+4 := by grind
  omega

theorem overlap_split_bound (q a b B D E : Int)
    (hab : a+b=q-1) (hB : B ≤ (q-2)*(q-1)+2)
    (hD : D ≤ 2*a+1) (hE : E ≤ 2*b) :
    B+D+E ≤ q*q-q+3 := by
  have e : (q-2)*(q-1)+2+2*(q-1)+1 = q*q-q+3 := by grind
  omega

theorem loop_split_bound (q B n : Int) (hq : 4≤q)
    (hB : B≤(q-2)*(q-1)+2) (hn : n≤q-1) :
    B+1+n ≤ q*q-q+3 := by
  have e : (q-2)*(q-1)+2+1+(q-1) = q*q-2*q+4 := by grind
  omega

theorem split_product (a b : Int) (ha : 1≤a) (hb : 1≤b) :
    a*b ≥ a+b-1 := by
  have h : 0 ≤ (a-1)*(b-1) := Int.mul_nonneg (by omega) (by omega)
  have e : (a-1)*(b-1)=a*b-a-b+1 := by grind
  omega

theorem split_merge_identity (a b : Int) :
    (a+b)*(a+b+1)-a*(a+1)-b*(b+1)=2*a*b := by grind

theorem third_gap (q : Int) (hq : 5≤q) :
    q*q-q+3+1 < q*q ∧ q*q-1 > q*q-q+3 := by omega

theorem third_divot_larger_size (q : Int) (hq : 5≤q) :
    2*(q*q-q+5)-1-(q+1)*(q+2)>0 := by
  have e : 2*(q*q-q+5)-1-(q+1)*(q+2)=q*(q-5)+7 := by grind
  have hp : 0≤q*(q-5) := Int.mul_nonneg (by omega) (by omega)
  omega

theorem third_divot_padding (q : Int) (hq : 5≤q) :
    2*q+5≤q*q-q+6 := by
  have h : 0≤q*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have e : q*(q-3)=q*q-3*q := by grind
  omega

#print axioms pair_diff_match
#print axioms pair_diff_left_injective
#print axioms pair_diff_right_injective
#print axioms pair_diff_not_old
#print axioms pair_diff_not_opposites
#print axioms pair_sum_match
#print axioms pair_sum_injective
#print axioms pair_sum_not_old
#print axioms pair_sum_distinct_tags
#print axioms modtwo_distinct_sum
#print axioms half_step_odd
#print axioms half_step_incident
#print axioms half_step_no_old_pair
#print axioms half_step_new_label
#print axioms half_step_diagonal
#print axioms rank_drop_two
#print axioms third_recurrence
#print axioms centered_extension_small
#print axioms overlap_split_bound
#print axioms loop_split_bound
#print axioms split_product
#print axioms split_merge_identity
#print axioms third_gap
#print axioms third_divot_larger_size
#print axioms third_divot_padding
end HampThird101
