import Std

namespace ForestReverseLattice74

-- The reverse singleton has b>A and E>2v, uniformly in P,Q>=2.
theorem geometry (a b A1 A B c S T E M v g : Nat)
    (ha : a<A1) (hA : A1<=A) (hS : S=a+b)
    (hS2 : A+A1<=S) (hB : b+v<B)
    (hc : 0<c) (hM : M=A+B+c) (hT : T=S+E)
    (hT2 : 2*(b+v)<T) (hg : g<=v) :
    A<b ∧ 2*v<E ∧ S<M ∧ A<M-(b+v) ∧ S+v<M+a-A ∧
    M+a-A>(M-(b+v))+g := by omega

-- The cost padding in the pure negative-moment term and in Lnum.
theorem charge_padding (C d g v S A K R sumDiff : Nat)
    (hd : 0<d) (hC : d<C) (hvg : g<=v) (hSA : A<S)
    (hR : 0<R) (hDiff : v<=sumDiff)
    (hK : K=R*C+sumDiff) :
    R*(C-d)+g<K ∧ (C-d)+g<C+S+v-A := by
  have hCe : C-d+d=C := by omega
  have hmul := congrArg (fun z : Nat => R*z) hCe
  rw [Nat.mul_add] at hmul
  have hRd : 0<R*d := Nat.mul_pos hR hd
  omega

-- For one allowed factor, residue charge cost fits its raw degree;
-- adding factors preserves the inequality, and the weight adds g.
theorem charge_add (n m tau e f g w : Nat)
    (hn : n*tau<=e) (hm : m*tau<=f) (hw : g<=w) :
    (n+m)*tau+g<=e+f+w := by rw [Nat.add_mul]; omega

-- A bad cut would have its unique leading unit at D+g before M.
theorem cut_visible (M b Bk v g D E : Nat)
    (hB : b+v<Bk) (hg : g<=v) (hD : D+Bk=M+b)
    (hE : M<E) : D+g<M ∧ D+g<E := by omega

-- Each d-residue in the strict B-cut interval has mass count <tau.
theorem residue_capacity (n d B b v A c M C tau : Nat)
    (hn : 0<n) (hd : 0<d) (hC : C+b+v=M)
    (hM : M=A+B+c) (htau : tau+d=C)
    (hA : 2*d<=A) (hc : 0<c)
    (hspan : (n-1)*d+1<=B-b-v) : n*d<tau := by
  have hn1 : n-1+1=n := by omega
  have hmul := congrArg (fun z : Nat => z*d) hn1
  rw [Nat.add_mul,Nat.one_mul] at hmul
  omega

-- There are at most floor((M-1)/tau)+1 possible residue charges.
-- Multiplying the per-class budget by this count keeps Q*d<2M.
theorem charge_class_count (M tau K Q d : Nat)
    (htau : 0<tau) (hM : tau<M) (hK : K*tau<M)
    (hQ : Q*d<(K+1)*tau) : Q*d<2*M := by
  rw [Nat.add_mul,Nat.one_mul] at hQ
  omega

-- The short competing-sum case has Q*d<M.
theorem short_competitor (M S E Q B1 d T : Nat)
    (hS : S<M) (hE : E<=M) (hT : T=S+E)
    (hQ : Q*B1<=T) (hB1 : 2*d<=B1) : Q*d<M := by
  have hm := Nat.mul_le_mul_left Q hB1
  have h2 : Q*(2*d)=2*(Q*d) := by ac_rfl
  rw [h2] at hm
  omega

-- All aligned outer/left-inner cuts cost less than the total mass.
theorem aligned_arm_budget (P R d A B b v c M : Nat)
    (hP : P*d<=A) (hR : (R-1)*d<=v) (hr : 0<R)
    (hd : 0<d) (hb : d<b) (hB : b+v<B)
    (hc : 0<c) (hM : M=A+B+c) : (P+R)*d<M := by
  have hr1 : R-1+1=R := by omega
  have hm := congrArg (fun z : Nat => z*d) hr1
  rw [Nat.add_mul,Nat.one_mul] at hm
  rw [Nat.add_mul]
  omega

-- The full structural contradiction in an arbitrary sufficiently coarse
-- sublattice: 3M<=4f*d, not necessarily M=f*d.
theorem lattice_hull (P Q R d M f : Nat)
    (hd : 0<d) (hP : (P+R)*d<M) (hQ : Q*d<2*M)
    (hcoarse : 3*M<=4*f*d) : P+Q+R<4*f := by
  have hh : (P+Q+R)*d<4*f*d := by
    rw [Nat.add_mul] at hP
    rw [Nat.add_mul,Nat.add_mul]
    omega
  exact Nat.lt_of_mul_lt_mul_right hh

-- Low binary carries in the short-gap case identify A1=R*g.
theorem carry_match (R g A1 v : Nat)
    (hR : 2<=R) (hg : 0<g) (hv : v=(R-1)*g)
    (hA : v<A1) (hmatch : A1=R*g) :
    R*g=A1 ∧ R*g<=2*v := by
  have hR1 : R<=2*(R-1) := by omega
  have hm := Nat.mul_le_mul_right g hR1
  rw [Nat.mul_assoc,← hv] at hm
  exact ⟨hmatch.symm,hm⟩

#print axioms geometry
#print axioms charge_padding
#print axioms charge_add
#print axioms cut_visible
#print axioms residue_capacity
#print axioms charge_class_count
#print axioms short_competitor
#print axioms aligned_arm_budget
#print axioms lattice_hull
#print axioms carry_match

end ForestReverseLattice74
