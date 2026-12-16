import Lean

/-! Arithmetic of host saturation and failed-option incidence charging.
    Geometry, including the designation of paired incidences, is proved in
    cap-thirteen-host-agent22.md. No geometric premise is asserted here. -/
namespace CapThirteenHost22

theorem host_saturation (b n1 D T Dd dt u1 V n21 n22 pu pn : Int)
    (total : D=2*b+n1+T) (n1eq : n1=u1+V)
    (own : D-2*b<=Dd+V-n21-2*n22-pu)
    (dhost : Dd=2*(pu+pn)+dt) (hdt : dt<=T)
    (hpu : pu<=u1) (hpn : pn<=n22) (hn21 : 0<=n21) :
    n21=0 ∧ pu=u1 ∧ pn=n22 ∧ dt=T ∧
    D-2*b=Dd+V-n21-2*n22-pu := by
  omega

def Phi (a d G u1 V n20 n22 c t M : Int) : Int :=
  a+4*G+4*u1-12*V-10*n20+6*n22-14*d-13*t-8*c-14*M

def R (a d V n20 n22 c t : Int) : Int :=
  a+18*d+16*V+14*n20-2*n22+16*c+19*t

def r (a d u1 n22 delta : Int) : Int :=
  2*d+a-2*u1-4*n22-delta

def B (m : Int) : Int := 16+max 0 (44-m)

theorem route_cuts (k a d G u1 V n20 n22 c t M delta F : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n22+2*c)+3*t)
    (host : d<=t+u1+n22) (single : a<=V+2*n20)
    (ha : 0<=a) (hu : 0<=u1) (hv : 0<=V) (h20 : 0<=n20)
    (h22 : 0<=n22) (hc : 0<=c) (hdelta : 0<=delta) (hM : 0<=M)
    (options : 3*M>=G-2*n22-F)
    (fail : -28<=Phi a d G u1 V n20 n22 c t M) :
    r a d u1 n22 delta<=2*(t-a)+3*a ∧
    9*r a d u1 n22 delta+19*(t-a)+18*a+7*(a%2)<=4*k+28 ∧
    14*F>=2*k-84+20*r a d u1 n22 delta+36*(t-a)+26*a := by
  unfold Phi at fail
  have hp : 7*a+7*(a%2)<=16*V+14*n20 := by
    by_cases h : V=0 <;> omega
  unfold r
  omega

theorem cross_reduce (k m a d G u1 V n20 n22 c t H E Q F : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+2*n22)
    (q : 4*k+a+2*G+2*u1+2*V+2*(n20+n22)+4*c+H+E<=Q)
    (qcap : Q<=6*m)
    (cross : 16*Q-48*k+4*F<=m*m+max 0 (44-m)*(6*m-Q)) :
    0<=r a d u1 n22 (H-E) ∧
    48*k+4*F<=m*m+B m*r a d u1 n22 (H-E)+48*(t-a) := by
  have hq : 6*m-r a d u1 n22 (H-E)<=Q := by unfold r; omega
  have hr : 0<=r a d u1 n22 (H-E) := by omega
  refine ⟨hr, ?_⟩
  have hnon : 0<=max 0 (44-m) := by omega
  have hmul := Int.mul_nonneg hnon (show 0<=Q-(6*m-r a d u1 n22 (H-E)) by omega)
  unfold B
  have he : max 0 (44-m)*(Q-(6*m-r a d u1 n22 (H-E))) =
      max 0 (44-m)*r a d u1 n22 (H-E)-max 0 (44-m)*(6*m-Q) := by grind
  rw [he] at hmul
  have he2 : (16+max 0 (44-m))*r a d u1 n22 (H-E) =
      16*r a d u1 n22 (H-E)+max 0 (44-m)*r a d u1 n22 (H-E) := by grind
  rw [he2]
  omega

-- Eliminate a by its smallest feasible nonnegative integer value.
def amin (r0 v : Int) : Int := max 0 ((r0-2*v+2)/3)

