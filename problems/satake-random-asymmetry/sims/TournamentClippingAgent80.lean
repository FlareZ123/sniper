import Std

namespace TournamentClippingAgent80

def clip (B K x : Int) : Int := min B (max (-K) x)

/-- Bilateral clipping preserves the cyclic triple constraint. -/
theorem clip_triangle (B d x y z : Int) (_hB : 0 ≤ B) (_hd : 0 ≤ d)
    (h : x + y + z ≤ -d) :
    clip B (2*B+d) x + clip B (2*B+d) y + clip B (2*B+d) z ≤ -d := by
  unfold clip
  omega

/-- Positive clipping requires at least one bad endpoint. -/
theorem high_edge_bad_endpoint (a b t r A : Int)
    (h : t + a + b ≤ r) (ht : t > r + 2*A) : a < -A ∨ b < -A := by
  omega

-- Exact rational sufficient-condition check at each first order.
def beta (h g A : Rat) : Rat := 1/2 - h*g/(2*A*A)
def coeff (n h g A d : Rat) : Rat := n*beta h g A/4 - d/8

def passes (n h g A B d : Rat) : Prop :=
  B > h + 2*A ∧
  B*(n-4) ≥ h*(n-2) + 2*A*n ∧
  0 < beta h g A ∧
  0 < coeff n h g A d ∧
  d*(n-1/n)/24 > h*(B+(2*B+d)+1)/16 + h*(2*B+d)*n/(128*coeff n h g A d)

theorem threshold_mod0 : passes 1364 7 (7/3) (129/20) 20 1 := by
  unfold passes
  decide +kernel
theorem threshold_mod1 : passes 521 6 2 (59/10) 18 2 := by
  unfold passes
  decide +kernel
theorem threshold_mod2 : passes 270 5 2 (49/10) 15 3 := by
  unfold passes
  decide +kernel
theorem threshold_mod3 : passes 151 4 2 (87/20) 13 4 := by
  unfold passes
  decide +kernel

#print axioms clip_triangle
#print axioms threshold_mod0
#print axioms threshold_mod1
#print axioms threshold_mod2
#print axioms threshold_mod3
end TournamentClippingAgent80
