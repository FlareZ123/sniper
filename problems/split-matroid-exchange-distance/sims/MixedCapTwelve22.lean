import Lean

/-! Numerical core of the cap-twelve mixed witness route. The hypotheses are
    geometric counting and routing inequalities established analytically. -/
namespace MixedCapTwelve22

-- All quantities count incidences across both orientations, except k and c.
theorem exceptional_budget (a n1 n2 U E H t : Int)
    (h : a + n1 + 2*n2 + U ≤ 2*E) (e : E ≤ H) (ht : H ≤ t) :
    a + n1 + 2*n2 + U ≤ 2*t := by omega

theorem base_surplus (k a d0 G n1 n2 c t L b C W : Int)
    (rows : 2*k = a+2*(d0+G+n1+n2+2*c)+3*t)
    (oo : 2*b = a+G+n1+2*n2+4*c)
    (cost : C = d0+G+n1+2*t-L+c)
    (discrep : W = k+2*b+L-2*c) :
    16*C+18*W-48*k = 3*a+4*G+4*n1+6*n2-14*d0-13*t+2*L-8*c := by omega

theorem modifications (base V M S A B C W C0 W0 k : Int)
    (hbase : base = 16*C0+18*W0-48*k)
    (hM : M=A+B) (hS : S≤M) (hB : 0≤B)
    (hroute : 16*C+18*W≤16*C0+18*W0-16*V-16*A-18*B+2*S) :
    16*C+18*W-48*k ≤ base-16*V-14*M := by omega

theorem route_threshold (C W k : Nat)
    (hw : 0<W) (hk : 1≤k)
    (h : (16*(C:Int)+18*(W:Int)-48*(k:Int))≤(-30:Int)) :
    C+(9*W-2)/8≤3*(k-1) := by omega

theorem necessary_route (base V G U T0 t L M : Int)
    (hM : G-U-T0-3*t+2*L-V≤3*M)
    (fail : -28≤base-16*V-14*M) :
    14*(G-U-T0-3*t+2*L-V)≤3*(base-16*V+28) := by omega

theorem strong_density (k a d0 G n1 n2 c t L V U T0 E H u1 u2 : Int)
    (rows : 2*k = a+2*(d0+G+n1+n2+2*c)+3*t)
    (split : n1=u1+V) (ex : a+n1+2*n2+U≤2*E)
    (dirty : T0+u2+H-E≤2*d0+V)
    (missing : a+u1+u2=E) (e : E≤H) (h : H≤t)
    (u : U≤E) (non_a : 0≤a) (non_u2 : 0≤u2)
    (route : 14*(G-U-T0-3*t+2*L-V) ≤
        3*(3*a+4*G+4*n1+6*n2-14*d0-13*t+2*L-8*c-16*V+28)) :
    2*k+12*d0+20*c+22*L+16*V+14*u2+14*(H-E) ≤ 34*t+84 := by omega

theorem density (k d0 c L V u2 H E t : Int)
    (h : 2*k+12*d0+20*c+22*L+16*V+14*u2+14*(H-E)≤34*t+84)
    (hd : 0≤d0) (hc : 0≤c) (hl : 0≤L) (hv : 0≤V) (hu : 0≤u2)
    (he : E≤H) : k≤17*t+42 := by omega

#print axioms exceptional_budget
#print axioms base_surplus
#print axioms modifications
#print axioms route_threshold
#print axioms necessary_route
#print axioms strong_density
#print axioms density
end MixedCapTwelve22
