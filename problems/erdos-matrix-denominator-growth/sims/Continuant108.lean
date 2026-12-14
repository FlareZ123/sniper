import Std

namespace Continuant108

-- The three groups have size 3.  These are the per-interior-vertex margins.
theorem gadget (U V X Y : Rat)
    (hX : 3*(U-X)+3*(Y-X)=1)
    (hY : 3*(Y-X)+3*(Y-V)=1) :
    3*(U-X)=U-V+1/3 ∧ 3*(Y-V)=U-V+1/3 ∧
    U-X=(U-V)/3+1/9 ∧ Y-X=2/9-(U-V)/3 := by
  grind

-- Exact scalar verification of the full positivity argument.  cmin is at
-- least 1/(45*m), cmax at most 1/(25*m), and the oscillation contraction
-- coefficient is at most 1/6.  Scale the unknowns by m.
theorem mainPositive (lo hi cmin cmax : Rat)
    (hlo : (1:Rat)/45 ≤ cmin)
    (hhi : cmax ≤ (1:Rat)/25)
    (hs : cmin ≤ lo+hi)
    (hosc : hi-lo ≤ cmax-cmin+(hi-lo)/6) :
    (1:Rat)/2250 ≤ lo := by
  grind

-- Assuming the main positive upper bound, all new unsigned potentials and
-- all three kinds of edge weights are strictly positive.
theorem gadgetPositive (u v : Rat)
    (hu : 0 < u) (hv : 0 < v)
    (hu' : u ≤ (1:Rat)/75) (hv' : v ≤ (1:Rat)/75) :
    let e := (u+v)/3+1/9
    let f := (2:Rat)/9-(u+v)/3
    0 < e ∧ 0 < f ∧ 0 < e-u ∧ 0 < e-v ∧ 3*e+3*f=1 ∧ 3*e=u+v+1/3 := by
  dsimp
  grind

#print axioms gadget
#print axioms mainPositive
#print axioms gadgetPositive
end Continuant108
