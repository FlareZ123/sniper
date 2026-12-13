import Std
namespace LengthThree102

-- A second candidate radius for the three four-row sum offsets,
-- when the antipodal cycle is triangular, must be the adjacent integer.
theorem adjacent_radius_candidates (h j H : Int)
    (_hh : 2 <= h) (hj : h < j)
    (a : j-2=h-2 ∨ j-2=h-1 ∨ j-2=H+2-2*h)
    (b : j-1=h-2 ∨ j-1=h-1 ∨ j-1=H+2-2*h) :
    j=h+1 ∧ H=3*h-2 := by omega

-- Sum of the length-three row minus order fixes H once k is known.
theorem H_from_order (n h k d a b H S : Int)
    (hn : n=2*h+2*k+d+1+a+b) (hH : H=h+k+d)
    (hS : S=h+a+H+H+b) : H=S-n+k+1 := by omega

-- If the middle length-four rows match with unchanged assignment,
-- maximum equality forces X=Y. The remaining two entries cannot match.
theorem middle_max (h H X Y : Int)
    (_hh : 2 <= h) (hH : h+2 <= H) (hY : H < Y)
    (hm : max (max h H) (max (X-1) Y) =
          max (max (h+1) (H-1)) (max X (Y-1))) : X=Y := by omega
theorem middle_cancel (h H : Int) (hH : h+2 <= H)
    (hm : h=h+1 ∨ h=H-1) : False := by omega

-- Cross-branch case: one length-four off-cycle root forces d+a+b=4.
-- The competing nontriangle-adjacent candidate's required H' is
-- absent from the actual length-three row.
theorem triangle_cross (k d a b H j d' H' : Int)
    (hk : k>=2) (hd : d>=1) (_ha : a>=1) (hb : b>=1)
    (hO : d+a+b=4) (hH : H=1+k+d)
    (hj : j>=2) (hd' : d'>=1) (hH' : H'=j+d'+1)
    (hval : H'=d+2) (hmem : H'=1+a ∨ H'=H ∨ H'=H+b) : False := by omega

-- In the triangular-adjacent case the end events of the two
-- step-two row-sum intervals rule out swapping the remaining R0 entries.
theorem triangular_arm_swap (k d H _a b a' : Int)
    (hk : k>=2) (hd : d>=1) (hH : H=1+k+d)
    (hs : a'=H+b-1) (he : 2*a'+1=k+2*b) : False := by omega

-- For two antipodal sites on one cycle, two length-three row values
-- determine the connector length independently of the marked radius.
theorem two_short_rows (n h k d a b H U V : Int)
    (hn : n=2*h+2*k+d+1+a+b) (hH : H=h+k+d)
    (hu : U=H+a) (hv : V=H+b) : d=U+V+1-n := by omega

end LengthThree102
#print axioms LengthThree102.adjacent_radius_candidates
#print axioms LengthThree102.H_from_order
#print axioms LengthThree102.middle_max
#print axioms LengthThree102.middle_cancel
#print axioms LengthThree102.triangle_cross
#print axioms LengthThree102.triangular_arm_swap
#print axioms LengthThree102.two_short_rows
