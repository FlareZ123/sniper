import Lean

/-! Scalar arithmetic for the opposite-group dirty charge and directional
    incidence bound. All geometry is in the companion manuscript. -/
namespace CapThirteenDirty22

def Phi (a d G u1 V n20 n21 n22 c t L : Int) : Int :=
  a+4*G+4*u1-12*V-10*n20+8*n21+6*n22-14*d-13*t+2*L-8*c

def R (a d u1 V n20 n21 n22 c t : Int) : Int :=
  20*d+16*V+14*n20-4*n21-4*n22+17*t+a-2*u1+16*c

def r (a d u1 n21 n22 H E : Int) : Int :=
  2*d+a-2*u1-2*n21-4*n22-(H-E)

def B (m : Int) : Int := 16+max 0 (40-m)

theorem row_cut (k a d G u1 V n20 n21 n22 c t L : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (host : d<=t-L+u1+n22)
    (fail : -28<=Phi a d G u1 V n20 n21 n22 c t L) :
    R a d u1 V n20 n21 n22 c t<=4*k+28 := by
  unfold Phi at fail
  unfold R
  omega

theorem two_cuts (a d u1 V n20 n21 n22 c t L H E : Int)
    (host : d<=t-L+u1+n22) (single : a<=V+2*n20+n21)
    (eh : E<=H) (ha : 0<=a) (hv : 0<=V) (h20 : 0<=n20)
    (h21 : 0<=n21) (h22 : 0<=n22) (hu : 0<=u1) (hc : 0<=c) (hl : 0<=L) :
    15*r a d u1 n21 n22 H E+7*(t-a)<=R a d u1 V n20 n21 n22 c t ∧
    10*r a d u1 n21 n22 H E+17*(t-a)<=R a d u1 V n20 n21 n22 c t := by
  unfold R r
  constructor <;> omega

theorem cross_reduce (k m a d G u1 V n20 n21 n22 c t H E Q : Int)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (q : 4*k+a+2*G+2*u1+2*V+2*(n20+n21+n22)+4*c+H+E<=Q)
    (cross : 16*Q-48*k<=m*m+max 0 (40-m)*(6*m-Q)) :
    48*k<=m*m+B m*r a d u1 n21 n22 H E+48*(t-a) := by
  have hq : 6*m-r a d u1 n21 n22 H E<=Q := by unfold r; omega
  have hnon : 0<=max 0 (40-m) := by omega
  have hmul := Int.mul_nonneg hnon (show 0<=Q-(6*m-r a d u1 n21 n22 H E) by omega)
  unfold B
  have he : max 0 (40-m)*(Q-(6*m-r a d u1 n21 n22 H E)) =
      max 0 (40-m)*(6*m-(6*m-r a d u1 n21 n22 H E))-max 0 (40-m)*(6*m-Q) := by grind
  rw [he] at hmul
  have he2 : (16+max 0 (40-m))*r a d u1 n21 n22 H E =
      16*r a d u1 n21 n22 H E+max 0 (40-m)*(6*m-(6*m-r a d u1 n21 n22 H E)) := by grind
  rw [he2]
  omega

-- Only the scalar pair (k,m), not a profile or matroid, is finite.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_check : ∀ (k m : Fin 44), 22<=k.val →
    2*k.val<=3*m.val → m.val<=k.val →
    let K : Int := k.val
    let M : Int := m.val
    let v := 2*(K-M)
    (B M*(4*K+28-7*v) < 15*(48*K-M*M-48*v)) ∨
    (B M*(4*K+28-17*v) < 10*(48*K-M*M-48*v)) := by decide

theorem scalar_contradiction (k m r0 : Int)
    (hk : 22<=k) (hk' : k<=43) (hm : 0<=m) (hmlo : 2*k<=3*m) (hmhi : m<=k)
    (c1 : 15*r0+7*(2*(k-m))<=4*k+28)
    (c2 : 10*r0+17*(2*(k-m))<=4*k+28)
    (cross : 48*k<=m*m+B m*r0+48*(2*(k-m))) : False := by
  let K : Fin 44 := ⟨k.toNat,by omega⟩
  let M : Fin 44 := ⟨m.toNat,by omega⟩
  have hkval : (K.val:Int)=k := by simp [K]; omega
  have hmval : (M.val:Int)=m := by simp [M]; omega
  have h := scalar_check K M (by omega) (by omega) (by omega)
  dsimp only at h
  rw [hkval,hmval] at h
  have hb : 0<=B m := by unfold B; omega
  rcases h with h | h
  · have hh := Int.mul_nonneg hb (show 0<=4*k+28-7*(2*(k-m))-15*r0 by omega)
    have he : B m*(4*k+28-7*(2*(k-m))-15*r0) =
        B m*(4*k+28-7*(2*(k-m)))-15*(B m*r0) := by grind
    rw [he] at hh
    omega
  · have hh := Int.mul_nonneg hb (show 0<=4*k+28-17*(2*(k-m))-10*r0 by omega)
    have he : B m*(4*k+28-17*(2*(k-m))-10*r0) =
        B m*(4*k+28-17*(2*(k-m)))-10*(B m*r0) := by grind
    rw [he] at hh
    omega

theorem no_profile (k m a d G u1 V n20 n21 n22 c t L H E Q : Int)
    (hk : 22<=k) (hk' : k<=43) (hm : 0<=m)
    (rows : 2*k=a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (host : d<=t-L+u1+n22) (single : a<=V+2*n20+n21)
    (eh : E<=H) (ht : H<=t)
    (ha : 0<=a) (hd : 0<=d) (hg : 0<=G) (hu : 0<=u1)
    (hv : 0<=V) (h20 : 0<=n20) (h21 : 0<=n21) (h22 : 0<=n22)
    (hc : 0<=c) (hl : 0<=L)
    (fail : -28<=Phi a d G u1 V n20 n21 n22 c t L)
    (q : 4*k+a+2*G+2*u1+2*V+2*(n20+n21+n22)+4*c+H+E<=Q)
    (cross : 16*Q-48*k<=m*m+max 0 (40-m)*(6*m-Q)) : False := by
  have hr := row_cut k a d G u1 V n20 n21 n22 c t L rows host fail
  have cuts := two_cuts a d u1 V n20 n21 n22 c t L H E host single eh ha hv h20 h21 h22 hu hc hl
  have cr := cross_reduce k m a d G u1 V n20 n21 n22 c t H E Q rows lines missing q cross
  have hlow : 2*k<=3*m := by omega
  have hhigh : m<=k := by omega
  apply scalar_contradiction k m (r a d u1 n21 n22 H E) hk hk' hm hlow hhigh
  · omega
  · omega
  · omega

#print axioms row_cut
#print axioms two_cuts
#print axioms cross_reduce
#print axioms scalar_check
#print axioms scalar_contradiction
#print axioms no_profile
end CapThirteenDirty22
