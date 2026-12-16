import Lean

/-! Numerical core of the cap-twelve proof. No geometric premise is asserted
    here without hypotheses. All arithmetic uses exact integers. -/
namespace CapTwelve22

def potential (a d G u1 V n20 n21 n22 c t L M : Int) : Int :=
  a+4*G+4*u1-12*V-10*n20+8*n21+6*n22-14*d-13*t+2*L-8*c-14*M

theorem weighted_identity (k a d G u1 V n20 n21 n22 c t L M H E P S : Int)
    (rows : 2*k = a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (missing : E=a+u1+n21+2*n22) :
    15*potential a d G u1 V n20 n21 n22 c t L M+10*k
    +208*(H-E)+28*(2*d+V-P-(n21+2*n22)-(H-E))
    +70*(3*M-G+(n21+2*n22)+P+S)+16*(3*(t-L)+V-S)
    +12*(3*(t-L)+V+2*u1+2*n22-2*d-S)
    +42*(2*a+4*d+2*V-2*(n21+2*n22)-2*(H-E)-P-S)
    +8*(V+2*n20+n21-a)+96*(t-H)+54*L+22*V+100*c+124*n20+152*n22+2*u1=0 := by
  unfold potential
  omega

theorem weighted_bound (k a d G u1 V n20 n21 n22 c t L M H E P S : Int)
    (rows : 2*k = a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (missing : E=a+u1+n21+2*n22)
    (r1 : E≤H) (r2 : P+n21+2*n22+H-E≤2*d+V)
    (r3 : G-n21-2*n22-P-S≤3*M) (r4 : S≤3*(t-L)+V)
    (r5 : S+2*d≤3*(t-L)+V+2*u1+2*n22)
    (r6 : P+S≤2*a+4*d+2*V-2*(n21+2*n22)-2*(H-E))
    (r7 : a≤V+2*n20+n21) (ht : H≤t)
    (fail : -28≤potential a d G u1 V n20 n21 n22 c t L M) :
    10*k+208*(H-E)+96*(t-H)+54*L+22*V+100*c+124*n20+152*n22+2*u1≤420 := by
  have h := weighted_identity k a d G u1 V n20 n21 n22 c t L M H E P S rows missing
  omega

theorem finite_length (k t H E L V c n20 n22 u1 : Int)
    (h : 10*k+208*(H-E)+96*(t-H)+54*L+22*V+100*c+124*n20+152*n22+2*u1≤420)
    (he : E≤H) (ht : H≤t) (hl : 0≤L) (hv : 0≤V) (hc : 0≤c)
    (hn20 : 0≤n20) (hn22 : 0≤n22) (hu1 : 0≤u1) : k≤42 := by omega

theorem route_threshold (C W k : Nat) (hw : 0<W) (hk : 1≤k)
    (h : (16*(C:Int)+18*(W:Int)-48*(k:Int))≤(-30:Int)) :
    C+(9*W-2)/8≤3*(k-1) := by omega

theorem singleton_budget (k m a d G u1 V n20 n21 n22 c t H E D Q P S : Int)
    (rows : 2*k = a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (dirty : a+G+u1+V+2*(n20+n21+n22)+4*c+H-E≤D)
    (paired : 4*k+D+G+E≤Q) (charges : P+S≤12*m-2*Q-2*a) :
    P+S≤2*a+4*d+2*V-2*(n21+2*n22)-2*(H-E) := by omega

theorem cross_correction (a S x y correction : Int)
    (singlePairs : 2*x≤a) (sharedCost : 2*x+4*y≤S)
    (sharedGain : correction≤8*x+7*y) : 4*correction≤7*S+9*a := by omega

#print axioms weighted_identity
#print axioms weighted_bound
#print axioms finite_length
#print axioms route_threshold
#print axioms singleton_budget
#print axioms cross_correction
end CapTwelve22
