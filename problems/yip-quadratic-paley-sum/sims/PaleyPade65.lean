import Std

set_option warningAsError true

namespace PaleyPade65

-- The exact signed projection energy bounds the total collision excess
-- independently of the size of the asymmetric part.
theorem energyBudget (d u W b E Delta : Int)
    (hu : d <= u) (hW : W <= d) (hb : b <= W)
    (hE : 0 <= E) (hDelta : 0 <= Delta)
    (hid : Delta = -2*u+4*W+2*b-4*E) :
    E <= d /\ 2*E <= 3*d-u /\ u <= 3*W := by omega

-- The initial Padé interpolation order floor(d/3)-17 is enough
-- for the finite integrality certificate (resultant degree <=144).
theorem padeOrder (d J : Nat) (hd : 4096 <= d)
    (hJ : J = d/3-17) :
    288 < J+1 /\ d < 4*(J-3) /\ 2*J+16 < 2*d/3-16 := by omega

-- After extending the homogeneous recurrence to almost all directions,
-- at most two incompatible directions can remain.
theorem twoExceptional (d J : Nat) (hd : 4096 <= d)
    (hJ : J = (d-4)/2) : d < 3*(J-3) := by omega

-- The generic rational defect has degree difference one. A positive
-- denominator degree forces excessive collision cost or a bounded h.
theorem denominatorElimination (d h t E : Nat)
    (hd : 4096 <= d) (ht : t <= 2)
    (henergy : 2*E+h <= 2*d) (hcost : t*(d-24) <= E)
    (hrank : d-14 <= (h+8)*(h+9)) : t=0 := by
  have htCases : t=0 \/ t=1 \/ t=2 := by omega
  rcases htCases with h0 | h1 | h2
  · exact h0
  · subst t
    have hh : h <= 48 := by omega
    have hp : (h+8)*(h+9) <= 56*57 :=
      Nat.mul_le_mul (by omega) (by omega)
    omega
  · subst t
    omega

-- With a linear defect and two exceptional directions, h<=22 from
-- energy, which contradicts the diagonal rank bound for large d.
theorem oneExceptional (d h J E : Nat)
    (hd : 4096 <= d) (hJ : J = (d-4)/2)
    (henergy : 2*E+h <= 2*d) (hcost : 2*(J-3) <= E)
    (hrank : d-4 <= (h+4)*(h+5)) : False := by
  have hh : h <= 22 := by omega
  have hp : (h+4)*(h+5) <= 26*27 :=
    Nat.mul_le_mul (by omega) (by omega)
  omega

-- If the sole exceptional direction exists, a high denominator degree H
-- forces almost all projection energy into that direction, leaving <=30
-- units of allowed-direction signed energy.
theorem exceptionalEnergy (d u h k H E W b Delta : Int)
    (hu : u=d+h) (hk : u=2*k)
    (hH : d-5 <= 2*H) (hcost : 3*H-k <= E)
    (hW : W <= d) (hb : b <= d)
    (hid : Delta = -2*u+4*W+2*b-4*E) : Delta <= 30 := by omega

#print axioms energyBudget
#print axioms padeOrder
#print axioms twoExceptional
#print axioms denominatorElimination
#print axioms oneExceptional
#print axioms exceptionalEnergy

end PaleyPade65
