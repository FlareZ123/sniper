import Lean

/-! A search-free arithmetic closure for the cap-twelve routing proof.
    Every premise is a necessary geometric/profile inequality proved in the
    accompanying manuscript. All four cuts are exact integer consequences. -/
namespace CapTwelveAnalytic22

def Phi (a d G u1 V n20 n21 n22 c t L M : Int) : Int :=
  a+4*G+4*u1-12*V-10*n20+8*n21+6*n22-14*d-13*t+2*L-8*c-14*M

def F (a d V t n21 n22 H E : Int) : Int :=
  60*d+30*V+48*t+21*a-30*n21-60*n22-30*(H-E)

structure Hyp (k a d G u1 V n20 n21 n22 c t L M H E P S : Int) : Prop where
  rows : 2*k = a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t
  missing : E=a+u1+n21+2*n22
  eH : E≤H
  Ht : H≤t
  Lt : L≤t
  ex : a+u1+V+2*(n20+n21+n22)≤2*E
  single : a≤V+2*n20+n21
  hosts : d≤t-L+u1+n22
  p1 : P≤G+u1
  p2 : P+n21+2*n22+H-E≤2*d+V
  mods : G-n21-2*n22-P-S≤3*M
  s1 : S≤3*(t-L)+V
  s2 : S+2*d≤3*(t-L)+V+2*u1+2*n22
  ps : P+S≤2*a+4*d+2*V-2*(n21+2*n22)-2*(H-E)
  fail : -28≤Phi a d G u1 V n20 n21 n22 c t L M
  na : 0≤a
  nd : 0≤d
  ng : 0≤G
  nu1 : 0≤u1
  nv : 0≤V
  n20n : 0≤n20
  n21n : 0≤n21
  n22n : 0≤n22
  nc : 0≤c
  nt : 0≤t
  nl : 0≤L
  nm : 0≤M
  nh : 0≤H
  ne : 0≤E
  np : 0≤P
  ns : 0≤S

set_option maxHeartbeats 0 in
theorem linear_cuts (k a d G u1 V n20 n21 n22 c t L M H E P S : Int)
    (h : Hyp k a d G u1 V n20 n21 n22 c t L M H E P S) :
    let f := F a d V t n21 n22 H E
    58*f≤666*k+5628 ∧
    24*f-680*(t-a)≤12124-62*k ∧
    96*f-2960*(t-a)≤53116-398*k ∧
    3*f-95*(t-a)≤11508-274*k := by
  rcases h with ⟨rows,missing,eH,Ht,Lt,ex,single,hosts,p1,p2,mods,s1,s2,ps,fail,na,nd,ng,nu1,nv,n20n,n21n,n22n,nc,nt,nl,nm,nh,ne,np,ns⟩
  unfold Phi at fail
  dsimp [F]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem cross_reduction (k m a d G u1 V n20 n21 n22 c t H E Q : Int)
    (rows : 2*k = a+2*(d+G+u1+V+n20+n21+n22+2*c)+3*t)
    (lines : 2*m=2*k+a-t) (missing : E=a+u1+n21+2*n22)
    (q : 4*k+a+2*G+u1+V+2*(n20+n21+n22)+4*c+H≤Q)
    (cross : 16*Q-48*k≤m*m+7*(12*m-2*Q)+9*a) :
    48*k≤m*m+F a d V t n21 n22 H E := by
  unfold F
  omega

-- Only scalar length k is finite. This is kernel decide on 43 integers,
-- not an enumeration of matroid or profile structures.
theorem interval_checks : ∀ (k : Fin 43), 22≤k.val →
    (k.val≤33 → 666*(k.val:Int)+5628 < 58*(48*(k.val:Int)-(k.val:Int)^2)) ∧
    (34≤k.val → k.val≤36 → 12124-62*(k.val:Int) < 24*(48*(k.val:Int)-(k.val:Int)^2)) ∧
    (k.val=37 → 53116-398*(k.val:Int) < 96*(48*(k.val:Int)-(k.val:Int)^2)) ∧
    (38≤k.val → 11508-274*(k.val:Int) < 3*(48*(k.val:Int)-(k.val:Int)^2)) := by decide

