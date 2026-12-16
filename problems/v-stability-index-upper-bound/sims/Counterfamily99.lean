import Std

set_option maxHeartbeats 500000
namespace Counterfamily99

structure V where
  x0 : Int
  x1 : Int
  x2 : Int
  x3 : Int
  deriving DecidableEq, Repr

def V.plus (v w : V) : V := ⟨v.x0+w.x0,v.x1+w.x1,v.x2+w.x2,v.x3+w.x3⟩
def V.minus (v w : V) : V := ⟨v.x0-w.x0,v.x1-w.x1,v.x2-w.x2,v.x3-w.x3⟩
def V.scale (m : Int) (v : V) : V := ⟨m*v.x0,m*v.x1,m*v.x2,m*v.x3⟩
def V.le (v w : V) : Prop := v.x0≤w.x0 ∧ v.x1≤w.x1 ∧ v.x2≤w.x2 ∧ v.x3≤w.x3
def V.nonneg (v : V) : Prop := 0≤v.x0 ∧ 0≤v.x1 ∧ 0≤v.x2 ∧ 0≤v.x3
def V.tot (v : V) : Int := v.x0+v.x1+v.x2+v.x3
def V.A (v : V) : Int := v.x0+v.x3
def V.B (v : V) : Int := v.x1+v.x2
def F (q s t : Int) : V := ⟨(q-1)*t,s+q*t,(q-1)*s,q*s+t⟩
def beta : V := ⟨1,1,1,1⟩
def e0 : V := ⟨1,0,0,0⟩
def e1 : V := ⟨0,1,0,0⟩
def e2 : V := ⟨0,0,1,0⟩
def e3 : V := ⟨0,0,0,1⟩
def w0 : V := ⟨-1,1,1,3⟩
def w1 : V := ⟨1,-1,3,1⟩
def w2 : V := ⟨1,3,-1,1⟩
def w3 : V := ⟨3,1,1,-1⟩
def delta0 : V := ⟨-2,0,0,2⟩
def delta1 : V := ⟨0,-2,2,0⟩
def delta2 : V := ⟨0,2,-2,0⟩
def delta3 : V := ⟨2,0,0,-2⟩
def DA (q : Int) : V := ⟨2*q,2*q,0,0⟩
def DB (q : Int) : V := ⟨0,0,2*q,2*q⟩
def Cg (q : Int) (a b : V) : Prop := ∃ p : V, a=b.plus (p.scale (2*q))
def Realizes (q : Int) (a w : V) : Prop := ∃ s t : Int, ∃ p : V, a=(F q s t).plus ((p.scale (2*q)).plus w)

-- A bounded multiple of q is zero.
theorem bounded_multiple {q x m : Int} (hq : 0<q) (hx : -q<x ∧ x<q) (hm : x=q*m) : x=0 := by
  by_cases hn : m<0
  · have h := Int.mul_le_mul_of_nonneg_left (show m≤ -1 by omega) (show 0≤q by omega)
    omega
  · by_cases hp : m>0
    · have h := Int.mul_le_mul_of_nonneg_left (show 1≤m by omega) (show 0≤q by omega)
      omega
    · have hm0 : m=0 := by omega
      simp [hm,hm0]

