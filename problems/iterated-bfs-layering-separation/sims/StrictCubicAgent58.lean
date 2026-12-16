import Std

namespace StrictCubic

-- All quantities are natural counts; a2 is the square of the original cap.
-- The analytic cluster argument gives tau_i >= 3/8 a2, c,z <= a2/100,
-- and M <= 3/5 a2. These generous rational thresholds are incompatible.
theorem crossClusterImpossible (a2 t1 t2 c z M X : Nat)
    (ha : 0 < a2) (ht1 : 3*a2 <= 8*t1) (ht2 : 3*a2 <= 8*t2)
    (hc : 100*c <= a2) (hz : 100*z <= a2)
    (hM : 5*M <= 3*a2) (hX : X <= M)
    (hcharge : t1+t2 <= X+c+z) : False := by omega

-- Use a common-neighborhood charge to force the extra high-degree mass small.
theorem extraDegreeMass (base extra D M B : Nat)
    (hsub : base+extra <= D) (hD : D <= 2*M+B) :
    extra+base <= 2*M+B := by omega

-- If the budget on exceptional neighbors is 1/100 of a, every vertex with
-- degree > 9a/10 has > 89a/100 neighbors in the good set.
theorem highHasGood (a d q w : Nat)
    (hd : d = q+w) (hw : 100*w <= a) (hh : 9*a < 10*d) :
    89*a < 100*q := by omega

-- Degree loss is cumulative along nested exact induced children.
theorem predecessorAttrition (t d0 df : Nat) (hloss : df+t <= d0)
    (hfinal : 0 < df) : t < d0 := by omega

-- A greedy exceptional-neighbor removal uses at most W0 / b steps.
theorem trimmingBudget (W0 Wf b t : Nat) (h : Wf+b*t <= W0) :
    b*t <= W0 := by omega

-- At a half-elimination step, a monotone exceptional set shrinks.
theorem broadHalf (before after removed : Nat)
    (hd : after+removed <= before) (hr : before <= 2*removed) :
    2*after <= before := by omega

-- Total duplicate incidence is monotone under adding another neighborhood.
theorem duplicateMonotone (s u ns nu i : Nat)
    (hnewSum : ns = s+i) (hnewUnion : nu <= u+i) (h : u <= s) :
    s-u <= ns-nu := by omega

-- If two disjoint clusters each contain all but e of q neighbors, q <= 2e.
theorem oneCluster (q q1 q2 e : Nat)
    (h1 : q <= q1+e) (h2 : q <= q2+e) (hdisj : q1+q2 <= q) :
    q <= 2*e := by omega

#print axioms crossClusterImpossible
#print axioms extraDegreeMass
#print axioms highHasGood
#print axioms predecessorAttrition
#print axioms trimmingBudget
#print axioms broadHalf
#print axioms duplicateMonotone
#print axioms oneCluster
end StrictCubic