-- A smaller selected-line total improves its square: 2m=2k+a-t.
-- Since 3t≤2k and a≥0, m≥2k/3. Factor the difference of squares.
theorem square_bound (k m a t n : Int)
    (rows : 3*t≤2*k) (ha : 0≤a) (hat : a≤t)
    (lines : 2*m=2*k+a-t) (hn : 0≤n) (hnk : n≤k) :
    5*n*(t-a)≤6*(k*k-m*m) := by
  have h1 : 0≤k-m := by omega
  have h2 : 0≤3*(k+m)-5*n := by omega
  have h3 := Int.mul_nonneg h1 h2
  have he : t-a=2*(k-m) := by omega
  rw [he]
  have eq : 6*(k*k-m*m)-5*n*(2*(k-m))=2*((k-m)*(3*(k+m)-5*n)) := by grind
  omega

theorem contradiction_of_cuts (k m a t f : Int)
    (hk : 22≤k) (hk' : k≤42) (rows : 3*t≤2*k) (ha : 0≤a) (hat : a≤t)
    (lines : 2*m=2*k+a-t) (cross : 48*k≤m*m+f)
    (c0 : 58*f≤666*k+5628)
    (c34 : 24*f-680*(t-a)≤12124-62*k)
    (c37 : 96*f-2960*(t-a)≤53116-398*k)
    (c38 : 3*f-95*(t-a)≤11508-274*k) : False := by
  let kf : Fin 43 := ⟨k.toNat,by omega⟩
  have hval : (kf.val:Int)=k := by simp [kf]; omega
  have h := interval_checks kf (by omega)
  rcases h with ⟨h0,h34,h37,h38⟩
  by_cases b0 : k≤33
  · have hs := square_bound k m a t 0 rows ha hat lines (by omega) (by omega)
    have hx := h0 (by omega)
    rw [hval] at hx
    simp only [Int.pow_succ,Int.pow_zero,Int.one_mul] at hx
    omega
  · by_cases b34 : k≤36
    · have hs := square_bound k m a t 34 rows ha hat lines (by omega) (by omega)
      have hx := h34 (by omega) (by omega)
      rw [hval] at hx
      simp only [Int.pow_succ,Int.pow_zero,Int.one_mul] at hx
      omega
    · by_cases b37 : k=37
      · have hs := square_bound k m a t 37 rows ha hat lines (by omega) (by omega)
        have hx := h37 (by omega)
        rw [hval] at hx
        simp only [Int.pow_succ,Int.pow_zero,Int.one_mul] at hx
        omega
      · have hs := square_bound k m a t 38 rows ha hat lines (by omega) (by omega)
        have hx := h38 (by omega)
        rw [hval] at hx
        simp only [Int.pow_succ,Int.pow_zero,Int.one_mul] at hx
        omega

-- Combine all cuts in one universally quantified impossibility theorem.
set_option maxHeartbeats 0 in
theorem no_profile (k m a d G u1 V n20 n21 n22 c t L M H E P S Q : Int)
    (hk : 22≤k)
    (h : Hyp k a d G u1 V n20 n21 n22 c t L M H E P S)
    (lines : 2*m=2*k+a-t)
    (q : 4*k+a+2*G+u1+V+2*(n20+n21+n22)+4*c+H≤Q)
    (cross : 16*Q-48*k≤m*m+7*(12*m-2*Q)+9*a) : False := by
  have cuts := linear_cuts k a d G u1 V n20 n21 n22 c t L M H E P S h
  dsimp only at cuts
  have cr := cross_reduction k m a d G u1 V n20 n21 n22 c t H E Q h.rows lines h.missing q cross
  have rows : 3*t≤2*k := by
    have hr := h.rows
    have na := h.na; have nd := h.nd; have ng := h.ng; have nu1 := h.nu1
    have nv := h.nv; have n20n := h.n20n; have n21n := h.n21n; have n22n := h.n22n
    have nc := h.nc
    omega
  have hat : a≤t := by
    have hm := h.missing; have eh := h.eH; have ht := h.Ht
    have nu1 := h.nu1; have n21n := h.n21n; have n22n := h.n22n
    omega
  have k42 : k≤42 := by
    rcases h with ⟨rows,missing,eH,Ht,Lt,ex,single,hosts,p1,p2,mods,s1,s2,ps,fail,na,nd,ng,nu1,nv,n20n,n21n,n22n,nc,nt,nl,nm,nh,ne,np,ns⟩
    unfold Phi at fail
    grind
  exact contradiction_of_cuts k m a t _ hk k42 rows h.na hat lines cr cuts.1 cuts.2.1 cuts.2.2.1 cuts.2.2.2

#print axioms no_profile
#print axioms linear_cuts
#print axioms cross_reduction
#print axioms interval_checks
#print axioms square_bound
#print axioms contradiction_of_cuts
end CapTwelveAnalytic22
