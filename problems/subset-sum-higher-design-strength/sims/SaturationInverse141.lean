import Std
set_option maxHeartbeats 1500000

-- J-scaled gap, valid for either sign of the paired factors.
theorem exactPairedGap (D J Q k S X W r rp delta c : Int)
    (hX : J*X*rp=D*J*J*Q*Q+S*k)
    (hW : W*rp=Q*(S+D*k))
    (hc : J*c*r*rp=D*D*J*J*Q*Q-S*S)
    (hd : delta=D*(X-W)+c*r) :
    J*delta*rp=(S-D*J*Q)*((k-3*J*Q)*D-(S-D*J*Q)) := by
  calc
    J*delta*rp = D*(J*X*rp-J*(W*rp))+J*c*r*rp := by rw [hd]; grind
    _ = D*(D*J*J*Q*Q+S*k-J*(Q*(S+D*k)))+(D*D*J*J*Q*Q-S*S) := by rw [hX,hW,hc]
    _ = _ := by grind

-- The inverse polynomial evaluated at p=1 has a linear residue modulo c.
theorem inverseAtOne (p D Q H c k S v : Int) :
    Q*H*(4-D*p*(p+2))-2*c*D*k*(p-2)*(2*v-p)
      +S*((H+2*c)*(p-2)*(p-2)-4*H*(p-1))
      -H*(S+Q*(4-3*D)) =
    (p-1)*(-Q*H*D*(p+3)+S*H*(p-7))
      +c*(2*S*(p-2)*(p-2)-2*D*k*(p-2)*(2*v-p)) := by grind

-- The c-linear residue and c|(D-1)(D-2) imply c|eta(eta+2Q).
theorem linearResultant (D Q eta : Int) :
    4*Q*Q*(D-1)*(D-2)-eta*(eta+2*Q) =
    (2*D*Q-eta-4*Q)*(2*D*Q+eta-2*Q) := by grind

-- The norm determines c/t from eta, D, Q, k.
theorem reducedRatio (D Q k S eta H c t : Int)
    (hH : H=D*D*t-c) (hS : S=D*Q+eta)
    (hn : t*S*S-c*k*k=H*Q*Q) :
    t*eta*(2*D*Q+eta)=c*(k*k-Q*Q) := by grind

-- Factor H times the signed product, without large-integer factoring.
theorem factorDefect (D Q k S H c t : Int)
    (hH : H=D*D*t-c) (hn : t*S*S-c*k*k=H*Q*Q) :
    t*(S+D*k)*(S-D*k)=H*(Q*Q-k*k) := by grind

-- Inverse polynomial modulo D, using H = D^2 t-c.
theorem inverseAtD (p D Q c k S v t : Int) :
    Q*(D*D*t-c)*(4-D*p*(p+2))-2*c*D*k*(p-2)*(2*v-p)
      +S*((D*D*t+c)*(p-2)*(p-2)-4*(D*D*t-c)*(p-1))
      -c*(S*p*p-4*Q) =
    D*(Q*(4*D*t-(D*D*t-c)*p*(p+2))
       -2*c*k*(p-2)*(2*v-p)+S*D*t*((p-2)*(p-2)-4*(p-1))) := by grind

-- Strict endpoint arithmetic for the 1/3200 square-gap bound.
theorem gapNumerical : (122 : Int)*3200*3200 < 199990*(2*3200-1) := by decide

theorem innerIntegerGap (D e : Int) (h1 : 1<=e) (h2 : e<=D-1) :
    D-1<=e*(D-e) := by
  have h : 0<=(e-1)*(D-e-1) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms exactPairedGap
#print axioms inverseAtOne
#print axioms linearResultant
#print axioms reducedRatio
#print axioms factorDefect
#print axioms inverseAtD
#print axioms gapNumerical
#print axioms innerIntegerGap
