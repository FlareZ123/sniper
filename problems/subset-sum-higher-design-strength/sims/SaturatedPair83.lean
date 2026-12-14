import Std

set_option maxHeartbeats 800000

-- The rank-two paired inverse formula, evaluated modulo p-2.
theorem pMinusTwoIdentity (p v D Q H c k S : Int) :
    Q*H*(4-D*p*(p+2))-2*c*D*k*(p-2)*(2*v-p)
      +S*((H+2*c)*(p-2)*(p-2)-4*H*(p-1))
      +4*H*(S+Q*(2*D-1)) =
    (p-2)*(-Q*H*D*(p+4)-2*c*D*k*(2*v-p)
      +S*((H+2*c)*(p-2)-4*H)) := by grind

-- Exact product lower bound for a nonzero integer away from the
-- resonant gap, including the near-endpoint case eta=D-1.
theorem innerGap (D eta : Int) (h1 : 1<=eta) (h2 : eta<=D-1) :
    D-1<=eta*(D-eta) := by
  have h : 0<=(eta-1)*(D-eta-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Exact common-denominator square relation after a saturation scale.
theorem scaledPairSquare (L L' r r' k D J H t c Q : Int)
    (hLL : L*L'=J*H) (hk : L*r'-L'*r=2*D*k)
    (hH : H+c=t*D*D) (hK : k*k=J*(J*Q*Q-t*r*r')) :
    (L*r'+L'*r)*(L*r'+L'*r)=4*(D*D*J*J*Q*Q-J*c*r*r') := by grind

-- The smaller product in the unprimed upper-gap formula.
theorem saturatedGap (D J Q k eta u u' delta c : Int)
    (h : J*u'*delta=D*(k-J*Q)*eta-J*c*u*u')
    (he : J*c*u*u'=eta*(2*D*J*Q+eta)) :
    J*u'*delta=eta*((k-3*J*Q)*D-eta) := by grind

#print axioms pMinusTwoIdentity
#print axioms innerGap
#print axioms scaledPairSquare
#print axioms saturatedGap
