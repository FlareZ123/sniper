import Lean
set_option maxHeartbeats 1500000

-- Compare the w*h coefficient and trace of the x*x coefficient in the
-- normalized paraboloid lift. M is alpha*(1-alpha)*|m0-m1|^2.
theorem lift_trace_coefficient (M beta q2 qbar2 : Rat)
    (ht : q2=qbar2+M-3*beta/4)
    (hw : beta=2*(-M-q2+qbar2)) : beta=8*M := by grind

-- A convex intermediate center with nonzero displacement is impossible:
-- the rank-one axis matrix is negative on a vector perpendicular to both axes.
theorem convex_axis_obstruction (a D X : Rat)
    (ha : 0 < a) (hb : a < 1) (hD : 0 < D) (hX : X <= D) :
    a*(1-a)*(X-2*D) < 0 := by
  have h1 : 0 < 1-a := by grind
  have h2 := Rat.mul_pos ha h1
  have h3 : 0 < 2*D-X := by grind
  have h4 := Rat.mul_pos h2 h3
  grind

-- If the complex null-separation equation is a F(p)+b F(q)=0,
-- write F(p)=u+iv and F(q)=x+iy and a=(1-ik)/2, b=conj(a).
-- The two real equations give equal squared moduli, and the chord identity.
theorem null_equal_modulus (k u v x y : Rat)
    (hr : u+x+k*(v-y)=0) (hi : v+y+k*(x-u)=0) :
    u*u+v*v=x*x+y*y := by grind

theorem null_chord_identity (k u v x y : Rat)
    (hr : u+x+k*(v-y)=0) (hi : v+y+k*(x-u)=0) :
    (1+k*k)*((u-x)^2+(v-y)^2)=4*(u*u+v*v) := by grind

-- A planar similarity of the radius-half image circle must have scale one
-- if even a single real common neighbor exists. s is the squared scale.
theorem similarity_obstruction (s z : Rat) (hs : 0 < s)
    (hz : z >= 0) (he : 4*s*z=2*s-s*s-1) : s=1 := by
  have hs0 : 0 <= s := by grind
  have hsz := Rat.mul_nonneg hs0 hz
  apply Classical.byContradiction
  intro h
  have hp : 0 < (s-1)*(s-1) := by
    rcases (Rat.le_total : s <= 1 \/ 1 <= s) with hle | hge
    · have hlt : s < 1 := Rat.lt_of_le_of_ne hle h
      have hp : 0 < 1-s := by grind
      have hpp := Rat.mul_pos hp hp
      grind
    · have hlt : 1 < s := Rat.lt_of_le_of_ne hge (Ne.symm h)
      have hp : 0 < s-1 := by grind
      exact Rat.mul_pos hp hp
  grind

-- Strict exponent gates for the K_(5,5)-free isotropic partner subfamily.
theorem isotropic_energy_exponents :
  let r : Rat := 5/11+1/1000
  let h : Rat := 3/11+1/1000
  let l := (9/5)*(1-3*h)
  (3+5*h+(6/13)*r+(12/13)*l)/2 = (3486341/1430000 : Rat) /\
  (3+5*h+(2/3)*r+(2/3)*l)/2 = (806341/330000 : Rat) /\
  (3+5*h+r)/2 < (27/11-1/10000 : Rat) /\
  (3486341/1430000 : Rat) < (27/11-1/10000 : Rat) /\
  (806341/330000 : Rat) < (27/11-1/10000 : Rat) := by grind

#print axioms lift_trace_coefficient
#print axioms convex_axis_obstruction
#print axioms null_equal_modulus
#print axioms null_chord_identity
#print axioms similarity_obstruction
#print axioms isotropic_energy_exponents