-- If two slack vectors have the same target, their A/B block sums differ
-- by a q-multiple. If one block sum agrees then the parity of all relevant
-- coordinates of that block agrees; this bypasses the label-kernel count.
theorem block_A {q a s t s' t' : Int} {p p' v w : V}
    (h : a=q*(s+t)+2*q*p.A+v.A) (h' : a=q*(s'+t')+2*q*p'.A+w.A)
    (hq : 0<q) (hb : -q<v.A-w.A ∧ v.A-w.A<q) : v.A=w.A := by
  have hm : v.A-w.A=q*(s'+t'-s-t+2*(p'.A-p.A)) := by grind
  have hz := bounded_multiple hq hb hm
  omega

theorem block_parity {q m S T S' T' P P' a b b' c c' : Int}
    (hq : q=2*m+1) (hqp : 0<q)
    (hA : q*(S+T)+2*q*P=q*(S'+T')+2*q*P')
    (h0 : a=q*S+T+2*q*b+c) (h1 : a=q*S'+T'+2*q*b'+c') : c%2=c'%2 := by
  have hcancel : q*(S+T-S'-T'+2*(P-P'))=0 := by grind
  have hz : S+T-S'-T'+2*(P-P')=0 := by
    have hne : q≠0 := by omega
    apply Int.eq_of_mul_eq_mul_left hne
    simpa using hcancel
  have hp : c-c'=2*(P-P'+m*(S'-S)+q*(b'-b)) := by grind
  omega

-- Four target/slack relationships as literal exponent arithmetic.
theorem realizes_equal_A {q : Int} {a v w : V} (hv : Realizes q a v) (hw : Realizes q a w)
    (hq : 0<q) (hb : -q<v.A-w.A ∧ v.A-w.A<q) : v.A=w.A := by
  obtain ⟨s,t,p,h⟩ := hv
  obtain ⟨s',t',p',h'⟩ := hw
  have ha := congrArg V.A h
  have ha' := congrArg V.A h'
  simp [V.A,V.plus,V.scale,F] at ha ha'
  apply block_A (p:=p) (p':=p') (a:=a.A) (s:=s) (t:=t) (s':=s') (t':=t') (q:=q) _ _ hq hb
  all_goals unfold V.A; grind

theorem realizes_parity {q m : Int} {a v w : V} (hv : Realizes q a v) (hw : Realizes q a w)
    (hq : q=2*m+1) (hqp : 0<q) (hA : v.A=w.A) : v.x3%2=w.x3%2 ∧ v.x1%2=w.x1%2 := by
  obtain ⟨s,t,p,h⟩ := hv
  obtain ⟨s',t',p',h'⟩ := hw
  have ha := congrArg V.A h
  have ha' := congrArg V.A h'
  have he := congrArg V.x3 h
  have he' := congrArg V.x3 h'
  have hf := congrArg V.x1 h
  have hf' := congrArg V.x1 h'
  simp [V.A,V.plus,V.scale,F] at ha ha' hA he he' hf hf'
  have hblock : q*(s+t)+2*q*(p.x0+p.x3)=q*(s'+t')+2*q*(p'.x0+p'.x3) := by grind
  constructor
  · apply block_parity (a:=a.x3) (b:=p.x3) (b':=p'.x3) hq hqp hblock <;> omega
  · apply block_parity (S:=t) (T:=s) (S':=t') (T':=s') (P:=p.x0+p.x3) (P':=p'.x0+p'.x3) (a:=a.x1) (b:=p.x1) (b':=p'.x1) hq hqp
    · grind
    · omega
    · omega

def S0 (E : Int) (v : V) : Prop := v.x0= -1 ∧ 0≤v.x1 ∧ 0≤v.x2 ∧ 0≤v.x3 ∧ v.tot=E-1
def S1 (E : Int) (v : V) : Prop := v.x1= -1 ∧ 0≤v.x0 ∧ 0≤v.x2 ∧ 0≤v.x3 ∧ v.tot=E-1
def S2 (E : Int) (v : V) : Prop := v.x2= -1 ∧ 0≤v.x0 ∧ 0≤v.x1 ∧ 0≤v.x3 ∧ v.tot=E-1
def S3 (E : Int) (v : V) : Prop := v.x3= -1 ∧ 0≤v.x0 ∧ 0≤v.x1 ∧ 0≤v.x2 ∧ v.tot=E-1

theorem odd_pair_lower {x y : Int} (hx : 0≤x) (hy : 0≤y) (ho : y%2=1) (he : (x+y)%2=0) : 2≤x+y := by omega

theorem odd_pair_eq {x y : Int} (hx : 0≤x) (hy : 0≤y) (ho : y%2=1) (hs : x+y=2) : x=1 ∧ y=1 := by omega

theorem even_from_signed {x y : Int} (hx : x= -1) (hy : y%2=1) : (x+y)%2=0 := by omega

theorem V.eq_of_fields {a b : V} (h0 : a.x0=b.x0) (h1 : a.x1=b.x1) (h2 : a.x2=b.x2) (h3 : a.x3=b.x3) : a=b := by
  cases a; cases b; simp_all

-- All four signed slacks of total degree E-1, common target, E<=5.
-- The only possibility is E=5 and the four specific slack vectors.
theorem small_slack {q m E : Int} {a v0 v1 v2 v3 : V}
    (hq : q=2*m+1) (h7 : 7≤q) (hE : E≤5)
    (h0 : S0 E v0) (h1 : S1 E v1) (h2 : S2 E v2) (h3 : S3 E v3)
    (r0 : Realizes q a v0) (r1 : Realizes q a v1) (r2 : Realizes q a v2) (r3 : Realizes q a v3) :
    E=5 ∧ v0=w0 ∧ v1=w1 ∧ v2=w2 ∧ v3=w3 := by
  have hA1 : v0.A=v1.A := by apply realizes_equal_A r0 r1 (by omega); simp [S0,S1,V.A,V.tot] at *; omega
  have hA2 : v0.A=v2.A := by apply realizes_equal_A r0 r2 (by omega); simp [S0,S2,V.A,V.tot] at *; omega
  have hA3 : v0.A=v3.A := by apply realizes_equal_A r0 r3 (by omega); simp [S0,S3,V.A,V.tot] at *; omega
  have hp1 := realizes_parity r0 r1 hq (by omega) hA1
  have hp2 := realizes_parity r0 r2 hq (by omega) hA2
  have hp3 := realizes_parity r0 r3 hq (by omega) hA3
  simp [S0,S1,S2,S3,V.tot] at h0 h1 h2 h3
  have hB1 : v0.B=v1.B := by simp [V.A,V.B] at hA1 ⊢; omega
  have hB2 : v0.B=v2.B := by simp [V.A,V.B] at hA2 ⊢; omega
  have hB3 : v0.B=v3.B := by simp [V.A,V.B] at hA3 ⊢; omega
  obtain ⟨p13,p11⟩ := hp1
  obtain ⟨p23,p21⟩ := hp2
  obtain ⟨p33,p31⟩ := hp3
  obtain ⟨h00,h01,h02,h03,h0t⟩ := h0
  obtain ⟨h11,h10,h12,h13,h1t⟩ := h1
  obtain ⟨h22,h20,h21,h23,h2t⟩ := h2
  obtain ⟨h33,h30,h31,h32,h3t⟩ := h3
  have o01 : v0.x1%2=1 := by rw [p11,h11]; decide
  have o03 : v0.x3%2=1 := by rw [p33,h33]; decide
  have o13 : v1.x3%2=1 := p13.symm.trans o03
  have o23 : v2.x3%2=1 := p23.symm.trans o03
  have o21 : v2.x1%2=1 := p21.symm.trans o01
  have o31 : v3.x1%2=1 := p31.symm.trans o01
  have evenA : v0.A%2=0 := even_from_signed h00 o03
  have evenB : v0.B%2=0 := by
    rw [hB2]; unfold V.B; rw [Int.add_comm]; exact even_from_signed h22 o21
  have evenA1 : v1.A%2=0 := by rw [←hA1]; exact evenA
  have alow : 2≤v0.A := by rw [hA1]; exact odd_pair_lower h10 h13 o13 evenA1
  have blow : 2≤v0.B := by unfold V.B at *; rw [Int.add_comm] at evenB ⊢; exact odd_pair_lower h02 h01 o01 evenB
  have hE5 : E=5 := by unfold V.A at alow; unfold V.B at blow; omega
  have hAA : v0.A=2 := by unfold V.A at alow ⊢; unfold V.B at blow; omega
  have hBB : v0.B=2 := by unfold V.A at alow; unfold V.B at blow ⊢; omega
  have hA1' : v1.A=2 := hA1.symm.trans hAA
  have hA2' : v2.A=2 := hA2.symm.trans hAA
  have hA3' : v3.A=2 := hA3.symm.trans hAA
  have hB1' : v1.B=2 := hB1.symm.trans hBB
  have hB2' : v2.B=2 := hB2.symm.trans hBB
  have hB3' : v3.B=2 := hB3.symm.trans hBB
  have hA0right : v0.x3=3 := by unfold V.A at hAA; omega
  have hA3left : v3.x0=3 := by unfold V.A at hA3'; omega
  have hB1right : v1.x2=3 := by unfold V.B at hB1'; omega
  have hB2left : v2.x1=3 := by unfold V.B at hB2'; omega
  have e01 : v0.x2=1 ∧ v0.x1=1 := odd_pair_eq h02 h01 o01 (by unfold V.B at hBB; omega)
  have e13 : v1.x0=1 ∧ v1.x3=1 := odd_pair_eq h10 h13 o13 hA1'
  have e23 : v2.x0=1 ∧ v2.x3=1 := odd_pair_eq h20 h23 o23 hA2'
  have e31 : v3.x2=1 ∧ v3.x1=1 := odd_pair_eq h32 h31 o31 (by unfold V.B at hB3'; omega)
  exact ⟨hE5,V.eq_of_fields h00 e01.2 e01.1 hA0right,V.eq_of_fields e13.1 h11 hB1right e13.2,
    V.eq_of_fields e23.1 hB2left h22 e23.2,V.eq_of_fields hA3left e31.2 e31.1 h33⟩

-- Any ordinary nonnegative slack of degree 4 in this target is beta.
theorem unique_ordinary_slack {q m : Int} {a v : V} (hq : q=2*m+1) (h7 : 7≤q)
    (h : v.nonneg) (ht : v.tot=4) (rv : Realizes q a v) (rw : Realizes q a w0) : v=beta := by
  have hA : v.A=w0.A := by
    apply realizes_equal_A rv rw (by omega)
    simp [V.nonneg,V.tot,V.A,w0] at *
    omega
  have hp := realizes_parity rv rw hq (by omega) hA
  simp [V.A,V.nonneg,V.tot,w0] at h ht hA hp
  have hs : v.x0=1 ∧ v.x1=1 ∧ v.x2=1 ∧ v.x3=1 := by omega
  cases v; simp [beta] at *; grind

-- Literal residue kernel: the two count differences are q-multiples
-- whose coefficients have even sum. Congruences use arbitrary signed lifts.
theorem residue_kernel {q m s t s' t' : Int} (hq : q=2*m+1) (h7 : 7≤q) :
    Cg q (F q s t) (F q s' t') ↔ ∃ A B : Int, s-s'=q*A ∧ t-t'=q*B ∧ (A+B)%2=0 := by
  constructor
  · intro h
    obtain ⟨p,hp⟩ := h
    have h0 := congrArg V.x0 hp
    have h1 := congrArg V.x1 hp
    have h2 := congrArg V.x2 hp
    simp [F,V.plus,V.scale] at h0 h1 h2
    let A := s-s'-2*p.x2
    let B := t-t'-2*p.x0
    have ha : s-s'=q*A := by dsimp [A]; grind
    have hb : t-t'=q*B := by dsimp [B]; grind
    have hc : q*(A+q*B-2*p.x1)=0 := by grind
    have hz : A+q*B-2*p.x1=0 := by
      apply Int.eq_of_mul_eq_mul_left (show q≠0 by omega)
      simpa using hc
    have hab : A+B=2*(p.x1-m*B) := by grind
    exact ⟨A,B,ha,hb,by omega⟩
  · intro h
    obtain ⟨A,B,ha,hb,hab⟩ := h
    let C := (A+B)/2
    have hc : A+B=2*C := by dsimp [C]; omega
    refine ⟨⟨m*B,C+m*B,m*A,C+m*A⟩,?_⟩
    apply V.eq_of_fields <;> simp [F,V.plus,V.scale] <;> grind

def Reduced (q s t : Int) : Prop := 0≤s ∧ 0≤t ∧ s<2*q ∧ t<2*q ∧ (s<q ∨ t<q)

def Class (q i j : Int) (z : Bool) (s t : Int) : Prop :=
  if z then (s=i+q ∧ t=j) ∨ (s=i ∧ t=j+q) else s=i ∧ t=j

theorem reduced_class {q s t : Int} (h7 : 7≤q) (h : Reduced q s t) :
    ∃ i j : Int, ∃ z : Bool, 0≤i ∧ i<q ∧ 0≤j ∧ j<q ∧ Class q i j z s t := by
  unfold Reduced at h
  by_cases hs : s<q
  · by_cases ht : t<q
    · exact ⟨s,t,false,by omega,hs,by omega,ht,by simp [Class]⟩
    · exact ⟨s,t-q,true,by omega,hs,by omega,by omega,by simp [Class]⟩
  · have ht : t<q := h.2.2.2.2.resolve_left hs
    exact ⟨s-q,t,true,by omega,by omega,by omega,ht,by simp [Class]⟩

theorem class_reduced {q i j s t : Int} {z : Bool} (h7 : 7≤q) (hi : 0≤i ∧ i<q) (hj : 0≤j ∧ j<q)
    (h : Class q i j z s t) : Reduced q s t := by
  cases z <;> simp [Class] at h
  · unfold Reduced; omega
  · rcases h with h|h <;> unfold Reduced <;> omega

theorem normalized_kernel {q m i j a b s t s' t' : Int} {z z' : Bool}
    (hq : q=2*m+1) (h7 : 7≤q) (hi : 0≤i ∧ i<q) (hj : 0≤j ∧ j<q)
    (ha : 0≤a ∧ a<q) (hb : 0≤b ∧ b<q)
    (h : Class q i j z s t) (h' : Class q a b z' s' t') :
    Cg q (F q s t) (F q s' t') ↔ i=a ∧ j=b ∧ z=z' := by
  rw [residue_kernel hq h7]
  constructor
  · intro hk
    obtain ⟨A,B,hA,hB,hp⟩ := hk
    have hlow (x y C : Int) (hx : 0≤x ∧ x<q) (hy : 0≤y ∧ y<q) (hh : x-y=q*C) : x=y := by
      have hz := bounded_multiple (show 0<q by omega) (show -q<x-y ∧ x-y<q by omega) hh
      omega
    cases z <;> cases z' <;> simp [Class] at h h'
    · obtain ⟨hs,ht⟩ := h; obtain ⟨hs',ht'⟩ := h'
      exact ⟨hlow i a A hi ha (by omega),hlow j b B hj hb (by omega),rfl⟩
    · obtain ⟨hs,ht⟩ := h
      rcases h' with ⟨hs',ht'⟩|⟨hs',ht'⟩
      · have hx := hlow i a (A+1) hi ha (by grind)
        have hy := hlow j b B hj hb (by omega)
        have hA0 : q*A=q*(-1) := by grind
        have hB0 : q*B=q*0 := by grind
        have he := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hA0
        have he' := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hB0
        omega
      · have hx := hlow i a A hi ha (by omega)
        have hy := hlow j b (B+1) hj hb (by grind)
        have hA0 : q*A=q*0 := by grind
        have hB0 : q*B=q*(-1) := by grind
        have he := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hA0
        have he' := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hB0
        omega
    · obtain ⟨hs',ht'⟩ := h'
      rcases h with ⟨hs,ht⟩|⟨hs,ht⟩
      · have hx := hlow i a (A-1) hi ha (by grind)
        have hy := hlow j b B hj hb (by omega)
        have hA0 : q*A=q*1 := by grind
        have hB0 : q*B=q*0 := by grind
        have he := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hA0
        have he' := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hB0
        omega
      · have hx := hlow i a A hi ha (by omega)
        have hy := hlow j b (B-1) hj hb (by grind)
        have hA0 : q*A=q*0 := by grind
        have hB0 : q*B=q*1 := by grind
        have he := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hA0
        have he' := Int.eq_of_mul_eq_mul_left (show q≠0 by omega) hB0
        omega
    · rcases h with ⟨hs,ht⟩|⟨hs,ht⟩ <;> rcases h' with ⟨hs',ht'⟩|⟨hs',ht'⟩
      · exact ⟨hlow i a A hi ha (by omega),hlow j b B hj hb (by omega),rfl⟩
      · exact ⟨hlow i a (A-1) hi ha (by grind),hlow j b (B+1) hj hb (by grind),rfl⟩
      · exact ⟨hlow i a (A+1) hi ha (by grind),hlow j b (B-1) hj hb (by grind),rfl⟩
      · exact ⟨hlow i a A hi ha (by omega),hlow j b B hj hb (by omega),rfl⟩
  · rintro ⟨rfl,rfl,rfl⟩
    cases z <;> simp [Class] at h h'
    · exact ⟨0,0,by omega,by omega,by decide⟩
    · rcases h with ⟨hs,ht⟩|⟨hs,ht⟩ <;> rcases h' with ⟨hs',ht'⟩|⟨hs',ht'⟩
      · exact ⟨0,0,by omega,by omega,by decide⟩
      · exact ⟨1,-1,by omega,by omega,by decide⟩
      · exact ⟨-1,1,by omega,by omega,by decide⟩
      · exact ⟨0,0,by omega,by omega,by decide⟩

theorem reduced_length {q s t : Int} (h : Reduced q s t) : s+t≤3*q-2 := by unfold Reduced at h; omega

theorem class_length {q i j s t : Int} {z : Bool} (h : Class q i j z s t) :
    s+t=i+j+(if z then q else 0) := by cases z <;> simp [Class] at h ⊢ <;> omega

theorem V.plus_nonneg {v w : V} (hv : v.nonneg) (hw : w.nonneg) : (v.plus w).nonneg := by simp [V.nonneg,V.plus] at *; omega

theorem F_nonneg {q s t : Int} (hq : 1≤q) (hs : 0≤s) (ht : 0≤t) : (F q s t).nonneg := by
  simp [V.nonneg,F]
  have h0 := Int.mul_nonneg (show 0≤q-1 by omega) ht
  have h1 := Int.mul_nonneg (show 0≤q by omega) ht
  have h2 := Int.mul_nonneg (show 0≤q-1 by omega) hs
  have h3 := Int.mul_nonneg (show 0≤q by omega) hs
  omega

theorem F_tot (q s t : Int) : (F q s t).tot=2*q*(s+t) := by simp [F,V.tot]; grind

theorem normalize {q m s t : Int} (hq : q=2*m+1) (h7 : 7≤q) (hs : 0≤s) (ht : 0≤t) :
    ∃ a b : Int, ∃ p : V, Reduced q a b ∧ p.nonneg ∧ F q s t=(F q a b).plus (p.scale (2*q)) ∧ s+t=a+b+p.tot := by
  let a := s%(2*q)
  let b := t%(2*q)
  let S := s/(2*q)
  let T := t/(2*q)
  have ha0 : 0≤a := Int.emod_nonneg s (by omega)
  have hb0 : 0≤b := Int.emod_nonneg t (by omega)
  have ha1 : a<2*q := Int.emod_lt_of_pos s (by omega)
  have hb1 : b<2*q := Int.emod_lt_of_pos t (by omega)
  have hS : 0≤S := Int.ediv_nonneg hs (by omega)
  have hT : 0≤T := Int.ediv_nonneg ht (by omega)
  have hsa : s=a+2*q*S := (Int.emod_add_mul_ediv s (2*q)).symm
  have htb : t=b+2*q*T := (Int.emod_add_mul_ediv t (2*q)).symm
  have hsplit : F q s t=(F q a b).plus ((F q S T).scale (2*q)) := by
    apply V.eq_of_fields <;> simp [F,V.plus,V.scale] <;> grind
  have htotal : s+t=a+b+(F q S T).tot := by rw [F_tot]; grind
  by_cases h : a<q ∨ b<q
  · exact ⟨a,b,F q S T,⟨ha0,hb0,ha1,hb1,h⟩,F_nonneg (by omega) hS hT,hsplit,htotal⟩
  · let p : V := ⟨m,m+1,m,m+1⟩
    have hp : p.nonneg := by simp [p,V.nonneg]; omega
    have hpT : p.tot=2*q := by simp [p,V.tot]; omega
    refine ⟨a-q,b-q,(F q S T).plus p,?_,V.plus_nonneg (F_nonneg (by omega) hS hT) hp,?_,?_⟩
    · unfold Reduced; omega
    · rw [hsplit]
      apply V.eq_of_fields <;> simp [F,V.plus,V.scale,p] <;> grind
    · simp [V.tot,V.plus] at hpT htotal ⊢; omega

-- Literal exponent model of powers of the six monomial generators.
def Base (q s t : Int) (p : V) : V := (F q s t).plus (p.scale (2*q))
def Member (q k : Int) (a : V) : Prop := ∃ s t : Int, ∃ p : V,
  0≤s ∧ 0≤t ∧ p.nonneg ∧ s+t+p.tot=k ∧ (Base q s t p).le a
def RMember (q k : Int) (a : V) : Prop := ∃ s t : Int, ∃ p : V,
  Reduced q s t ∧ p.nonneg ∧ s+t+p.tot=k ∧ (Base q s t p).le a
def Socle (q k : Int) (a : V) : Prop := a.nonneg ∧ ¬ Member q k a ∧
  Member q k (a.plus e0) ∧ Member q k (a.plus e1) ∧ Member q k (a.plus e2) ∧ Member q k (a.plus e3)

theorem V.plus_tot (a b : V) : (a.plus b).tot=a.tot+b.tot := by simp [V.plus,V.tot]; omega
theorem V.minus_tot (a b : V) : (a.minus b).tot=a.tot-b.tot := by simp [V.minus,V.tot]; omega
theorem V.scale_tot (m : Int) (a : V) : (a.scale m).tot=m*a.tot := by simp [V.scale,V.tot]; grind
theorem Base_tot (q s t : Int) (p : V) : (Base q s t p).tot=2*q*(s+t+p.tot) := by
  simp [Base,V.plus_tot,V.scale_tot,F_tot]; grind

theorem V.le_trans {a b c : V} (hab : a.le b) (hbc : b.le c) : a.le c := by simp [V.le] at *; omega
theorem V.le_tot {a b : V} (h : a.le b) : a.tot≤b.tot := by simp [V.le,V.tot] at *; omega
theorem V.scale_nonneg {a : V} {q : Int} (hq : 0≤q) (ha : a.nonneg) : (a.scale q).nonneg := by
  simp [V.nonneg,V.scale] at *
  exact ⟨Int.mul_nonneg hq ha.1,Int.mul_nonneg hq ha.2.1,Int.mul_nonneg hq ha.2.2.1,Int.mul_nonneg hq ha.2.2.2⟩
theorem V.le_add_nonneg {a b : V} (hb : b.nonneg) : a.le (a.plus b) := by simp [V.nonneg,V.le,V.plus] at *; omega

theorem member_reduced {q m k : Int} {a : V} (hq : q=2*m+1) (h7 : 7≤q) : Member q k a ↔ RMember q k a := by
  constructor
  · rintro ⟨s,t,p,hs,ht,hp,hk,hle⟩
    obtain ⟨s',t',c,hred,hcn,hf,hcount⟩ := normalize hq h7 hs ht
    have he : Base q s t p=Base q s' t' (p.plus c) := by
      unfold Base
      rw [hf]
      apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> grind
    refine ⟨s',t',p.plus c,hred,V.plus_nonneg hp hcn,?_,?_⟩
    · rw [V.plus_tot]; omega
    · rw [←he]; exact hle
  · rintro ⟨s,t,p,h,hn,hk,hle⟩
    exact ⟨s,t,p,h.1,h.2.1,hn,hk,hle⟩

-- Reduction at a power, stated without a stabilization convention:
-- every degree-dk generator at k has a pure factor.
def PureFactor (q k : Int) (a : V) : Prop := ∃ s t : Int, ∃ p : V,
  0≤s ∧ 0≤t ∧ p.nonneg ∧ 1≤p.tot ∧ s+t+p.tot=k ∧ a=Base q s t p

theorem pure_reduction_above {q m k : Int} (hq : q=2*m+1) (h7 : 7≤q) (hk : 3*q-2<k)
    {s t : Int} {p : V} (hs : 0≤s) (ht : 0≤t) (hp : p.nonneg) (hcount : s+t+p.tot=k) :
    PureFactor q k (Base q s t p) := by
  obtain ⟨s',t',c,hred,hcn,hf,hct⟩ := normalize hq h7 hs ht
  have hlen := reduced_length hred
  refine ⟨s',t',p.plus c,hred.1,hred.2.1,V.plus_nonneg hp hcn,?_,?_,?_⟩
  · rw [V.plus_tot]; omega
  · rw [V.plus_tot]; omega
  · unfold Base; rw [hf]; apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> grind

theorem pure_reduction_sharp {q m : Int} (hq : q=2*m+1) (h7 : 7≤q) :
    ¬ PureFactor q (3*q-2) (F q (2*q-1) (q-1)) := by
  rintro ⟨s,t,p,hs,ht,hp,hpt,hcount,heq⟩
  obtain ⟨s',t',c,hred,hcn,hf,hct⟩ := normalize hq h7 hs ht
  have hr : Cg q (F q (2*q-1) (q-1)) (F q s' t') := by
    refine ⟨p.plus c,?_⟩
    rw [heq]; unfold Base; rw [hf]
    apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> grind
  obtain ⟨i,j,z,hi,hii,hj,hjj,hclass⟩ := reduced_class h7 hred
  have hc : Class q (q-1) (q-1) true (2*q-1) (q-1) := by simp [Class]; omega
  have hh := (normalized_kernel hq h7 (by omega : 0≤q-1 ∧ q-1<q) (by omega : 0≤q-1 ∧ q-1<q) ⟨hi,hii⟩ ⟨hj,hjj⟩ hc hclass).mp hr
  obtain ⟨hi',hj',hz⟩ := hh
  have hlen := class_length hclass
  rw [←hz] at hlen
  simp at hlen
  have hc0 : 0≤c.tot := by simp [V.nonneg,V.tot] at *; omega
  omega

-- Congruence operations. In particular a dominated congruent vector
-- differs by a nonnegative vector of pure generator counts.
theorem cg_refl (q : Int) (a : V) : Cg q a a := by
  refine ⟨⟨0,0,0,0⟩,?_⟩; apply V.eq_of_fields <;> simp [V.plus,V.scale]
theorem cg_symm {q : Int} {a b : V} (h : Cg q a b) : Cg q b a := by
  obtain ⟨p,hp⟩ := h
  refine ⟨p.scale (-1),?_⟩
  rw [hp]; apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> grind

theorem cg_trans {q : Int} {a b c : V} (h : Cg q a b) (h' : Cg q b c) : Cg q a c := by
  obtain ⟨p,hp⟩ := h; obtain ⟨p',hp'⟩ := h'
  refine ⟨p.plus p',?_⟩
  rw [hp,hp']; apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> grind

theorem cg_plus {q : Int} {a b : V} (w : V) (h : Cg q a b) : Cg q (a.plus w) (b.plus w) := by
  obtain ⟨p,hp⟩ := h
  refine ⟨p,?_⟩; rw [hp]; apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> omega

theorem cg_add_pure (q : Int) (a p : V) : Cg q (a.plus (p.scale (2*q))) a := ⟨p,rfl⟩

theorem cg_nonneg_lift {q : Int} {a b : V} (hq : 0<q) (h : Cg q a b) (hle : b.le a) :
    ∃ p : V, p.nonneg ∧ a=b.plus (p.scale (2*q)) := by
  obtain ⟨p,hp⟩ := h
  refine ⟨p,?_,hp⟩
  rw [hp] at hle
  simp [V.le,V.nonneg,V.plus,V.scale] at *
  obtain ⟨h0,h1,h2,h3⟩ := hle
  constructor
  · exact Int.le_of_mul_le_mul_left (by simpa using (show 2*q*0≤2*q*p.x0 by omega)) (by omega)
  constructor
  · exact Int.le_of_mul_le_mul_left (by simpa using (show 2*q*0≤2*q*p.x1 by omega)) (by omega)
  constructor
  · exact Int.le_of_mul_le_mul_left (by simpa using (show 2*q*0≤2*q*p.x2 by omega)) (by omega)
  · exact Int.le_of_mul_le_mul_left (by simpa using (show 2*q*0≤2*q*p.x3 by omega)) (by omega)

-- Literal signed slacks of normalized witnesses at the required power.
def Aug (q k : Int) (a w : V) : Prop := ∃ s t : Int, ∃ p : V,
  Reduced q s t ∧ p.nonneg ∧ s+t+p.tot=k ∧ a=(Base q s t p).plus w

theorem aug_realizes {q k : Int} {a w : V} (h : Aug q k a w) : Realizes q a w := by
  obtain ⟨s,t,p,hr,hpn,hk,he⟩ := h
  refine ⟨s,t,p,?_⟩; rw [he]; apply V.eq_of_fields <;> simp [Base,V.plus,V.scale] <;> omega

-- General unit-vector model, allowing all four socle augmentations.
inductive Axis where | a0 | a1 | a2 | a3 deriving DecidableEq, Repr

def unit : Axis → V
  | .a0 => e0 | .a1 => e1 | .a2 => e2 | .a3 => e3

def signed (ax : Axis) (E : Int) (w : V) : Prop :=
  match ax with
  | .a0 => S0 E w | .a1 => S1 E w | .a2 => S2 E w | .a3 => S3 E w

theorem extract_signed {q m k E : Int} {a : V} {ax : Axis} (hq : q=2*m+1) (h7 : 7≤q)
    (ht : a.tot=2*q*k+E-1) (hn : ¬ Member q k a) (hm : Member q k (a.plus (unit ax))) :
    ∃ w : V, signed ax E w ∧ Aug q k a w := by
  obtain ⟨s,t,p,hr,hp,hct,hle⟩ := (member_reduced hq h7).mp hm
  let g := Base q s t p
  let w := a.minus g
  have hle' : g.le (a.plus (unit ax)) := hle
  have hn' : ¬ g.le a := by
    intro h
    apply hn
    exact ⟨s,t,p,hr.1,hr.2.1,hp,hct,h⟩
  have hg : g.tot=2*q*k := by dsimp [g]; rw [Base_tot,hct]
  have hw : w.tot=E-1 := by dsimp [w]; rw [V.minus_tot,ht,hg]; omega
  refine ⟨w,?_,⟨s,t,p,hr,hp,hct,?_⟩⟩
  · cases ax <;> simp [signed,S0,S1,S2,S3,w,V.minus,V.le,V.plus,unit,e0,e1,e2,e3] at hle' hn' ⊢ <;> exact ⟨by omega,by omega,by omega,by omega,hw⟩
  · change a=g.plus (a.minus g)
    apply V.eq_of_fields <;> simp [V.plus,V.minus] <;> omega

theorem member_ordinary_slack {q m k : Int} {a : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hdeg : a.tot=2*q*k+4) (hw : Realizes q a w0) (hm : Member q k a) : Aug q k a beta := by
  obtain ⟨s,t,p,hr,hpn,hk,hle⟩ := (member_reduced hq h7).mp hm
  let v := a.minus (Base q s t p)
  have hnn : v.nonneg := by simp [v,V.minus,V.nonneg,V.le] at hle ⊢; omega
  have htot : v.tot=4 := by dsimp [v]; rw [V.minus_tot,Base_tot,hk,hdeg]; omega
  have he : a=(Base q s t p).plus v := by apply V.eq_of_fields <;> simp [v,V.plus,V.minus] <;> omega
  have hv := unique_ordinary_slack hq h7 hnn htot (aug_realizes (show Aug q k a v from ⟨s,t,p,hr,hpn,hk,he⟩)) hw
  rw [hv] at he
  exact ⟨s,t,p,hr,hpn,hk,he⟩

-- Requirement: the reduced mixed exponent plus a signed displacement
-- is congruent to, and dominated by, the beta-subtracted target.
def Req (q : Int) (b delta : V) (s t : Int) : Prop := Reduced q s t ∧
  Cg q b ((F q s t).plus delta) ∧ ((F q s t).plus delta).le b

def Ord (q : Int) (b : V) (s t : Int) : Prop := Reduced q s t ∧ Cg q b (F q s t) ∧ (F q s t).le b

theorem aug_to_req {q k : Int} {a w delta : V} (hq : 0<q) (h : Aug q k a w) (hd : w=beta.plus delta) :
    ∃ s t : Int, Req q (a.minus beta) delta s t := by
  obtain ⟨s,t,p,hr,hpn,hk,he⟩ := h
  let b := a.minus beta
  have he' : b=((F q s t).plus delta).plus (p.scale (2*q)) := by
    dsimp [b]; rw [he,hd]; apply V.eq_of_fields <;> simp [Base,V.plus,V.minus,V.scale] <;> omega
  refine ⟨s,t,hr,⟨p,he'⟩,?_⟩
  change ((F q s t).plus delta).le b; rw [he']; exact V.le_add_nonneg (V.scale_nonneg (by omega) hpn)

theorem ordinary_to_member {q k s t : Int} {b : V} (hq : 0<q) (ht : b.tot=2*q*k) (h : Ord q b s t) :
    Member q k (b.plus beta) := by
  obtain ⟨hr,hcg,hle⟩ := h
  obtain ⟨p,hpn,hp⟩ := cg_nonneg_lift hq hcg hle
  have hb : b=Base q s t p := hp
  have hct := congrArg V.tot hb
  rw [Base_tot,ht] at hct
  have hc : k=s+t+p.tot := Int.eq_of_mul_eq_mul_left (show 2*q≠0 by omega) hct
  refine ⟨s,t,p,hr.1,hr.2.1,hpn,hc.symm,?_⟩
  rw [←hb]; exact V.le_add_nonneg (by simp [beta,V.nonneg] : beta.nonneg)

theorem member_to_ordinary {q m k : Int} {b : V} (hq : q=2*m+1) (h7 : 7≤q) (ht : b.tot=2*q*k)
    (hw : Realizes q (b.plus beta) w0) (hm : Member q k (b.plus beta)) : ∃ s t : Int, Ord q b s t := by
  have ht' : (b.plus beta).tot=2*q*k+4 := by rw [V.plus_tot,ht]; rfl
  obtain ⟨s,t,p,hr,hpn,hk,he⟩ := member_ordinary_slack hq h7 ht' hw hm
  have hb : b=Base q s t p := by
    apply V.eq_of_fields
    all_goals have hx := congrArg V.x0 he; have hy := congrArg V.x1 he; have hz := congrArg V.x2 he; have hw' := congrArg V.x3 he; simp [V.plus] at hx hy hz hw'; omega
  refine ⟨s,t,hr,⟨p,hb⟩,?_⟩
  rw [hb]; exact V.le_add_nonneg (V.scale_nonneg (by omega) hpn)

-- Exact shift identities; every displacement is a signed pure vector.
theorem shift0 (q s t : Int) : (F q s t).plus delta0=(F q s (t+2)).plus ((⟨-1,-1,0,0⟩ : V).scale (2*q)) := by
  apply V.eq_of_fields <;> simp [F,delta0,V.plus,V.scale] <;> grind
theorem shift1 (q s t : Int) : (F q s t).plus delta1=(F q (s-2) t).plus ((⟨0,0,1,1⟩ : V).scale (2*q)) := by
  apply V.eq_of_fields <;> simp [F,delta1,V.plus,V.scale] <;> grind
theorem shift2 (q s t : Int) : (F q s t).plus delta2=(F q (s+2) t).plus ((⟨0,0,-1,-1⟩ : V).scale (2*q)) := by
  apply V.eq_of_fields <;> simp [F,delta2,V.plus,V.scale] <;> grind
theorem shift3 (q s t : Int) : (F q s t).plus delta3=(F q s (t-2)).plus ((⟨1,1,0,0⟩ : V).scale (2*q)) := by
  apply V.eq_of_fields <;> simp [F,delta3,V.plus,V.scale] <;> grind

theorem req0_cg {q s t : Int} {b : V} (h : Req q b delta0 s t) : Cg q b (F q s (t+2)) :=
  cg_trans h.2.1 ⟨⟨-1,-1,0,0⟩,shift0 q s t⟩
theorem req1_cg {q s t : Int} {b : V} (h : Req q b delta1 s t) : Cg q b (F q (s-2) t) :=
  cg_trans h.2.1 ⟨⟨0,0,1,1⟩,shift1 q s t⟩
theorem req2_cg {q s t : Int} {b : V} (h : Req q b delta2 s t) : Cg q b (F q (s+2) t) :=
  cg_trans h.2.1 ⟨⟨0,0,-1,-1⟩,shift2 q s t⟩
theorem req3_cg {q s t : Int} {b : V} (h : Req q b delta3 s t) : Cg q b (F q s (t-2)) :=
  cg_trans h.2.1 ⟨⟨1,1,0,0⟩,shift3 q s t⟩

theorem positive_s_small {q s t : Int} {b : V} (h7 : 7≤q) (h : Req q b delta1 s t) (hn : ∀ s t : Int, ¬Ord q b s t) : s<2 := by
  apply Classical.byContradiction
  intro hge
  apply hn (s-2) t
  refine ⟨?_,req1_cg h,?_⟩
  · have hh := h.1; unfold Reduced at hh ⊢; omega
  · apply V.le_trans _ h.2.2
    rw [shift1]
    apply V.le_add_nonneg
    simp [V.nonneg,V.scale]; omega

theorem positive_t_small {q s t : Int} {b : V} (h7 : 7≤q) (h : Req q b delta3 s t) (hn : ∀ s t : Int, ¬Ord q b s t) : t<2 := by
  apply Classical.byContradiction
  intro hge
  apply hn s (t-2)
  refine ⟨?_,req3_cg h,?_⟩
  · have hh := h.1; unfold Reduced at hh ⊢; omega
  · apply V.le_trans _ h.2.2
    rw [shift3]
    apply V.le_add_nonneg
    simp [V.nonneg,V.scale]; omega

-- A negative count -2 or -1 can wrap into the normalized interval
-- in exactly two ways.
theorem negative_wrap {q e s A : Int} (h7 : 7≤q) (he : 0≤e ∧ e<2) (hs : 0≤s ∧ s<2*q)
    (h : e-2-s=q*A) : (s=q-2+e ∧ A= -1) ∨ (s=2*q-2+e ∧ A= -2) := by
  have hn : A<0 := by
    apply Classical.byContradiction
    intro hA
    have hh := Int.mul_nonneg (show 0≤q by omega) (show 0≤A by omega)
    omega
  have hlo : -3<A := by
    apply Classical.byContradiction
    intro hA
    have hh := Int.mul_le_mul_of_nonneg_left (show A≤ -3 by omega) (show 0≤q by omega)
    omega
  have hcase : A= -1 ∨ A= -2 := by omega
  rcases hcase with rfl|rfl <;> omega

-- The two positive augmentations determine the low counts and exclude
-- the high-class-zero case without enumerating all residue labels.
theorem positive_alignment {q m s t S T : Int} {b : V}
    (hq : q=2*m+1) (h7 : 7≤q) (h1 : Req q b delta1 s t) (h3 : Req q b delta3 S T)
    (hn : ∀ a c : Int, ¬Ord q b a c) : 0≤s ∧ s<2 ∧ 0≤T ∧ T<2 ∧ S=q-2+s ∧ t=q-2+T := by
  have hs : s<2 := positive_s_small h7 h1 hn
  have hT : T<2 := positive_t_small h7 h3 hn
  have hsr := h1.1; have hTr := h3.1
  unfold Reduced at hsr hTr
  have hs0 : 0≤s := by omega
  have hT0 : 0≤T := by omega
  have hc := cg_trans (cg_symm (req1_cg h1)) (req3_cg h3)
  obtain ⟨A,B,hA,hB,hAB⟩ := (residue_kernel hq h7).mp hc
  have wS := negative_wrap h7 ⟨hs0,hs⟩ (show 0≤S ∧ S<2*q by omega) hA
  have wt := negative_wrap (A:= -B) h7 ⟨hT0,hT⟩ (show 0≤t ∧ t<2*q by omega) (by grind)
  rcases wS with ⟨hS,hA'⟩|⟨hS,hA'⟩ <;> rcases wt with ⟨ht,hB'⟩|⟨ht,hB'⟩
  · exact ⟨hs0,hs,hT0,hT,hS,ht⟩
  · omega
  · omega
  · exfalso
    let i := q-2+s
    let j := q-2+T
    have hi : 0≤i ∧ i<q := by dsimp [i]; omega
    have hj : 0≤j ∧ j<q := by dsimp [j]; omega
    apply hn i j
    have hr : Reduced q i j := by unfold Reduced; omega
    have hg : Cg q b (F q i j) := cg_trans (req1_cg h1) ((residue_kernel hq h7).mpr ⟨-1,1,by dsimp [i]; grind,by dsimp [j]; grind,by decide⟩)
    have hb1 := h1.2.2
    have hb3 := h3.2.2
    have hH : 0≤q*(q-1) := Int.mul_nonneg (by omega) (by omega)
    refine ⟨hr,hg,?_⟩
    simp [i,j,F,delta1,delta3,V.plus,V.le] at hb1 hb3 ⊢
    constructor
    · have he : (q-1)*t-(q-1)*(q-2+T)=q*(q-1) := by grind
      omega
    constructor
    · have he : s+q*t-2-(q-2+s+q*(q-2+T))=q*(q-1) := by grind
      omega
    constructor
    · have he : (q-1)*S-(q-1)*(q-2+s)=q*(q-1) := by grind
      omega
    · have he : q*S+T-2-(q*(q-2+s)+(q-2+T))=q*(q-1) := by grind
      omega

-- Translation in count space preserves and reflects congruence.
theorem cg_shift_counts {q m s t s' t' : Int} (hq : q=2*m+1) (h7 : 7≤q) (ds dt : Int)
    (h : Cg q (F q s t) (F q s' t')) : Cg q (F q (s+ds) (t+dt)) (F q (s'+ds) (t'+dt)) := by
  obtain ⟨A,B,hA,hB,hp⟩ := (residue_kernel hq h7).mp h
  exact (residue_kernel hq h7).mpr ⟨A,B,by omega,by omega,hp⟩

theorem class_of_cg {q m i j s t s' t' : Int} {z : Bool}
    (hq : q=2*m+1) (h7 : 7≤q) (hi : 0≤i ∧ i<q) (hj : 0≤j ∧ j<q)
    (hr : Reduced q s t) (hc : Class q i j z s' t')
    (h : Cg q (F q s t) (F q s' t')) : Class q i j z s t := by
  obtain ⟨a,b,z',ha,haa,hb,hbb,hc'⟩ := reduced_class h7 hr
  obtain ⟨h1,h2,h3⟩ := (normalized_kernel hq h7 ⟨ha,haa⟩ ⟨hb,hbb⟩ hi hj hc' hc).mp h
  rwa [h1,h2,h3] at hc'

def ParentP (q i j : Int) : V := F q (i+q) j
def ParentQ (q i j : Int) : V := F q i (j+q)
def Envelope (q i j : Int) : V := ⟨(ParentQ q i j).x0-2*q,(ParentQ q i j).x1-2*q,
  (ParentP q i j).x2-2*q,(ParentP q i j).x3-2*q⟩

theorem parent_cg {q m i j s t : Int} {b : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hs : i=q-2+s) (ht : t=j) (h1 : Req q b delta1 s t) :
    Cg q b (ParentP q i j) ∧ Cg q b (ParentQ q i j) := by
  constructor
  · apply cg_trans (req1_cg h1)
    exact (residue_kernel hq h7).mpr ⟨-2,0,by grind,by omega,by decide⟩
  · apply cg_trans (req1_cg h1)
    exact (residue_kernel hq h7).mpr ⟨-1,-1,by grind,by grind,by decide⟩

-- Negative augmentations have exactly two normalized parents.
theorem negative0 {q m i j s t : Int} {b : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : 0≤i ∧ i<q) (hj : 2≤j ∧ j<q) (hp : Cg q b (ParentP q i j))
    (h0 : Req q b delta0 s t) : (Class q i (j-2) true s t) := by
  have h := cg_trans (cg_symm (req0_cg h0)) hp
  unfold ParentP at h
  have h' := cg_shift_counts hq h7 0 (-2) h
  have he : Cg q (F q s t) (F q (i+q) (j-2)) := by
    have h1 : s+0=s := by omega
    have h2 : t+2+(-2)=t := by omega
    have h3 : i+q+0=i+q := by omega
    have h4 : j+(-2)=j-2 := by omega
    rwa [h1,h2,h3,h4] at h'
  exact class_of_cg hq h7 hi (by omega) h0.1 (by simp [Class]) he

theorem negative2 {q m i j s t : Int} {b : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : 2≤i ∧ i<q) (hj : 0≤j ∧ j<q) (hp : Cg q b (ParentP q i j))
    (h2 : Req q b delta2 s t) : (Class q (i-2) j true s t) := by
  have h := cg_trans (cg_symm (req2_cg h2)) hp
  unfold ParentP at h
  have h' := cg_shift_counts hq h7 (-2) 0 h
  have he : Cg q (F q s t) (F q (i-2+q) j) := by
    have h1 : s+2+(-2)=s := by omega
    have h2 : t+0=t := by omega
    have h3 : i+q+(-2)=i-2+q := by omega
    have h4 : j+0=j := by omega
    rwa [h1,h2,h3,h4] at h'
  exact class_of_cg hq h7 (by omega) hj h2.1 (by simp [Class]) he

-- The only orientation that does not contain an ordinary parent is
-- Q - DA in augmentation 0, P - DB in augmentation 2.
theorem forced_envelope {q i j : Int} {b : V} (h7 : 7≤q)
    (h0 : ((ParentP q i j).minus (DA q)).le b ∨ ((ParentQ q i j).minus (DA q)).le b)
    (h2 : ((ParentP q i j).minus (DB q)).le b ∨ ((ParentQ q i j).minus (DB q)).le b)
    (hp : ¬ (ParentP q i j).le b) (hq : ¬ (ParentQ q i j).le b) : (Envelope q i j).le b := by
  let P := ParentP q i j
  let Q := ParentQ q i j
  have hH : 0≤q*(q-1) := Int.mul_nonneg (by omega) (by omega)
  have he0 : Q.x0=P.x0+q*(q-1) := by simp [P,Q,ParentP,ParentQ,F]; grind
  have he1 : Q.x1=P.x1+q*(q-1) := by simp [P,Q,ParentP,ParentQ,F]; grind
  have he2 : P.x2=Q.x2+q*(q-1) := by simp [P,Q,ParentP,ParentQ,F]; grind
  have he3 : P.x3=Q.x3+q*(q-1) := by simp [P,Q,ParentP,ParentQ,F]; grind
  change (P.minus (DA q)).le b ∨ (Q.minus (DA q)).le b at h0
  change (P.minus (DB q)).le b ∨ (Q.minus (DB q)).le b at h2
  change ¬ P.le b at hp
  change ¬ Q.le b at hq
  change (⟨Q.x0-2*q,Q.x1-2*q,P.x2-2*q,P.x3-2*q⟩ : V).le b
  rcases h0 with h0|h0 <;> rcases h2 with h2|h2 <;> simp [V.le,V.minus,DA,DB] at h0 h2 hp hq ⊢ <;> omega

theorem envelope_tot (q i j : Int) : (Envelope q i j).tot=2*q*(i+j+2*q-5) := by
  simp [Envelope,ParentP,ParentQ,F,V.tot]; grind

theorem defect5_lower {q m k : Int} {b : V} (hq : q=2*m+1) (h7 : 7≤q) (ht : b.tot=2*q*k)
    (hn : ∀ s t : Int, ¬ Ord q b s t)
    (h0 : ∃ s t : Int, Req q b delta0 s t)
    (h1 : ∃ s t : Int, Req q b delta1 s t)
    (h2 : ∃ s t : Int, Req q b delta2 s t)
    (h3 : ∃ s t : Int, Req q b delta3 s t) :
    ∃ i j : Int, q-2≤i ∧ i<q ∧ q-2≤j ∧ j<q ∧ (Envelope q i j).le b ∧ Cg q b (ParentP q i j) ∧ 4*q-9≤k := by
  obtain ⟨s0,t0,r0⟩ := h0
  obtain ⟨s1,t1,r1⟩ := h1
  obtain ⟨s2,t2,r2⟩ := h2
  obtain ⟨s3,t3,r3⟩ := h3
  obtain ⟨hs1,hs1',ht3,ht3',hs3,ht1⟩ := positive_alignment hq h7 r1 r3 hn
  let i := q-2+s1
  let j := q-2+t3
  have hi : q-2≤i ∧ i<q := by dsimp [i]; omega
  have hj : q-2≤j ∧ j<q := by dsimp [j]; omega
  have hpos := parent_cg hq h7 (show i=q-2+s1 by rfl) (show t1=j by dsimp [j]; omega) r1
  obtain ⟨hP,hQ⟩ := hpos
  have hPord : ¬ (ParentP q i j).le b := by
    intro h
    apply hn (i+q) j
    exact ⟨class_reduced (z:=true) h7 (by omega : 0≤i ∧ i<q) (by omega : 0≤j ∧ j<q) (by simp [Class]),hP,h⟩
  have hQord : ¬ (ParentQ q i j).le b := by
    intro h
    apply hn i (j+q)
    exact ⟨class_reduced (z:=true) h7 (by omega : 0≤i ∧ i<q) (by omega : 0≤j ∧ j<q) (by simp [Class]),hQ,h⟩
  have hc0 := negative0 hq h7 (by omega : 0≤i ∧ i<q) (by omega : 2≤j ∧ j<q) hP r0
  have hc2 := negative2 hq h7 (by omega : 2≤i ∧ i<q) (by omega : 0≤j ∧ j<q) hP r2
  have hneg0 : ((ParentP q i j).minus (DA q)).le b ∨ ((ParentQ q i j).minus (DA q)).le b := by
    simp [Class] at hc0
    have hh := r0.2.2
    rw [shift0] at hh
    rcases hc0 with ⟨hS,hT⟩|⟨hS,hT⟩
    · left; simp [ParentP,DA,V.minus,V.le,F,V.plus,V.scale] at hh ⊢
      rw [hS,hT] at hh; grind
    · right; simp [ParentQ,DA,V.minus,V.le,F,V.plus,V.scale] at hh ⊢
      rw [hS,hT] at hh; grind
  have hneg2 : ((ParentP q i j).minus (DB q)).le b ∨ ((ParentQ q i j).minus (DB q)).le b := by
    simp [Class] at hc2
    have hh := r2.2.2
    rw [shift2] at hh
    rcases hc2 with ⟨hS,hT⟩|⟨hS,hT⟩
    · left; simp [ParentP,DB,V.minus,V.le,F,V.plus,V.scale] at hh ⊢
      rw [hS,hT] at hh; grind
    · right; simp [ParentQ,DB,V.minus,V.le,F,V.plus,V.scale] at hh ⊢
      rw [hS,hT] at hh; grind
  have henv := forced_envelope h7 hneg0 hneg2 hPord hQord
  have htot := V.le_tot henv
  rw [envelope_tot,ht] at htot
  have hk := Int.le_of_mul_le_mul_left htot (show 0<2*q by omega)
  exact ⟨i,j,hi.1,hi.2,hj.1,hj.2,henv,hP,by omega⟩

-- All four envelopes are congruent to their two ordinary parents.
theorem envelope_parentP {q m i j : Int} (hq : q=2*m+1) : Cg q (Envelope q i j) (ParentP q i j) := by
  refine ⟨⟨m-1,m-1,-1,-1⟩,?_⟩
  apply V.eq_of_fields <;> simp [Envelope,ParentP,ParentQ,F,V.plus,V.scale] <;> grind

theorem envelope_parentQ {q m i j : Int} (hq : q=2*m+1) : Cg q (Envelope q i j) (ParentQ q i j) := by
  refine ⟨⟨-1,-1,m-1,m-1⟩,?_⟩
  apply V.eq_of_fields <;> simp [Envelope,ParentP,ParentQ,F,V.plus,V.scale] <;> grind

theorem H_ge_d {q : Int} (h7 : 7≤q) : 2*q≤q*(q-1) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 2≤q-1 by omega) (show 0≤q by omega)
  omega

theorem envelope_nonneg {q i j : Int} (h7 : 7≤q) (hi : q-2≤i) (hj : q-2≤j) : (Envelope q i j).nonneg := by
  have h0 := Int.mul_le_mul_of_nonneg_left (show q≤j+q by omega) (show 0≤q-1 by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left (show 2≤j+q by omega) (show 0≤q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show q≤i+q by omega) (show 0≤q-1 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left (show 2≤i+q by omega) (show 0≤q by omega)
  have hH := H_ge_d h7
  simp [Envelope,ParentP,ParentQ,F,V.nonneg]
  grind

-- The actual four signed requirements, at the exact envelope (not merely
-- up to residue). Count parameters i,j run over q-2 and q-1.
theorem envelope_req0 {q m i j : Int} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) : Req q (Envelope q i j) delta0 i (j+q-2) := by
  have hEq : (F q i (j+q-2)).plus delta0=(ParentQ q i j).minus (DA q) := by
    apply V.eq_of_fields <;> simp [F,delta0,DA,ParentQ,V.plus,V.minus] <;> grind
  have hcon : Cg q (ParentQ q i j) ((F q i (j+q-2)).plus delta0) := by
    rw [hEq]
    refine ⟨⟨1,1,0,0⟩,?_⟩
    apply V.eq_of_fields <;> simp [DA,V.minus,V.plus,V.scale] <;> omega
  refine ⟨?_,cg_trans (envelope_parentQ hq) hcon,?_⟩
  · unfold Reduced; omega
  · rw [hEq]
    have hH := H_ge_d h7
    simp [Envelope,ParentP,ParentQ,DA,F,V.minus,V.le]
    grind

theorem envelope_req2 {q m i j : Int} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) : Req q (Envelope q i j) delta2 (i+q-2) j := by
  have hEq : (F q (i+q-2) j).plus delta2=(ParentP q i j).minus (DB q) := by
    apply V.eq_of_fields <;> simp [F,delta2,DB,ParentP,V.plus,V.minus] <;> grind
  have hcon : Cg q (ParentP q i j) ((F q (i+q-2) j).plus delta2) := by
    rw [hEq]
    refine ⟨⟨0,0,1,1⟩,?_⟩
    apply V.eq_of_fields <;> simp [DB,V.minus,V.plus,V.scale] <;> omega
  refine ⟨?_,cg_trans (envelope_parentP hq) hcon,?_⟩
  · unfold Reduced; omega
  · rw [hEq]
    have hH := H_ge_d h7
    simp [Envelope,ParentP,ParentQ,DB,F,V.minus,V.le]
    grind

theorem envelope_req1 {q m i j : Int} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) : Req q (Envelope q i j) delta1 (i-q+2) j := by
  have hr : Reduced q (i-q+2) j := by unfold Reduced; omega
  have hcon : Cg q (ParentP q i j) ((F q (i-q+2) j).plus delta1) := by
    have hh : Cg q (ParentP q i j) (F q (i-q+2-2) j) := (residue_kernel hq h7).mpr ⟨2,0,by omega,by omega,by decide⟩
    exact cg_trans hh (cg_symm ⟨⟨0,0,1,1⟩,shift1 q (i-q+2) j⟩)
  refine ⟨hr,cg_trans (envelope_parentP hq) hcon,?_⟩
  have hH := H_ge_d h7
  have h2 : 0≤2*q*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0≤2*q*(q-2) := Int.mul_nonneg (by omega) (by omega)
  simp [Envelope,ParentP,ParentQ,F,delta1,V.plus,V.le]
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  · grind

theorem envelope_req3 {q m i j : Int} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) : Req q (Envelope q i j) delta3 i (j-q+2) := by
  have hr : Reduced q i (j-q+2) := by unfold Reduced; omega
  have hcon : Cg q (ParentQ q i j) ((F q i (j-q+2)).plus delta3) := by
    have hh : Cg q (ParentQ q i j) (F q i (j-q+2-2)) := (residue_kernel hq h7).mpr ⟨0,2,by omega,by omega,by decide⟩
    exact cg_trans hh (cg_symm ⟨⟨1,1,0,0⟩,shift3 q i (j-q+2)⟩)
  refine ⟨hr,cg_trans (envelope_parentQ hq) hcon,?_⟩
  have hH := H_ge_d h7
  have h2 : 0≤2*q*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0≤2*q*(q-2) := Int.mul_nonneg (by omega) (by omega)
  simp [Envelope,ParentP,ParentQ,F,delta3,V.plus,V.le]
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  · grind

theorem req_raise {q s t : Int} {b c delta : V} (hq : 0<q) (hc : c.nonneg) (h : Req q b delta s t) : Req q (b.plus (c.scale (2*q))) delta s t := by
  exact ⟨h.1,cg_trans (cg_add_pure q b c) h.2.1,V.le_trans h.2.2 (V.le_add_nonneg (V.scale_nonneg (by omega) hc))⟩

theorem req_realizes {q s t : Int} {b delta w : V} (h : Req q b delta s t) (hw : w=beta.plus delta) : Realizes q (b.plus beta) w := by
  obtain ⟨p,hp⟩ := h.2.1
  refine ⟨s,t,p,?_⟩
  rw [hp,hw]; apply V.eq_of_fields <;> simp [V.plus,V.scale] <;> omega

theorem req_member {q k s t : Int} {b delta u : V} (hq : 0<q) (ht : b.tot=2*q*k)
    (h : Req q b delta s t) (hd : delta.tot=0) (hn : ((beta.plus delta).plus u).nonneg) : Member q k ((b.plus beta).plus u) := by
  obtain ⟨p,hpn,hp⟩ := cg_nonneg_lift hq h.2.1 h.2.2
  have hb : b=(Base q s t p).plus delta := by
    rw [hp]; apply V.eq_of_fields <;> simp [Base,V.plus,V.scale] <;> omega
  have hct := congrArg V.tot hb
  rw [V.plus_tot,Base_tot,ht,hd,Int.add_zero] at hct
  have hc : k=s+t+p.tot := Int.eq_of_mul_eq_mul_left (show 2*q≠0 by omega) hct
  refine ⟨s,t,p,h.1.1,h.1.2.1,hpn,hc.symm,?_⟩
  have he : (b.plus beta).plus u=(Base q s t p).plus ((beta.plus delta).plus u) := by
    rw [hb]; apply V.eq_of_fields <;> simp [V.plus] <;> omega
  rw [he]; exact V.le_add_nonneg hn

-- New complete classification: each ordinary parent is repaired if and
-- only if both of its two deficient pure coordinates receive a factor.
def FreePairs (c : V) : Prop := (c.x0=0 ∨ c.x1=0) ∧ (c.x2=0 ∨ c.x3=0)

theorem parentP_repair {q m i j : Int} {c : V} (hq : q=2*m+1) (h7 : 7≤q) (hc : c.nonneg) :
    (ParentP q i j).le ((Envelope q i j).plus (c.scale (2*q))) ↔ 1≤c.x2 ∧ 1≤c.x3 := by
  obtain ⟨p,hp⟩ := envelope_parentP (i:=i) (j:=j) hq
  have he : Envelope q i j=(ParentP q i j).plus ((⟨m-1,m-1,-1,-1⟩ : V).scale (2*q)) := by
    apply V.eq_of_fields <;> simp [Envelope,ParentP,ParentQ,F,V.plus,V.scale] <;> grind
  rw [he]
  simp [V.le,V.plus,V.scale,V.nonneg] at hc ⊢
  constructor
  · intro h
    have h2 : 2*q*1≤2*q*c.x2 := by omega
    have h3 : 2*q*1≤2*q*c.x3 := by omega
    exact ⟨Int.le_of_mul_le_mul_left h2 (by omega),Int.le_of_mul_le_mul_left h3 (by omega)⟩
  · intro h
    have h0 := Int.mul_nonneg (show 0≤2*q by omega) hc.1
    have h1 := Int.mul_nonneg (show 0≤2*q by omega) hc.2.1
    have hm := Int.mul_nonneg (show 0≤2*q by omega) (show 0≤m-1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left h.1 (show 0≤2*q by omega)
    have h3 := Int.mul_le_mul_of_nonneg_left h.2 (show 0≤2*q by omega)
    omega

theorem parentQ_repair {q m i j : Int} {c : V} (hq : q=2*m+1) (h7 : 7≤q) (hc : c.nonneg) :
    (ParentQ q i j).le ((Envelope q i j).plus (c.scale (2*q))) ↔ 1≤c.x0 ∧ 1≤c.x1 := by
  have he : Envelope q i j=(ParentQ q i j).plus ((⟨-1,-1,m-1,m-1⟩ : V).scale (2*q)) := by
    apply V.eq_of_fields <;> simp [Envelope,ParentP,ParentQ,F,V.plus,V.scale] <;> grind
  rw [he]
  simp [V.le,V.plus,V.scale,V.nonneg] at hc ⊢
  constructor
  · intro h
    have h0 : 2*q*1≤2*q*c.x0 := by omega
    have h1 : 2*q*1≤2*q*c.x1 := by omega
    exact ⟨Int.le_of_mul_le_mul_left h0 (by omega),Int.le_of_mul_le_mul_left h1 (by omega)⟩
  · intro h
    have h2 := Int.mul_nonneg (show 0≤2*q by omega) hc.2.2.1
    have h3 := Int.mul_nonneg (show 0≤2*q by omega) hc.2.2.2
    have hm := Int.mul_nonneg (show 0≤2*q by omega) (show 0≤m-1 by omega)
    have h0 := Int.mul_le_mul_of_nonneg_left h.1 (show 0≤2*q by omega)
    have h1 := Int.mul_le_mul_of_nonneg_left h.2 (show 0≤2*q by omega)
    omega

theorem envelope_ordinary_iff {q m i j : Int} {c : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) (hc : c.nonneg) :
    (¬ ∃ s t : Int, Ord q ((Envelope q i j).plus (c.scale (2*q))) s t) ↔ FreePairs c := by
  let b := (Envelope q i j).plus (c.scale (2*q))
  have hP : Cg q b (ParentP q i j) := cg_trans (cg_add_pure q _ _) (envelope_parentP hq)
  have hQ : Cg q b (ParentQ q i j) := cg_trans (cg_add_pure q _ _) (envelope_parentQ hq)
  have hPR : Reduced q (i+q) j := by unfold Reduced; omega
  have hQR : Reduced q i (j+q) := by unfold Reduced; omega
  have hPiff := parentP_repair (i:=i) (j:=j) hq h7 hc
  have hQiff := parentQ_repair (i:=i) (j:=j) hq h7 hc
  constructor
  · intro h
    change ¬ ∃ s t : Int, Ord q b s t at h
    have hnP : ¬ (1≤c.x2 ∧ 1≤c.x3) := by
      intro hp
      exact h ⟨i+q,j,hPR,hP,hPiff.mpr hp⟩
    have hnQ : ¬ (1≤c.x0 ∧ 1≤c.x1) := by
      intro hq'
      exact h ⟨i,j+q,hQR,hQ,hQiff.mpr hq'⟩
    simp [FreePairs,V.nonneg] at hc ⊢
    omega
  · intro h
    rintro ⟨s,t,hr,hcg,hle⟩
    have hcl : Class q i j true s t := class_of_cg hq h7 (by omega) (by omega) hr (show Class q i j true (i+q) j by simp [Class]) (cg_trans (cg_symm hcg) hP)
    simp [Class] at hcl
    rcases hcl with ⟨hs,ht⟩|⟨hs,ht⟩
    · rw [hs,ht] at hle
      have hh := hPiff.mp hle
      unfold FreePairs at h
      omega
    · rw [hs,ht] at hle
      have hh := hQiff.mp hle
      unfold FreePairs at h
      omega

-- Direct theorem for every socle in the literal six-generator power model.
theorem socle_min_bound {q m k : Int} {a : V} (hq : q=2*m+1) (h7 : 7≤q) (h : Socle q k a) : 2*q*k+4≤a.tot := by
  apply Classical.byContradiction
  intro hlt
  let E := a.tot-2*q*k+1
  have ht : a.tot=2*q*k+E-1 := by dsimp [E]; omega
  obtain ⟨w0',hs0,ha0⟩ := extract_signed (ax:=Axis.a0) hq h7 ht h.2.1 h.2.2.1
  obtain ⟨w1',hs1,ha1⟩ := extract_signed (ax:=Axis.a1) hq h7 ht h.2.1 h.2.2.2.1
  obtain ⟨w2',hs2,ha2⟩ := extract_signed (ax:=Axis.a2) hq h7 ht h.2.1 h.2.2.2.2.1
  obtain ⟨w3',hs3,ha3⟩ := extract_signed (ax:=Axis.a3) hq h7 ht h.2.1 h.2.2.2.2.2
  have hE : E≤5 := by dsimp [E]; omega
  have hh := small_slack hq h7 hE hs0 hs1 hs2 hs3 (aug_realizes ha0) (aug_realizes ha1) (aug_realizes ha2) (aug_realizes ha3)
  dsimp [E] at hh
  omega

theorem all_minimal_defect_socles {q m k : Int} {a : V} (hq : q=2*m+1) (h7 : 7≤q) (ht : a.tot=2*q*k+4) :
    Socle q k a ↔ ∃ i j : Int, ∃ c : V,
      q-2≤i ∧ i<q ∧ q-2≤j ∧ j<q ∧ c.nonneg ∧ FreePairs c ∧
      a=((Envelope q i j).plus (c.scale (2*q))).plus beta ∧ k=i+j+2*q-5+c.tot := by
  constructor
  · intro h
    have ht' : a.tot=2*q*k+5-1 := by omega
    obtain ⟨v0,hs0,ha0⟩ := extract_signed (ax:=Axis.a0) hq h7 ht' h.2.1 h.2.2.1
    obtain ⟨v1,hs1,ha1⟩ := extract_signed (ax:=Axis.a1) hq h7 ht' h.2.1 h.2.2.2.1
    obtain ⟨v2,hs2,ha2⟩ := extract_signed (ax:=Axis.a2) hq h7 ht' h.2.1 h.2.2.2.2.1
    obtain ⟨v3,hs3,ha3⟩ := extract_signed (ax:=Axis.a3) hq h7 ht' h.2.1 h.2.2.2.2.2
    obtain ⟨_,he0,he1,he2,he3⟩ := small_slack hq h7 (by omega : (5:Int)≤5) hs0 hs1 hs2 hs3 (aug_realizes ha0) (aug_realizes ha1) (aug_realizes ha2) (aug_realizes ha3)
    rw [he0] at ha0; rw [he1] at ha1; rw [he2] at ha2; rw [he3] at ha3
    let b := a.minus beta
    have hab : a=b.plus beta := by dsimp [b]; apply V.eq_of_fields <;> simp [V.minus,V.plus] <;> omega
    have hbt : b.tot=2*q*k := by dsimp [b]; rw [V.minus_tot,ht]; simp [beta,V.tot] <;> omega
    have hOrd : ∀ s t : Int, ¬ Ord q b s t := by
      intro s t hs
      exact h.2.1 (hab ▸ (ordinary_to_member (by omega) hbt hs))
    have r0 := aug_to_req (delta:=delta0) (by omega) ha0 (by decide : w0=beta.plus delta0)
    have r1 := aug_to_req (delta:=delta1) (by omega) ha1 (by decide : w1=beta.plus delta1)
    have r2 := aug_to_req (delta:=delta2) (by omega) ha2 (by decide : w2=beta.plus delta2)
    have r3 := aug_to_req (delta:=delta3) (by omega) ha3 (by decide : w3=beta.plus delta3)
    obtain ⟨i,j,hi,hii,hj,hjj,hEnv,hCg,hk⟩ := defect5_lower hq h7 hbt hOrd r0 r1 r2 r3
    have h := cg_trans hCg (cg_symm (envelope_parentP hq))
    obtain ⟨c,hc,hbc⟩ := cg_nonneg_lift (by omega) h hEnv
    have hn : ¬ ∃ s t : Int, Ord q ((Envelope q i j).plus (c.scale (2*q))) s t := by
      rintro ⟨s,t,hr⟩
      rw [←hbc] at hr
      exact hOrd s t hr
    have hf := (envelope_ordinary_iff hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩ hc).mp hn
    have hct := congrArg V.tot hbc
    rw [V.plus_tot,V.scale_tot,envelope_tot,hbt] at hct
    have heq : 2*q*k=2*q*(i+j+2*q-5+c.tot) := by grind
    have hcount := Int.eq_of_mul_eq_mul_left (show 2*q≠0 by omega) heq
    exact ⟨i,j,c,hi,hii,hj,hjj,hc,hf,hab.trans (congrArg (fun x => x.plus beta) hbc),hcount⟩
  · rintro ⟨i,j,c,hi,hii,hj,hjj,hc,hf,he,hct⟩
    let b := (Envelope q i j).plus (c.scale (2*q))
    have ha : a=b.plus beta := he
    have hbt : b.tot=2*q*k := by dsimp [b]; rw [V.plus_tot,V.scale_tot,envelope_tot]; grind
    have hbn : b.nonneg := V.plus_nonneg (envelope_nonneg h7 hi hj) (V.scale_nonneg (by omega) hc)
    have r0 := req_raise (by omega) hc (envelope_req0 hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩)
    have r1 := req_raise (by omega) hc (envelope_req1 hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩)
    have r2 := req_raise (by omega) hc (envelope_req2 hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩)
    have r3 := req_raise (by omega) hc (envelope_req3 hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩)
    have hr : Realizes q (b.plus beta) w0 := req_realizes r0 (by decide : w0=beta.plus delta0)
    have hOrd := (envelope_ordinary_iff hq h7 ⟨hi,hii⟩ ⟨hj,hjj⟩ hc).mpr hf
    rw [ha]
    refine ⟨V.plus_nonneg hbn (by simp [V.nonneg,beta]),?_,?_,?_,?_,?_⟩
    · intro hm
      exact hOrd (member_to_ordinary hq h7 hbt hr hm)
    · exact req_member (u:=e0) (by omega) hbt r0 (by decide) (by simp [beta,delta0,e0,V.plus,V.nonneg])
    · exact req_member (u:=e1) (by omega) hbt r1 (by decide) (by simp [beta,delta1,e1,V.plus,V.nonneg])
    · exact req_member (u:=e2) (by omega) hbt r2 (by decide) (by simp [beta,delta2,e2,V.plus,V.nonneg])
    · exact req_member (u:=e3) (by omega) hbt r3 (by decide) (by simp [beta,delta3,e3,V.plus,V.nonneg])

-- Existence at exactly the claimed onset and at every later power.
theorem exact_minimum_onset {q m k : Int} (hq : q=2*m+1) (h7 : 7≤q) :
    (∃ a : V, Socle q k a ∧ a.tot=2*q*k+4) ↔ 4*q-9≤k := by
  constructor
  · rintro ⟨a,hs,ht⟩
    obtain ⟨i,j,c,hi,hii,hj,hjj,hc,hf,he,hct⟩ := (all_minimal_defect_socles hq h7 ht).mp hs
    have hc0 : 0≤c.tot := by simp [V.nonneg,V.tot] at *; omega
    omega
  · intro hk
    let c : V := ⟨k-(4*q-9),0,0,0⟩
    let a := ((Envelope q (q-2) (q-2)).plus (c.scale (2*q))).plus beta
    have ht : a.tot=2*q*k+4 := by
      dsimp [a]
      rw [V.plus_tot,V.plus_tot,V.scale_tot,envelope_tot]
      simp [beta,c,V.tot]; grind
    refine ⟨a,(all_minimal_defect_socles hq h7 ht).mpr ?_,ht⟩
    exact ⟨q-2,q-2,c,by omega,by omega,by omega,by omega,by simp [c,V.nonneg]; omega,by simp [c,FreePairs],rfl,by simp [c,V.tot]; omega⟩

-- Distinct envelope parameters cannot represent the same target even
-- after pure raises; they are distinct mixed-residue classes.
theorem envelope_unique {q m i j i' j' : Int} {c c' : V} (hq : q=2*m+1) (h7 : 7≤q)
    (hi : q-2≤i ∧ i<q) (hj : q-2≤j ∧ j<q) (hi' : q-2≤i' ∧ i'<q) (hj' : q-2≤j' ∧ j'<q)
    (he : ((Envelope q i j).plus (c.scale (2*q))).plus beta=((Envelope q i' j').plus (c'.scale (2*q))).plus beta) : i=i' ∧ j=j' ∧ c=c' := by
  let b := (Envelope q i j).plus (c.scale (2*q))
  let b' := (Envelope q i' j').plus (c'.scale (2*q))
  have hbb : b=b' := by
    change b.plus beta=b'.plus beta at he
    apply V.eq_of_fields
    all_goals have hx := congrArg V.x0 he; have hy := congrArg V.x1 he; have hz := congrArg V.x2 he; have hw := congrArg V.x3 he; simp [V.plus] at hx hy hz hw; omega
  have hP : Cg q b (ParentP q i j) := cg_trans (cg_add_pure q _ _) (envelope_parentP hq)
  have hP' : Cg q b' (ParentP q i' j') := cg_trans (cg_add_pure q _ _) (envelope_parentP hq)
  rw [←hbb] at hP'
  have hPP := cg_trans (cg_symm hP) hP'
  have hclass : Class q i j true (i+q) j := by simp [Class]
  have hclass' : Class q i' j' true (i'+q) j' := by simp [Class]
  obtain ⟨hi0,hj0,_⟩ := (normalized_kernel hq h7 (by omega) (by omega) (by omega) (by omega) hclass hclass').mp hPP
  refine ⟨hi0,hj0,?_⟩
  rw [hi0,hj0] at he
  have hx := congrArg V.x0 he; have hy := congrArg V.x1 he; have hz := congrArg V.x2 he; have hw := congrArg V.x3 he
  simp [V.plus,V.scale] at hx hy hz hw
  apply V.eq_of_fields <;> apply Int.eq_of_mul_eq_mul_left (show 2*q≠0 by omega) <;> omega

#print axioms residue_kernel
#print axioms normalize
#print axioms pure_reduction_above
#print axioms pure_reduction_sharp
#print axioms small_slack
#print axioms unique_ordinary_slack
#print axioms defect5_lower
#print axioms socle_min_bound
#print axioms all_minimal_defect_socles
#print axioms exact_minimum_onset
#print axioms envelope_unique

end Counterfamily99
