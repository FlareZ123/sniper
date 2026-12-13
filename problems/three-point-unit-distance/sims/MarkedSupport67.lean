import Std

-- On a circle, proportional nonconstant real radicands with
-- positively proportional second harmonics have the same normalizing constant.
theorem mark67_circle_normalization (a b c k : Rat)
    (hb : b = c*a) (hk : k=c^2)
    (h : 1/4-b^2=k*(1/4-a^2)) : k=1 := by grind

-- Equality of radicands: the original squared distances agree or complement.
theorem mark67_radical_eq (q p : Rat) (h : q*(1-q)=p*(1-p)) :
    q=p ∨ q+p=1 := by grind

-- A circle on a sphere with center at normal height h0; the constant
-- coefficient of distance to a point at height h is fixed by the sphere.
theorem mark67_circle_sphere_constant (r a h h0 : Rat)
    (hs : a+(h-h0)^2=r+h0^2) : r+a+h^2=2*r+2*h0*h := by grind

theorem mark67_great_circle_no_complement (r : Rat)
    (hr : r != 1/4) : 2*r+2*r != 1 := by grind

-- Dual cutting: optimization of r=(B/sqrt(n))^(2/(2d-1)).
theorem mark67_cutting_exponents (d : Rat) (h : 2*d-1 != 0) :
    1-1/(2*d-1)=(2*d-2)/(2*d-1) ∧
    1/2+1/(2*(2*d-1))=d/(2*d-1) ∧
    1-(d-1)/(2*d-1)=d/(2*d-1) := by grind

-- Marked rich sphere count and nondegenerate count meet at M^(14/11).
theorem mark67_heavy_balance :
    (7:Rat)/(11/2)=14/11 ∧
    (7:Rat)-2*(14/11)=49/11 ∧
    (4:Rat)-(49/11)*(264/775)=1924/775 ∧
    (4:Rat)+264/775-9*(32/155)=1924/775 ∧
    (12:Rat)/5+2/5*(32/155)=1924/775 ∧
    (77:Rat)/31-1924/775=1/775 := by grind

-- Nondegenerate sphere and plane contributions.
theorem mark67_nondegenerate_slack :
    (4:Rat)+(7/2)*(7/10)-17*(264/775)<1924/775 ∧
    (2:Rat)+7*(7/10)-17*(264/775)<1924/775 ∧
    (4:Rat)-(9/2)*(264/775)<1924/775 ∧
    (2:Rat)+7/10-2*(264/775)<1924/775 ∧
    (1:Rat)+2*(7/10)-264/775<1924/775 ∧
    (3:Rat)+5*(7/10)-17*(264/775)<1924/775 ∧
    (3:Rat)-3*(264/775)<1924/775 ∧
    (3:Rat)-2*(264/775)<1924/775 ∧ (2:Rat)<1924/775 := by
  repeat' apply And.intro
  all_goals grind

-- Degenerate sphere/plane contributions, in terms of off-core occupancy.
theorem mark67_degenerate_slack :
    (4:Rat)+(5/2)*(7/10)-17*(264/775)<1924/775 ∧
    (3:Rat)+5*(7/10)-17*(264/775)<1924/775 ∧
    (2:Rat)+7*(7/10)-17*(264/775)<1924/775 ∧
    (4:Rat)-(11/2)*(264/775)<1924/775 ∧
    (3:Rat)-3*(264/775)<1924/775 ∧
    (2:Rat)+7/10-2*(264/775)<1924/775 ∧
    (4:Rat)-(9/2)*(264/775)<1924/775 ∧
    (3:Rat)-2*(264/775)<1924/775 := by
  repeat' apply And.intro
  all_goals grind

-- Deletion, links, contained and circular comparisons.
theorem mark67_other_slack :
    (37:Rat)/13-7/13*(7/10)<1924/775 ∧
    (7:Rat)/3-(7/10)/3<1924/775 ∧
    (3:Rat)-7/10<1924/775 ∧
    (34:Rat)/15+14/15*(32/155)=1906/775 ∧
    (1906:Rat)/775<1924/775 ∧
    (3:Rat)-3*(32/155)<1924/775 ∧
    (369:Rat)/197<1924/775 ∧
    (32:Rat)/155<1/4 := by
  repeat' apply And.intro
  all_goals grind

#print axioms mark67_circle_normalization
#print axioms mark67_radical_eq
#print axioms mark67_circle_sphere_constant
#print axioms mark67_great_circle_no_complement
#print axioms mark67_cutting_exponents
#print axioms mark67_heavy_balance
#print axioms mark67_nondegenerate_slack
#print axioms mark67_degenerate_slack
#print axioms mark67_other_slack
