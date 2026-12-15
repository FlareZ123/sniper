import Std
namespace OrthogonalLift29
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Scalar dot products for the rational integer-coordinate orthogonal
simplex lift. k is the number of clusters; D=M+1, with squared tangent
norms bounded by M. c is the squared chord length, s an original dot.
All inequalities are universal, not finite numerical samples. -/
def endpoint (k D n n' ny c : Int) : Int :=
  2*k*k*D*D*c - k*(n'-n)*(ny+(k-1)*n)
def singleton (k D n n' ny c : Int) : Int :=
  2*k*k*D*D*(4*D*D-c) + k*(k-1)*(n*n'+ny*ny)+k*ny*(n+n')
def distinctGroups (k D n ny nz : Int) : Int :=
  4*k*k*D*D*D*D-k*ny*nz+k*n*(ny+nz)+k*(k-1)*n*n
def sameGroup (k D n ny nz s : Int) : Int :=
  4*k*k*D*D*s+k*(k-1)*(ny-n)*(nz-n)

theorem scale (M : Int) (hM : 0 ≤ M) :
    0 < M+1 ∧ M*M < (M+1)*(M+1) ∧ M < (M+1)*(M+1) := by
  have hMM : 0 ≤ M*M := Int.mul_nonneg hM hM
  refine ⟨by omega, ?_, ?_⟩ <;> grind

theorem error_bound (k M n n' ny : Int) (hk : 1 ≤ k) (hM : 0 ≤ M)
    (hn : 0 ≤ n) (hnM : n ≤ M) (_hn' : 0 ≤ n') (hn'M : n' ≤ M)
    (hy : 0 ≤ ny) (hyM : ny ≤ M) :
    k*(n'-n)*(ny+(k-1)*n) ≤ k*k*M*M := by
  have hk0 : 0 ≤ k := by omega
  have hkm : 0 ≤ k-1 := by omega
  have hnn : n'-n ≤ M := by omega
  have hs0 : 0 ≤ ny+(k-1)*n := by
    have := Int.mul_nonneg hkm hn
    omega
  have hkn := Int.mul_le_mul_of_nonneg_left hnM hkm
  have hs : ny+(k-1)*n ≤ k*M := by grind
  have h1 := Int.mul_le_mul_of_nonneg_right hnn hs0
  have h2 := Int.mul_le_mul_of_nonneg_left hs hM
  have h3 : (n'-n)*(ny+(k-1)*n) ≤ M*(k*M) := Int.le_trans h1 h2
  have h4 := Int.mul_le_mul_of_nonneg_left h3 hk0
  grind

theorem endpoint_pos (k M n n' ny c : Int)
    (hk : 1 ≤ k) (hM : 0 ≤ M)
    (hn : 0 ≤ n) (hnM : n ≤ M) (hn' : 0 ≤ n') (hn'M : n' ≤ M)
    (hy : 0 ≤ ny) (hyM : ny ≤ M) (hc : 1 ≤ c) :
    0 < endpoint k (M+1) n n' ny c := by
  obtain ⟨hD,hM2,_⟩ := scale M hM
  have hk' : 0 < k := by omega
  have hk2 := Int.mul_pos hk' hk'
  have hDD := Int.mul_pos hD hD
  have hpos := Int.mul_pos hk2 hDD
  have h1 := Int.mul_lt_mul_of_pos_left hM2 hk2
  have h2 := Int.mul_le_mul_of_nonneg_left hc (Int.le_of_lt (Int.mul_pos (by decide : 0 < (2:Int)) hpos))
  have h3 := error_bound k M n n' ny hk hM hn hnM hn' hn'M hy hyM
  unfold endpoint
  grind

theorem singleton_pos (k M n n' ny c : Int)
    (hk : 1 ≤ k) (hM : 0 ≤ M)
    (hn : 0 ≤ n) (hn' : 0 ≤ n') (hy : 0 ≤ ny)
    (hc : c ≤ 4*M) :
    0 < singleton k (M+1) n n' ny c := by
  obtain ⟨hD,_,hDM⟩ := scale M hM
  have hk' : 0 < k := by omega
  have hk2 := Int.mul_pos hk' hk'
  have hDD := Int.mul_pos hD hD
  have hbr : 0 < 4*(M+1)*(M+1)-c := by grind
  have hmain := Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide : 0 < (2:Int)) hk2) hDD) hbr
  have hnn := Int.mul_nonneg hn hn'
  have hyy := Int.mul_nonneg hy hy
  have hsum : 0 ≤ n*n'+ny*ny := by omega
  have hrest1 := Int.mul_nonneg (Int.mul_nonneg (by omega : 0 ≤ k) (by omega : 0 ≤ k-1)) hsum
  have hrest2 := Int.mul_nonneg (Int.mul_nonneg (by omega : 0 ≤ k) hy) (by omega : 0 ≤ n+n')
  unfold singleton
  grind

theorem distinct_pos (k M n ny nz : Int)
    (hk : 1 ≤ k) (hM : 0 ≤ M)
    (hn : 0 ≤ n) (hy : 0 ≤ ny) (hyM : ny ≤ M)
    (hz : 0 ≤ nz) (hzM : nz ≤ M) :
    0 < distinctGroups k (M+1) n ny nz := by
  obtain ⟨hD,hM2,_⟩ := scale M hM
  have hk' : 0 < k := by omega
  have hk2 := Int.mul_pos hk' hk'
  have hDD := Int.mul_pos hD hD
  have h1 := Int.mul_le_mul_of_nonneg_right hyM hz
  have h2 := Int.mul_le_mul_of_nonneg_left hzM hM
  have h3 : ny*nz ≤ M*M := Int.le_trans h1 h2
  have h4 := Int.mul_le_mul_of_nonneg_left h3 (by omega : 0 ≤ k)
  have h5 := Int.mul_lt_mul_of_pos_left hM2 hk'
  have hD1 : 1 ≤ (M+1)*(M+1) := by omega
  have h6 := Int.mul_le_mul_of_nonneg_left hD1 (by omega : 0 ≤ (M+1)*(M+1))
  have h7 := Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ k)
  have h8 : k*((M+1)*(M+1)) ≤ k*k*((M+1)*(M+1)) :=
    Int.mul_le_mul_of_nonneg_right (by simpa using h7) (by omega)
  have h9 := Int.mul_le_mul_of_nonneg_left h6 (by omega : 0 ≤ k*k)
  have hrest1 := Int.mul_nonneg (Int.mul_nonneg (by omega : 0 ≤ k) hn) (by omega : 0 ≤ ny+nz)
  have hrest2 := Int.mul_nonneg (Int.mul_nonneg (by omega : 0 ≤ k) (by omega : 0 ≤ k-1)) (Int.mul_nonneg hn hn)
  have h9' : k*k*((M+1)*(M+1)) ≤ k*k*((M+1)*(M+1)*((M+1)*(M+1))) := by simpa using h9
  have h10 := Int.le_trans h8 h9'
  have h11 := Int.lt_of_lt_of_le h5 h10
  have h12 := Int.lt_of_le_of_lt h4 h11
  have h13 := Int.mul_nonneg (by omega : 0 ≤ k*k) (by omega : 0 ≤ (M+1)*(M+1)*((M+1)*(M+1)))
  have heq : k*k*((M+1)*(M+1)*((M+1)*(M+1))) = k*k*(M+1)*(M+1)*(M+1)*(M+1) := by grind
  rw [heq] at h12 h13
  unfold distinctGroups
  grind

theorem diff_prod_lower (M n ny nz : Int)
    (hM : 0 ≤ M) (hn : 0 ≤ n) (hnM : n ≤ M)
    (hy : 0 ≤ ny) (hyM : ny ≤ M) (hz : 0 ≤ nz) (hzM : nz ≤ M) :
    -(M*M) ≤ (ny-n)*(nz-n) := by
  have hy1 : -M ≤ ny-n := by omega
  have hy2 : ny-n ≤ M := by omega
  have hz1 : -M ≤ nz-n := by omega
  have hz2 : nz-n ≤ M := by omega
  by_cases h : 0 ≤ ny-n
  · have h1 := Int.mul_le_mul_of_nonneg_left hz1 h
    have h2 := Int.mul_le_mul_of_nonpos_right hy2 (by omega : -M ≤ 0)
    grind
  · have h1 := Int.mul_le_mul_of_nonpos_left (by omega : ny-n ≤ 0) hz2
    have h2 := Int.mul_le_mul_of_nonneg_right hy1 hM
    grind

theorem same_pos (k M n ny nz s : Int)
    (hk : 1 ≤ k) (hM : 0 ≤ M)
    (hn : 0 ≤ n) (hnM : n ≤ M)
    (hy : 0 ≤ ny) (hyM : ny ≤ M) (hz : 0 ≤ nz) (hzM : nz ≤ M)
    (hs : 1 ≤ s) :
    0 < sameGroup k (M+1) n ny nz s := by
  obtain ⟨hD,hM2,_⟩ := scale M hM
  have hk' : 0 < k := by omega
  have hk2 := Int.mul_pos hk' hk'
  have hDD := Int.mul_pos hD hD
  have hmain := Int.mul_pos hk2 hDD
  have hprod := diff_prod_lower M n ny nz hM hn hnM hy hyM hz hzM
  have hkk := Int.mul_nonneg (by omega : 0 ≤ k) (by omega : 0 ≤ k-1)
  have h1 := Int.mul_le_mul_of_nonneg_left hprod hkk
  have h2 := Int.mul_lt_mul_of_pos_left hM2 hk2
  have h3 := Int.mul_le_mul_of_nonneg_left hs (by omega : 0 ≤ k*k*((M+1)*(M+1)))
  have hM2non := Int.mul_nonneg hM hM
  have h4 := Int.mul_le_mul_of_nonneg_left (by omega : k-1 ≤ k) (by omega : 0 ≤ k)
  have h5 := Int.mul_le_mul_of_nonpos_right h4 (by omega : -(M*M) ≤ 0)
  unfold sameGroup
  grind


-- The exact Gram matrix of the lift, calculated from its standard
-- simplex basis and mutually orthogonal tangent blocks.
def coef (k D n : Int) := 2*k*D*D-k*n
def gram (k D : Int) (same : Bool) (n n' t : Int) : Int :=
  (if same then coef k D n * coef k D n' else 0) +
  coef k D n*n' + coef k D n'*n + k*n*n' + 4*k*k*D*D*t

theorem endpoint_identity (k D n n' ny t : Int) :
    gram k D false n' ny 0 - gram k D true n n' t -
      gram k D false n ny 0 + gram k D true n n n =
      endpoint k D n n' ny (n+n'-2*t) := by
  simp [gram,coef,endpoint]
  grind

theorem singleton_identity (k D n n' ny t : Int) :
    gram k D true n n' t - gram k D false ny n 0 -
      gram k D false ny n' 0 + gram k D true ny ny ny =
      singleton k D n n' ny (n+n'-2*t) := by
  simp [gram,coef,singleton]
  grind

theorem distinct_identity (k D n ny nz : Int) :
    gram k D false ny nz 0 - gram k D false n ny 0 -
      gram k D false n nz 0 + gram k D true n n n =
      distinctGroups k D n ny nz := by
  simp [gram,coef,distinctGroups]
  grind

theorem same_identity (k D n ny nz txy txz tyz : Int) :
    gram k D true ny nz tyz - gram k D true n ny txy -
      gram k D true n nz txz + gram k D true n n n =
      sameGroup k D n ny nz (tyz-txy-txz+n) := by
  simp [gram,coef,sameGroup]
  grind

#print axioms endpoint_identity
#print axioms singleton_identity
#print axioms distinct_identity
#print axioms same_identity
#print axioms endpoint_pos
#print axioms singleton_pos
#print axioms distinct_pos
#print axioms same_pos

-- Concrete finite-coordinate layer: no abstract Gram-matrix axiom.
def vsum : {n : Nat} → (Fin n → Int) → Int
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

theorem vsum_add {n : Nat} (f g : Fin n → Int) :
    vsum (fun i => f i+g i) = vsum f + vsum g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [vsum,ih]
    omega

theorem vsum_sub {n : Nat} (f g : Fin n → Int) :
    vsum (fun i => f i-g i) = vsum f-vsum g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [vsum,ih]
    omega

theorem vsum_mul {n : Nat} (c : Int) (f : Fin n → Int) :
    vsum (fun i => c*f i) = c*vsum f := by
  induction n with
  | zero => simp [vsum]
  | succ n ih =>
    simp [vsum,ih]
    grind

theorem vsum_const (n : Nat) (c : Int) :
    vsum (fun _ : Fin n => c) = (n:Int)*c := by
  induction n with
  | zero => simp [vsum]
  | succ n ih =>
    simp [vsum,ih]
    grind

def delta {n : Nat} (i t : Fin n) : Int := if t=i then 1 else 0

theorem vsum_delta {n : Nat} (i : Fin n) : vsum (delta i) = 1 := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · change delta (0 : Fin (n+1)) 0 + vsum (fun t : Fin n => delta 0 t.succ) = 1
      have h : (fun t : Fin n => delta (0 : Fin (n+1)) t.succ) = fun _=>0 := by
        funext t
        have hn : t.succ ≠ (0:Fin (n+1)) := Fin.succ_ne_zero t
        simp [delta,hn]
      rw [h,vsum_const]
      simp [delta]
    · change delta j.succ 0 + vsum (fun t : Fin n => delta j.succ t.succ) = 1
      have h : (fun t : Fin n => delta j.succ t.succ) = delta j := by
        funext t
        simp [delta]
      rw [h,ih]
      have hne : (0:Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp [delta,hne]

theorem delta_prod {n : Nat} (i j t : Fin n) :
    delta i t * delta j t = if i=j then delta i t else 0 := by
  simp [delta]
  split <;> split <;> split <;> simp_all

theorem vsum_delta_prod {n : Nat} (i j : Fin n) :
    vsum (fun t => delta i t * delta j t) = if i=j then 1 else 0 := by
  by_cases h : i=j
  · subst j
    have e : (fun t => delta i t*delta i t) = delta i := by
      funext t
      simp [delta_prod]
    rw [e,vsum_delta]
    simp
  · have e : (fun t => delta i t*delta j t) = (fun _ : Fin n => (0:Int)) := by
      funext t
      simp [delta_prod,h]
    rw [e,vsum_const]
    simp [h]

def vdot {n : Nat} (x y : Fin n → Int) : Int :=
  vsum (fun i => x i*y i)
def vsub {n : Nat} (x y : Fin n → Int) : Fin n → Int := fun i=>x i-y i
def vadd {n : Nat} (x y : Fin n → Int) : Fin n → Int := fun i=>x i+y i

theorem vdot_comm {n : Nat} (x y : Fin n → Int) : vdot x y = vdot y x := by
  unfold vdot
  congr 1
  funext i
  grind

theorem vdot_add_left {n : Nat} (x y z : Fin n → Int) :
    vdot (vadd x y) z = vdot x z + vdot y z := by
  unfold vdot vadd
  rw [←vsum_add]
  congr 1
  funext i
  grind

theorem vdot_add_right {n : Nat} (x y z : Fin n → Int) :
    vdot x (vadd y z) = vdot x y + vdot x z := by
  rw [vdot_comm x,vdot_add_left,vdot_comm y x,vdot_comm z x]

theorem vdot_sub_left {n : Nat} (x y z : Fin n → Int) :
    vdot (vsub x y) z = vdot x z - vdot y z := by
  unfold vdot vsub
  rw [←vsum_sub]
  congr 1
  funext i
  grind

theorem vdot_sub_right {n : Nat} (x y z : Fin n → Int) :
    vdot x (vsub y z) = vdot x y - vdot x z := by
  rw [vdot_comm x,vdot_sub_left,vdot_comm y x,vdot_comm z x]

theorem vdot_scaled {n : Nat} (c d : Int) (x y : Fin n → Int) :
    vdot (fun i => c*x i) (fun i=>d*y i) = c*d*vdot x y := by
  unfold vdot
  rw [←vsum_mul]
  congr 1
  funext i
  grind

theorem vdot_self_nonneg {n : Nat} (x : Fin n → Int) : 0 ≤ vdot x x := by
  induction n with
  | zero => simp [vdot,vsum]
  | succ n ih =>
    have hx : 0 ≤ x 0*x 0 := by
      by_cases h : 0 ≤ x 0
      · exact Int.mul_nonneg h h
      · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))
    have ht := ih (fun i=>x i.succ)
    simp [vdot,vsum] at *
    omega

theorem vdot_self_zero {n : Nat} (x : Fin n → Int) (h : vdot x x=0) :
    x = fun _=>0 := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    have hx : 0 ≤ x 0*x 0 := by
      by_cases h0 : 0 ≤ x 0
      · exact Int.mul_nonneg h0 h0
      · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))
    have ht := vdot_self_nonneg (fun i : Fin n=>x i.succ)
    have hsum : x 0*x 0 + vdot (fun i : Fin n=>x i.succ) (fun i=>x i.succ)=0 := by
      exact h
    have h0 : x 0=0 := by
      by_cases hpos : 0 < x 0
      · have hp := Int.mul_pos hpos hpos
        omega
      · by_cases hneg : x 0 < 0
        · have hp := Int.mul_pos_of_neg_of_neg hneg hneg
          omega
        · omega
    have htail : vdot (fun i : Fin n=>x i.succ) (fun i=>x i.succ)=0 := by omega
    have he := ih _ htail
    funext i
    refine Fin.cases h0 (fun j => congrFun he j) i

theorem chord_identity {n : Nat} (x y : Fin n → Int) :
    vdot (vsub x y) (vsub x y) = vdot x x+vdot y y-2*vdot x y := by
  rw [vdot_sub_left,vdot_sub_right,vdot_sub_right,vdot_comm y x]
  omega

theorem chord_pos {n : Nat} (x y : Fin n → Int) (hxy : x≠y) :
    1 ≤ vdot x x+vdot y y-2*vdot x y := by
  rw [←chord_identity]
  have h := vdot_self_nonneg (vsub x y)
  by_cases hz : vdot (vsub x y) (vsub x y)=0
  · have he := vdot_self_zero _ hz
    exfalso
    apply hxy
    funext i
    have hi := congrFun he i
    simp [vsub] at hi
    omega
  · omega

theorem chord_upper {n : Nat} (x y : Fin n → Int) (M : Int)
    (hx : vdot x x ≤ M) (hy : vdot y y ≤ M) :
    vdot x x+vdot y y-2*vdot x y ≤ 4*M := by
  have h := vdot_self_nonneg (vadd x y)
  rw [vdot_add_left,vdot_add_right,vdot_add_right,vdot_comm y x] at h
  omega

-- Integer base coordinates: coef(k,D,n) e_i + n * 1.
def baseVec {k : Nat} (D n : Int) (i : Fin k) : Fin k → Int :=
  fun t => coef k D n*delta i t+n

theorem base_dot {k : Nat} (D n n' : Int) (i j : Fin k) :
    vdot (baseVec D n i) (baseVec D n' j) =
    (if i=j then coef k D n*coef k D n' else 0) +
      coef k D n*n' + coef k D n'*n + k*n*n' := by
  unfold vdot baseVec
  have e : (fun t : Fin k => (coef k D n*delta i t+n)*(coef k D n'*delta j t+n')) =
      (fun t => coef k D n*coef k D n'*(delta i t*delta j t)+
        coef k D n*n'*delta i t+coef k D n'*n*delta j t+n*n') := by
    funext t
    grind
  rw [e,vsum_add,vsum_add,vsum_add,vsum_mul,vsum_mul,vsum_mul,
      vsum_delta_prod,vsum_delta,vsum_delta,vsum_const]
  by_cases h : i=j <;> simp [h] <;> grind

structure Lifted (k n : Nat) where
  base : Fin k → Int
  tangent : Fin n → Int

def lift {k n : Nat} (D : Int) (i : Fin k) (x : Fin n → Int) : Lifted k n :=
  ⟨baseVec D (vdot x x) i, fun t => 2*(k:Int)*D*x t⟩

def ldot {k n : Nat} (p q : Lifted k n) : Int :=
  vdot p.base q.base+vdot p.tangent q.tangent

def ldotAt {k n : Nat} (p q r : Lifted k n) : Int :=
  vdot (vsub q.base p.base) (vsub r.base p.base)+
    vdot (vsub q.tangent p.tangent) (vsub r.tangent p.tangent)

def acuteLifted {k n : Nat} (p q r : Lifted k n) : Prop :=
  0 < ldotAt p q r ∧ 0 < ldotAt q p r ∧ 0 < ldotAt r p q

theorem ldotAt_identity {k n : Nat} (p q r : Lifted k n) :
    ldotAt p q r = ldot q r-ldot p q-ldot p r+ldot p p := by
  unfold ldotAt ldot
  rw [vdot_sub_left,vdot_sub_right,vdot_sub_right,
      vdot_sub_left,vdot_sub_right,vdot_sub_right,
      vdot_comm q.base p.base,vdot_comm q.tangent p.tangent]
  omega

theorem lift_gram {k n : Nat} (D : Int) (i j : Fin k) (x y : Fin n → Int) :
    ldot (lift D i x) (lift D j y) =
      gram k D (decide (i=j)) (vdot x x) (vdot y y) (vdot x y) := by
  simp [ldot,lift,base_dot,vdot_scaled,gram]
  grind

#print axioms lift_gram
#print axioms chord_pos
#print axioms chord_upper

theorem mixed_endpoint_identity {k n : Nat} (D : Int) (i j : Fin k)
    (x x' y : Fin n → Int) (hij : i≠j)
    (hxy : vdot x y=0) (hx'y : vdot x' y=0) :
    ldotAt (lift D i x) (lift D i x') (lift D j y) =
      endpoint k D (vdot x x) (vdot x' x') (vdot y y)
        (vdot x x+vdot x' x'-2*vdot x x') := by
  rw [ldotAt_identity,lift_gram,lift_gram,lift_gram,lift_gram]
  simp [hij,hxy,hx'y,endpoint_identity]

theorem mixed_singleton_identity {k n : Nat} (D : Int) (i j : Fin k)
    (x x' y : Fin n → Int) (hij : i≠j)
    (hxy : vdot x y=0) (hx'y : vdot x' y=0) :
    ldotAt (lift D j y) (lift D i x) (lift D i x') =
      singleton k D (vdot x x) (vdot x' x') (vdot y y)
        (vdot x x+vdot x' x'-2*vdot x x') := by
  rw [ldotAt_identity,lift_gram,lift_gram,lift_gram,lift_gram]
  rw [vdot_comm y x,vdot_comm y x']
  simp [Ne.symm hij,hxy,hx'y,singleton_identity]

theorem mixed_acute {k n : Nat} (M : Int) (i j : Fin k)
    (x x' y : Fin n → Int) (hij : i≠j) (hxx' : x≠x')
    (hxy : vdot x y=0) (hx'y : vdot x' y=0)
    (hx : vdot x x ≤ M) (hx' : vdot x' x' ≤ M) (hy : vdot y y ≤ M) :
    acuteLifted (lift (M+1) i x) (lift (M+1) i x') (lift (M+1) j y) := by
  have hk : 1 ≤ (k:Int) := by have hi := i.isLt; omega
  have hxn := vdot_self_nonneg x
  have hx'n := vdot_self_nonneg x'
  have hyn := vdot_self_nonneg y
  have hM : 0 ≤ M := by omega
  refine ⟨?_,?_,?_⟩
  · rw [mixed_endpoint_identity _ _ _ _ _ _ hij hxy hx'y]
    exact endpoint_pos _ _ _ _ _ _ hk hM hxn hx hx'n hx' hyn hy (chord_pos x x' hxx')
  · rw [mixed_endpoint_identity _ _ _ _ _ _ hij hx'y hxy]
    exact endpoint_pos _ _ _ _ _ _ hk hM hx'n hx' hxn hx hyn hy (chord_pos x' x (Ne.symm hxx'))
  · rw [mixed_singleton_identity _ _ _ _ _ _ hij hxy hx'y]
    exact singleton_pos _ _ _ _ _ _ hk hM hxn hx'n hyn (chord_upper x x' M hx hx')

theorem three_at_identity {k n : Nat} (D : Int) (i j l : Fin k)
    (x y z : Fin n → Int) (hij : i≠j) (hil : i≠l) (hjl : j≠l)
    (hxy : vdot x y=0) (hxz : vdot x z=0) (hyz : vdot y z=0) :
    ldotAt (lift D i x) (lift D j y) (lift D l z) =
      distinctGroups k D (vdot x x) (vdot y y) (vdot z z) := by
  rw [ldotAt_identity,lift_gram,lift_gram,lift_gram,lift_gram]
  simp [hij,hil,hjl,hxy,hxz,hyz,distinct_identity]

theorem three_acute {k n : Nat} (M : Int) (i j l : Fin k)
    (x y z : Fin n → Int) (hij : i≠j) (hil : i≠l) (hjl : j≠l)
    (hxy : vdot x y=0) (hxz : vdot x z=0) (hyz : vdot y z=0)
    (hx : vdot x x ≤ M) (hy : vdot y y ≤ M) (hz : vdot z z ≤ M) :
    acuteLifted (lift (M+1) i x) (lift (M+1) j y) (lift (M+1) l z) := by
  have hk : 1 ≤ (k:Int) := by have hi := i.isLt; omega
  have hxn := vdot_self_nonneg x
  have hyn := vdot_self_nonneg y
  have hzn := vdot_self_nonneg z
  have hM : 0 ≤ M := by omega
  have hyx : vdot y x=0 := by rw [vdot_comm y x,hxy]
  have hzx : vdot z x=0 := by rw [vdot_comm z x,hxz]
  have hzy : vdot z y=0 := by rw [vdot_comm z y,hyz]
  refine ⟨?_,?_,?_⟩
  · rw [three_at_identity _ _ _ _ _ _ _ hij hil hjl hxy hxz hyz]
    exact distinct_pos _ _ _ _ _ hk hM hxn hyn hy hzn hz
  · rw [three_at_identity _ _ _ _ _ _ _ (Ne.symm hij) hjl hil hyx hyz hxz]
    exact distinct_pos _ _ _ _ _ hk hM hyn hxn hx hzn hz
  · rw [three_at_identity _ _ _ _ _ _ _ (Ne.symm hil) (Ne.symm hjl) hij hzx hzy hxy]
    exact distinct_pos _ _ _ _ _ hk hM hzn hxn hx hyn hy

def dotAt {n : Nat} (p q r : Fin n → Int) : Int :=
  vdot (vsub q p) (vsub r p)

theorem dotAt_identity {n : Nat} (x y z : Fin n → Int) :
    dotAt x y z = vdot y z-vdot x y-vdot x z+vdot x x := by
  unfold dotAt
  rw [vdot_sub_left,vdot_sub_right,vdot_sub_right,vdot_comm y x]
  omega

theorem same_at_identity {k n : Nat} (D : Int) (i : Fin k) (x y z : Fin n → Int) :
    ldotAt (lift D i x) (lift D i y) (lift D i z) =
      sameGroup k D (vdot x x) (vdot y y) (vdot z z) (dotAt x y z) := by
  rw [ldotAt_identity,lift_gram,lift_gram,lift_gram,lift_gram,dotAt_identity]
  simp [same_identity]

theorem preserve_acute {k n : Nat} (M : Int) (i : Fin k) (x y z : Fin n → Int)
    (hx : vdot x x ≤ M) (hy : vdot y y ≤ M) (hz : vdot z z ≤ M)
    (h1 : 0 < dotAt x y z) (h2 : 0 < dotAt y x z) (h3 : 0 < dotAt z x y) :
    acuteLifted (lift (M+1) i x) (lift (M+1) i y) (lift (M+1) i z) := by
  have hk : 1 ≤ (k:Int) := by have hi := i.isLt; omega
  have hxn := vdot_self_nonneg x
  have hyn := vdot_self_nonneg y
  have hzn := vdot_self_nonneg z
  have hM : 0 ≤ M := by omega
  refine ⟨?_,?_,?_⟩
  · rw [same_at_identity]
    exact same_pos _ _ _ _ _ _ hk hM hxn hx hyn hy hzn hz (by omega)
  · rw [same_at_identity]
    exact same_pos _ _ _ _ _ _ hk hM hyn hy hxn hx hzn hz (by omega)
  · rw [same_at_identity]
    exact same_pos _ _ _ _ _ _ hk hM hzn hz hxn hx hyn hy (by omega)

theorem base_sum {k : Nat} (D : Int) (i : Fin k) (n : Int) :
    vsum (baseVec D n i) = 2*(k:Int)*D*D := by
  unfold baseVec
  rw [vsum_add,vsum_mul,vsum_delta,vsum_const]
  unfold coef
  grind

#print axioms mixed_acute
#print axioms three_acute
#print axioms preserve_acute
#print axioms base_sum

end OrthogonalLift29
