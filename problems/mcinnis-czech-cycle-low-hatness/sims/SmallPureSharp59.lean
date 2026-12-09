import Std

namespace SmallPureSharp59

/-- Group masses for the nonbinary four-label support A=0->1,
    B=1->0, C=2->0, one pure source of color 2. -/
theorem four_masses (t a b c : Int)
    (h0 : 3*a+b+c=2*t) (h1 : 3*b+a=t) (h2 : 3*c=t) :
    2*a=t ∧ 6*b=t ∧ 3*c=t := by omega

/-- At q=5 with the extra label a second pure source of color 2. -/
theorem five_extra_pure_two (t a b c : Int)
    (h0 : 4*a+b+c=2*t) (h1 : 4*b+a=t) (h2 : 4*c=2*t) :
    3*a=t ∧ 6*b=t ∧ 2*c=t := by omega

/-- At q=5 the extra label lies in low special class 0. -/
theorem five_extra_class_zero (t a b c : Int)
    (h0 : 4*a+b+c=3*t) (h1 : 4*b+a=t) (h2 : 4*c=t) :
    3*a=2*t ∧ 12*b=t ∧ 4*c=t := by omega

/-- At q=5 the extra label lies in low special class 1. -/
theorem five_extra_class_one (t a b c : Int)
    (h0 : 4*a+b+c=2*t) (h1 : 4*b+a=2*t) (h2 : 4*c=t) :
    3*a=t ∧ 12*b=5*t ∧ 4*c=t := by omega

/-- At q=5 both pure-source target types C and D occur. -/
theorem five_both_third_arcs (t a b c d : Int)
    (h0 : 4*a+b+c=2*t) (h1 : 4*b+a+d=2*t)
    (h2 : 4*(c+d)=t) (hc : 0<c) (hd : 0<d) :
    12*a=5*t-4*c ∧ 12*b=4*t+4*c ∧ 3*a>t ∧ 3*b>t := by omega

/-- If a singleton normalized deficit exceeds 2/5, the opposite side
    cannot contain a pure label (its cap is 2/5). -/
theorem five_cap_strict (t x s : Int) (hs : 5*s=2*t)
    (hx : 5*x>2*t) : x>s := by omega

/-- The size-two class on a binary five-label side has deficit 2t/3. -/
theorem five_size_two_deficit (t L delta : Int)
    (hL : 3*L=4*t) (hd : delta=2*t-L) : 3*delta=2*t := by omega

theorem five_forced_star_threshold (t a eps s : Int)
    (ht : 0<t) (hs : 5*s=2*t) (ha : 6*a>=t) (he : 3*eps>=t) :
    a+eps>s := by omega

/-- If both reciprocal-arc deficit masses exceed t/3, a column avoiding
    either must have deficit below t/15. -/
theorem five_small_column (t a eps s : Int)
    (hs : 5*s=2*t) (ha : 3*a>t) (h : a+eps<=s) :
    15*eps<t := by omega

/-- Three such small columns and two capped columns cannot sum to t. -/
theorem five_three_small_impossible (t e1 e2 e3 e4 e5 : Int)
    (h1 : 15*e1<t) (h2 : 15*e2<t) (h3 : 15*e3<t)
    (h4 : 5*e4<=2*t) (h5 : 5*e5<=2*t) :
    e1+e2+e3+e4+e5<t := by omega

/-- Even two small columns cannot host a quarter of the total mass. -/
theorem five_two_small_insufficient (t e1 e2 c d : Int)
    (ht : 0<t) (h1 : 15*e1<t) (h2 : 15*e2<t)
    (hm : 4*(c+d)=t) : e1+e2<c+d := by omega

#print axioms four_masses
#print axioms five_extra_pure_two
#print axioms five_extra_class_zero
#print axioms five_extra_class_one
#print axioms five_both_third_arcs
#print axioms five_cap_strict
#print axioms five_size_two_deficit
#print axioms five_forced_star_threshold
#print axioms five_small_column
#print axioms five_three_small_impossible
#print axioms five_two_small_insufficient
end SmallPureSharp59