-- Only three scalar parameters are checked, in the three new lengths.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_check : ∀ (k : Fin 3) (m : Fin 47) (r0 : Fin 25),
    let K : Int := 44+(k.val:Int)
    let M : Int := m.val
    let R0 : Int := r0.val
    let v := 2*(K-M)
    let A := amin R0 v
    2*K<=3*M → M<=K →
    9*R0+19*v+18*A+7*(A%2)<=4*K+28 →
    7*M*M+(7*B M-40)*R0+264*v-52*A < 340*K-168 := by decide

theorem scalar_contradiction (k m r0 a : Int)
    (hk : 44<=k) (hk' : k<=46) (hm : 0<=m) (hmlo : 2*k<=3*m) (hmhi : m<=k)
    (hr : 0<=r0) (ha : 0<=a)
    (rc : r0<=2*(2*(k-m))+3*a)
    (budget : 9*r0+19*(2*(k-m))+18*a+7*(a%2)<=4*k+28)
    (cross : 340*k-168<=7*m*m+(7*B m-40)*r0+264*(2*(k-m))-52*a) : False := by
  have hmin : amin r0 (2*(k-m))<=a := by unfold amin; omega
  have hpar : 18*amin r0 (2*(k-m))+7*(amin r0 (2*(k-m))%2)<=18*a+7*(a%2) := by
    by_cases h : amin r0 (2*(k-m))=a
    · rw [h]; omega
    · omega
  let K : Fin 3 := ⟨(k-44).toNat,by omega⟩
  let M : Fin 47 := ⟨m.toNat,by omega⟩
  let R0 : Fin 25 := ⟨r0.toNat,by omega⟩
  have hkval : 44+(K.val:Int)=k := by simp [K]; omega
  have hmval : (M.val:Int)=m := by simp [M]; omega
  have hrval : (R0.val:Int)=r0 := by simp [R0]; omega
  have h := scalar_check K M R0
  dsimp only at h
  rw [hkval,hmval,hrval] at h
  have hh := h hmlo hmhi (by omega)
  omega

theorem no_profile (k m a d G u1 V n20 n22 c t H E Q F M : Int)
    (hk : 44<=k) (hk' : k<=46) (hm : 0<=m)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+2*n22)
    (host : d<=t+u1+n22) (single : a<=V+2*n20)
    (eh : E<=H) (ht : H<=t)
    (ha : 0<=a) (hd : 0<=d) (hg : 0<=G) (hu : 0<=u1)
    (hv : 0<=V) (h20 : 0<=n20) (h22 : 0<=n22) (hc : 0<=c)
    (hM : 0<=M)
    (options : 3*M>=G-2*n22-F)
    (fail : -28<=Phi a d G u1 V n20 n22 c t M)
    (q : 4*k+a+2*G+2*u1+2*V+2*(n20+n22)+4*c+H+E<=Q)
    (qcap : Q<=6*m)
    (cross : 16*Q-48*k+4*F<=m*m+max 0 (44-m)*(6*m-Q)) : False := by
  have cuts := route_cuts k a d G u1 V n20 n22 c t M (H-E) F rows host single ha hu hv h20 h22 hc (by omega) hM options fail
  have cr := cross_reduce k m a d G u1 V n20 n22 c t H E Q F rows lines missing q qcap cross
  have hlow : 2*k<=3*m := by omega
  have hhigh : m<=k := by omega
  have he : (7*B m-40)*r a d u1 n22 (H-E)=7*(B m*r a d u1 n22 (H-E))-40*r a d u1 n22 (H-E) := by grind
  apply scalar_contradiction k m (r a d u1 n22 (H-E)) a hk hk' hm hlow hhigh cr.1 ha
  · omega
  · omega
  · rw [he]
    have hm2 : 7*m*m=7*(m*m) := by grind
    rw [hm2]
    omega

#print axioms host_saturation
#print axioms route_cuts
#print axioms cross_reduce
#print axioms scalar_check
#print axioms scalar_contradiction
#print axioms no_profile
end CapThirteenHost22
