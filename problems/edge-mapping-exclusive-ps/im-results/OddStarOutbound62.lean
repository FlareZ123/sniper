import Std

namespace OddStarOutbound62

-- At a positive-slack k2 recipient, integrality improves the half-budget.
theorem k2_pos (d M : Int) (hd : d ≥ 1) (hm : 2*M ≤ d+2) : M ≤ d := by omega

theorem high_pos (D M : Int) (hd : D ≥ 1) (hm : 2*M ≤ D) : M+1 ≤ D := by omega

theorem k2_small_residual (q h L : Int) (hq : q = 3) (hh : q+7*h ≤ 10)
    (hl : L=20-2*q-h) : 3*L-12 ≥ 27 := by omega

theorem k3_small_residual (q h L : Int) (hq : q ≤ 7) (hh : q+7*h ≤ 15)
    (hl : L=32-2*q-h) : 3*L-24 ≥ 27 := by omega

theorem k4_higher_residual (k q h L : Int) (hk : k ≥ 4)
    (hq : q ≤ 4*k) (hh : q+7*h ≤ 5*k) (hl : L=12*k-4-2*q-h) :
    3*L-8*k ≥ k := by omega

theorem outbound_budget (T T3 N2 d1 dP dQ dh X Y P M N1 : Int)
    (hP : P = 2*(N1+N2)+d1+dP+dQ+dh)
    (hN1 : N1=X+Y+M)
    (hout : P ≥ 2*M+8*T+13*T3+Y) :
    8*T+13*T3 ≤ 2*N2+d1+dP+dQ+dh+2*X+Y := by omega

-- T,Z,P,Q are the four deficit-two types; T3,U,V,H4 are higher types.
-- M1,MP,MQ,Mh are actual selected heavy-source counts at their recipients.
theorem aggregate (K B X Y d1 M1 T Z P dP MP Q dQ MQ T3 U V H4 dh Mh : Int)
    (hK : K = X+Y+M1+3*T+2*Z+2*P+MP+2*Q+MQ+3*T3+3*U+3*V+H4+Mh)
    (hB : B ≥ 4*X+Y+3*(d1+dP+dQ+dh)+2*(T+Z+P+Q)-2*(M1+T+MP+MQ+Mh)+27*Q+27*V+H4)
    (h1 : M1 ≤ d1) (h2 : MP ≤ dP) (h3 : 2*MQ ≤ 2*Q+dQ)
    (h4 : U+Mh ≤ dh)
    (hout : 8*T+13*T3 ≤ 2*(T+Z+P+Q)+d1+dP+dQ+dh+2*X+Y)
    (hx : X ≥ 0) (hq : Q ≥ 0) (hdq : dQ ≥ 0) (ht : T3 ≥ 0)
    (hu : U ≥ 0) (hv : V ≥ 0) (hh : H4 ≥ 0) : 2*K ≤ 3*B := by omega

theorem uniform_gap (K n m D : Int) (hK : K = D*n-2*m)
    (h : 2*K ≤ 3*(28*K-12*n)) : 82*m+18*n ≤ 41*D*n := by
  have h' : 41*K ≥ 18*n := by omega
  calc
    82*m+18*n ≤ 82*m+41*K := by omega
    _ = 41*(D*n) := by omega
    _ = 41*D*n := by rw [Int.mul_assoc]

end OddStarOutbound62
#print axioms OddStarOutbound62.k2_pos
#print axioms OddStarOutbound62.high_pos
#print axioms OddStarOutbound62.k2_small_residual
#print axioms OddStarOutbound62.k3_small_residual
#print axioms OddStarOutbound62.k4_higher_residual
#print axioms OddStarOutbound62.outbound_budget
#print axioms OddStarOutbound62.aggregate
#print axioms OddStarOutbound62.uniform_gap
